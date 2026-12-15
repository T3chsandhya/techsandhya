/* Design previews only: not for the site.
   The previews use the site's own links (/contact/, /impact/ ...). On the design server (port 8738) those
   pages do not exist, so links to the two inner pages go to their previews and the rest go to the local
   site (port 8737). Opened any other way, the links are left alone. */
(function () {
  'use strict';
  if (location.port !== '8738') return;
  var site = location.protocol + '//' + location.hostname + ':8737';
  var previews = {
    '/seller-enablement/': '/design/seller-enablement.html',
    '/technology/': '/design/technology.html'
  };
  var links = document.querySelectorAll('a[href^="/"]');
  for (var i = 0; i < links.length; i++) {
    var href = links[i].getAttribute('href');
    var parts = href.match(/^([^?#]*)(.*)$/);
    if (previews[parts[1]]) links[i].setAttribute('href', previews[parts[1]] + parts[2]);
    else if (href.indexOf('/design/') !== 0) links[i].setAttribute('href', site + href);
  }
})();
