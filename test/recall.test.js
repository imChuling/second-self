"use strict";
const { test } = require("node:test");
const assert = require("node:assert/strict");
const { load } = require("./load");

const SR = 44100;
const HALF_SEC = 22050;

function fresh(opts) {
    const r = load("ss_recall_logic.js");
    r.loadbang();
    if (!(opts && opts.beatSync)) r.set_beat_sync(0);   // most tests want immediate playback
    r.__test.clearOut();
    return r;
}
function chroma(pcs) {
    const c = new Array(12).fill(0);
    pcs.forEach(pc => { c[pc % 12] = 1; });
    return c;
}
function addSeg(r, id, ts_ms, pcs) {
    r.segment(id, Math.round(ts_ms * SR / 1000), HALF_SEC, ts_ms);
    if (pcs) r.seg_chroma.apply(null, [id].concat(chroma(pcs)));
    r.seg_ready(id, 1);
}
function tick(r, n, aut) {
    for (let i = 0; i < n; i++) r.autonomy(aut === undefined ? r.autonomy_level : aut);
}
function tivMagnitudes(tiv) {
    const m = [];
    for (let k = 0; k < 6; k++) m.push(Math.hypot(tiv[2 * k], tiv[2 * k + 1]));
    return m;
}

test("chroma_to_tiv: zero chroma → zero vector", () => {
    const r = fresh();
    assert.deepEqual(Array.from(r.chroma_to_tiv(new Array(12).fill(0))), new Array(12).fill(0));
});

test("chroma_to_tiv: invariant to input scale", () => {
    const r = fresh();
    const c = chroma([0, 4, 7]);
    const a = r.chroma_to_tiv(c);
    const b = r.chroma_to_tiv(c.map(v => v * 3));
    a.forEach((v, i) => assert.ok(Math.abs(v - b[i]) < 1e-12));
});

test("chroma_to_tiv: transposition preserves per-component magnitude", () => {
    const r = fresh();
    const cmaj = tivMagnitudes(r.chroma_to_tiv(chroma([0, 4, 7])));
    const dmaj = tivMagnitudes(r.chroma_to_tiv(chroma([2, 6, 9])));
    cmaj.forEach((v, i) => assert.ok(Math.abs(v - dmaj[i]) < 1e-9, `k=${i + 1}`));
});

test("compute_conflict: semitone clash penalized, fifth is not", () => {
    const r = fresh();
    const q = chroma([0]);
    assert.ok(r.compute_conflict(q, chroma([1])) > 0);
    assert.equal(r.compute_conflict(q, chroma([7])), 0);
});

test("desc_distance: zero for identical, symmetric", () => {
    const r = fresh();
    const a = { rms: 0.2, zcr: 0.1, crest: 3, entropy: 1.5, flux: 0.2 };
    const b = { rms: 0.4, zcr: 0.2, crest: 5, entropy: 1.0, flux: 0.1 };
    assert.equal(r.desc_distance(a, a), 0);
    assert.ok(Math.abs(r.desc_distance(a, b) - r.desc_distance(b, a)) < 1e-12);
});

test("midi_to_chroma: held notes → normalized pitch-class vector", () => {
    const r = fresh();
    const c = r.midi_to_chroma({ 60: true, 64: true, 67: true });
    assert.ok(Math.abs(c[0] - 1 / 3) < 1e-12);
    assert.ok(Math.abs(c[4] - 1 / 3) < 1e-12);
    assert.ok(Math.abs(c[7] - 1 / 3) < 1e-12);
    assert.equal(c.reduce((s, v) => s + v, 0), 1);
});

test("availability table: immediate/origin/recent/old × act/autonomy", () => {
    const r = fresh();
    addSeg(r, "o", 0);
    // age 0 → immediate: act ≤ 2 only
    r.act(1); assert.equal(r.is_available("o"), true);
    r.act(3); assert.equal(r.is_available("o"), false);
    // age 6s, recorded at 0s → origin: act ≥ 2 only
    tick(r, 60, 0.1);
    r.act(1); assert.equal(r.is_available("o"), false);
    r.act(2); assert.equal(r.is_available("o"), true);
    assert.equal(r.classify(r.segments.o), "origin");
    // segment recorded at 40s; at elapsed 50s its age is 10s → recent: always
    addSeg(r, "r", 40000);
    tick(r, 440, 0.1);                       // elapsed = 50s
    assert.equal(r.classify(r.segments.r), "recent");
    r.act(1); assert.equal(r.is_available("r"), true);
    r.act(4); assert.equal(r.is_available("r"), true);
    // elapsed 110s → age 70s → old: autonomy > 0.4 only
    tick(r, 600, 0.3);
    assert.equal(r.classify(r.segments.r), "old");
    assert.equal(r.is_available("r"), false);
    tick(r, 1, 0.5);
    assert.equal(r.is_available("r"), true);
});

test("filter_recent: excludes recent recalls, falls back to full pool", () => {
    const r = fresh();
    r.record_recall("a"); r.record_recall("b");
    assert.deepEqual(Array.from(r.filter_recent(["a", "b", "c"])), ["c"]);
    assert.deepEqual(Array.from(r.filter_recent(["a", "b"])), ["a", "b"]);
});

