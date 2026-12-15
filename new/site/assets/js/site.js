/* TechSandhya site script: mobile menu, footer year, the home page service carousels and service lists,
   the section links, pictures and full service lists of the Seller Enablement and Technology pages,
   and the contact form hand-off. */
(function () {
  'use strict';

  var reduceMotion = !!(window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);

  // Mobile menu
  var toggle = document.querySelector('.nav-toggle');
  var nav = document.getElementById('site-nav');
  function setMenu(open) {
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Close menu' : 'Open menu');
    nav.classList.toggle('is-open', open);
  }
  if (toggle && nav) {
    toggle.addEventListener('click', function () {
      setMenu(toggle.getAttribute('aria-expanded') !== 'true');
    });
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape' && nav.classList.contains('is-open')) {
        setMenu(false);
        toggle.focus();
      }
    });
  }

  // Keep the copyright year current
  var years = document.querySelectorAll('[data-year]');
  for (var i = 0; i < years.length; i++) years[i].textContent = String(new Date().getFullYear());

  // Home page: two carousels of services (Seller Enablement and Technology), one picture per slide.
  // A slide moves on when the progress bar under the current dot finishes. That bar is a CSS animation,
  // so CSS alone holds it on hover, on keyboard focus, when paused and when reduced motion is set.
  var carousels = document.querySelectorAll('[data-carousel]');
  for (var c = 0; c < carousels.length; c++) setUpCarousel(carousels[c]);

  function setUpCarousel(way) {
    var slides = way.querySelectorAll('.svc-slide');
    var dots = way.querySelectorAll('.svc-dot');
    var list = way.querySelector('.svc-slides');
    var play = way.querySelector('.svc-play');
    var controls = way.querySelector('.svc-controls');
    var current = 0;
    if (!slides.length || slides.length !== dots.length || !list || !play || !controls) return;

    function show(index) {
      index = (index + slides.length) % slides.length;
      way.removeAttribute('data-offset');
      if (index === current) return;
      slides[current].classList.remove('is-active');
      dots[current].removeAttribute('aria-current');
      current = index;
      slides[current].classList.add('is-active');
      dots[current].setAttribute('aria-current', 'true');
      countUp(slides[current]);
    }

    function setPaused(paused) {
      way.classList.toggle('is-paused', paused);
      way.removeAttribute('data-offset');
      play.setAttribute('aria-label', paused ? 'Play slideshow' : 'Pause slideshow');
      list.setAttribute('aria-live', paused ? 'polite' : 'off');
    }

    way.addEventListener('animationend', function (e) {
      if (e.target.classList && e.target.classList.contains('svc-dot-fill')) show(current + 1);
    });
    way.querySelector('.svc-prev').addEventListener('click', function () { show(current - 1); });
    way.querySelector('.svc-next').addEventListener('click', function () { show(current + 1); });
    for (var d = 0; d < dots.length; d++) {
      dots[d].addEventListener('click', show.bind(null, d));
    }
    play.addEventListener('click', function () { setPaused(!way.classList.contains('is-paused')); });

    // Left and right arrow keys work on any of the controls.
    controls.addEventListener('keydown', function (e) {
      if (e.key !== 'ArrowLeft' && e.key !== 'ArrowRight') return;
      e.preventDefault();
      show(current + (e.key === 'ArrowRight' ? 1 : -1));
      if (e.target.classList.contains('svc-dot')) dots[current].focus();
    });

    // Swipe on touch screens.
    var startX = null, startY = 0;
    list.addEventListener('touchstart', function (e) {
      startX = e.touches[0].clientX;
      startY = e.touches[0].clientY;
    }, { passive: true });
    list.addEventListener('touchend', function (e) {
      if (startX === null) return;
      var dx = e.changedTouches[0].clientX - startX;
      var dy = e.changedTouches[0].clientY - startY;
      startX = null;
      if (Math.abs(dx) > 40 && Math.abs(dx) > Math.abs(dy) * 1.2) show(current + (dx < 0 ? 1 : -1));
    }, { passive: true });

    // Hold everything while the carousel is scrolled out of view.
    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (entries) {
        way.classList.toggle('is-offscreen', !entries[0].isIntersecting);
      }).observe(way);
    }

    if (reduceMotion) list.setAttribute('aria-live', 'polite');
    countUp(slides[current]);
  }

  // Figures in the pictures (orders, sales) count up from zero when their slide appears, or, on the
  // Seller Enablement and Technology pages, when their picture comes into view.
  function countUp(scope) {
    if (reduceMotion || !window.requestAnimationFrame) return;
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
      var p = Math.min(1, Math.max(0, (now - start) / 1300));
      el.textContent = format(target * (1 - Math.pow(1 - p, 3)));
      if (p < 1) window.requestAnimationFrame(frame);
    });
  }

  // Home page: the service list in each line card. It scrolls up in a loop: a hidden copy of the list sits
  // above and below the real one, and since every copy is the same, jumping by one list-length is invisible.
  // It stops while the mouse is over it, while keyboard focus is inside, after a tap on a touch screen
  // (until the next tap elsewhere), when paused and off screen. The + on a group opens its services, and
  // the toggle above the list swaps between groupings (the page holds one; the others wait in <template>s).
  var serviceLists = document.querySelectorAll('[data-service-list]');
  for (var s = 0; s < serviceLists.length; s++) setUpServiceList(serviceLists[s]);

  function setUpServiceList(root) {
    var view = root.querySelector('.sl-view');
    var track = root.querySelector('.sl-track');
    var play = root.querySelector('.sl-play');
    if (!view || !track || !track.querySelector('.sl-groups')) return;

    var SPEED = 22; // pixels a second
    var hold = { hover: false, focus: false, touch: false, paused: false, offscreen: false };
    var copies = [], period = 0, pos = 0, lastSet = 0, lastTime = 0, frame = 0, settle = 0, looping = false, open = -1;

    function fade() { return 1.5 * (parseFloat(getComputedStyle(document.documentElement).fontSize) || 16); }

    function setScroll(y) {
      view.scrollTop = y;
      lastSet = view.scrollTop;
    }

    function copyOf(list) {
      var copy = list.cloneNode(true);
      copy.classList.add('sl-clone');
      copy.setAttribute('aria-hidden', 'true');
      var ids = copy.querySelectorAll('[id]');
      for (var i = 0; i < ids.length; i++) ids[i].removeAttribute('id');
      var buttons = copy.querySelectorAll('button');
      for (var b = 0; b < buttons.length; b++) {
        buttons[b].setAttribute('tabindex', '-1');
        buttons[b].removeAttribute('aria-controls');
      }
      return copy;
    }

    function build() {
      var old = track.querySelectorAll('.sl-clone');
      for (var i = 0; i < old.length; i++) track.removeChild(old[i]);
      var list = track.querySelector('.sl-groups');
      copies = [list];
      looping = false;
      root.classList.remove('is-looping');
      if (!reduceMotion) {
        copies = [copyOf(list), list, copyOf(list)];
        track.insertBefore(copies[0], list);
        track.appendChild(copies[2]);
      }
      open = -1;
      sync();
      measure(false);
      pos = looping ? period - fade() : 0; // the real list's first group sits just under the top fade
      setScroll(pos);
      start();
    }

    // The list loops only when it is taller than its window. keepView: keep the same rows in view when
    // the copy above appears or goes.
    function measure(keepView) {
      period = copies[copies.length > 1 ? 1 : 0].offsetHeight;
      var can = copies.length > 1 && period > view.clientHeight;
      if (can === looping) return;
      looping = can;
      root.classList.toggle('is-looping', can);
      if (keepView) {
        setScroll(view.scrollTop + (can ? period : -period));
        pos = view.scrollTop;
      }
      start();
    }

    // Bring pos back within [period / 2, period * 1.5): nothing on screen changes.
    function wrap() {
      if (!looping || !period) return;
      var low = period / 2;
      var next = pos - Math.floor((pos - low) / period) * period;
      if (Math.abs(next - pos) > 0.5) {
        pos = next;
        setScroll(pos);
      }
    }

    function running() {
      return looping && !hold.hover && !hold.focus && !hold.touch && !hold.paused && !hold.offscreen;
    }

    function start() {
      if (!frame && running()) {
        lastTime = 0;
        frame = window.requestAnimationFrame(tick);
      }
    }

    function tick(now) {
      frame = 0;
      if (!running()) return;
      if (lastTime) {
        pos += SPEED * Math.min(now - lastTime, 100) / 1000;
        wrap();
        setScroll(pos);
      }
      lastTime = now;
      frame = window.requestAnimationFrame(tick);
    }

    function set(reason, value) {
      if (hold[reason] === value) return;
      hold[reason] = value;
      if (reason === 'paused') {
        root.classList.toggle('is-paused', value);
        if (play) play.setAttribute('aria-label', value ? 'Play the service list' : 'Pause the service list');
      }
      start();
    }

    // Open state is the same in every copy, so the copies stay the same height.
    function sync() {
      for (var c = 0; c < copies.length; c++) {
        var groups = copies[c].children;
        for (var g = 0; g < groups.length; g++) {
          var isOpen = g === open;
          groups[g].classList.toggle('is-open', isOpen);
          groups[g].querySelector('.sl-toggle').setAttribute('aria-expanded', String(isOpen));
          groups[g].querySelector('.sl-items').hidden = !isOpen;
        }
      }
      root.classList.toggle('has-open', open >= 0);
    }

    // Scroll just enough to bring el clear of the faded edges. If it is taller than the window, its top shows.
    function reveal(el) {
      var box = view.getBoundingClientRect();
      var r = el.getBoundingClientRect();
      var edge = looping ? fade() : 0;
      var top = box.top + edge, bottom = box.bottom - edge;
      var by = r.top < top ? r.top - top : Math.max(0, Math.min(r.bottom - bottom, r.top - top));
      if (Math.abs(by) < 1) return;
      if (view.scrollTo) view.scrollTo({ top: view.scrollTop + by, behavior: reduceMotion ? 'auto' : 'smooth' });
      else view.scrollTop += by;
    }

    track.addEventListener('click', function (e) {
      var button = e.target.closest ? e.target.closest('.sl-toggle') : null;
      if (!button) return;
      var group = button.parentNode;
      var index = Array.prototype.indexOf.call(group.parentNode.children, group);
      var before = button.getBoundingClientRect().top;
      open = open === index ? -1 : index;
      sync();
      setScroll(view.scrollTop + button.getBoundingClientRect().top - before); // the pressed button stays put
      pos = view.scrollTop;
      measure(true);
      if (open === index) reveal(group);
    });

    // Scrolling by hand (or the smooth scroll of reveal) moves the starting point for the loop.
    view.addEventListener('scroll', function () {
      if (Math.abs(view.scrollTop - lastSet) < 2) return; // our own movement
      pos = lastSet = view.scrollTop;
      clearTimeout(settle);
      settle = setTimeout(function () { if (!hold.focus) wrap(); }, 160);
    }, { passive: true });

    root.addEventListener('pointerenter', function (e) { if (e.pointerType !== 'touch') set('hover', true); });
    root.addEventListener('pointerleave', function (e) { if (e.pointerType !== 'touch') set('hover', false); });
    root.addEventListener('pointerdown', function (e) { if (e.pointerType === 'touch') set('touch', true); });
    document.addEventListener('pointerdown', function (e) {
      if (hold.touch && !root.contains(e.target)) set('touch', false);
    });
    root.addEventListener('focusin', function (e) {
      var keyboard = true;
      try { keyboard = e.target.matches(':focus-visible'); } catch (err) { /* older browsers: treat as keyboard */ }
      set('focus', keyboard);
      // After the browser's own scroll to the focused button, move it out of the faded edge if it is there.
      if (keyboard && track.contains(e.target)) window.requestAnimationFrame(function () { reveal(e.target); });
    });
    root.addEventListener('focusout', function (e) {
      if (!e.relatedTarget || !root.contains(e.relatedTarget)) set('focus', false);
    });
    if (play) {
      play.addEventListener('click', function () {
        var pause = !hold.paused;
        if (!pause) hold.touch = false; // a tap on play means go now
        set('paused', pause);
      });
    }

    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (entries) { set('offscreen', !entries[0].isIntersecting); }).observe(view);
    }
    if ('ResizeObserver' in window) {
      new ResizeObserver(function () { measure(true); }).observe(track);
    }

    // Grouping toggle. A fresh copy of the chosen grouping replaces the list, which then starts again from its top.
    var switches = root.querySelectorAll('.sl-views button[data-view]');
    var templates = root.querySelectorAll('template[data-view]');
    var groupings = {}, current = '';
    for (var t = 0; t < templates.length; t++) {
      var other = templates[t].content && templates[t].content.querySelector('.sl-groups');
      if (other) groupings[templates[t].getAttribute('data-view')] = other;
    }
    for (var w = 0; w < switches.length; w++) {
      if (switches[w].getAttribute('aria-pressed') === 'true') current = switches[w].getAttribute('data-view');
      switches[w].addEventListener('click', function (e) { regroup(e.currentTarget.getAttribute('data-view')); });
    }
    if (current) groupings[current] = track.querySelector('.sl-groups').cloneNode(true);

    function regroup(name) {
      if (name === current || !groupings[name]) return;
      track.replaceChild(groupings[name].cloneNode(true), track.querySelector('.sl-groups:not(.sl-clone)'));
      current = name;
      for (var i = 0; i < switches.length; i++) {
        switches[i].setAttribute('aria-pressed', String(switches[i].getAttribute('data-view') === name));
      }
      build();
    }

    build();
  }

  // Every page: links to a part of a page land below the sticky header (site.css), so the script
  // measures it. Seller Enablement and Technology pages: a row of section links sticks under the
  // header, so it is measured too, and its link for the section in view is marked.
  var docEl = document.documentElement;
  var header = document.querySelector('.site-header');
  var subnav = document.querySelector('.subnav');
  var subnavList = subnav && subnav.querySelector('ul');

  function measureBars() {
    if (header) docEl.style.setProperty('--header-h', header.offsetHeight + 'px');
    if (subnav) docEl.style.setProperty('--subnav-h', subnav.offsetHeight + 'px');
    fadeEdge();
  }

  // On a narrow screen the row of links scrolls sideways; a fade at the right edge says there is more.
  function fadeEdge() {
    if (!subnavList) return;
    var more = subnavList.scrollWidth - subnavList.scrollLeft - subnavList.clientWidth > 2;
    subnav.classList.toggle('has-more', more);
  }

  var spy = [];
  if (subnavList) {
    var sectionLinks = subnavList.querySelectorAll('a[href^="#"]');
    for (var n = 0; n < sectionLinks.length; n++) {
      var section = document.getElementById(sectionLinks[n].hash.slice(1));
      if (section) spy.push({ link: sectionLinks[n], el: section });
    }
  }
  var inView = null;
  function markCurrent() {
    if (!spy.length) return;
    var line = (header ? header.offsetHeight : 0) + subnav.offsetHeight + 40;
    var found = null;
    for (var k = 0; k < spy.length; k++) {
      if (spy[k].el.getBoundingClientRect().top <= line) found = spy[k];
    }
    // Scrolled to the very end, the last section counts as the one in view.
    if (window.innerHeight + window.pageYOffset >= docEl.scrollHeight - 2) found = spy[spy.length - 1];
    if (found === inView) return;
    if (inView) inView.link.removeAttribute('aria-current');
    inView = found;
    if (inView) {
      inView.link.setAttribute('aria-current', 'true');
      keepLinkInView(inView.link);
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

  if (spy.length) {
    var ticking = false;
    window.addEventListener('scroll', function () {
      if (ticking) return;
      ticking = true;
      window.requestAnimationFrame(function () { ticking = false; markCurrent(); });
    }, { passive: true });
  }
  if (subnavList) subnavList.addEventListener('scroll', fadeEdge, { passive: true });
  window.addEventListener('resize', function () { measureBars(); markCurrent(); });
  window.addEventListener('load', measureBars);
  measureBars();
  markCurrent();

  // Seller Enablement and Technology pages: each picture plays when it scrolls into view and rests,
  // complete, when it leaves. With reduced motion they stay still (site.css turns animation off).
  var pics = document.querySelectorAll('[data-art]');
  if (pics.length && !reduceMotion && 'IntersectionObserver' in window) {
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

  // Seller Enablement and Technology pages: the full service list. A toggle between the two groupings,
  // a + on each group (any number open) and "Open all" for the grouping shown.
  var catalogues = document.querySelectorAll('[data-catalogue]');
  for (var g = 0; g < catalogues.length; g++) setUpCatalogue(catalogues[g]);

  function setUpCatalogue(cat) {
    var views = cat.querySelectorAll('.ct-view');
    var viewButtons = cat.querySelectorAll('.sl-views button');
    var all = cat.querySelector('.ct-all');

    function shownView() {
      for (var v = 0; v < views.length; v++) if (!views[v].hidden) return views[v];
      return views[0];
    }

    function setGroup(group, open) {
      var button = group.querySelector('.sl-toggle');
      var items = document.getElementById(button.getAttribute('aria-controls'));
      button.setAttribute('aria-expanded', String(open));
      group.classList.toggle('is-open', open);
      if (open) items.removeAttribute('hidden');
      else items.setAttribute('hidden', 'until-found');
    }

    function updateAll() {
      if (!all) return;
      var groups = shownView().querySelectorAll('.ct-group');
      var allOpen = groups.length > 0;
      for (var a = 0; a < groups.length; a++) {
        if (!groups[a].classList.contains('is-open')) { allOpen = false; break; }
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
        for (var a = 0; a < groups.length; a++) setGroup(groups[a], open);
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

  // A link to a group (#se-compliance) opens it, switching the grouping if needed: links in the page
  // address, the lifecycle stages and the links between the two groupings. Returns the element if it
  // had been hidden, as the browser could not scroll to it then.
  function openGroupOf(id) {
    var el = id ? document.getElementById(id) : null;
    var cat = el && el.closest ? el.closest('[data-catalogue]') : null;
    if (!cat || !cat.reveal) return null;
    return cat.reveal(el) ? el : null;
  }
  function hashId(hash) {
    try { return decodeURIComponent(hash.slice(1)); } catch (err) { return hash.slice(1); }
  }
  if (catalogues.length) {
    // A click opens the group first, so the browser's own jump to it finds it open.
    document.addEventListener('click', function (e) {
      var link = e.target.closest ? e.target.closest('a[href^="#"]') : null;
      if (link) openGroupOf(hashId(link.hash));
    });
    // An address typed or changed by hand, or the back button: open the group, then go to it.
    window.addEventListener('hashchange', function () {
      var shown = openGroupOf(hashId(location.hash));
      if (shown) shown.scrollIntoView({ block: 'start' });
    });
    if (location.hash) {
      var shown = openGroupOf(hashId(location.hash));
      if (shown) shown.scrollIntoView({ block: 'start', behavior: 'instant' });
    }
  }

  // Contact form: nothing is sent to this website. The form opens WhatsApp or the
  // visitor's email app with the message filled in, and the visitor presses send there.
  var form = document.getElementById('enquiry-form');
  if (!form) return;

  var TOPICS = {
    programme: 'Bring producers online',
    technology: 'Technology project',
    other: 'Something else'
  };

  // Pre-select the topic from links such as /contact/?topic=demo
  var topic = new URLSearchParams(window.location.search).get('topic');
  var topicMap = { demo: 'programme', programme: 'programme', technology: 'technology', other: 'other' };
  if (topic && topicMap[topic]) {
    var radio = form.querySelector('input[name="topic"][value="' + topicMap[topic] + '"]');
    if (radio) radio.checked = true;
    var message = document.getElementById('f-message');
    if (topic === 'demo' && message && !message.value) {
      message.value = 'We would like to book the free 2-hour demo workshop for our team.';
    }
  }

  function field(id) {
    var el = document.getElementById(id);
    return el ? el.value.trim() : '';
  }

  function compose() {
    var checked = form.querySelector('input[name="topic"]:checked');
    var topicLabel = checked ? TOPICS[checked.value] : 'General';
    var body = [
      'Enquiry from techsandhya.com',
      'Topic: ' + topicLabel,
      'Name: ' + field('f-name'),
      'Organisation: ' + (field('f-org') || '-'),
      'Email: ' + (field('f-email') || '-'),
      'Phone: ' + (field('f-phone') || '-'),
      '',
      field('f-message')
    ].join('\n');
    return { subject: 'Enquiry: ' + topicLabel + ' - ' + field('f-name'), body: body };
  }

  var status = document.getElementById('form-status');
  // Status text, plus a link in case the browser blocked the new tab or has no email app set up.
  function say(text, href, linkText) {
    if (!status) return;
    status.textContent = text + ' ';
    var a = document.createElement('a');
    a.href = href;
    a.textContent = linkText;
    if (href.indexOf('https:') === 0) { a.target = '_blank'; a.rel = 'noopener'; }
    status.appendChild(a);
  }

  form.addEventListener('submit', function (e) {
    e.preventDefault();
    var via = e.submitter && e.submitter.value === 'email' ? 'email' : 'whatsapp';
    var msg = compose();
    if (via === 'email') {
      window.location.href = 'mailto:admin@techsandhya.com?subject=' + encodeURIComponent(msg.subject) +
        '&body=' + encodeURIComponent(msg.body);
      say('Your email app should open with the message filled in. Press send there. If nothing opened, write to',
        'mailto:admin@techsandhya.com', 'admin@techsandhya.com');
    } else {
      var wa = 'https://wa.me/919226697740?text=' + encodeURIComponent(msg.body);
      window.open(wa, '_blank', 'noopener');
      say('WhatsApp should open in a new tab with your message filled in. Press send there. Nothing opened?',
        wa, 'Open WhatsApp');
    }
  });
})();
