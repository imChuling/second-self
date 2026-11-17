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
    assert.ok(high.smear > 110 && high.shadow > 0.4 && high.send > 0.45);
    // 0.3-0.7 (where a performance spends most of its time) moves in graded steps
    const s3 = r.fx_params(0.3, 1), s7 = r.fx_params(0.7, 1);
    assert.ok(s3.smear > 5 && s3.smear < 25 && s3.send > 0.05, "0.3 already audible");
    assert.ok(s7.smear > 100 && s7.shadow > 0.2 && s7.shadow < 0.35, "0.7 well into the arc");
    // monotone in autonomy up to Act 4, where cloud and shadow give way
    let prev = r.fx_params(0, 1);
    for (let a = 0.05; a <= 1.0001; a += 0.05) {
        const p = r.fx_params(a, 1);
        for (const k of ["send", "erode", "dissolve", "ghost", "freeze", "air"]) assert.ok(p[k] >= prev[k] - 1e-12, k + " at " + a);
        if (a <= 0.85) for (const k of ["smear", "shadow"]) assert.ok(p[k] >= prev[k] - 1e-12, k + " at " + a);
        prev = p;
    }
});

test("fx_params: depth 0 bypasses everything at any autonomy; depth scales linearly", () => {
    const r = fresh();
    for (const a of [0, 0.5, 1]) {
        const p = r.fx_params(a, 0);
        assert.deepEqual([p.smear, p.shadow, p.send, p.erode, p.dissolve, p.mirror, p.trail, p.ring, p.ghost, p.freeze, p.air],
                         [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]);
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
    assert.deepEqual(sel, ["mute", "target", "mgainL", "mgainR", "gainL", "gainR", "smear", "shadow", "send", "erode", "dissolve",
                           "mirror", "lag", "trail", "ring", "ghost", "freeze", "air", "jump", "ramp"]);
    assert.deepEqual(r.__test.calls(1, "mute")[0].args, ["mute", 1, 0]);
    const log = r.__test.last(2, "/ss/log/fx").args;
    const p = r.fx_params(0.9, 1);
    assert.deepEqual(log, ["/ss/log/fx", "a", 1, 1, p.smear, p.shadow, p.send, p.erode, p.dissolve,
                           p.mirror, p.lag, p.trail, p.ring, p.ghost, p.freeze, p.air]);
});

test("set_fx_depth 0: the voice gets zeros (ablation bypass); clamps and ignores non-numbers", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.9);
    r.set_fx_depth(0);
    r.trigger_playback("a");
    for (const k of ["smear", "shadow", "send", "erode", "dissolve", "mirror", "trail", "ring", "ghost", "freeze", "air"]) assert.equal(r.__test.last(1, k).args[1], 0);
    r.set_fx_depth(3); assert.equal(r.FX_DEPTH, 1);
    r.set_fx_depth("x"); assert.equal(r.FX_DEPTH, 1);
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

test("fx_params: erode and dissolve live in the upper arc only", () => {
    const r = fresh();
    const p3 = r.fx_params(0.3, 1), p5 = r.fx_params(0.5, 1), p7 = r.fx_params(0.7, 1), p9 = r.fx_params(0.9, 1);
    assert.equal(p3.erode, 0); assert.equal(p5.dissolve, 0);
    assert.ok(p5.erode > 0.05 && p5.erode < 0.25, "erode starts by 0.5: " + p5.erode);
    assert.ok(p7.erode > 0.45 && p7.dissolve > 0.1 && p7.dissolve < 0.3);
    assert.ok(p9.erode > 0.8 && p9.dissolve > 0.45);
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

test("fx_params: each act has its own lead, and it gives way in the next act", () => {
    const r = fresh();
    const lead = a => {
        const p = r.fx_params(a, 1);
        // normalised to each term's maximum
        const n = { mirror: p.mirror / r.MIRROR_MAX, trail: p.trail / r.TRAIL_MAX, ring: p.ring / r.RING_MAX,
                    ghost: p.ghost / r.GHOST_MAX, freeze: p.freeze / r.FREEZE_MAX };
        return Object.keys(n).sort((x, y) => n[y] - n[x])[0];
    };
    assert.equal(lead(0.1), "mirror", "Act 1: the double");
    // Act 2: the same double, now an echo trace — long lag and a second footprint
    const a2 = r.fx_params(0.35, 1);
    assert.ok(a2.lag > 80 && a2.trail > 0.5 * r.TRAIL_MAX && a2.ring === 0, "Act 2: the echo trace");
    assert.equal(lead(0.65), "ring", "Act 3: the chord rings");
    assert.ok(["ghost", "freeze"].includes(lead(0.92)), "Act 4: ghost / freeze");
    const a1 = r.fx_params(0.1, 1), a4 = r.fx_params(0.95, 1);
    assert.equal(a1.ring + a1.ghost + a1.freeze + a1.air, 0, "nothing of Acts 3-4 in Act 1");
    assert.equal(a4.mirror + a4.trail, 0, "the mirror is gone in Act 4");
    assert.ok(a1.lag < 15 && r.fx_params(0.4, 1).lag > 100, "the double's lag grows into an echo");
});

test("placement: depth 0 is the v3 random spread; acts move the ghost centre → side → around → away", () => {
    const r = fresh();
    for (let i = 0; i < 50; i++) {
        const p = r.placement(0.5, 0, 0, 1);
        assert.ok(Math.abs(p.pan - 0.5) <= 0.2 + 1e-9 && p.drift === 0 && p.fade === 0);
    }
    const near = (a, l, n) => { let s = 0; for (let i = 0; i < 200; i++) s += r.placement(a, 1, l, n).pan; return s / 200; };
    assert.ok(Math.abs(near(0.1, 0, 1) - 0.5) < 0.02, "Act 1 at her side");
    assert.ok(near(0.35, 0, 1) > 0.7, "Act 2 a step aside (SIDE = right)");
    assert.ok(Math.abs(near(0.65, 0, 3) - 0.5) < 0.1, "Act 3 main recall back in the middle");
    assert.ok(near(0.65, 1, 3) > 0.7 && near(0.65, 2, 3) < 0.3, "Act 3 layers spread left and right");
    assert.ok(near(0.95, 0, 1) > 0.85, "Act 4 away to the side");
    assert.ok(r.placement(0.95, 1, 0, 1).drift > 0.1 && r.placement(0.95, 1, 0, 1).fade > 0.2);
    r.set_side(-1);
    assert.ok(near(0.95, 0, 1) < 0.15, "set_side -1 mirrors it");
});

test("playback in Act 4 glides the gains over the phrase (line~ pairs)", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.95);
    r.trigger_playback("a");
    const gl = r.__test.last(1, "gainL").args, gr = r.__test.last(1, "gainR").args;
    assert.equal(gl.length, 5);
    assert.equal(gl[2], 30);
    assert.equal(gl[4], 500 - 60);
    assert.ok(gr[3] / gl[3] > gr[1] / gl[1], "drifts further right while it plays");
    tick(r, 5, 0.1);
    r.trigger_playback("a");
    assert.deepEqual(r.__test.last(1, "gainL").args.length, 3, "no drift in Act 1");
});

test("ring tuning: chord pitch classes in two octaves, equal RT60, unity at resonance", () => {
    const r = fresh();
    const t = r.ring_tuning([9, 0, 4], 1.6);            // A minor
    assert.equal(t.delay.length, 8);
    const f = d => 1000 / d;
    const midi = d => 69 + 12 * Math.log2(f(d) / 440);
    assert.ok(Math.abs(midi(t.delay[0]) - 57) < 1e-9, "A3 on channel 1");
    assert.ok(Math.abs(midi(t.delay[5]) - 69) < 1e-9, "A4 on channel 6 (other side)");
    assert.equal(t.gain[3], 0, "no 4th pitch class: channel silent");
    for (let c = 0; c < 8; c++) {
        if (t.gain[c] === 0) continue;
        const t60 = -3 * t.delay[c] / 1000 / Math.log10(t.fb[c]);
        assert.ok(Math.abs(t60 - 1.6) < 1e-9);
        assert.ok(Math.abs(t.gain[c] + t.fb[c] - 1) < 1e-12);
    }
});

test("ring: a chord retunes the comb bank once; proactive recalls tune to the phrase itself", () => {
    const r = fresh();
    addSeg(r, "a", 0, [2, 6, 9]);
    addSeg(r, "b", 100, [2, 6, 9]);
    tick(r, 5, 0.65);
    r.note(57, 100); r.note(60, 100); r.note(64, 100);
    r.__test.advance(70);                    // chord window
    r.recall_result("a");
    const d = r.__test.last(3, "ring_delay").args;
    assert.ok(Math.abs(69 + 12 * Math.log2(1000 / d[1] / 440) - 57) < 1e-9, "A3 first: pcs in order from the bass");
    assert.ok(Math.abs(69 + 12 * Math.log2(1000 / d[2] / 440) - 48) < 1e-9, "then C3");
    const n = r.__test.calls(3, "ring_delay").length;
    r.recall_result("b");
    assert.equal(r.__test.calls(3, "ring_delay").length, n, "same chord: no retune");
    r.recall_source = "proactive";
    r.trigger_playback("b");
    const d2 = r.__test.last(3, "ring_delay").args;
    const pcs = Array.from(d2.slice(1, 4)).map(x => Math.round(69 + 12 * Math.log2(1000 / x / 440)) % 12);
    assert.deepEqual(pcs.sort((x, y) => x - y), [2, 6, 9], "D major from the phrase's chroma");
});

test("ring: nothing is sent at depth 0 or in Act 1", () => {
    const r = fresh();
    addSeg(r, "a", 0, [0, 4, 7]);
    tick(r, 5, 0.1);
    r.trigger_playback("a");
    tick(r, 5, 0.65);
    r.set_fx_depth(0);
    r.trigger_playback("a");
    assert.equal(r.__test.calls(3, "ring_delay").length, 0);
});

test("mirror_pan: the double stands opposite, never on top of the voice", () => {
    const r = fresh();
    assert.ok(Math.abs(r.mirror_pan(0.5) - 0.9) < 1e-9, "centre voice → double at SIDE");
    assert.ok(Math.abs(r.mirror_pan(0.8) - 0.1) < 1e-9, "voice right → echo left");
    assert.ok(Math.abs(r.mirror_pan(0.05) - 0.95) < 1e-9);
    r.set_side(-1);
    assert.ok(Math.abs(r.mirror_pan(0.5) - 0.1) < 1e-9);
});