test("voices: 8 allocated round-robin, 9th steals voice 1, release frees", () => {
    const r = fresh();
    for (let i = 0; i < 9; i++) addSeg(r, "s" + i, i * 1000);
    tick(r, 100, 0.1);
    for (let i = 0; i < 8; i++) r.trigger_playback("s" + i);
    const targets = r.__test.calls(1, "target").map(c => c.args[1]);
    assert.deepEqual(targets, [1, 2, 3, 4, 5, 6, 7, 8]);
    assert.ok(r.voice_active.every(Boolean));
    r.__test.clearOut();
    r.trigger_playback("s8");
    assert.equal(r.__test.last(1, "target").args[1], 1);
    // the stolen voice is faded out first: no jump under full gain
    assert.deepEqual(r.__test.calls(1).map(c => Array.from(c.args)),
                     [["target", 1], ["gainL", 0, 5], ["gainR", 0, 5], ["mgainL", 0, 5], ["mgainR", 0, 5]]);
    r.__test.advance(6);
    assert.equal(r.__test.last(1, "jump").args[1], 8000, "s8 starts 6ms later");
    r.__test.advance(600);                   // 500ms segment + 50ms
    assert.ok(r.voice_active.every(v => v === false));
});

test("act → strategy mapping", () => {
    const r = fresh();
    assert.equal(r.STRATEGY, "m", "act 1 is the mirror from the first moment");
    r.act(2); assert.equal(r.STRATEGY, "a");
    r.act(3); assert.equal(r.STRATEGY, "h");
    assert.equal(r.__test.last(3, "strategy").args[1], "Harmony");
    r.act(1); assert.equal(r.STRATEGY, "m");
});

test("a pinned strategy survives act changes until `strategy auto`", () => {
    const r = fresh();
    r.strategy("r");
    r.act(2); r.act(3);
    assert.equal(r.STRATEGY, "r", "an ablation run keeps its condition");
    r.strategy("auto");
    assert.equal(r.STRATEGY, "h", "back to the mapping of the current act");
    r.clear();
    assert.equal(r.STRATEGY, "m");
});

test("mirror: act 1 answers with the newest phrase, not the same one twice", () => {
    const r = fresh();
    addSeg(r, "s1", 0); addSeg(r, "s2", 1000); addSeg(r, "s3", 2000);
    tick(r, 30, 0.1);                        // 3s in: all three are immediate
    r.note(60, 100); r.__test.advance(60);
    assert.equal(r.__test.last(2, "/ss/log/recall").args[1], "s3");
    assert.equal(r.__test.last(2, "/ss/log/recall").args[2], "m");
    r.note(62, 100); r.__test.advance(60);
    assert.equal(r.__test.last(2, "/ss/log/recall").args[1], "s2");
});

test("compute_conflict does not depend on how loud the phrase was", () => {
    const r = fresh();
    const q = r.midi_to_chroma({ 60: true });
    const soft = chroma([1]).map(v => v * 0.002);
    const loud = chroma([1]).map(v => v * 0.6);
    assert.ok(Math.abs(r.compute_conflict(q, soft) - r.compute_conflict(q, loud)) < 1e-12);
    assert.ok(Math.abs(r.compute_conflict(q, loud) - 1) < 1e-12, "all energy a semitone off = 1");
    assert.equal(r.compute_conflict(q, chroma([])), 0);
});

test("harmony query with no playable hit is logged as fallback, not as harmony", () => {
    const r = fresh();
    r.strategy("h");
    addSeg(r, "s1", 0, [0]); addSeg(r, "s2", 1000, [4]);
    tick(r, 30, 0.1);
    r.recall_source = "chord";
    r.recall_result("gone_1", "gone_2");     // kdtree hits that are not in memory
    const log = r.__test.last(2, "/ss/log/recall").args;
    assert.equal(log[8], "fallback");
});

test("source and strategy are fixed when a recall is queued for the beat", () => {
    const r = fresh({ beatSync: true });
    r.strategy("h");
    addSeg(r, "s1", 0, [0]); addSeg(r, "s2", 1000, [4]);
    tick(r, 30, 0.1);
    r.recall_source = "proactive";
    r.trigger_playback("s1");
    r.recall_source = "chord";               // a chord arrives before the beat
    r.strategy("r");
    r.beat();
    const log = r.__test.last(2, "/ss/log/recall").args;
    assert.equal(log[2], "h");
    assert.equal(log[8], "proactive");
});

test("clear cancels releases still scheduled for the old take", () => {
    const r = fresh();
    addSeg(r, "s1", 0); addSeg(r, "s2", 1000);
    tick(r, 30, 0.1);
    r.trigger_playback("s1");                // release due in ~470ms
    r.clear();
    addSeg(r, "n1", 0); addSeg(r, "n2", 4000);
    r.segments.n1.length = 4 * SR;
    r.trigger_playback("n1");                // same voice, 4s long
    r.__test.clearOut();
    r.__test.advance(600);                   // the old release must not fire
    assert.equal(r.__test.calls(1, "gainL").length, 0);
    assert.equal(r.voice_active[0], true);
});

test("harmony recall: writes TIV to _query_chroma and queries kdtree k=5", () => {
    const r = fresh();
    r.NOTE_HOLD[60] = true;
    r.do_harmony_recall();
    const q = r.__test.last(0, "knearest");
    assert.deepEqual(q.args, ["knearest", "_query_chroma", 5]);
    assert.equal(r.__test.buffers._query_chroma.frames, 12);
});

