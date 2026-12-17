/* In-memory only: no storage, cookies, or network requests. Reload clears the run. */
const RevealTiming = {
  id: 'local-timing',
  init(deck) {
    if (new URLSearchParams(location.search).has('print-pdf')) return;

    const panel = document.createElement('details');
    panel.className = 'talk-timing';
    panel.innerHTML = `
      <summary>Időmérés · <span class="timing-clock">00:00</span></summary>
      <div class="timing-actions">
        <button type="button" data-action="start">Indítás</button>
        <button type="button" data-action="stop" disabled>Leállítás</button>
        <button type="button" data-action="export" disabled>JSON export ↓</button>
      </div>
      <p>Csak a lap memóriájában. Újratöltéskor törlődik.<br>Az export nem állítja le a mérést.</p>`;
    document.body.append(panel);
    // Keep clicks and keyboard activation inside the controls from navigating slides.
    panel.addEventListener('keydown', event => event.stopPropagation());
    panel.addEventListener('click', event => event.stopPropagation());

    const start = panel.querySelector('[data-action="start"]');
    const stop = panel.querySelector('[data-action="stop"]');
    const download = panel.querySelector('[data-action="export"]');
    const clock = panel.querySelector('.timing-clock');
    let run = null;
    let origin;
    let interval;

    function elapsed() {
      return run.stoppedAt ? run.durationMs : Math.round(performance.now() - origin);
    }

    function slideInfo(slide) {
      const { h, v } = deck.getIndices(slide);
      return {
        id: slide.id || null,
        h,
        v,
        title: slide.querySelector('h1, h2')?.textContent.trim() || ''
      };
    }

    function record(type, previousSlide) {
      const event = {
        type,
        at: new Date().toISOString(),
        elapsedMs: elapsed(),
        slide: slideInfo(deck.getCurrentSlide())
      };
      if (previousSlide) event.previousSlide = slideInfo(previousSlide);
      run.events.push(event);
    }

    function updateClock() {
      const seconds = Math.floor(elapsed() / 1000);
      clock.textContent = `${String(Math.floor(seconds / 60)).padStart(2, '0')}:${String(seconds % 60).padStart(2, '0')}`;
    }

    start.addEventListener('click', () => {
      if (run) return;
      origin = performance.now();
      run = {
        version: 1,
        deck: location.pathname,
        title: document.title,
        startedAt: new Date().toISOString(),
        stoppedAt: null,
        events: []
      };
      record('start');
      start.disabled = true;
      stop.disabled = false;
      download.disabled = false;
      interval = setInterval(updateClock, 1000);
      panel.open = false;
    });

    deck.on('slidechanged', event => {
      if (run && !run.stoppedAt) record('slidechanged', event.previousSlide);
    });

    stop.addEventListener('click', () => {
      if (!run || run.stoppedAt) return;
      record('stop');
      run.durationMs = elapsed();
      run.stoppedAt = new Date().toISOString();
      clearInterval(interval);
      updateClock();
      stop.disabled = true;
    });

    download.addEventListener('click', () => {
      if (!run) return;
      const snapshot = { ...run, exportedAt: new Date().toISOString(), durationMs: elapsed() };
      const url = URL.createObjectURL(new Blob([JSON.stringify(snapshot, null, 2)], { type: 'application/json' }));
      const link = document.createElement('a');
      const name = location.pathname.split('/').pop().replace(/\.html$/, '') || 'slides';
      link.href = url;
      link.download = `${name}-timing-${run.startedAt.replace(/[:.]/g, '-')}.json`;
      document.body.append(link);
      link.click();
      link.remove();
      setTimeout(() => URL.revokeObjectURL(url), 1000);
    });
  }
};
