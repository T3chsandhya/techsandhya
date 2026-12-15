/* Seller Enablement and Technology pages: design preview script.
   Proposed addition to site.js: the sticky section links, the full service lists and the pictures. */
(function () {
  'use strict';

  var reduceMotion = !!(window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);
  var root = document.documentElement;
  var header = document.querySelector('.site-header');
  var subnav = document.querySelector('.subnav');
  var subnavList = subnav && subnav.querySelector('ul');

  // The section links stick under the sticky header, and links to sections land below both,
  // so both heights go into CSS variables.
  function measure() {
    if (header) root.style.setProperty('--header-h', header.offsetHeight + 'px');
    if (subnav) root.style.setProperty('--subnav-h', subnav.offsetHeight + 'px');
    fadeEdge();
  }

  // On a narrow screen the row of links scrolls sideways; a fade at the right edge says there is more.
  function fadeEdge() {
    if (!subnavList) return;
    var more = subnavList.scrollWidth - subnavList.scrollLeft - subnavList.clientWidth > 2;
    subnav.classList.toggle('has-more', more);
  }

  // Mark the link of the section in view.
  var spy = [];
  if (subnav) {
    var links = subnav.querySelectorAll('a[href^="#"]');
    for (var i = 0; i < links.length; i++) {
      var target = document.getElementById(links[i].hash.slice(1));
      if (target) spy.push({ link: links[i], el: target });
    }
  }
  var current = null;
  function markCurrent() {
    if (!spy.length) return;
    var line = (header ? header.offsetHeight : 0) + subnav.offsetHeight + 40;
    var found = null;
    for (var s = 0; s < spy.length; s++) {
      if (spy[s].el.getBoundingClientRect().top <= line) found = spy[s];
    }
    // Scrolled to the very end, the last section counts as the one in view.
    if (window.innerHeight + window.pageYOffset >= root.scrollHeight - 2) found = spy[spy.length - 1];
    if (found === current) return;
    if (current) current.link.removeAttribute('aria-current');
    current = found;
    if (current) {
      current.link.setAttribute('aria-current', 'true');
      keepLinkInView(current.link);
    }
  }
  function keepLinkInView(link) {
    var x = link.offsetLeft - subnavList.offsetLeft;
    var left = subnavList.scrollLeft;
    if (x < left) left = x - 16;
    else if (x + link.offsetWidth > left + subnavList.clientWidth) left = x + link.offsetWidth - subnavList.clientWidth + 16;
    else return;
    if (subnavList.scrollTo) subnavList.scrollTo({ left: left, behavior: reduceMotion ? 'auto' : 'smooth' });
    else subnavList.scrollLeft = left;
  }

  var ticking = false;
  window.addEventListener('scroll', function () {
    if (ticking) return;
    ticking = true;
    window.requestAnimationFrame(function () { ticking = false; markCurrent(); });
  }, { passive: true });
  window.addEventListener('resize', function () { measure(); markCurrent(); });
  window.addEventListener('load', measure);
  if (subnavList) subnavList.addEventListener('scroll', fadeEdge, { passive: true });
  measure();
  markCurrent();

  // Pictures play when they scroll into view, and rest, complete, when they leave it.
  // With reduced motion they stay still (site.css turns animation off).
  var pics = document.querySelectorAll('[data-art]');
  if (!reduceMotion && 'IntersectionObserver' in window) {
    var watcher = new IntersectionObserver(function (entries) {
      for (var e = 0; e < entries.length; e++) {
        var pic = entries[e].target;
        if (entries[e].isIntersecting && entries[e].intersectionRatio >= 0.35) {
          if (!pic.classList.contains('is-active')) {
            pic.classList.add('is-active');
            countUp(pic);
          }
        } else if (!entries[e].isIntersecting) {
          pic.classList.remove('is-active');
        }
      }
    }, { threshold: [0, 0.35] });
    for (var p = 0; p < pics.length; p++) watcher.observe(pics[p]);
  }

  // Figures in the pictures count up from zero as they play (as on the home page).
  function countUp(scope) {
    if (!window.requestAnimationFrame) return;
    var figures = scope.querySelectorAll('[data-count]');
    for (var f = 0; f < figures.length; f++) runCount(figures[f]);
  }
  function runCount(el) {
    var target = parseFloat(el.getAttribute('data-count'));
    var decimals = parseInt(el.getAttribute('data-decimals') || '0', 10);
    var prefix = el.getAttribute('data-prefix') || '';
    var suffix = el.getAttribute('data-suffix') || '';
    var run = {};
    var start = null;
    function format(n) {
      return prefix + n.toLocaleString('en-IN', { minimumFractionDigits: decimals, maximumFractionDigits: decimals }) + suffix;
    }
    el.countRun = run;
    el.textContent = format(0);
    window.requestAnimationFrame(function frame(now) {
      if (el.countRun !== run) return;
      if (start === null) start = now + 450;
      var t = Math.min(1, Math.max(0, (now - start) / 1300));
      el.textContent = format(target * (1 - Math.pow(1 - t, 3)));
      if (t < 1) window.requestAnimationFrame(frame);
    });
  }

  // Full service lists: a toggle between the two groupings, a + on each group (any number open)
  // and "Open all" for the grouping shown.
  var catalogues = document.querySelectorAll('[data-catalogue]');
  for (var c = 0; c < catalogues.length; c++) setUpCatalogue(catalogues[c]);

  function setUpCatalogue(cat) {
    var views = cat.querySelectorAll('.ct-view');
    var viewButtons = cat.querySelectorAll('.sl-views button');
    var all = cat.querySelector('.ct-all');

    function shownView() {
      for (var v = 0; v < views.length; v++) if (!views[v].hidden) return views[v];
      return views[0];
    }

    function setGroup(group, open) {
      var toggle = group.querySelector('.sl-toggle');
      var items = document.getElementById(toggle.getAttribute('aria-controls'));
      toggle.setAttribute('aria-expanded', String(open));
      group.classList.toggle('is-open', open);
      if (open) items.removeAttribute('hidden');
      else items.setAttribute('hidden', 'until-found');
    }

    function updateAll() {
      if (!all) return;
      var groups = shownView().querySelectorAll('.ct-group');
      var allOpen = groups.length > 0;
      for (var g = 0; g < groups.length; g++) {
        if (!groups[g].classList.contains('is-open')) { allOpen = false; break; }
      }
      all.textContent = allOpen ? 'Close all' : 'Open all';
    }

    function showView(name) {
      for (var b = 0; b < viewButtons.length; b++) {
        viewButtons[b].setAttribute('aria-pressed', String(viewButtons[b].getAttribute('data-view') === name));
      }
      for (var v = 0; v < views.length; v++) views[v].hidden = views[v].getAttribute('data-view') !== name;
      updateAll();
    }

    cat.addEventListener('click', function (e) {
      var button = e.target.closest ? e.target.closest('button') : null;
      if (!button || !cat.contains(button)) return;
      if (button.classList.contains('sl-toggle')) {
        setGroup(button.closest('.ct-group'), button.getAttribute('aria-expanded') !== 'true');
        updateAll();
      } else if (button.hasAttribute('data-view')) {
        showView(button.getAttribute('data-view'));
      } else if (button === all) {
        var open = all.textContent === 'Open all';
        var groups = shownView().querySelectorAll('.ct-group');
        for (var g = 0; g < groups.length; g++) setGroup(groups[g], open);
        updateAll();
      }
    });

    // Find-in-page found a service in a closed group: open the group with it.
    cat.addEventListener('beforematch', function (e) {
      var group = e.target.closest ? e.target.closest('.ct-group') : null;
      if (group) {
        setGroup(group, true);
        updateAll();
      }
    }, true);

    // Shows the grouping and opens the group an element is in. True if it had to change anything.
    cat.reveal = function (el) {
      var changed = false;
      var view = el.closest('.ct-view');
      if (view && view.hidden) { showView(view.getAttribute('data-view')); changed = true; }
      var group = el.closest('.ct-group');
      if (group && !group.classList.contains('is-open')) { setGroup(group, true); changed = true; }
      updateAll();
      return changed;
    };
    updateAll();
  }

  // A link to a group (#se-compliance) opens it, switching the grouping if needed: links in the
  // page address, the lifecycle stages and the links between the two groupings.
  // Returns the element if it had been hidden, as the browser could not scroll to it then.
  function reveal(id) {
    var el = id ? document.getElementById(id) : null;
    var cat = el && el.closest ? el.closest('[data-catalogue]') : null;
    if (!cat || !cat.reveal) return null;
    return cat.reveal(el) ? el : null;
  }
  function hashId(hash) {
    try { return decodeURIComponent(hash.slice(1)); } catch (err) { return hash.slice(1); }
  }
  // A click opens the group first, so the browser's own jump to it finds it open.
  document.addEventListener('click', function (e) {
    var link = e.target.closest ? e.target.closest('a[href^="#"]') : null;
    if (link) reveal(hashId(link.hash));
  });
  // An address typed or changed by hand, or the back button: open the group, then go to it.
  window.addEventListener('hashchange', function () {
    var shown = reveal(hashId(location.hash));
    if (shown) shown.scrollIntoView({ block: 'start' });
  });
  if (location.hash) {
    var shown = reveal(hashId(location.hash));
    if (shown) shown.scrollIntoView({ block: 'start', behavior: 'instant' });
  }
})();