test("recall_result: at low autonomy a semitone clash loses to a consonant lower-ranked candidate", () => {
    const r = fresh();
    addSeg(r, "cs", 0, [1]);
    addSeg(r, "g", 1000, [7]);
    tick(r, 100, 0.0);                       // both origin now
    r.act(2);
    r.NOTE_HOLD[60] = true;
    r.do_harmony_recall();
    r.recall_result("cs", "g");              // kdtree rank: cs first
    assert.equal(r.last_recalled_id, "g");
});

test("note: a note-off inside the chord window does not cancel the query", () => {
    const r = fresh();
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.act(3);
    r.note(60, 100); r.note(64, 100);
    r.note(64, 0); r.note(60, 0);            // staccato: released within 60ms
    r.__test.advance(60);
    assert.ok(r.__test.last(0, "knearest"), "chord query was cancelled by note-off");
    // the query must be the chord that was played, not the (empty) current hold
    const q = Array.from(r.last_query_chroma);
    assert.ok(q[0] > 0 && q[4] > 0, "query chroma lost the released notes");
    assert.equal(r.last_query_chroma[7], 0);
});

test("recall_result: when no kdtree hit is available, fall back to a random available segment", () => {
    const r = fresh();
    addSeg(r, "old1", 0); addSeg(r, "old2", 1000);   // origin after 6s
    addSeg(r, "fresh", 90000);                        // immediate at elapsed 9s
    tick(r, 90, 0.1);
    r.act(1);                                         // act 1: origin forbidden, immediate allowed
    r.recall_result("old1", "old2");
    assert.equal(r.last_recalled_id, "fresh");
});

test("recall_result: nothing available at all → nothing plays", () => {
    const r = fresh();
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.act(1);                                         // both origin now, act 1
    r.recall_result("a", "b");
    assert.equal(r.__test.calls(1, "jump").length, 0);
});

test("voice release fades the voice to zero and logs the recall source", () => {
    const r = fresh();
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.act(2);
    r.trigger_playback("a");
    assert.equal(r.__test.last(2, "/ss/log/recall").args[8], "chord");
    r.__test.clearOut();
    r.__test.advance(469);
    assert.equal(r.__test.calls(1, "gainL").length, 0);
    r.__test.advance(1);                              // 500ms segment − 30ms lead
    assert.deepEqual(r.__test.calls(1, "gainL").map(c => c.args[1]), [0]);
    assert.equal(r.voice_active[0], false);
});

test("recall_result: at high autonomy the clash is tolerated", () => {
    const r = fresh();
    addSeg(r, "cs", 0, [1]);
    addSeg(r, "g", 1000, [7]);
    tick(r, 100, 0.9);
    r.act(3);
    r.NOTE_HOLD[60] = true;
    r.do_harmony_recall();
    r.recall_result("cs", "g");
    assert.equal(r.last_recalled_id, "cs");
});

test("proactive recall never fires without any prior chord (regression 2026-10-03)", () => {
    const r = fresh();
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    r.act(3);
    tick(r, 100, 0.7);
    assert.equal(r.__test.calls(1, "jump").length, 0);
});

test("layer report every 500ms on OSC and status outlets", () => {
    const r = fresh();
    addSeg(r, "a", 0); addSeg(r, "b", 1000); addSeg(r, "c", 2000);
    tick(r, 4, 0.1);
    assert.equal(r.__test.calls(2, "/ss/memory/total").length, 0);
    tick(r, 1, 0.1);
    assert.equal(r.__test.last(2, "/ss/memory/total").args[1], 3);
    const layers = r.__test.last(3, "layers").args;
    assert.deepEqual(layers, ["layers", 0, 0, 3, 0]);   // all immediate at 0.5s
    assert.equal(r.__test.last(3, "available").args[1], 3);
});

test("beat sync: playback waits for the next beat and reports the wait", () => {
    const r = fresh({ beatSync: true });
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.trigger_playback("a");
    assert.equal(r.__test.calls(1, "jump").length, 0);
    tick(r, 3, 0.1);                         // 300ms pass
    r.beat();
    assert.equal(r.__test.calls(1, "jump").length, 1);
    assert.equal(r.__test.last(2, "/ss/recall/quantize").args[1], 300);
    assert.equal(r.last_recalled_id, "a");
});

test("beat sync: several recalls queued on one beat play in order", () => {
    const r = fresh({ beatSync: true });
    addSeg(r, "a", 0); addSeg(r, "b", 1000); addSeg(r, "c", 2000);
    tick(r, 100, 0.1);
    r.trigger_playback("a"); r.trigger_playback("b"); r.trigger_playback("c");
    r.beat();
    const targets = r.__test.calls(1, "target").map(c => c.args[1]);
    assert.deepEqual(targets, [1, 2, 3]);
    assert.equal(r.pending.length, 0);
});

test("beat sync: with the transport stopped the timeout releases the queue", () => {
    const r = fresh({ beatSync: true });
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.trigger_playback("a");
    r.__test.advance(1499);
    assert.equal(r.__test.calls(1, "jump").length, 0);
    r.__test.advance(1);
    assert.equal(r.__test.calls(1, "jump").length, 1);
    r.beat();                                // a later beat must not replay it
    assert.equal(r.__test.calls(1, "jump").length, 1);
});

