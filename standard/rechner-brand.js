/* ===== Rechner-Standard: Branding =====
   Quelle: standard/rechner-brand.js – wird per tools/build_standard.py eingebaut.
   Standard ist Fidrum Finance. Ein Partner-Portal kann vor diesem Skript
   window.RECHNER_BRAND = { name, short, logo, primary, accent, contact, claim, booking }
   setzen; gesetzte Felder ersetzen den Standard (leerer String = ausblenden). */
(function () {
  var DEFAULT = {
    name: 'Fidrum Finance',
    short: 'FF',
    claim: 'Vertrauen schafft Vermögen',
    logo: 'data:image/png;base64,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',
    primary: '#1a2e4a',
    accent: '#F5A623',
    contact: 'info@fidrumfinance.com',
    booking: 'https://calendly.com/fidrumfinance'
  };
  var override = (window.RECHNER_BRAND && typeof window.RECHNER_BRAND === 'object') ? window.RECHNER_BRAND : {};
  var B = {};
  for (var k in DEFAULT) B[k] = Object.prototype.hasOwnProperty.call(override, k) ? override[k] : DEFAULT[k];
  window.RB = B;

  function hex(c) { var m = /^#?([0-9a-f]{6})$/i.exec((c || '').trim()); return m ? [parseInt(m[1].slice(0, 2), 16), parseInt(m[1].slice(2, 4), 16), parseInt(m[1].slice(4), 16)] : null; }
  function mix(c, w, t) { return '#' + c.map(function (v) { return Math.round(v + (w - v) * t).toString(16).padStart(2, '0'); }).join(''); }
  function lum(c) { return (0.299 * c[0] + 0.587 * c[1] + 0.114 * c[2]) / 255; }
  var root = document.documentElement.style, p = hex(B.primary), a = hex(B.accent);
  if (p) { root.setProperty('--rb-primary', B.primary); root.setProperty('--rb-primary-2', mix(p, 255, 0.22)); root.setProperty('--rb-text', lum(p) < 0.35 ? B.primary : '#1a2e4a'); root.setProperty('--rb-on-primary', lum(p) > 0.6 ? '#1a2e4a' : '#ffffff'); }
  if (a) { root.setProperty('--rb-accent', B.accent); root.setProperty('--rb-accent-pale', mix(a, 255, 0.88)); root.setProperty('--rb-on-accent', lum(a) > 0.55 ? '#1a2e4a' : '#ffffff'); }

  window.rbColor = function (name, alpha) {
    var v = getComputedStyle(document.documentElement).getPropertyValue('--rb-' + name).trim();
    var c = hex(v); if (alpha == null || !c) return v;
    return 'rgba(' + c.join(',') + ',' + alpha + ')';
  };

  function apply() {
    document.querySelectorAll('[data-rb="name"]').forEach(function (e) { e.textContent = B.name || ''; e.hidden = !B.name; });
    document.querySelectorAll('[data-rb="claim"]').forEach(function (e) { e.textContent = B.claim || ''; e.hidden = !B.claim; });
    document.querySelectorAll('[data-rb="contact"]').forEach(function (e) { e.textContent = B.contact || ''; });
    document.querySelectorAll('[data-rb="booking"]').forEach(function (e) { if (B.booking) e.href = B.booking; });
    document.querySelectorAll('[data-rb-cta]').forEach(function (e) { e.hidden = !B.booking; });
    document.querySelectorAll('[data-rb="logo"]').forEach(function (e) {
      e.innerHTML = ''; e.classList.remove('has-img');
      if (B.logo) { var i = document.createElement('img'); i.src = B.logo; i.alt = B.name || ''; e.appendChild(i); e.classList.add('has-img'); e.hidden = false; }
      else if (B.short) { e.textContent = B.short; e.hidden = false; }
      else e.hidden = true;
    });
    if (!document.getElementById('rb-disclaimer')) {
      var d = document.createElement('div'); d.id = 'rb-disclaimer';
      d.setAttribute('style', 'max-width:900px;margin:32px auto 24px;padding:0 20px;font:12px/1.5 system-ui,-apple-system,sans-serif;color:#6b7280;text-align:center');
      d.textContent = 'Unverbindliche Modellrechnung zur Veranschaulichung. Keine Anlage-, Steuer- oder Versicherungsberatung und kein Angebot. '
        + 'Die Ergebnisse beruhen auf vereinfachten Annahmen und sind keine Zusage künftiger Werte. Maßgeblich sind ausschließlich die Unterlagen des jeweiligen Anbieters.';
      document.body.appendChild(d);
    }
    var t = document.querySelector('.rb-title');
    if (t && !document.body.hasAttribute('data-rb-titled')) { document.title = t.textContent.trim() + (B.name ? ' – ' + B.name : ''); document.body.setAttribute('data-rb-titled', ''); }
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', apply); else apply();
})();
