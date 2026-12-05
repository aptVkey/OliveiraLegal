/* Consentimento de cookies — Silktide Consent Manager (open source, servido localmente).
   Google Consent Mode v2: os valores por defeito (todos negados) estão em index.html, antes deste ficheiro;
   as categorias abaixo atualizam o Google via a opção `gtag`. A etiqueta Google (GTM-PMW4M3RW, Google Analytics)
   está no <head> de index.html, logo a seguir aos valores por defeito: só guarda cookies depois do consentimento. */
(function () {
  // Textos do aviso de cookies na língua da página (pt-PT, en, fr)
  var L = (document.documentElement.lang || 'pt').slice(0, 2);
  var T = {
    pt: {
      ess: ['Essenciais', '<p>Necessários para o site funcionar, por exemplo guardar o progresso de uma marcação. Não podem ser desativados.</p>'],
      ana: ['Estatísticas', '<p>Ajudam-nos a perceber, de forma agregada, como o site é utilizado. Só são ativados com o seu consentimento.</p>'],
      mkt: ['Marketing', '<p>Permitem medir campanhas e apresentar publicidade relevante. Só são ativados com o seu consentimento.</p>'],
      prompt: '<p>Utilizamos armazenamento essencial para o site funcionar e, com a sua autorização, estatísticas e marketing.</p>',
      all: ['Aceitar todos', 'Aceitar todos os cookies'], ess2: ['Apenas essenciais', 'Rejeitar os cookies não essenciais'], prefs: ['Preferências', 'Gerir preferências de cookies'],
      title: 'Preferências de cookies', desc: '<p>Escolha que tipos de cookies pretende permitir. Pode alterar esta escolha em qualquer altura.</p>',
      save: ['Guardar e fechar', 'Guardar as preferências de cookies'], credit: ['Gestor de consentimento gratuito', 'Visitar o Silktide Consent Manager']
    },
    en: {
      ess: ['Essential', '<p>Needed for the website to work. They cannot be turned off.</p>'],
      ana: ['Statistics', '<p>Help us understand, in aggregate, how the website is used. Only enabled with your consent.</p>'],
      mkt: ['Marketing', '<p>Used to measure campaigns and show relevant advertising. Only enabled with your consent.</p>'],
      prompt: '<p>We use essential storage for the website to work and, with your permission, statistics and marketing.</p>',
      all: ['Accept all', 'Accept all cookies'], ess2: ['Essential only', 'Reject non-essential cookies'], prefs: ['Preferences', 'Manage cookie preferences'],
      title: 'Cookie preferences', desc: '<p>Choose which types of cookies you allow. You can change this at any time.</p>',
      save: ['Save and close', 'Save cookie preferences'], credit: ['Free consent manager', 'Visit Silktide Consent Manager']
    },
    fr: {
      ess: ['Essentiels', '<p>Nécessaires au fonctionnement du site. Ils ne peuvent pas être désactivés.</p>'],
      ana: ['Statistiques', '<p>Nous aident à comprendre, de façon agrégée, comment le site est utilisé. Activés uniquement avec votre consentement.</p>'],
      mkt: ['Marketing', '<p>Permettent de mesurer les campagnes et d’afficher des publicités pertinentes. Activés uniquement avec votre consentement.</p>'],
      prompt: '<p>Nous utilisons un stockage essentiel au fonctionnement du site et, avec votre accord, des statistiques et du marketing.</p>',
      all: ['Tout accepter', 'Accepter tous les cookies'], ess2: ['Essentiels uniquement', 'Refuser les cookies non essentiels'], prefs: ['Préférences', 'Gérer les préférences de cookies'],
      title: 'Préférences de cookies', desc: '<p>Choisissez les types de cookies que vous autorisez. Vous pouvez modifier ce choix à tout moment.</p>',
      save: ['Enregistrer et fermer', 'Enregistrer les préférences de cookies'], credit: ['Gestionnaire de consentement gratuit', 'Visiter Silktide Consent Manager']
    }
  }[L] || null;
  if (!T) T = { ess: ['Essenciais', ''], ana: ['Estatísticas', ''], mkt: ['Marketing', ''], prompt: '', all: ['Aceitar todos', ''], ess2: ['Apenas essenciais', ''], prefs: ['Preferências', ''], title: 'Preferências de cookies', desc: '', save: ['Guardar e fechar', ''], credit: ['', ''] };

  window.silktideConsentManager.init({
    prompt: { position: 'bottomRight' },
    icon: { position: 'bottomLeft' },
    backdrop: { show: false },
    consentTypes: [
      { id: 'essential', label: T.ess[0], description: T.ess[1], required: true },
      { id: 'analytics', label: T.ana[0], description: T.ana[1], defaultValue: false, gtag: 'analytics_storage' },
      { id: 'marketing', label: T.mkt[0], description: T.mkt[1], defaultValue: false, gtag: ['ad_storage', 'ad_user_data', 'ad_personalization'] }
    ],
    text: {
      prompt: {
        description: T.prompt,
        acceptAllButtonText: T.all[0], acceptAllButtonAccessibleLabel: T.all[1],
        rejectNonEssentialButtonText: T.ess2[0], rejectNonEssentialButtonAccessibleLabel: T.ess2[1],
        preferencesButtonText: T.prefs[0], preferencesButtonAccessibleLabel: T.prefs[1]
      },
      preferences: {
        title: T.title, description: T.desc,
        saveButtonText: T.save[0], saveButtonAccessibleLabel: T.save[1],
        creditLinkText: T.credit[0], creditLinkAccessibleLabel: T.credit[1]
      }
    }
  });
})();