test("beat sync: a beat cancels the pending timeout", () => {
    const r = fresh({ beatSync: true });
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.trigger_playback("a");
    r.beat();
    r.__test.advance(2000);
    assert.equal(r.__test.calls(1, "jump").length, 1);
});

test("beat sync: turning it off flushes the queue immediately", () => {
    const r = fresh({ beatSync: true });
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    tick(r, 100, 0.1);
    r.trigger_playback("a");
    r.set_beat_sync(0);
    assert.equal(r.__test.calls(1, "jump").length, 1);
    r.trigger_playback("b");
    assert.equal(r.__test.calls(1, "jump").length, 2);
    assert.equal(r.__test.last(2, "/ss/recall/quantize").args[1], 0);
});

test("clear resets everything", () => {
    const r = fresh();
    addSeg(r, "a", 0); r.record_recall("a"); tick(r, 7, 0.5);
    r.clear();
    assert.equal(r.seg_count, 0);
    assert.equal(r.elapsed_ms, 0);
    assert.equal(r.layer_tick, 0);
    assert.equal(r.last_recalled_id, null);
    assert.deepEqual(Array.from(r.recent_recalls), []);
    const b = fresh({ beatSync: true });
    addSeg(b, "a", 0); addSeg(b, "b", 1000); tick(b, 100, 0.1);
    b.trigger_playback("a");
    b.clear();
    assert.equal(b.pending.length, 0);
    b.__test.advance(2000);
    assert.equal(b.__test.calls(1, "jump").length, 0);
});

test("set_samplerate: ignores non-numbers", () => {
    const r = require("./load").load("ss_recall_logic.js");
    r.set_samplerate("append");
    assert.equal(r.sr, 44100);
    r.set_samplerate(48000);
    assert.equal(r.sr, 48000);
});

test("idle voices are muted: all at load, each one 60ms after its release fade", () => {
    const r = load("ss_recall_logic.js");
    r.loadbang();
    // each voice on its own: after "mute 0 1" poly~ would not unmute single voices
    assert.deepEqual(r.__test.calls(1, "mute").map(c => Array.from(c.args)), [1, 2, 3, 4, 5, 6, 7, 8].map(v => ["mute", v, 1]));
    assert.ok(r.__test.calls(1, "mute").every(c => c.args[1] !== 0), "never the global form");
    r.set_beat_sync(0);
    addSeg(r, "a", 0);
    r.__test.clearOut();
    r.trigger_playback("a");                         // 500ms segment
    assert.deepEqual(r.__test.calls(1, "mute").map(c => c.args), [["mute", 1, 0]]);
    r.__test.advance(470);                            // release fade starts
    assert.equal(r.__test.calls(1, "mute").length, 1);
    r.__test.advance(60);
    assert.deepEqual(r.__test.last(1, "mute").args, ["mute", 1, 1]);
});

test("a voice reused before its mute fires is not muted", () => {
    const r = fresh();
    for (let i = 0; i < 9; i++) addSeg(r, "s" + i, i * 1000);
    for (let i = 0; i < 8; i++) r.trigger_playback("s" + i);   // all 8 voices
    r.__test.advance(480);                                       // all released, mutes pending
    r.trigger_playback("s8");                                    // round robin → voice 1 again
    assert.equal(r.__test.last(1, "target").args[1], 1);
    r.__test.clearOut();
    r.__test.advance(100);                                       // the other 7 mute now
    const muted = r.__test.calls(1, "mute").map(c => c.args[1]).sort();
    assert.deepEqual(muted, [2, 3, 4, 5, 6, 7, 8]);
    assert.equal(r.voice_active[0], true);
});

test("layering: one chord brings back 1, 2, then 3 compatible phrases as autonomy rises", () => {
    function run(aut, maxLayers) {
        const r = fresh();
        r.strategy("h");
        r.act(3);
        ["s1", "s2", "s3", "s4", "s5"].forEach((id, i) => addSeg(r, id, 6000 + i * 1000, [0, 4, 7]));
        tick(r, 200, aut);                   // 20s in: all five are "recent"
        if (maxLayers) r.set_max_layers(maxLayers);
        r.recall_source = "chord";
        r.__test.clearOut();
        r.recall_result("s1", "s2", "s3", "s4", "s5");
        return r;
    }
    assert.equal(run(0.3).__test.calls(1, "jump").length, 1);
    assert.equal(run(0.5).__test.calls(1, "jump").length, 2);
    const r = run(0.7);
    assert.equal(r.__test.calls(1, "jump").length, 3);
    const logs = r.__test.calls(2, "/ss/log/recall").map(o => o.args);
    assert.deepEqual(logs.map(a => a[8]), ["chord", "layer", "layer"]);
    assert.equal(new Set(logs.map(a => a[1])).size, 3, "three different phrases");
    const g = r.__test.calls(1, "gainL").map(o => o.args[1]);
    assert.ok(g.every(v => v <= 0.9 / Math.sqrt(3) + 1e-9), "each layer is scaled by 1/sqrt(3)");
    assert.equal(r.recall_source, "chord", "source is restored");
    assert.equal(run(0.7, 1).__test.calls(1, "jump").length, 1, "set_max_layers 1 turns it off");
});

// ── v4: per-act identities, space, resonance tuning ──────────────

