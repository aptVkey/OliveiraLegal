/* Conversões no Google Analytics (respeitam o consentimento: sem "Estatísticas", o Google só recebe sinais sem cookies).
   - click_telefone / click_email / click_whatsapp / click_marcar: cliques em ligações de telefone, e-mail, WhatsApp e "Marcar consulta"
   - window.olTrack(evento, parâmetros): usado pelos formulários (generate_lead, marcacao_paga) */
(function () {
  function send(name, params) { try { if (typeof window.gtag === 'function') window.gtag('event', name, params || {}); } catch (e) { /* */ } }
  window.olTrack = send;
  document.addEventListener('click', function (e) {
    var a = e.target.closest && e.target.closest('a[href]'); if (!a) return;
    var href = a.getAttribute('href') || '', where = location.pathname;
    if (href.indexOf('tel:') === 0) send('click_telefone', { link_url: href, page_path: where });
    else if (href.indexOf('mailto:') === 0) send('click_email', { link_url: href, page_path: where });
    else if (href.indexOf('https://wa.me/') === 0) send('click_whatsapp', { page_path: where });
    else if (a.hasAttribute('data-cta') || a.hasAttribute('data-cta-book')) send('click_marcar', { page_path: where });
  });
})();
