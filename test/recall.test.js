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
    r.trigger_playback("s8");
    assert.equal(r.__test.last(1, "target").args[1], 1);
    r.__test.advance(600);                   // 500ms segment + 50ms
    assert.ok(r.voice_active.every(v => v === false));
});

test("act → strategy mapping", () => {
    const r = fresh();
    r.act(1); assert.equal(r.STRATEGY, "r");
    r.act(2); assert.equal(r.STRATEGY, "a");
    r.act(3); assert.equal(r.STRATEGY, "h");
    assert.equal(r.__test.last(3, "strategy").args[1], "Harmony");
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

test("associative jump: at autonomy > 0.6 proactive recall picks the TIV-most-distant segment", () => {
    const r = fresh();
    addSeg(r, "a", 0,    [0, 4, 7]);   // C major
    addSeg(r, "b", 1000, [1, 5, 8]);   // C# major — far
    addSeg(r, "c", 2000, [0, 4, 7]);   // C major — identical to a
    r.act(3);
    tick(r, 60, 0.8);
    r.NOTE_HOLD[60] = true;
    r.on_chord_ready();                      // sets last_chord_ms, queries kdtree
    r.recall_result("a");
    assert.equal(r.last_recalled_id, "a");
    r.__test.clearOut();
    tick(r, 40, 0.8);                        // 4s silence → proactive
    const assoc = r.__test.last(2, "/ss/recall/assoc");
    assert.ok(assoc, "no associative jump emitted");
    assert.equal(assoc.args[1], "a");
    assert.equal(assoc.args[2], "b");
    assert.ok(assoc.args[3] > 0);
    assert.equal(r.__test.last(3, "strategy").args[1], "Associative");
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

test("fx_params: one arc — mirror is dry, transformation adds smear, then shadow", () => {
    const r = fresh();
    const low = r.fx_params(0.1, 1), mid = r.fx_params(0.5, 1), high = r.fx_params(0.9, 1);
    assert.deepEqual([low.smear, low.shadow, low.send, low.erode, low.dissolve], [0, 0, 0, 0, 0]);
    assert.ok(mid.smear > 50 && mid.smear < 75, "mid smear " + mid.smear);
    assert.ok(mid.shadow < 0.03, "shadow barely starts at 0.5: " + mid.shadow);
    assert.ok(mid.send > 0.25 && mid.send < 0.35, "mid send " + mid.send);
    assert.ok(high.smear > 130 && high.shadow > 0.5 && high.send > 0.45);
    // 0.3-0.7 (where a performance spends most of its time) moves in graded steps
    const s3 = r.fx_params(0.3, 1), s7 = r.fx_params(0.7, 1);
    assert.ok(s3.smear > 5 && s3.smear < 25 && s3.send > 0.05, "0.3 already audible");
    assert.ok(s7.smear > 100 && s7.shadow > 0.2 && s7.shadow < 0.35, "0.7 well into the arc");
    // monotone in autonomy
    let prev = r.fx_params(0, 1);
    for (let a = 0.05; a <= 1.0001; a += 0.05) {
        const p = r.fx_params(a, 1);
        for (const k of ["smear", "shadow", "send", "erode", "dissolve"]) assert.ok(p[k] >= prev[k], k + " at " + a);
        prev = p;
    }
});

test("fx_params: depth 0 bypasses everything at any autonomy; depth scales linearly", () => {
    const r = fresh();
    for (const a of [0, 0.5, 1]) {
        const p = r.fx_params(a, 0);
        assert.deepEqual([p.smear, p.shadow, p.send, p.erode, p.dissolve], [0, 0, 0, 0, 0]);
    }
    const full = r.fx_params(0.9, 1), half = r.fx_params(0.9, 0.5);
    assert.ok(Math.abs(half.smear - full.smear / 2) < 1e-9);
    assert.ok(Math.abs(half.shadow - full.shadow / 2) < 1e-9);
});

test("playback sends fx params before jump/ramp and logs them", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.9);
    r.trigger_playback("a");
    const sel = r.__test.calls(1).map(c => c.args[0]);
    assert.deepEqual(sel, ["mute", "target", "gainL", "gainR", "smear", "shadow", "send", "erode", "dissolve", "jump", "ramp"]);
    assert.deepEqual(r.__test.calls(1, "mute")[0].args, ["mute", 1, 0]);
    const log = r.__test.last(2, "/ss/log/fx").args;
    const p = r.fx_params(0.9, 1);
    assert.deepEqual(log, ["/ss/log/fx", "a", 1, 1, p.smear, p.shadow, p.send, p.erode, p.dissolve]);
});

test("set_fx_depth 0: the voice gets zeros (ablation bypass); clamps and ignores non-numbers", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.9);
    r.set_fx_depth(0);
    r.trigger_playback("a");
    for (const k of ["smear", "shadow", "send", "erode", "dissolve"]) assert.equal(r.__test.last(1, k).args[1], 0);
    r.set_fx_depth(3); assert.equal(r.FX_DEPTH, 1);
    r.set_fx_depth("x"); assert.equal(r.FX_DEPTH, 1);
});

test("idle voices are muted: all at load, each one 60ms after its release fade", () => {
    const r = load("ss_recall_logic.js");
    r.loadbang();
    assert.deepEqual(r.__test.last(1, "mute").args, ["mute", 0, 1]);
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

test("fx_params: erode and dissolve live in the upper arc only", () => {
    const r = fresh();
    const p3 = r.fx_params(0.3, 1), p5 = r.fx_params(0.5, 1), p7 = r.fx_params(0.7, 1), p9 = r.fx_params(0.9, 1);
    assert.equal(p3.erode, 0); assert.equal(p5.dissolve, 0);
    assert.ok(p5.erode > 0.05 && p5.erode < 0.25, "erode starts by 0.5: " + p5.erode);
    assert.ok(p7.erode > 0.45 && p7.dissolve > 0.1 && p7.dissolve < 0.3);
    assert.ok(p9.erode > 0.8 && p9.dissolve > 0.45);
});