test("chroma sieve: passes the chord's pitch classes in every octave, nothing else, nothing below 70 Hz", () => {
    const r = fresh();
    const sr = 48000, N = r.SIEVE_FFT;
    const m = r.sieve_mask([9, 0, 4], sr);                  // A minor
    assert.equal(m.length, N / 2);
    const at = hz => m[Math.round(hz * N / sr)];
    for (const hz of [440, 880, 1760, 523.25, 1046.5, 659.26, 1318.5]) assert.ok(at(hz) > 0.7, hz + " Hz is a chord tone");
    for (const hz of [466.16, 493.88, 587.33, 698.46, 783.99, 1174.7]) assert.ok(at(hz) < 0.1, hz + " Hz is not");
    assert.equal(at(50), 0);
    assert.equal(at(9000), 0);
    assert.ok(r.sieve_mask([], sr).every(v => v === 0));
});

test("mirror_pan: the double stands opposite, never on top of the voice", () => {
    const r = fresh();
    assert.ok(Math.abs(r.mirror_pan(0.5) - 0.9) < 1e-9, "centre voice → double at SIDE");
    assert.ok(Math.abs(r.mirror_pan(0.8) - 0.1) < 1e-9, "voice right → echo left");
    assert.ok(Math.abs(r.mirror_pan(0.05) - 0.95) < 1e-9);
    r.set_side(-1);
    assert.ok(Math.abs(r.mirror_pan(0.5) - 0.1) < 1e-9);
});

// ── v4: 逐层离形, the ghost's own progression, placement, ablation ──

// Math is shared with the sandbox: replace random for a test, then restore
function withRandom(values, fn) {
    const orig = Math.random;
    let i = 0;
    Math.random = () => (Array.isArray(values) ? values[(i++) % values.length] : values);
    try { return fn(); } finally { Math.random = orig; }
}
function playChord(r, notes) {
    notes.forEach(n => r.note(n, 100));
    r.__test.advance(70);
    notes.forEach(n => r.note(n, 0));
}

test("fx_params: each act takes one thing away, and keeps what was taken before", () => {
    const r = fresh();
    const lead = a => {
        const p = r.fx_params(a, 1);
        const n = { mirror: p.mirror / r.MIRROR_MAX, erode: p.erode / r.ERODE_MAX, ring: p.ring / r.RING_MAX, ghost: p.ghost / r.GHOST_MAX };
        return Object.keys(n).filter(k => n[k] > 0.5);
    };
    assert.deepEqual(lead(0.1), ["mirror"], "Act 1: nothing taken, a faint double");
    assert.deepEqual(lead(0.35), ["erode"], "Act 2: the words");
    assert.deepEqual(lead(0.62).sort(), ["erode", "ring"], "Act 3: the body (words stay gone)");
    assert.ok(lead(0.92).includes("ghost") && !lead(0.92).includes("ring"), "Act 4: the voice itself");
    const a1 = r.fx_params(0.1, 1);
    assert.equal(a1.erode + a1.ring + a1.ghost, 0, "Act 1 is the recording");
    // background never leads
    for (let a = 0; a <= 1.0001; a += 0.05) {
        const p = r.fx_params(a, 1);
        assert.ok(p.smear <= r.SMEAR_MAX_MS && p.send <= 0.35);
    }
    // continuous: no step larger than 0.35 of a term's range per 0.05 of autonomy
    let prev = r.fx_params(0, 1);
    for (let a = 0.05; a <= 1.0001; a += 0.05) {
        const p = r.fx_params(a, 1);
        for (const k of ["mirror", "erode", "ring", "ghost"]) assert.ok(Math.abs(p[k] - prev[k]) / r[k.toUpperCase() + "_MAX"] <= 0.35, k + " at " + a);
        prev = p;
    }
});

test("fx_params: depth 0 bypasses everything at any autonomy; depth scales linearly", () => {
    const r = fresh();
    for (const a of [0, 0.3, 0.6, 1]) {
        const p = r.fx_params(a, 0);
        for (const k of Object.keys(p)) assert.equal(p[k], 0, k + " at " + a);
    }
    const full = r.fx_params(0.9, 1), half = r.fx_params(0.9, 0.5);
    for (const k of Object.keys(full)) assert.ok(Math.abs(half[k] - full[k] / 2) < 1e-9, k);
});

test("playback: settings before jump/ramp; /ss/log/fx keeps the v3 columns and appends mirror ring ghost", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.9);
    r.trigger_playback("a");
    const sel = r.__test.calls(1).map(c => c.args[0]);
    assert.deepEqual(sel, ["mute", "target", "gainL", "gainR", "mgainL", "mgainR",
                           "mirror", "erode", "ring", "ghost", "smear", "send", "jump", "ramp"]);
    const p = r.fx_params(0.9, 1);
    assert.deepEqual(Array.from(r.__test.last(2, "/ss/log/fx").args),
        ["/ss/log/fx", "a", 1, 1, p.smear, 0, p.send, p.erode, 0, p.mirror, p.ring, p.ghost]);
});

test("set_fx_depth 0: the voice gets zeros; clamps and ignores non-numbers", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.9);
    r.set_fx_depth(0);
    r.trigger_playback("a");
    for (const k of ["mirror", "erode", "ring", "ghost", "smear", "send"]) assert.equal(r.__test.last(1, k).args[1], 0, k);
    r.set_fx_depth(3); assert.equal(r.FX_DEPTH, 1);
    r.set_fx_depth("x"); assert.equal(r.FX_DEPTH, 1);
});

