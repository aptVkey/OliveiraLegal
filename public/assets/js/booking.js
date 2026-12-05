/* Oliveira Legal — marcação de consultas
   1) dados de contacto (a lead fica guardada)  2) data e hora  3) pagamento Stripe.
   A secção só aparece quando o backoffice a ativou e o pagamento está configurado. */
(() => {
  'use strict';

  const root = document.getElementById('agendar');
  if (!root || !window.fetch) return;
  const bk = root.querySelector('[data-bk]');
  const $ = (s, c = bk) => c.querySelector(s);
  const $$ = (s, c = bk) => Array.from(c.querySelectorAll(s));
  const TZ = 'Europe/Lisbon';
  const KEY = 'ol-booking';
  const MODES = {
    online: { label: 'Online', icon: 'i-video', desc: 'Por videochamada, onde estiver.' },
    presencial: { label: 'Presencial', icon: 'i-local', desc: 'No nosso escritório em Albufeira.' },
  };

  let cfg = null;
  let st = {};
  let days = {};          // { 'AAAA-MM-DD': [{ t: '10:00', at: ISO }] }
  let dayList = [];

  /* ── Utilitários ──────────────────────────────────────────────────── */
  const fmt = (o) => new Intl.DateTimeFormat('pt-PT', Object.assign({ timeZone: TZ }, o));
  const longDate = (iso) => fmt({ weekday: 'long', day: 'numeric', month: 'long' }).format(new Date(iso));
  const money = (c) => new Intl.NumberFormat('pt-PT', { style: 'currency', currency: (cfg.currency || 'eur').toUpperCase() }).format(c / 100);
  const todayLisbon = () => new Intl.DateTimeFormat('en-CA', { timeZone: TZ }).format(new Date());
  const addDays = (ymd, n) => { const d = new Date(ymd + 'T12:00:00Z'); d.setUTCDate(d.getUTCDate() + n); return d.toISOString().slice(0, 10); };
  const noon = (ymd) => new Date(ymd + 'T12:00:00Z');
  const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const save = () => { try { sessionStorage.setItem(KEY, JSON.stringify(st)); } catch (e) { /* modo privado */ } };
  const load = () => { try { return JSON.parse(sessionStorage.getItem(KEY) || 'null'); } catch (e) { return null; } };
  const clear = () => { try { sessionStorage.removeItem(KEY); } catch (e) { /* */ } };
  const err = (msg) => { $('[data-bk-error]').textContent = msg || ''; };
  const relayout = () => window.dispatchEvent(new Event('resize'));
  const mode = () => cfg && cfg.modes.find((m) => m.id === st.mode);

  async function api(path, body) {
    const res = await fetch('/api/agendamento/' + path, body ? {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body), credentials: 'same-origin',
    } : { credentials: 'same-origin' });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) throw Object.assign(new Error(data.error || 'Não foi possível concluir o pedido. Tente novamente.'), { status: res.status });
    return data;
  }

  function busy(btn, on) {
    if (!btn) return;
    btn.disabled = on; btn.classList.toggle('is-busy', on);
    btn.setAttribute('aria-busy', on ? 'true' : 'false');
  }

  /* ── Formato e preço ──────────────────────────────────────────────── */
  const form = $('[data-bk-step="1"]'), modesEl = $('[data-bk-modes]'), areaEl = $('[data-bk-areas]');
  const sched = $('[data-bk-sched]'), pickEl = $('[data-bk-pick]'), lockEl = $('[data-bk-lock]');
  const daysEl = $('[data-bk-days]'), slotsEl = $('[data-bk-slots]'), payBtn = $('[data-bk-pay]');

  function renderModes() {
    cfg.modes.sort((a, b) => (a.id === 'online' ? -1 : 1) - (b.id === 'online' ? -1 : 1));
    if (!mode()) st.mode = cfg.modes[0].id;
    modesEl.innerHTML = cfg.modes.map((m) => `
      <button type="button" class="bk__mode" role="radio" aria-checked="${st.mode === m.id}" data-mode="${m.id}"
        title="${esc(m.id === 'presencial' && cfg.address ? cfg.address : MODES[m.id].desc)}">
        <svg aria-hidden="true"><use href="#${MODES[m.id].icon}"/></svg><strong>${MODES[m.id].label}</strong>
      </button>`).join('');
    if (cfg.modes.length === 1) modesEl.hidden = true;
  }
  function summary() {
    const m = mode();
    const price = m ? money(m.price) : '—';
    $('[data-bk-sum="total"]').textContent = price;
    $('[data-bk-total]').textContent = price;
    payBtn.disabled = !st.slot;
  }
  modesEl.addEventListener('click', (e) => {
    const b = e.target.closest('.bk__mode'); if (!b) return;
    st.mode = b.dataset.mode;
    $$('.bk__mode', modesEl).forEach((x) => x.setAttribute('aria-checked', String(x === b)));
    err(''); summary(); save();
  });
  modesEl.addEventListener('keydown', (e) => {
    if (!['ArrowRight', 'ArrowLeft', 'ArrowDown', 'ArrowUp'].includes(e.key)) return;
    const all = $$('.bk__mode', modesEl), i = all.indexOf(document.activeElement);
    const t = all[(i + (e.key === 'ArrowRight' || e.key === 'ArrowDown' ? 1 : all.length - 1)) % all.length];
    if (t) { e.preventDefault(); t.focus(); t.click(); }
  });

  /* ── 1 · Dados de contacto (capta a lead) ─────────────────────────── */
  form.addEventListener('input', (e) => { const f = e.target.closest('.field, .consent'); if (f) f.classList.remove('is-invalid'); });
  form.addEventListener('submit', async (e) => {
    e.preventDefault(); err('');
    let first = null;
    $$('input[required]', form).forEach((inp) => {
      const ok = inp.checkValidity() && (inp.type !== 'text' || inp.value.trim().length >= 2);
      const box = inp.closest('.field, .consent'); if (box) box.classList.toggle('is-invalid', !ok);
      if (!ok && !first) first = inp;
    });
    if (first) { err('Por favor, confirme os campos assinalados.'); first.focus(); return; }
    const d = new FormData(form);
    const btn = $('[data-bk-continue]'); busy(btn, true);
    try {
      const r = await api('inicio', {
        name: d.get('name'), email: d.get('email'), phone: d.get('phone'), website: d.get('website'),
        consent: d.get('consent') === 'on', token: st.token || null,
      });
      if (!st.token && window.olTrack) window.olTrack('generate_lead', { form_name: 'marcacao' });
      Object.assign(st, { token: r.token, name: String(d.get('name')).trim(), email: String(d.get('email')).trim(), phone: String(d.get('phone') || '').trim() });
      save();
      const first = !st.unlocked;
      unlock();
      if (first || !dayList.length) await loadSlots();
      if (window.matchMedia('(max-width:47.5em)').matches) sched.scrollIntoView({ behavior: 'smooth', block: 'start' });
    } catch (ex) { err(ex.message); } finally { busy(btn, false); }
  });

  function unlock() {
    st.unlocked = true;
    sched.classList.remove('is-locked');
    lockEl.hidden = true; pickEl.hidden = false;
    $('[data-bk-continue-label]').textContent = 'Atualizar dados';
    relayout();
  }

  /* ── 2 · Data e hora ──────────────────────────────────────────────── */
  async function loadSlots() {
    const from = todayLisbon(), to = addDays(from, Math.min(cfg.maxDays || 30, 62));
    dayList = []; for (let d = from; d <= to; d = addDays(d, 1)) dayList.push(d);
    slotsEl.innerHTML = '<span class="bk__skeleton"></span>'.repeat(6);
    try {
      days = (await api(`horarios?de=${from}&ate=${to}`)).days || {};
    } catch (ex) { days = {}; err(ex.message); }
    // A hora guardada pode ter deixado de estar livre
    if (st.slot && !(days[st.day] || []).some((s) => s.at === st.slot.at)) st.slot = null;
    if (st.day && !days[st.day]) st.day = null;
    if (!st.month || st.month < from.slice(0, 7) || st.month > to.slice(0, 7)) st.month = (st.day || dayList.find((d) => days[d]) || from).slice(0, 7);
    renderCal();
  }

  function renderCal() {
    if (!dayList.length) return;
    const [y, m] = st.month.split('-').map(Number);
    const first = new Date(Date.UTC(y, m - 1, 1, 12));
    const lead = (first.getUTCDay() + 6) % 7;            // semana a começar à segunda
    const total = new Date(Date.UTC(y, m, 0)).getUTCDate();
    const title = fmt({ month: 'long', year: 'numeric' }).format(first);
    $('[data-bk-month]').textContent = title.charAt(0).toUpperCase() + title.slice(1).replace(' de ', ' de ');
    let html = '<span></span>'.repeat(lead);
    for (let i = 1; i <= total; i++) {
      const d = `${st.month}-${String(i).padStart(2, '0')}`, has = !!days[d];
      html += `<button type="button" class="bk__day" role="option" data-day="${d}" aria-selected="${d === st.day}" ${has ? '' : 'disabled aria-disabled="true"'}
        aria-label="${fmt({ weekday: 'long', day: 'numeric', month: 'long' }).format(noon(d))}${has ? '' : ' — sem horários'}">${i}</button>`;
    }
    daysEl.innerHTML = html;
    const [prev, nxt] = $$('[data-bk-mon]');
    prev.disabled = st.month <= dayList[0].slice(0, 7);
    nxt.disabled = st.month >= dayList[dayList.length - 1].slice(0, 7);
    renderSlots();
  }

  function renderSlots() {
    const list = st.day ? days[st.day] || [] : [];
    $('[data-bk-slotshead]').textContent = st.day ? 'Horários para ' + longDate(noon(st.day)) : 'Selecione o dia da consulta';
    if (!st.day) slotsEl.innerHTML = Object.keys(days).length ? '' : '<p class="bk__empty">De momento não há horários disponíveis. Contacte-nos através do formulário abaixo.</p>';
    else slotsEl.innerHTML = list.map((s) => `<button type="button" class="bk__slot" role="option" data-at="${s.at}" data-t="${s.t}" aria-selected="${!!st.slot && st.slot.at === s.at}">${s.t}</button>`).join('')
      || '<p class="bk__empty">Sem horários neste dia.</p>';
    summary(); relayout();
  }

  daysEl.addEventListener('click', (e) => {
    const b = e.target.closest('.bk__day'); if (!b || b.disabled) return;
    st.day = b.dataset.day;
    if (st.slot && !(days[st.day] || []).some((s) => s.at === st.slot.at)) st.slot = null;
    $$('.bk__day', daysEl).forEach((x) => x.setAttribute('aria-selected', String(x === b)));
    renderSlots(); save();
  });
  slotsEl.addEventListener('click', (e) => {
    const b = e.target.closest('.bk__slot'); if (!b) return;
    st.slot = { at: b.dataset.at, t: b.dataset.t };
    $$('.bk__slot', slotsEl).forEach((x) => x.setAttribute('aria-selected', String(x === b)));
    summary(); save();
  });
  $$('[data-bk-mon]').forEach((b) => b.addEventListener('click', () => {
    const [y, m] = st.month.split('-').map(Number), n = new Date(Date.UTC(y, m - 1 + +b.dataset.bkMon, 1, 12));
    st.month = n.toISOString().slice(0, 7); renderCal(); save();
  }));

  /* ── 3 · Pagamento ────────────────────────────────────────────────── */
  payBtn.addEventListener('click', async () => {
    if (!st.slot || !st.token) return;
    err(''); busy(payBtn, true);
    try {
      const r = await api('pagar', { token: st.token, startsAt: st.slot.at, mode: st.mode, areaId: areaEl.value || null, topic: '' });
      st.reference = r.reference; save();
      window.location.assign(r.url);
    } catch (ex) {
      busy(payBtn, false); summary();
      if (ex.status === 409 && /horário/i.test(ex.message)) { st.slot = null; save(); loadSlots(); }
      err(ex.message);
      if (window.matchMedia('(max-width:47.5em)').matches) $('[data-bk-error]').scrollIntoView({ block: 'center' });
    }
  });
  areaEl.addEventListener('change', () => { st.areaId = areaEl.value || null; save(); });

  /* ── Resultado / regresso do Stripe ───────────────────────────────── */
  const doneEl = $('[data-bk-done]'), restartBtn = $('[data-bk-restart]');
  restartBtn.addEventListener('click', () => {
    clear(); st = {}; days = {}; dayList = [];
    form.reset(); renderModes(); summary();
    sched.classList.add('is-locked'); lockEl.hidden = false; pickEl.hidden = true;
    $('[data-bk-continue-label]').textContent = 'Continuar';
    bk.classList.remove('is-done'); doneEl.hidden = true; restartBtn.hidden = true; err('');
    relayout();
  });

  async function confirmPayment() {
    bk.classList.add('is-done'); doneEl.hidden = false;
    const title = $('[data-bk-done-title]'), text = $('[data-bk-done-text]');
    const done = (t, x) => { title.textContent = t; text.textContent = x; restartBtn.hidden = false; relayout(); };
    if (!st.token) return done('Pagamento recebido', 'Obrigado. Vai receber a confirmação e o convite para o calendário por e-mail.');
    for (let i = 0; i < 8; i++) {
      try {
        const r = await api('estado', { token: st.token });
        if (r.status === 'pago') {
          const when = `${longDate(r.startsAt)}, às ${fmt({ hour: '2-digit', minute: '2-digit' }).format(new Date(r.startsAt))}`;
          clear();
          if (window.olTrack) window.olTrack('marcacao_paga', { reference: r.reference });
          return done('Consulta confirmada.', `${when} · ${MODES[r.mode].label}. Enviámos a confirmação e o convite para o calendário para ${r.email}. Referência ${r.reference}.`);
        }
        if (r.status === 'conflito') { clear(); return done('Pagamento recebido.', 'O horário foi ocupado enquanto o pagamento era processado. Vamos contactá-lo para acertar uma nova data.'); }
      } catch (e) { /* tenta de novo */ }
      await new Promise((r) => setTimeout(r, 1500));
    }
    done('Pagamento em processamento', 'Assim que o pagamento for confirmado, recebe a confirmação e o convite para o calendário por e-mail.');
  }

  /* ── Arranque ─────────────────────────────────────────────────────── */
  async function init() {
    try { cfg = await api('config'); } catch (e) { return; }
    if (!cfg || !cfg.enabled || !cfg.modes || !cfg.modes.length) return;

    if (cfg.intro) $('[data-bk-intro]').textContent = cfg.intro;
    $('[data-bk-duration]').textContent = `${cfg.duration} minutos`;
    areaEl.insertAdjacentHTML('beforeend', cfg.areas.map((a) => `<option value="${a.id}">${esc(a.name)}</option>`).join(''));

    // Mostrar a secção e apontar "Marcar consulta" para aqui
    root.hidden = false;
    const fn = document.querySelector('[data-faq-num]'); if (fn) fn.textContent = '04';
    const cn = document.querySelector('[data-contact-num]'); if (cn) cn.textContent = '05';
    document.querySelectorAll('.nav__cta, [data-cta-book]').forEach((a) => a.setAttribute('href', '#agendar'));
    if ('ResizeObserver' in window) { let t; new ResizeObserver(() => { clearTimeout(t); t = setTimeout(relayout, 150); }).observe(root); }

    // Recuperar uma marcação em curso (p. ex. depois de cancelar o pagamento)
    const saved = load();
    if (saved && saved.token) st = saved;
    if (st.name) { const el = (n) => form.elements.namedItem(n); el('name').value = st.name; el('email').value = st.email || ''; el('phone').value = st.phone || ''; el('consent').checked = true; }
    if (st.areaId) areaEl.value = st.areaId;
    renderModes(); summary();

    const ret = new URLSearchParams(location.search).get('agendamento');
    if (ret) history.replaceState(null, '', location.pathname + '#agendar');
    if (ret === 'sucesso') { confirmPayment(); setTimeout(() => root.scrollIntoView(), 400); return; }

    if (st.token && st.unlocked) {
      unlock();
      await loadSlots();
      if (ret === 'cancelado') {
        err(st.slot ? 'O pagamento foi cancelado. A sua escolha mantém-se — pode tentar novamente.' : 'O pagamento foi cancelado e o horário deixou de estar disponível. Escolha outro, por favor.');
        setTimeout(() => root.scrollIntoView(), 400);
      }
    }
  }

  // Não compete com o carregamento inicial: arranca quando o browser estiver livre
  // (logo de imediato no regresso do pagamento)
  if (/[?&]agendamento=/.test(location.search) || !('requestIdleCallback' in window)) setTimeout(init, 0);
  else requestIdleCallback(init, { timeout: 2500 });
})();
