// Hex Honeycomb site: nav toggle, gallery lightbox, copy buttons. No dependencies.
(function () {
  var t = document.querySelector('.nav-toggle'), l = document.querySelector('.nav-links');
  if (t && l) t.addEventListener('click', function () {
    var o = l.classList.toggle('open'); t.setAttribute('aria-expanded', o ? 'true' : 'false');
  });

  var figs = Array.prototype.slice.call(document.querySelectorAll('[data-lightbox]'));
  if (figs.length) {
    var lb = document.createElement('div'); lb.className = 'lb'; lb.setAttribute('role', 'dialog'); lb.setAttribute('aria-modal', 'true'); lb.setAttribute('aria-label', 'Image viewer');
    lb.innerHTML = '<button class="x" aria-label="Close">&times;</button><button class="prev" aria-label="Previous">&#8249;</button><img alt=""><button class="next" aria-label="Next">&#8250;</button><p></p>';
    document.body.appendChild(lb);
    var img = lb.querySelector('img'), cap = lb.querySelector('p'), i = 0;
    function show(n) {
      i = (n + figs.length) % figs.length; var f = figs[i];
      img.src = f.getAttribute('data-lightbox'); img.alt = f.getAttribute('data-caption') || '';
      cap.textContent = f.getAttribute('data-caption') || ''; lb.classList.add('open'); document.body.style.overflow = 'hidden';
    }
    function hide() { lb.classList.remove('open'); document.body.style.overflow = ''; }
    figs.forEach(function (f, n) {
      f.setAttribute('tabindex', '0');
      f.addEventListener('click', function () { show(n); });
      f.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); show(n); } });
    });
    lb.querySelector('.x').onclick = hide;
    lb.querySelector('.prev').onclick = function (e) { e.stopPropagation(); show(i - 1); };
    lb.querySelector('.next').onclick = function (e) { e.stopPropagation(); show(i + 1); };
    lb.addEventListener('click', function (e) { if (e.target === lb) hide(); });
    document.addEventListener('keydown', function (e) {
      if (!lb.classList.contains('open')) return;
      if (e.key === 'Escape') hide(); else if (e.key === 'ArrowLeft') show(i - 1); else if (e.key === 'ArrowRight') show(i + 1);
    });
  }

  document.querySelectorAll('pre[data-copy]').forEach(function (pre) {
    var b = document.createElement('button'); b.className = 'copy-btn'; b.type = 'button'; b.textContent = 'Copy';
    b.onclick = function () {
      var txt = pre.querySelector('code') ? pre.querySelector('code').innerText : pre.innerText;
      (navigator.clipboard ? navigator.clipboard.writeText(txt) : Promise.reject()).then(function () { b.textContent = 'Copied'; setTimeout(function () { b.textContent = 'Copy'; }, 1500); }, function () { b.textContent = 'Select & copy'; });
    };
    pre.insertBefore(b, pre.firstChild);
  });
})();