test("placement: one place — centre at low autonomy, off to SIDE as it rises, ±0.04 around it", () => {
    const r = fresh();
    r.set_side(1);
    withRandom(0.5, () => {
        assert.ok(Math.abs(r.placement(0.05, 0, 1).pan - 0.5) < 1e-9, "Act 1 next to her");
        assert.ok(Math.abs(r.placement(0.9, 0, 1).pan - 0.85) < 1e-9, "high autonomy: 0.5 + 0.35");
    });
    const pans = [0, 0.999].map(v => withRandom(v, () => r.placement(0.6, 0, 1).pan));
    assert.ok(Math.abs(pans[1] - pans[0] - 0.08) < 1e-3, "jitter ±0.04 only");
    r.set_side(-1);
    withRandom(0.5, () => assert.ok(Math.abs(r.placement(0.9, 0, 1).pan - 0.15) < 1e-9));
});

test("placement: Act 3 layers stand either side of the voice, Act 4 they gather on its side", () => {
    const r = fresh();
    r.set_side(1);
    withRandom(0.5, () => {
        const home = r.ghost_position(0.62);
        const l1 = r.placement(0.62, 1, 3).pan, l2 = r.placement(0.62, 2, 3).pan;
        assert.ok(l1 - home > 0.1 && home - l2 > 0.25, "a choir around the one voice (clipped at the edge)");
        const h4 = r.placement(0.95, 0, 3).pan;
        for (const k of [1, 2]) {
            const p = r.placement(0.95, k, 3).pan;
            assert.ok(p >= h4 - 1e-9 && p - h4 < 0.15, "Act 4 layer " + k + " on its side");
        }
    });
});

test("placement: a new take draws the side once; set_side pins it", () => {
    const r = fresh();
    withRandom(0.2, () => r.clear());
    assert.equal(r.SIDE, -1);
    withRandom(0.8, () => r.clear());
    assert.equal(r.SIDE, 1);
    r.set_side(-1);
    withRandom(0.8, () => r.clear());
    assert.equal(r.SIDE, -1, "pinned side survives a new take");
});

test("progression: her chords are remembered (repeats once), logged as performer", () => {
    const r = fresh();
    addSeg(r, "a", 0, [9, 0, 4]); addSeg(r, "b", 100, [5, 9, 0]);
    tick(r, 5, 0.3);
    playChord(r, [57, 60, 64]); tick(r, 20);
    playChord(r, [57, 60, 64]); tick(r, 20);
    playChord(r, [53, 57, 60]);
    assert.equal(r.progression.length, 2);
    const logs = r.__test.calls(2, "/ss/log/progression").map(c => Array.from(c.args));
    assert.equal(logs.length, 2);
    assert.deepEqual(logs[0].slice(2), [1, (1 << 9) | 1 | (1 << 4), "performer"]);
});

test("progression: when she rests the ghost walks on through her chords, at her pace, in her order", () => {
    const r = fresh();
    for (let i = 0; i < 6; i++) addSeg(r, "s" + i, i * 300, [[9, 0, 4], [5, 9, 0], [0, 4, 7], [4, 8, 11]][i % 4]);
    r.act(3);
    tick(r, 5, 0.65);
    const AM = [57, 60, 64], F = [53, 57, 60], C = [48, 52, 55], E = [52, 56, 59];
    for (const ch of [AM, F, C, E]) { playChord(r, ch); tick(r, 30); }   // a chord every ~3s
    assert.equal(r.prog_step_ms(), 3000);
    r.__test.clearOut();
    withRandom(0.99, () => tick(r, 130));        // 13s of rest, no rests skipped, no leaps
    const steps = r.__test.calls(2, "/ss/log/progression").map(c => Array.from(c.args));
    assert.ok(steps.length >= 3, "it keeps going: " + steps.length);
    assert.ok(steps.every(s => s[4] === "ghost"));
    const bits = pcs => pcs.reduce((b, p) => b | (1 << p), 0);
    assert.deepEqual(steps.slice(0, 3).map(s => s[3]), [bits([9, 0, 4]), bits([5, 9, 0]), bits([0, 4, 7])], "Am F C — loops back to her first");
    const gaps = steps.slice(1).map((s, i) => s[1] - steps[i][1]);
    assert.ok(gaps.every(g => Math.abs(g - 3000) <= 100), "her pace: " + gaps);
    // the query follows the ghost's chord, so conflict scoring matches it
    assert.deepEqual(Array.from(r.chroma_pcs(r.last_query_chroma)).sort((x, y) => x - y), Array.from(r.current_pcs).sort((x, y) => x - y));
    // she plays again: it follows her at once, then continues after her chord
    playChord(r, F);
    assert.deepEqual(Array.from(r.current_pcs), [5, 9, 0]);
    r.__test.clearOut();
    withRandom(0.99, () => tick(r, 70));
    const next = r.__test.calls(2, "/ss/log/progression").map(c => c.args[3]);
    assert.equal(next[0], bits([9, 0, 4]), "after her F the window loops to its first chord, Am");
});

