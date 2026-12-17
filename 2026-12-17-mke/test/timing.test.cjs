const { test } = require('node:test');
const assert = require('node:assert/strict');
const { readFileSync } = require('node:fs');
const vm = require('node:vm');
const source = readFileSync(require('node:path').join(__dirname, '../timing.js'), 'utf8');

function setup(search = '') {
  const elements = [];
  const controls = {};
  const handlers = {};
  const blobs = [];
  let now = 100;
  let current = slide('title', 0);
  function slide(id, h) {
    return { id, h, querySelector: () => ({ textContent: id }) };
  }
  function element(tag) {
    const listeners = {};
    return {
      tag,
      addEventListener: (name, fn) => { listeners[name] = fn; },
      querySelector: selector => controls[selector] ||= element('button'),
      click() { listeners.click?.({ stopPropagation() {} }); },
      remove() {}
    };
  }
  const deck = {
    getIndices: s => ({ h: s.h, v: 0 }),
    getCurrentSlide: () => current,
    on: (name, fn) => { handlers[name] = fn; }
  };
  const context = vm.createContext({
    document: { title: 'Test deck', body: { append: el => elements.push(el) }, createElement: element },
    location: { pathname: '/talk/index.html', search },
    performance: { now: () => now },
    URLSearchParams, Blob, Date,
    URL: { createObjectURL: blob => { blobs.push(blob); return 'blob:test'; }, revokeObjectURL() {} },
    setInterval() { return 1; }, clearInterval() {}, setTimeout(fn) { fn(); }
  });
  vm.runInContext(source, context);
  context.deck = deck;
  vm.runInContext('RevealTiming.init(deck)', context);
  return {
    elements,
    click: action => controls[`[data-action="${action}"]`].click(),
    tick: ms => { now += ms; },
    move(id, h) {
      const previousSlide = current;
      current = slide(id, h);
      handlers.slidechanged?.({ previousSlide });
    },
    async export() {
      controls['[data-action="export"]'].click();
      return JSON.parse(await blobs.at(-1).text());
    }
  };
}

test('captures start and forward/backward visits, then freezes on stop', async () => {
  const s = setup();
  s.move('question', 1); // Not recorded before Start.
  s.click('start');
  s.tick(1250);
  s.move('preview', 2);
  s.tick(500);
  s.move('question', 1);
  s.click('start'); // Must not erase the existing run.
  s.tick(250);
  s.click('stop');
  s.tick(9000);
  s.move('data', 3); // Not recorded after Stop.
  const data = await s.export();
  assert.deepEqual(data.events.map(e => e.type), ['start', 'slidechanged', 'slidechanged', 'stop']);
  assert.deepEqual(data.events.map(e => e.slide.id), ['question', 'preview', 'question', 'question']);
  assert.deepEqual(data.events.map(e => e.elapsedMs), [0, 1250, 1750, 2000]);
  assert.deepEqual(data.events.slice(1, 3).map(e => e.previousSlide.h), [1, 2]);
  assert.equal(data.durationMs, 2000);
  assert.ok(Number.isFinite(Date.parse(data.stoppedAt)));
  assert.equal(data.deck, '/talk/index.html');
  assert.match(s.elements.at(-1).download, /^index-timing-.*\.json$/);
});

test('live export keeps recording; each new page starts empty', async () => {
  const s = setup();
  s.click('start');
  s.tick(400);
  const first = await s.export();
  assert.equal(first.durationMs, 400);
  assert.equal(first.stoppedAt, null);
  s.move('question', 1);
  const second = await s.export();
  assert.equal(second.events[1].slide.id, 'question');
  const fresh = setup();
  fresh.click('export');
  assert.equal(fresh.elements.length, 1); // No download until a new Start.
});

test('PDF printing has no timing controls', () => {
  assert.equal(setup('?print-pdf').elements.length, 0);
});
