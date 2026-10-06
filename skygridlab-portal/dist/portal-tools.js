(() => {
  const search = document.getElementById('sg-service-search');
  const cards = [...document.querySelectorAll('[data-page="services"] .sg-service')];
  search.addEventListener('input', () => {
    const query = search.value.trim().toLowerCase();
    let count = 0;
    cards.forEach(card => { card.hidden = !card.textContent.toLowerCase().includes(query); if (!card.hidden && (!card.closest("[data-admin-only]") || document.querySelector("#sg-proposal").dataset.admin === "true")) count++; });
    document.getElementById('sg-search-status').textContent = count ? `${count} services found` : 'No matching services. Try mail, files, or Starlink.';
  });
  document.getElementById('sg-support-form').addEventListener('submit', event => {
    event.preventDefault();
    const service = document.getElementById('sg-support-service').value;
    const issue = document.getElementById('sg-support-issue').value.trim();
    if (!issue) return;
    const body = `Service: ${service}\nTime: ${new Date().toLocaleString()}\n\nIssue:\n${issue}\n\nPlease attach a screenshot if useful. Do not include passwords or access tokens.`;
    location.href = `mailto:support@skygridlab.com?subject=${encodeURIComponent(`SkyGrid support: ${service}`)}&body=${encodeURIComponent(body)}`;
    document.getElementById('sg-support-status').textContent = 'Email draft prepared. Review and send it in your email app; this website has not sent the request.';
  });
})();