test("progression: proactive recalls query the chord in force; the resonance follows the same chord", () => {
    const r = fresh();
    for (let i = 0; i < 4; i++) addSeg(r, "s" + i, i * 300, [0, 4, 7]);
    r.act(3);
    tick(r, 5, 0.65);
    playChord(r, [57, 60, 64]); tick(r, 30);
    playChord(r, [48, 52, 55]);
    r.recall_result("s0");
    r.__test.clearOut();
    withRandom(0.99, () => tick(r, 70));
    const q = r.__test.calls(0, "knearest");
    assert.ok(q.length >= 1, "proactive queries the kdtree");
    const tiv = r.chroma_to_tiv(r.last_query_chroma);
    const buf = r.__test.buffers._query_chroma.data[0];
    tiv.forEach((v, i) => assert.ok(Math.abs(v - buf[i]) < 1e-12));
    r.recall_result("s1");
    const d = r.__test.last(3, "sieve");
    assert.ok(d, "sieve rewritten for the ghost's chord");
    assert.equal(d.args[1], r.pcs_bits(r.current_pcs));
    const sv = r.__test.buffers.ss_chroma_sieve.data[0];
    const want = r.sieve_mask(r.current_pcs, r.sr);
    assert.ok(want.every((v, k) => Math.abs(v - sv[k]) < 1e-12), "the buffer holds the mask");
    assert.equal(r.__test.last(2, "/ss/log/recall").args[8], "proactive");
});

test("proactive: never without a chord history", () => {
    const r = fresh();
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    r.act(3);
    tick(r, 200, 0.9);
    assert.equal(r.__test.calls(1, "jump").length, 0);
    assert.equal(r.__test.calls(0, "knearest").length, 0);
});

test("proactive: the gap shrinks with autonomy and with the length of the rest, and is never fixed", () => {
    const r = fresh();
    const g = (a, s, rnd) => withRandom(rnd, () => r.proactive_gap_ms(a, s));
    assert.ok(g(0.9, 4000, 0.5) < g(0.6, 4000, 0.5), "higher autonomy, shorter");
    assert.ok(g(0.7, 23000, 0.5) < g(0.7, 4000, 0.5), "longer rest, shorter");
    assert.ok(Math.abs(g(0.7, 23000, 0.5) / g(0.7, 3000, 0.5) - 0.6) < 1e-9, "at most 40% shorter");
    assert.ok(g(0.7, 4000, 0) < g(0.7, 4000, 0.999), "scattered");
    assert.ok(Math.abs(g(0.7, 3000, 0) - (4000 - 2500 * 0.7) * 0.6) < 1e-9);
});

test("proactive: irregular in practice, with occasional rests", () => {
    const r = fresh();
    for (let i = 0; i < 6; i++) addSeg(r, "s" + i, i * 300, [0, 4, 7]);
    r.act(3);
    tick(r, 5, 0.7);
    playChord(r, [48, 52, 55]);
    let k = 0;
    const seq = [0.9, 0.2, 0.05, 0.7, 0.99, 0.3, 0.1, 0.5, 0.8, 0.6];   // 0.05 / 0.1 < 0.15: rests
    const orig = Math.random;
    Math.random = () => seq[(k++) % seq.length];
    try { tick(r, 300); } finally { Math.random = orig; }
    const t = r.__test.calls(0, "knearest").map(c => c.t === undefined ? 0 : c.t);
    const n = r.__test.calls(0, "knearest").length;
    assert.ok(n >= 8 && n <= 25, "about one every 1-3s over 30s: " + n);
});

test("assoc: an occasional exception above 0.6, not the default", () => {
    const r = fresh();
    addSeg(r, "a", 0, [0, 4, 7]); addSeg(r, "b", 1000, [1, 5, 8]); addSeg(r, "c", 2000, [0, 4, 7]);
    r.act(3);
    tick(r, 60, 0.8);
    playChord(r, [60, 64, 67]);
    r.recall_result("a");
    r.__test.clearOut();
    withRandom(0.99, () => tick(r, 40));
    assert.equal(r.__test.calls(2, "/ss/recall/assoc").length, 0, "random 0.99: no leap");
    withRandom([0.5, 0.5, 0.0], () => tick(r, 40));          // gap, no rest, leap
    const assoc = r.__test.last(2, "/ss/recall/assoc");
    assert.ok(assoc, "random 0: the leap");
    assert.equal(assoc.args[2], "b");
    tick(r, 1, 0.5);
    withRandom([0.5, 0.5, 0.0], () => tick(r, 40, 0.5));
    assert.equal(r.__test.calls(2, "/ss/recall/assoc").length, 1, "not at autonomy 0.5");
});

test("ablation: r, a and h send each voice exactly the same messages — only the phrase differs", () => {
    const run = m => {
        const r = fresh();
        addSeg(r, "a", 0, [0, 4, 7]); addSeg(r, "b", 1000, [0, 4, 7]); addSeg(r, "c", 2000, [0, 4, 7]);
        r.act(3);
        tick(r, 50, 0.9);
        r.ablation(m);
        r.__test.clearOut();
        withRandom(0.37, () => r.trigger_playback("b"));
        tick(r, 100, 0.9);                                     // no proactive in ablation
        return r.__test.calls(1).map(c => Array.from(c.args)).filter(a => a[0] !== "mute");
    };
    const R = run("r"), A = run("a"), H = run("h");
    assert.deepEqual(R, A); assert.deepEqual(A, H);
    const msg = k => R.find(a => a[0] === k);
    for (const k of ["mirror", "erode", "ring", "ghost", "smear", "send"]) assert.equal(msg(k)[1], 0, k);
    assert.ok(Math.abs(msg("gainL")[1] - msg("gainR")[1]) < 1e-12, "centre");
    assert.equal(R.filter(a => a[0] === "jump").length, 1, "one layer, no proactive");
});

test("ablation: no random gain, one layer, pinned strategy; off restores what was set", () => {
    const r = fresh();
    r.set_fx_depth(0.7); r.set_max_layers(2);
    r.ablation("h");
    assert.equal(r.FX_DEPTH, 0); assert.equal(r.MAX_LAYERS, 1); assert.equal(r.STRATEGY, "h");
    assert.equal(r.strategy_pinned, true); assert.equal(r.proactive_on, false);
    r.ablation("r");                                           // switching condition keeps the saved settings
    r.ablation("off");
    assert.equal(r.FX_DEPTH, 0.7); assert.equal(r.MAX_LAYERS, 2); assert.equal(r.proactive_on, true);
    assert.equal(r.strategy_pinned, false); assert.equal(r.STRATEGY, "m", "act 1 → mirror again");
});

test("ablation: /ss/log/config at load, clear, and every change of condition", () => {
    const r = load("ss_recall_logic.js");
    r.loadbang();
    assert.deepEqual(Array.from(r.__test.last(2, "/ss/log/config").args), ["/ss/log/config", 0, "off", "m", 0, 1, 3, 1]);
    r.__test.clearOut();
    r.ablation("a");
    assert.deepEqual(Array.from(r.__test.last(2, "/ss/log/config").args), ["/ss/log/config", 0, "a", "a", 1, 0, 1, 1]);
    r.set_beat_sync(0);
    assert.equal(r.__test.last(2, "/ss/log/config").args[7], 0);
    r.ablation("off");
    assert.equal(r.__test.last(2, "/ss/log/config").args[2], "off");
    const n = r.__test.calls(2, "/ss/log/config").length;
    r.clear();
    assert.equal(r.__test.calls(2, "/ss/log/config").length, n + 1);
});

test("ring: nothing is sent at depth 0 or in Act 1", () => {
    const r = fresh();
    addSeg(r, "a", 0, [0, 4, 7]);
    tick(r, 5, 0.1);
    r.trigger_playback("a");
    tick(r, 5, 0.65);
    r.set_fx_depth(0);
    r.trigger_playback("a");
    assert.equal(r.__test.calls(3, "sieve").length, 0);
});


test("Act 4 thins to one line: fewer layers, and proactive phrases wait for each other", () => {
    const r = fresh();
    assert.deepEqual([0.3, 0.5, 0.7, 0.86, 0.95].map(a => r.layers_for(a)), [1, 2, 3, 2, 1]);
    for (let i = 0; i < 6; i++) addSeg(r, "s" + i, i * 300, [0, 4, 7]);   // 500 ms phrases
    r.segments.s5.length = 4 * 44100;                                       // one long phrase: 4 s
    r.act(4);
    tick(r, 5, 0.95);
    playChord(r, [48, 52, 55]);
    r.recall_source = "proactive";
    r.trigger_playback("s5");
    const end = r.line_end_ms;
    assert.equal(end, r.elapsed_ms + 4000);
    r.__test.clearOut();
    withRandom([0.0, 0.5, 0.99], () => tick(r, 30));                       // shortest gaps, no rests, no leaps
    assert.equal(r.__test.calls(0, "knearest").length, 0, "no new phrase while the 4 s line still sings");
    withRandom([0.0, 0.5, 0.99], () => tick(r, 20));
    assert.ok(r.__test.calls(0, "knearest").length >= 1, "then the next one");
});

test("seg_ready: a segment is not played before its analysis is in; without a valid split it is played without erode", () => {
    const r = fresh();
    r.segment("x", 0, HALF_SEC, 0);
    r.segment("y", HALF_SEC, HALF_SEC, 500);
    tick(r, 5, 0.3);
    assert.equal(r.is_available("x"), false, "announced, not analysed");
    r.do_mirror_recall();
    assert.equal(r.__test.calls(1, "jump").length, 0);
    r.seg_ready("x", 1);
    r.seg_ready("y", 0);                                      // split timed out
    assert.equal(r.is_available("x"), true);
    r.trigger_playback("y");
    assert.equal(r.__test.last(1, "erode").args[1], 0, "no stale P");
    r.trigger_playback("x");
    assert.ok(r.__test.last(1, "erode").args[1] > 0);
    r.seg_ready("nope", 1);                                   // unknown id: ignored
});

test("Act 4 line: a phrase that starts later than it was requested still holds the next one back", () => {
    const r = fresh({ beatSync: true });
    for (let i = 0; i < 6; i++) addSeg(r, "s" + i, i * 300, [0, 4, 7]);
    r.segments.s5.length = 3 * 44100;
    r.act(4);
    tick(r, 5, 0.95);
    playChord(r, [48, 52, 55]);
    tick(r, 40, 0.95);
    r.next_proactive_ms = r.elapsed_ms + 500;                 // a request already scheduled 0.5 s ahead
    r.recall_source = "proactive";
    r.trigger_playback("s5");
    r.beat();                                                 // the 3 s phrase starts now
    assert.ok(r.next_proactive_ms >= r.elapsed_ms + 3000 - r.LINE_OVERLAP_MS, "pushed back to the end of the line");
});
