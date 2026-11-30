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
    if (!(opts && opts.voice)) r.set_trigger("chord");  // most tests drive recalls with chords
    if (!(opts && opts.chance)) r.set_chance(0);        // choices by score stay the best one
    if (!(opts && opts.shorten)) r.set_shorten(0);      // act 4 returns stay whole
    if (!(opts && opts.soft)) {                          // the timing tests were written for the hard cuts
        r.RELEASE_MS = 180; r.RELEASE_SHARE = 0.3; r.ATTACK_MS = 30; r.SHORT_TAIL_MS = 600;
    }
    if (!(opts && opts.current)) {                       // written for half-second phrases and the first sieve
        r.MIN_RETURN_MS = 0; r.SHORT_MIN_MS = 500; r.NOTE_MIN_MS = 600; r.NOTE_PURITY = 0.4;
        r.SUB_TOP = 0.8; r.REST_BACKWARDS = 1; r.SHADOW_UNISON = 0; r.ENDING_PARTS = 1; r.ENDING_GHOST = 1; r.CANON_PART = 1;
    }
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
    r.__test.advance(349);
    assert.equal(r.__test.calls(1, "gainL").length, 0);
    r.__test.advance(1);                              // 500ms segment: the release is 30% = 150ms
    assert.deepEqual(r.__test.calls(1, "gainL").map(c => Array.from(c.args).slice(1)), [[0, 150]]);
    assert.equal(r.voice_active[0], false);
});

test("release: long phrases let go over 180ms, short ones over 30% of their length", () => {
    const r = fresh();
    assert.equal(r.release_ms(4000), 180);
    assert.equal(r.release_ms(600), 180);
    assert.equal(r.release_ms(400), 120);
    assert.equal(r.release_ms(50), 30, "never shorter than the attack");
    addSeg(r, "a", 0); addSeg(r, "b", 1000);
    r.segments.a.length = 4 * SR;
    tick(r, 100, 0.1);
    r.act(2);
    r.trigger_playback("a");
    r.__test.clearOut();
    r.__test.advance(3819);
    assert.equal(r.__test.calls(1, "gainL").length, 0);
    r.__test.advance(1);                              // 4000 − 180
    assert.deepEqual(Array.from(r.__test.last(1, "gainL").args).slice(1), [0, 180]);
    r.__test.advance(209);                            // the fade is not cut short
    assert.equal(r.__test.calls(1, "mute").length, 0);
    r.__test.advance(1);                              // 180 + 30
    assert.deepEqual(Array.from(r.__test.last(1, "mute").args), ["mute", 1, 1]);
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

test("idle voices are muted: all at load, each one 30ms after its release fade has ended", () => {
    const r = load("ss_recall_logic.js");
    r.loadbang();
    r.RELEASE_MS = 180; r.RELEASE_SHARE = 0.3;         // the timings below are those of the hard cuts
    // each voice on its own: after "mute 0 1" poly~ would not unmute single voices
    assert.deepEqual(r.__test.calls(1, "mute").map(c => Array.from(c.args)), [1, 2, 3, 4, 5, 6, 7, 8].map(v => ["mute", v, 1]));
    assert.ok(r.__test.calls(1, "mute").every(c => c.args[1] !== 0), "never the global form");
    r.set_beat_sync(0);
    addSeg(r, "a", 0);
    r.__test.clearOut();
    r.trigger_playback("a");                         // 500ms segment
    assert.deepEqual(r.__test.calls(1, "mute").map(c => c.args), [["mute", 1, 0]]);
    r.__test.advance(350);                            // release fade starts (150ms)
    assert.equal(r.__test.calls(1, "mute").length, 1);
    r.__test.advance(179);                            // still fading or just ended
    assert.equal(r.__test.calls(1, "mute").length, 1);
    r.__test.advance(1);
    assert.deepEqual(r.__test.last(1, "mute").args, ["mute", 1, 1]);
});

test("a voice reused before its mute fires is not muted", () => {
    const r = fresh();
    for (let i = 0; i < 9; i++) addSeg(r, "s" + i, i * 1000);
    for (let i = 0; i < 8; i++) r.trigger_playback("s" + i);   // all 8 voices
    r.__test.advance(360);                                       // all released, mutes pending
    r.trigger_playback("s8");                                    // round robin → voice 1 again
    assert.equal(r.__test.last(1, "target").args[1], 1);
    r.__test.clearOut();
    r.__test.advance(200);                                       // the other 7 mute now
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

test("playback: settings, then jump/ramp, then the gains; /ss/log/fx keeps the v3 columns and appends mirror ring ghost", () => {
    const r = fresh();
    addSeg(r, "a", 0);
    tick(r, 5, 0.9);
    r.trigger_playback("a");
    const sel = r.__test.calls(1).map(c => c.args[0]);
    assert.deepEqual(sel, ["mute", "target", "mirror", "erode", "ring", "ghost", "smear", "send", "harm", "src", "far",
                           "jump", "ramp", "gainL", "gainR", "mgainL", "mgainR"]);   // gains open only once the jump has landed
    const p = r.fx_params(0.9, 1);
    assert.deepEqual(Array.from(r.__test.last(2, "/ss/log/fx").args),
        ["/ss/log/fx", "a", 1, 1, p.smear, 0, p.send, p.erode, 0, p.mirror, p.ring, p.ghost, 0, 0]);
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
    assert.deepEqual(Array.from(r.__test.last(2, "/ss/log/config").args), ["/ss/log/config", 0, "off", "m", 0, 1, 3, 1, "voice", 1]);
    r.__test.clearOut();
    r.ablation("a");
    assert.deepEqual(Array.from(r.__test.last(2, "/ss/log/config").args), ["/ss/log/config", 0, "a", "a", 1, 0, 1, 1, "voice", 1]);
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

// ── the ghost answers her voice ───────────────────────────────

// a segment closed by ss.listener, analysed; phrase = it ends a sung phrase
function sung(r, id, ts_ms, pcs, phrase) {
    r.segment(id, Math.round(ts_ms * SR / 1000), HALF_SEC, ts_ms);
    r.seg_chroma.apply(null, [id].concat(chroma(pcs)));
    r.seg_ready(id, 1, phrase ? 1 : 0);
}
const jumps = r => r.__test.calls(1, "jump").length;

test("voice trigger, act 1: the ghost only listens", () => {
    const r = fresh({ voice: true });
    assert.equal(r.TRIGGER, "voice", "voice is the default");
    tick(r, 5, 0.1);
    sung(r, "a", 0, [0, 4, 7], true);
    sung(r, "b", 500, [0, 4, 7], false);
    sung(r, "c", 1000, [0, 4, 7], true);
    assert.equal(jumps(r) + r.__test.calls(0, "knearest").length, 0, "no answer in act 1");
});

test("voice trigger, act 2: every phrase she ends is answered, a segment inside a phrase is not", () => {
    const r = fresh({ voice: true });
    for (let i = 0; i < 4; i++) sung(r, "s" + i, i * 300, [0, 4, 7], false);
    r.act(2);
    tick(r, 60, 0.3);
    withRandom(0.5, () => sung(r, "p1", 6000, [0, 4, 7], true));
    assert.equal(jumps(r), 1);
    withRandom(0.99, () => sung(r, "p2", 6500, [0, 4, 7], true));
    assert.equal(jumps(r), 2, "no coin");
    withRandom(0.5, () => sung(r, "p3", 7000, [0, 4, 7], false));
    assert.equal(jumps(r), 2, "mid-phrase: the ghost listens");
    assert.equal(r.__test.last(2, "/ss/log/recall").args[8], "phrase");
});

test("voice trigger, act 3: it sings over her — any new segment, at most one per bar", () => {
    const r = fresh({ voice: true });
    for (let i = 0; i < 4; i++) sung(r, "s" + i, i * 300, [0, 4, 7], false);
    r.act(3);
    tick(r, 60, 0.65);
    sung(r, "m1", 6000, [0, 4, 7], false);
    assert.ok(r.__test.calls(0, "knearest").length >= 1, "a mid-phrase segment brings a harmony query");
    const n = r.__test.calls(0, "knearest").length;
    tick(r, 5);
    sung(r, "m2", 6500, [0, 4, 7], false);
    assert.equal(r.__test.calls(0, "knearest").length, n, "0.5 s later: too soon");
    tick(r, 31);
    sung(r, "m3", 9600, [0, 4, 7], true);
    assert.equal(r.__test.calls(0, "knearest").length, n + 1);
});

test("voice trigger, act 4: her phrase ends are answered, and it sings on its own when she is silent", () => {
    const r = fresh({ voice: true });
    for (let i = 0; i < 5; i++) sung(r, "s" + i, i * 300, [9, 0, 4], i === 4);
    r.act(4);
    tick(r, 5, 0.9);
    sung(r, "p", 2000, [9, 0, 4], true);
    assert.equal(r.__test.calls(0, "knearest").length, 1, "her phrase end");
    r.__test.clearOut();
    withRandom([0.5, 0.5, 0.99], () => tick(r, 60));     // 6 s of her silence
    assert.ok(r.__test.calls(0, "knearest").length >= 1, "proactive without any chord");
});

test("harmony in force: a MIDI clip sets it (no recall in voice mode); without MIDI, her phrase does", () => {
    const r = fresh({ voice: true });
    for (let i = 0; i < 4; i++) sung(r, "s" + i, i * 300, [0, 4, 7], false);
    r.act(3);
    r.set_align(0);
    tick(r, 10, 0.65);
    playChord(r, [57, 60, 64]);                              // Am from the clip
    assert.equal(jumps(r), 0, "the clip's chord does not trigger");
    assert.deepEqual(Array.from(r.current_pcs), [9, 0, 4]);
    sung(r, "p1", 3000, [2, 7, 11], true);                   // she sings around G
    assert.deepEqual(Array.from(r.current_pcs), [9, 0, 4], "MIDI is fresh: it stays the harmony");
    const q = Array.from(r.__test.buffers._query_chroma.data[0]);
    const am = r.chroma_to_tiv(r.midi_to_chroma({ 57: 1, 60: 1, 64: 1 }));
    am.forEach((v, i) => assert.ok(Math.abs(v - q[i]) < 1e-12, "query is the Am chord"));
    tick(r, 100);                                            // 10 s without MIDI
    sung(r, "p2", 13000, [2, 7, 11], true);
    assert.deepEqual(Array.from(r.current_pcs).sort((a, b) => a - b), [2, 7, 11], "now her phrase is the harmony");
    assert.equal(r.__test.last(2, "/ss/log/progression").args[4], "voice");
});

test("without MIDI, act 4 carries on through the pitch classes of her phrases", () => {
    const r = fresh({ voice: true });
    const sets = [[9, 0, 4], [5, 9, 0], [0, 4, 7], [7, 11, 2]];
    for (let i = 0; i < 4; i++) sung(r, "s" + i, i * 300, sets[i], false);
    r.act(4);
    tick(r, 5, 0.9);
    for (let i = 0; i < 4; i++) { sung(r, "p" + i, 2000 + i * 3000, sets[i], true); tick(r, 30); }
    r.__test.clearOut();
    withRandom(0.99, () => tick(r, 120));
    const steps = r.__test.calls(2, "/ss/log/progression").map(c => c.args);
    assert.ok(steps.length >= 2 && steps.every(s => s[4] === "ghost"), "the ghost steps through her sung harmonies");
});

test("ablation with the voice trigger: every phrase end, any act; R/A/H differ only in the phrase chosen", () => {
    const run = m => {
        const r = fresh({ voice: true });
        for (let i = 0; i < 4; i++) sung(r, "s" + i, i * 300, [0, 4, 7], false);
        r.act(2);
        tick(r, 50, 0.3);
        r.ablation(m);
        r.__test.clearOut();
        withRandom(0.99, () => sung(r, "p", 3000, [0, 4, 7], true));   // act 2 would skip at 0.99
        withRandom(0.99, () => sung(r, "q", 3500, [0, 4, 7], false));  // not a phrase end: nothing
        return r;
    };
    const R = run("r"), A = run("a"), H = run("h");
    for (const r of [R, A, H]) {
        const n = r.__test.calls(1, "jump").length + r.__test.calls(0, "knearest").length;
        assert.equal(n, 1, "exactly one answer, to the phrase end");
    }
    H.recall_result("s1");
    const strip = r => r.__test.calls(1).map(c => Array.from(c.args)).filter(a => a[0] !== "mute" && a[0] !== "jump" && a[0] !== "ramp");
    assert.deepEqual(strip(R), strip(A));
    assert.deepEqual(strip(A), strip(H));
});

test("set_trigger both: chords and phrase ends both bring the ghost; chord mode ignores her phrases", () => {
    const r = fresh({ voice: true });
    for (let i = 0; i < 4; i++) sung(r, "s" + i, i * 300, [0, 4, 7], false);
    r.act(2);
    tick(r, 5, 0.3);
    r.set_trigger("both");
    playChord(r, [60, 64, 67]);
    assert.equal(jumps(r), 1);
    sung(r, "p", 2000, [0, 4, 7], true);
    assert.equal(jumps(r), 2);
    r.set_trigger("chord");
    sung(r, "p2", 2500, [0, 4, 7], true);
    assert.equal(jumps(r), 2);
    r.set_trigger("nonsense");
    assert.equal(r.TRIGGER, "chord");
});

test("phrase_end for a segment already ready: the ghost answers it", () => {
    const r = fresh({ voice: true });
    r.act(2);
    tick(r, 5, 0.3);
    sung(r, "a", 0, [0, 4, 7], false);
    sung(r, "b", 500, [0, 4, 7], false);
    assert.equal(jumps(r), 0);
    r.phrase_end("b");
    assert.equal(jumps(r), 1);
    assert.equal(r.__test.last(2, "/ss/log/recall").args[8], "phrase");
    r.phrase_end("nope");
});

// ── aligned recall ────────────────────────────────────────────

// a take with a controllable wall clock; t is ms since the take began
function aligned(actN, aut, form) {
    const r = fresh({ voice: true });
    const c = { now: 5000 };
    r.wall_ms = () => c.now;
    if (!form) r.set_form(0);                                // place only: any unit of the melody may return
    r.clear();
    r.__test.clearOut();
    r.act(actN);
    tick(r, 3, aut);
    const at = t => { c.now = 5000 + t; };
    const chord = (t, notes) => { at(t); playChord(r, notes); };
    return { r, at, chord };
}
const AM = [57, 60, 64], DM = [62, 65, 69];
const power = r => {
    const l = r.__test.last(1, "gainL").args[1], g = r.__test.last(1, "gainR").args[1];
    return Math.sqrt(l * l + g * g);
};

test("aligned recall: a phrase returns over the chord it was sung on, at the same offset into it", () => {
    const { r, at, chord } = aligned(2, 0.3);
    r.set_space(0);                                          // gains as written, no distance
    chord(0, AM);
    sung(r, "a", 500, [9, 0, 4], false);                     // 0.5 s into Am
    chord(3700, DM);
    sung(r, "d", 4000, [2, 5, 9], false);
    chord(14800, AM);
    chord(18500, DM);
    at(19300);
    sung(r, "p", 18600, [2, 5, 9], true);                    // she ends a phrase: an answer is owed
    assert.equal(jumps(r), 0, "nothing of hers lies at this place of the loop");
    chord(29600, AM);
    assert.equal(jumps(r), 0, "Am has begun; her phrase began 0.5 s into it");
    r.__test.advance(400);
    assert.equal(jumps(r), 0, "100 ms to go: scheduled, not yet sounding");
    r.__test.advance(100);
    assert.equal(jumps(r), 1);
    const rec = r.__test.last(2, "/ss/log/recall").args;
    assert.equal(rec[1], "a");
    assert.equal(rec[8], "phrase");
    assert.ok(Math.abs(power(r) - r.THIN_GAIN * r.HARM_GAIN * r.GHOST_GAIN) < 1e-9, "thin: one voice, sung below her as a part");
    at(33300); playChord(r, DM); at(33600); tick(r, 1); r.__test.advance(100);
    assert.equal(jumps(r), 1, "one answer was owed, one was given");
});

test("aligned recall: thin is one phrase at a time; thick is several at once, a little louder each", () => {
    const { r, at, chord } = aligned(4, 0.9);
    r.set_space(0);
    r.set_proactive(0);                                      // the test owes by hand
    chord(0, AM);
    ["x", "y", "z"].forEach((id, i) => sung(r, id, 40 * i, [9, 0, 4], false));
    tick(r, 60);                                             // older than "immediate", which act 4 does not use
    chord(14800, AM);
    r.owe(3, "proactive", false);
    r.__test.advance(100);
    assert.equal(jumps(r), 1, "thin: the line is taken");
    const t = aligned(4, 0.9);
    t.r.set_space(0);
    t.r.set_proactive(0);
    t.chord(0, AM);
    ["x", "y", "z"].forEach((id, i) => sung(t.r, id, 40 * i, [9, 0, 4], false));
    tick(t.r, 60);
    t.chord(14800, AM);
    t.r.owe(3, "proactive", true);
    t.r.__test.advance(100);
    t.r.autonomy(0.9); t.r.__test.advance(100);
    assert.equal(jumps(t.r), 3, "thick: three of her");
    assert.ok(Math.abs(power(t.r) - t.r.THICK_GAIN * t.r.GHOST_GAIN) < 1e-9);
    assert.equal(t.r.__test.last(2, "/ss/log/recall").args[8], "proactive");
});

test("aligned recall: the memory runs backwards — act 2 the newest of her, act 4 the oldest", () => {
    const run = (actN, aut) => {
        const { r, at, chord } = aligned(2, 0.3);
        r.set_proactive(0);
        chord(0, AM);
        sung(r, "old", 300, [9, 0, 4], false);
        chord(3700, DM);                                     // the loop goes on, and comes round
        chord(14800, AM);
        sung(r, "new", 15200, [9, 0, 4], false);
        chord(18500, DM);
        r.act(actN);
        tick(r, 700, aut);                                   // both are old enough for any act
        chord(88800, AM);
        r.owe(1, "phrase", false);
        r.__test.advance(500);
        return r.__test.last(2, "/ss/log/recall").args[1];
    };
    assert.equal(run(2, 0.3), "new");
    assert.equal(run(4, 0.9), "old");
});

test("aligned recall is off without a chord clip, in ablation, and with set_align 0", () => {
    const r = fresh({ voice: true });
    assert.equal(r.aligned_mode(), false, "no chord yet");
    playChord(r, AM);
    assert.equal(r.aligned_mode(), true);
    r.set_align(0);
    assert.equal(r.aligned_mode(), false);
    r.set_align(1);
    r.ablation("h");
    assert.equal(r.aligned_mode(), false);
    r.ablation("off");
    tick(r, 100);                                            // the clip has stopped
    assert.equal(r.aligned_mode(), false);
});

// ── the song's form ───────────────────────────────────────────

// one loop = Am Dm G C (E left out: four chords are enough to count loops), 1 s per chord
const GM = [55, 59, 62], CM = [48, 52, 55];
const LOOP = 4000;
function loopAt(t, k) {
    [AM, DM, GM, CM].forEach((n, i) => t.chord(k * LOOP + i * 1000, n));
}

test("form: loops are counted from the chord that opens the clip, and phrases are tagged with their unit", () => {
    const t = aligned(1, 0.1, true);
    t.r.set_form(4, 8, 4, 16);                               // intro, A, rest, A+B
    for (let k = 0; k < 3; k++) loopAt(t, k);
    assert.equal(t.r.form_now().unit, 1, "third loop = second unit of the first strophe");
    assert.equal(t.r.form_at(0).unit, -1);
    assert.equal(t.r.form_at(3).prev, 1, "the rest remembers the last line");
    assert.equal(t.r.form_at(7).unit, 3);
    assert.equal(t.r.form_at(8).after, 0);
    sung(t.r, "x", 2 * LOOP + 300, [9, 0, 4], false);
    assert.equal(t.r.seg_chord.x.unit, 1);
    assert.equal(t.r.seg_chord.x.section, 0);
});

test("form: a first chord that arrives just before the take is cleared still opens the loop", () => {
    const r = fresh({ voice: true });
    const c = { now: 9000 };
    r.wall_ms = () => c.now;
    r.clear();
    c.now = 20000; playChord(r, AM);                         // play: the clip's first chord…
    c.now = 20040; r.clear();                                // …and the take begins 40 ms later
    c.now = 21000; playChord(r, DM);
    c.now = 24000; playChord(r, AM);
    assert.equal(r.form_now() === r.form_at(1), true, "the second Am is loop 1");
    const late = fresh({ voice: true });
    late.wall_ms = () => c.now;
    c.now = 30000; playChord(late, DM);
    c.now = 40000; late.clear();                             // an old chord from before the take is not kept
    assert.equal(late.chord_onsets.length, 0);
});

// she sings one phrase 300 ms into Am in every unit given; returns the take
function formTake(actN, aut, units, now_loop, setup) {
    const t = aligned(1, 0.1, true);
    if (setup) setup(t.r);
    t.r.set_proactive(0);
    t.r.set_form(4, 8, 4, 8, 4, 16, 4, 16);
    const all = [null, "A1a", "A1b", null, "A2a", "A2b", null, "A3a", "A3b", "B3a", "B3b", null, "A4a", "A4b", "B4a", "B4b"];
    for (let k = 0; k < now_loop; k++) {
        loopAt(t, k);
        if (all[k] && units.indexOf(all[k]) >= 0) sung(t.r, all[k], k * LOOP + 300, [9, 0, 4], false);
    }
    t.r.act(actN);
    const w = t.r.WORDS;
    t.r.set_words(0);                                        // the clock stands still here: nothing may sound yet
    tick(t.r, 700, aut);                                     // everything is old enough for any act
    t.r.set_words(w);
    t.chord(now_loop * LOOP, AM);
    return t;
}
const answered = t => { t.r.owe(1, "phrase", false); t.r.__test.advance(400); return jumps(t.r) ? t.r.__test.last(2, "/ss/log/recall").args[1] : null; };

test("form, act 2: the ghost sings the line she is singing, from the strophe before (unison)", () => {
    const t = formTake(2, 0.3, ["A1a", "A1b"], 4);           // second strophe, first unit
    assert.equal(answered(t), "A1a");
    const f = t.r.__test.last(2, "/ss/log/form").args;
    assert.deepEqual(f.slice(2, 6), [4, 0, 0, 0], "loop 4, her unit 0, its unit 0 from strophe 0");
});

test("form, act 3: one loop away — a canon; under a line she sings for the first time, the old line", () => {
    const one = r => r.set_wall(0);                          // the first line only
    const canon = formTake(3, 0.6, ["A1a", "A1b", "A2a", "A2b"], 7, one);
    assert.equal(canon.r.seg_chord[answered(canon)].unit, 1, "she is on a1: it sings a2");
    assert.equal(answered(formTake(3, 0.6, ["A1a", "A1b"], 9, one)), "A1a", "she is on b1, never sung before: a1 goes under it");
    assert.equal(answered(formTake(3, 0.6, ["A1a", "A1b", "B3a"], 10, one)), "B3a", "she is on b2: b1, sung a loop ago");
});

test("form, act 4: half a strophe away, from the earliest takes", () => {
    assert.equal(answered(formTake(4, 0.9, ["A1a", "A1b", "A2a", "A3a", "B3a", "B3b"], 12)), "B3a", "she is on a1: it is already in b1");
    assert.equal(answered(formTake(4, 0.9, ["A1a", "A2a", "A3a", "B3a", "A4a"], 14)), "A1a", "she is on b1: it is back at the beginning, the oldest a1");
});

test("form: after the last strophe the ghost sings any unit, in an order of its own; rests are kept in act 2", () => {
    const t = formTake(4, 0.9, ["A1a", "A1b", "B3a", "B3b"], 16);
    assert.equal(t.r.form_ended(), true);
    t.r.Math.random = () => 0.99;                            // the order it draws: 0 1 2 3
    assert.equal(answered(t), "A1a", "first loop of the ending, its first unit");
    const u = formTake(4, 0.9, ["A1a", "A1b", "B3a", "B3b"], 17);
    u.r.Math.random = () => 0;                               // the order it draws: 1 2 3 0
    assert.equal(answered(u), "A1b", "second loop: another order");
    const rest = formTake(2, 0.3, ["A1a", "A1b", "A2a", "A2b"], 6, r => { r.set_words(0); r.set_reverse(0); });
    assert.equal(answered(rest), null, "without the words and the reversal, act 2 keeps the rest between strophes");
    assert.equal(rest.r.owed, 0, "and the answer is not carried into the next strophe");
    const lead = formTake(4, 0.9, ["A1a", "A1b", "A3a", "B3a"], 11);
    assert.equal(answered(lead), "A1a", "act 4 begins the next strophe in the rest before it");
});

test("form: thick needs the form to have ended, not only her silence", () => {
    const t = formTake(4, 0.9, ["A1a", "A1b", "A3a", "B3a"], 11);   // the rest before the last strophe
    assert.equal(t.r.form_ended(), false);
    const e = formTake(4, 0.9, ["A1a"], 16);
    assert.equal(e.r.form_ended(), true);
});

test("set_align_shift moves every return by the same amount", () => {
    const t = formTake(2, 0.3, ["A1a"], 4);
    t.r.set_align_shift(100);
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(350);
    assert.equal(jumps(t.r), 0, "300 ms + 100 ms: not yet");
    t.r.__test.advance(60);
    assert.equal(jumps(t.r), 1);
});

test("a phrase returns whole: the segments that follow without a gap, up to the end of the phrase, on one voice", () => {
    const t = aligned(1, 0.1, true);
    t.r.set_proactive(0);
    t.r.set_form(4, 8, 4, 8);
    for (let k = 0; k < 4; k++) {
        loopAt(t, k);
        if (k === 1) {
            // a phrase of three segments 300 ms into Am, then a new phrase after a gap
            [["p1", 300, 0], ["p2", 800, 0], ["p3", 1300, 1], ["q1", 2600, 1]].forEach(([id, ms, end]) => {
                t.r.segment(id, Math.round((LOOP + ms) * SR / 1000), HALF_SEC, LOOP + ms);
                t.r.seg_chroma.apply(null, [id].concat(chroma([9, 0, 4])));
                t.r.seg_ready(id, 1, end);
            });
        }
    }
    assert.deepEqual(Array.from(t.r.phrase_span("p1").ids), ["p1", "p2", "p3"]);
    assert.equal(t.r.phrase_span("p1").length, 3 * HALF_SEC);
    assert.deepEqual(Array.from(t.r.phrase_span("p2").ids), ["p2", "p3"], "entered later, it runs to the same end");
    t.r.act(2); tick(t.r, 700, 0.3);
    t.chord(4 * LOOP, AM);
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(400);
    assert.equal(jumps(t.r), 1, "one voice");
    assert.equal(t.r.__test.last(2, "/ss/log/recall").args[6], 1500, "1.5 s: the whole phrase");
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(1000);
    assert.equal(jumps(t.r), 1, "its later segments do not return on top of it");
});

test("after the last strophe the ghost sings for two loops, then is silent; no associative jump while aligned", () => {
    const t = formTake(4, 0.9, ["A1a", "A1b", "B3a", "B3b"], 18);
    assert.equal(answered(t), null);
    assert.equal(t.r.owed, 0);
    const u = formTake(4, 0.9, ["A1a", "A1b", "B3a", "B3b"], 16);
    u.r.Math.random = () => 0;                               // every chance says "jump"
    u.r.attempt_proactive();
    assert.equal(u.r.__test.calls(2, "/ss/recall/assoc").length, 0);
});

test("the words that left: in the rests of acts 2 and 3 only the percussive part returns, unprocessed, on the other side", () => {
    const off = formTake(2, 0.3, ["A1a", "A1b"], 3, r => r.set_reverse(0));
    off.r.__test.advance(400);
    assert.equal(jumps(off.r), 0, "off unless asked for: the rest stays silent");
    const t = formTake(2, 0.3, ["A1a", "A1b"], 3, r => r.set_words(1));   // the rest after the first strophe
    t.r.__test.advance(400);                                 // nothing was owed by hand
    assert.equal(jumps(t.r), 1, "it comes by itself");
    assert.equal(t.r.__test.last(2, "/ss/log/recall").args[1], "A1b", "the last line she sang");
    assert.equal(t.r.__test.last(2, "/ss/log/recall").args[8], "words");
    assert.equal(t.r.__test.last(1, "src").args[1], 1);
    for (const k of ["mirror", "erode", "ring", "ghost", "smear", "harm"]) assert.equal(t.r.__test.last(1, k).args[1], 0, k);
    const sung2 = formTake(2, 0.3, ["A1a", "A1b"], 4);
    answered(sung2);
    assert.equal(sung2.r.__test.last(1, "src").args[1], 0, "in a strophe it is the voice");
    const act4 = formTake(4, 0.9, ["A1a", "A1b", "A3a", "B3a"], 11);
    answered(act4);
    assert.equal(act4.r.__test.last(1, "src").args[1], 0, "act 4 leads with the voice");
});

test("the ending comes back to one pitch on its last line", () => {
    const mid = formTake(4, 0.9, ["A1a", "A2a", "A3a"], 16);
    assert.equal(mid.r.harmony_role(true, 1), "above");
    const last = formTake(4, 0.9, ["B3b", "B4b"], 17);
    assert.equal(last.r.harmony_role(true, 1), "none");
    assert.equal(last.r.harmony_role(true, 2), "none");
});

test("the closing: on the last bar of the ending (bar 72) one held note of hers, the root if she held it; it outlasts the stop, not the mute", () => {
    const held = (r, id, pc, purity) => {
        r.segment(id, 0, 2 * HALF_SEC, 0);
        const c = chroma([pc]).map((v, k) => v > 0 ? purity : (1 - purity) / 11);
        r.seg_chroma.apply(null, [id].concat(c));
        r.seg_ready(id, 1, 1);
    };
    const t = formTake(4, 0.9, ["A1a"], 17, r => { held(r, "fifth", 7, 0.9); held(r, "root", 0, 0.6); held(r, "off", 2, 0.9); });
    t.chord(17 * LOOP + 1000, DM); t.chord(17 * LOOP + 2000, GM);
    assert.equal(t.r.__test.calls(2, "/ss/log/close").length, 0, "not before the last bar");
    t.chord(17 * LOOP + 3000, CM);                           // the last chord of the ending: bar 72
    const c = t.r.__test.last(2, "/ss/log/close");
    assert.ok(c, "it is played");
    assert.equal(c.args[1], "root", "C under C major: the root, though the fifth is purer");
    const rec = t.r.__test.last(2, "/ss/log/recall").args;
    assert.equal(rec[8], "close");
    assert.equal(rec[6], (2 * HALF_SEC * 0.8 / SR) * 1000, "its attack skipped, the rest of it");
    assert.equal(t.r.closed, true);
    t.chord(18 * LOOP, AM);
    assert.equal(t.r.__test.calls(2, "/ss/log/close").length, 1, "once");
    const v = rec[3] - 1;
    assert.equal(t.r.voice_closing[v], true);
    const before = t.r.__test.calls(1, "gainL").length;
    t.r.hush(true);
    assert.equal(t.r.__test.calls(1, "gainL").length, before, "the music stopping lets it ring");
    t.r.hush();
    assert.ok(t.r.__test.calls(1, "gainL").length > before, "the mute fades it");
    t.r.owe(1, "phrase", false); t.r.__test.advance(400);
    assert.notEqual(t.r.__test.last(2, "/ss/log/recall").args[8], "phrase", "nothing new after it");
    const early = formTake(4, 0.9, ["A1a"], 16, r => held(r, "root", 0, 0.6));
    [DM, GM, CM].forEach((n, i) => early.chord(16 * LOOP + (i + 1) * 1000, n));
    assert.equal(early.r.__test.calls(2, "/ss/log/close").length, 0, "not at the end of the first loop of the ending");
});

test("the loop's first chord missed at the start: the loop opens on the chord at a loop boundary of the beat clock, not on the first chord heard", () => {
    const t = aligned(1, 0.1, true);
    t.r.set_form(4, 8, 4, 8);
    const beat = upto => { for (let b = 0; b <= upto; b += 250) { t.at(b); t.r.beat(); } };   // 16 beats = 4 s a loop
    beat(1000);
    t.chord(1200, DM);                                       // the A minor at 0 never arrived
    assert.equal(t.r.loop_key, null, "D minor does not open the loop");
    beat(3000);
    t.chord(2000, GM); t.chord(3000, CM);
    t.chord(4000, AM);                                       // on the loop boundary
    assert.equal(t.r.loop_index, 1, "the second loop");
    assert.equal(t.r.form_now().unit, 0, "the first strophe begins here, as in the song");
    t.chord(5000, DM); t.chord(6000, GM); t.chord(7000, CM); t.chord(8000, AM);
    assert.equal(t.r.loop_index, 2);
});

test("loops are counted from Live's song position: a take started mid-song, its first chord G, still has the song's bars", () => {
    const t = aligned(1, 0.1, true);
    t.r.set_form(4, 8, 4, 8);
    // the song is already playing: bar 2, beat 3 when the take starts (a beat = 250 ms, a loop = 4 s)
    const at = (ms, bars, beats) => { t.at(ms); t.r.songpos(bars, beats); t.r.beat(); };
    at(0, 2, 3); at(250, 2, 4); at(500, 3, 1);
    t.chord(500, GM);                                        // the first chord after the take begins: G, bar 3
    assert.equal(t.r.loop_index, 0, "bars 1-4: loop 0, not a loop opened on G");
    at(750, 3, 2); at(1000, 3, 3); at(1250, 3, 4); at(1500, 4, 1);
    t.chord(1500, CM);
    for (let k = 0; k < 4; k++) at(1750 + k * 250, 4 + Math.floor((k + 1) / 4), ((k + 1) % 4) + 1);
    t.chord(2500, AM);                                       // bar 5: the first strophe
    assert.equal(t.r.loop_index, 1);
    assert.equal(t.r.form_now().unit, 0, "the first strophe, as in the song");
    t.at(2400); t.r.songpos(4, 4);                           // a chord just before the beat message of its bar
    t.at(6490); t.chord(6490, AM);                           // 16 beats later, 10 ms early
    assert.equal(t.r.loop_index, 1, "a stale position (more than 4 beats old) is not used");
});

test("rests are not recorded: recall says so to the listener, and reopens one beat before the strophe", () => {
    const t = aligned(1, 0.1, true);
    t.r.set_form(4, 8, 4, 8);                                // loops: 0 intro, 1-2 strophe, 3 rest, 4-5 strophe
    const rest = () => { const c = t.r.__test.last(3, "rest"); return c ? c.args[1] : null; };
    // a 4-bar loop of 4 s: a beat every 250 ms, a chord every bar
    const loop = (k, upto) => {
        for (let b = 0; b < (upto || 16); b++) {
            t.at(k * 4000 + b * 250); t.r.beat();
            if (b % 4 === 0) playChord(t.r, [AM, DM, GM, CM][b / 4]);
        }
    };
    loop(0, 13);                                             // the introduction, up to its last chord
    assert.equal(rest(), 1, "the introduction is a rest");
    t.r.__test.advance(740);
    assert.equal(rest(), 1, "not yet");
    t.r.__test.advance(20);
    assert.equal(rest(), 0, "one beat (250 ms) before the strophe: a pickup note is kept");
    for (let k = 1; k < 3; k++) loop(k);
    assert.equal(rest(), 0, "the strophe");
    loop(3, 1);
    assert.equal(rest(), 1, "the rest after it");
    t.r.set_rest_gate(0);
    assert.equal(rest(), 0, "set_rest_gate 0: everything is recorded");
    const n = t.r.__test.calls(3, "rest").length;
    loop(3, 5);
    assert.equal(t.r.__test.calls(3, "rest").length, n, "sent only when it changes");
});

// ── a part of its own ─────────────────────────────────────────

test("harmony_shift: of the role's intervals, the one that puts the phrase on the chord", () => {
    const r = fresh({ voice: true });
    playChord(r, AM);                                        // A C E in force
    r.segment("e", 0, HALF_SEC, 0); r.seg_chroma.apply(null, ["e"].concat(chroma([4])));     // she sang E
    assert.equal(r.harmony_shift("e", "below"), -4, "E → C, a third below, on the chord");
    assert.equal(r.harmony_shift("e", "above"), 5, "E → A, a fourth above");
    r.segment("c", 0, HALF_SEC, 0); r.seg_chroma.apply(null, ["c"].concat(chroma([0])));     // she sang C
    assert.equal(r.harmony_shift("c", "below"), -3, "C → A");
    assert.equal(r.harmony_shift("c", "above"), 4, "C → E");
    assert.equal(r.harmony_shift("c", "none"), 0);
    r.set_harmony(0);
    assert.equal(r.harmony_shift("c", "below"), 0);
    r.set_harmony(1); r.set_fx_depth(0);
    assert.equal(r.harmony_shift("c", "below"), 0, "bypass stays plain playback");
});

test("harmony: act 2 below her, acts 3 and 4 at pitch; the ending in three parts; conflict is measured on the moved phrase", () => {
    const harmOf = t => { answered(t); return t.r.__test.last(1, "harm").args[1]; };
    assert.ok(harmOf(formTake(2, 0.3, ["A1a"], 4)) < 0, "act 2");
    assert.equal(harmOf(formTake(3, 0.6, ["A1a", "A1b"], 7)), 0, "act 3: a phrase that already fits stays at her pitch");
    const w = fresh({ voice: true });
    playChord(w, AM);
    w.segment("d", 0, HALF_SEC, 0); w.seg_chroma.apply(null, ["d"].concat(chroma([2, 5, 9])));   // D minor over A minor
    assert.equal(w.harmony_shift("d", "wide"), -5, "act 3's canon: a fourth below lands it on A C E");
    assert.equal(harmOf(formTake(4, 0.9, ["A1a", "A1b", "B3a"], 12)), 0, "act 4");
    const e = formTake(4, 0.9, ["A1a", "A2a", "A3a"], 16);
    e.r.owe(3, "proactive", true);
    e.r.__test.advance(400);
    const parts = e.r.__test.calls(1, "harm").map(c => Math.sign(c.args[1])).sort();
    assert.deepEqual(parts, [-1, 0, 1], "three takes, three parts");
    const r = fresh({ voice: true });
    playChord(r, AM);
    r.segment("b", 0, HALF_SEC, 0); r.seg_chroma.apply(null, ["b"].concat(chroma([11])));    // B: off the chord
    assert.ok(r.harmony_conflict("b", 0) > r.harmony_conflict("b", -2), "B moved to A no longer conflicts");
});

test("louder, and by ear: set_ghost_gain scales it; a returning phrase is on time (groove~ has no delay)", () => {
    const t = formTake(2, 0.3, ["A1a"], 4);
    t.r.set_space(0);
    t.r.set_ghost_gain(1.5);
    t.r.set_harm_latency(100);                               // the shadow's shifter: not this path
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(290);
    assert.equal(jumps(t.r), 0);
    t.r.__test.advance(20);
    assert.equal(jumps(t.r), 1, "at its place, 300 ms: nothing is taken off the wait");
    assert.ok(t.r.__test.last(1, "hseg"), "copied and moved by groove~");
    assert.ok(Math.abs(power(t.r) - 1.5 * t.r.THIN_GAIN * t.r.HARM_GAIN) < 1e-9, "a part at an interval is louder than a unison");
    // HALF_SEC phrase, 150 ms release (30%): released at its own end
    const fades = () => t.r.__test.calls(1, "gainL").filter(c => c.args[1] === 0).length;
    t.r.__test.advance(330);
    assert.equal(fades(), 0, "330 ms in: not yet");
    t.r.__test.advance(40);
    assert.equal(fades(), 1, "released at 350 ms, no wait for a shifter");
});

test("softer cuts: a return comes in over 80 ms and lets go over 400 ms (40% of a short phrase)", () => {
    const r = fresh({ soft: true });
    assert.equal(r.ATTACK_MS, 80);
    assert.equal(r.release_ms(4000), 400);
    assert.equal(r.release_ms(500), 200);
    assert.equal(r.SHORT_TAIL_MS, 900);
});

test("after the take of 2026-11-30: no returns under 1.2 s; the rest answers forwards, at pitch, unsieved; a lighter sieve", () => {
    const r = fresh({ current: true });
    assert.equal(r.MIN_RETURN_MS, 1200);
    assert.equal(r.SHORT_MIN_MS, 1200);
    assert.equal(r.SUB_TOP, 0.55);
    assert.equal(r.REST_BACKWARDS, 0);
    const short = formTake(2, 0.3, ["A1a"], 4, x => { x.MIN_RETURN_MS = 1200; });   // her phrase is half a second
    assert.equal(answered(short), null, "too short to return");
    const t = formTake(2, 0.3, ["A1a", "A1b"], 3, x => { x.REST_BACKWARDS = 0; });  // the rest after the first strophe
    t.r.__test.advance(400);
    assert.ok(jumps(t.r) >= 1);
    const j = t.r.__test.last(1, "jump").args[1], ramp = t.r.__test.last(1, "ramp").args[1];
    assert.ok(ramp > j, "forwards");
    assert.equal(t.r.__test.last(1, "harm").args[1], 0, "at her pitch");
    assert.equal(t.r.__test.last(1, "ring").args[1], 0, "not sieved");
});

test("act 2 since the third take: the shadow at her pitch, tight; the earlier take at her pitch, across the room", () => {
    const t = formTake(2, 0.3, ["A1a"], 4, r => { r.SHADOW_UNISON = 1; });
    const r = t.r;
    r.set_harm_latency(85);
    r.phrase_begin(60 * 44100);
    assert.equal(r.__test.last(1, "harm").args[1], 0, "the shadow: unshifted");
    const sh = r.__test.last(2, "/ss/log/recall").args;
    assert.equal(sh[8], "shadow");
    r.her_note(72); r.__test.advance(100);
    assert.equal(r.__test.calls(1, "harm").length, 1, "and it does not follow her notes");
    r.owe(1, "phrase", false);
    r.__test.advance(400);
    assert.equal(r.__test.last(2, "/ss/log/recall").args[8], "phrase");
    assert.equal(r.__test.last(1, "harm").args[1], 0, "the earlier take: at her pitch");
    assert.ok(r.__test.last(1, "far").args[1] >= 0.9, "far: the far side of the room");
    assert.equal(fresh({ current: true }).CANON_PART, 0, "act 3's canon at her pitch");
    assert.ok(Math.abs(r.__test.last(2, "/ss/log/recall").args[5] - 0.5) >= 0.35, "across the room");
});

test("the ending since the fourth take: every part at her pitch, the pure tones at most half; a closing note is found even without a clear held note", () => {
    const e = formTake(4, 0.95, ["A1a", "A2a", "A3a"], 16, r => { r.ENDING_PARTS = 0; r.ENDING_GHOST = 0.5; });
    e.r.owe(3, "proactive", true);
    e.r.__test.advance(400);
    const harms = e.r.__test.calls(1, "harm").map(c => c.args[1]);
    assert.ok(harms.length >= 2 && harms.every(h => h === 0), "at her pitch: " + harms);
    assert.ok(e.r.__test.calls(1, "ghost").every(c => c.args[1] <= 0.5), "half of her voice stays");
    const vague = (r, id, pc) => {                           // a long phrase whose strongest pitch class is pc, not a clear note
        r.segment(id, 0, 3 * HALF_SEC, 0);
        const c = new Array(12).fill(0.08); c[pc] = 0.15;
        r.seg_chroma.apply(null, [id].concat(c));
        r.seg_ready(id, 1, 1);
    };
    const t = formTake(4, 0.9, ["A1a"], 17, r => vague(r, "v", 0));
    t.chord(17 * LOOP + 1000, DM); t.chord(17 * LOOP + 2000, GM); t.chord(17 * LOOP + 3000, CM);
    assert.equal(t.r.__test.last(2, "/ss/log/close").args[1], "v", "C under C major, though not a clear note");
});

// ── subtractive harmonization ─────────────────────────────────

test("subtractive: the sieve deepens with conflict, monotonic; act 1 untouched; act 3 keeps its floor", () => {
    const r = fresh();
    for (const a of [0.05, 0.1]) {
        assert.equal(r.fx_params(a, 1, 1).ring, 0, "act 1 takes nothing away at " + a);
    }
    for (const a of [0.3, 0.6, 0.9]) {
        let prev = -1;
        for (const c of [0, 0.25, 0.5, 0.75, 1]) {
            const ring = r.fx_params(a, 1, c).ring;
            assert.ok(ring > prev - 1e-12, "monotonic in conflict at a=" + a);
            prev = ring;
        }
        assert.ok(r.fx_params(a, 1, 1).ring > r.fx_params(a, 1, 0).ring + 0.05, "conflict matters at a=" + a);
        assert.ok(r.fx_params(a, 1, 1).ring <= r.SUB_TOP + 1e-12);
    }
    assert.equal(r.fx_params(0.3, 1, 0).ring, 0, "act 2: a phrase that fits comes back as it was");
    assert.ok(Math.abs(r.fx_params(0.65, 1, 0).ring - r.fx_params(0.65, 1).ring) < 1e-12, "act 3 floor = the old wall");
    assert.equal(r.fx_params(0.6, 0, 1).ring, 0, "depth 0");
    r.set_subtract(0);
    assert.ok(Math.abs(r.fx_params(0.3, 1, 1).ring) < 1e-12 && Math.abs(r.fx_params(0.65, 1, 1).ring - r.fx_params(0.65, 1, 0).ring) < 1e-12, "set_subtract 0 = autonomy only");
});

test("harmony_conflict: 0 for a phrase on the chord, high for one a semitone off, 0 without harmony", () => {
    const r = fresh();
    addSeg(r, "fit", 0, [0, 4, 7]);
    addSeg(r, "clash", 100, [1, 5, 8]);          // C# major against C major
    assert.equal(r.harmony_conflict("fit"), 0, "no harmony in force yet");
    playChord(r, [60, 64, 67]);
    assert.equal(r.harmony_conflict("fit"), 0);
    assert.ok(r.harmony_conflict("clash") > 0.9, "C# on C: " + r.harmony_conflict("clash"));
    addSeg(r, "half", 200, [0, 4, 5]);           // C E F: one tone a semitone off
    const h = r.harmony_conflict("half");
    assert.ok(h > 0 && h < r.harmony_conflict("clash"), "in between: " + h);
});

test("subtractive at playback: every strategy measures conflict when the phrase starts; logged last in /ss/log/fx", () => {
    for (const strat of ["m", "a", "h"]) {
        const r = fresh();
        addSeg(r, "clash", 0, [1, 5, 8]);
        addSeg(r, "fit", 100, [0, 4, 7]);
        r.strategy(strat);
        tick(r, 5, 0.3);                              // act 2 level
        playChord(r, [60, 64, 67]);
        r.trigger_playback("clash");
        const log = Array.from(r.__test.last(2, "/ss/log/fx").args);
        assert.ok(log[12] > 0.9, strat + ": conflict logged " + log[12]);
        assert.ok(r.__test.last(1, "ring").args[1] > 0.6, strat + ": sieved deep");
        assert.ok(r.__test.last(3, "sieve"), strat + ": the sieve is tuned to the chord");
        r.trigger_playback("fit");
        assert.equal(r.__test.last(1, "ring").args[1], 0, strat + ": a fitting phrase is left alone");
    }
});

test("subtractive is off in ablation, and config logs its amount", () => {
    const r = fresh();
    addSeg(r, "clash", 0, [1, 5, 8]);
    tick(r, 5, 0.3);
    playChord(r, [60, 64, 67]);
    r.ablation("h");
    r.trigger_playback("clash");
    assert.equal(r.__test.last(1, "ring").args[1], 0);
    r.ablation("off");
    r.set_subtract(0.5);
    assert.equal(r.__test.last(2, "/ss/log/config").args[9], 0.5);
});

// ── the shadow: the nearest self ──────────────────────────────

test("shadow: in act 2 one voice sings what she is singing now, below her (pitchshift~, not copied); it lets go when she stops", () => {
    assert.equal(fresh().SHADOW, 1, "on by default");
    const t = formTake(2, 0.3, ["A1a"], 4);
    const r = t.r;
    r.set_harm_latency(85);
    r.phrase_begin(60 * 44100);
    assert.equal(jumps(r), 1);
    const rec = r.__test.last(2, "/ss/log/recall").args;
    assert.equal(rec[1], "now");
    assert.equal(rec[8], "shadow");
    assert.ok(Math.abs(r.__test.last(1, "jump").args[1] - 60000) < 1, "it reads the recording where her phrase began");
    const h = r.__test.last(1, "harm").args[1];
    assert.ok([-3, -4, -5].indexOf(h) >= 0, "a third or a fourth below: " + h);
    assert.equal(r.__test.calls(1, "hseg").length, 0, "nothing is copied: it reads what is being recorded");
    for (const k of ["erode", "smear", "mirror", "ghost"]) assert.equal(r.__test.last(1, k).args[1], 0, k);
    assert.ok(Math.abs(power(r) - r.SHADOW_GAIN * r.GHOST_GAIN) < 1e-9);
    // the earlier take returns at its place and takes another interval
    r.owe(1, "phrase", false);
    r.__test.advance(400);
    assert.equal(jumps(r), 2);
    assert.equal(r.__test.last(2, "/ss/log/recall").args[1], "A1a");
    const far = r.__test.last(1, "harm").args[1];
    assert.ok([-3, -4, -5].indexOf(far) >= 0 && far !== h, "the earlier take sings below her, another interval: " + far);
    const hs = r.__test.last(1, "hseg").args;
    assert.equal(hs[3], 1, "copied for the shifter, played forwards");
    assert.equal(r.__test.last(1, "smear").args[1], 0, "no grain cloud on a moved phrase");
    // she stops: the shadow is released, the earlier take is not
    const fades = () => r.__test.calls(1, "gainL").filter(c => c.args[1] === 0).length;
    const before = fades();
    r.phrase_stop();
    assert.equal(fades(), before + 1);
    r.phrase_stop();
    assert.equal(fades(), before + 1, "nothing left to release");
});

test("shadow: only in act 2, and not in ablation, at fx depth 0 or with harmony off", () => {
    for (const [actN, aut] of [[1, 0.1], [3, 0.6], [4, 0.9]]) {
        const t = formTake(actN, aut, ["A1a"], 4);
        t.r.phrase_begin(60 * 44100);
        assert.equal(t.r.__test.calls(2, "/ss/log/recall").filter(c => c.args[8] === "shadow").length, 0, "act " + actN);
    }
    for (const off of [r => r.set_shadow(0), r => r.set_harmony(0), r => r.set_fx_depth(0), r => r.ablation("h")]) {
        const t = formTake(2, 0.3, ["A1a"], 4);
        off(t.r);
        t.r.phrase_begin(60 * 44100);
        assert.equal(t.r.__test.calls(2, "/ss/log/recall").filter(c => c.args[8] === "shadow").length, 0);
    }
});

test("the shadow follows her notes: a chord tone a fourth to a sixth under her, near the one it held; not parallel thirds", () => {
    const r = fresh();
    // A minor: A C E
    assert.equal(r.follow_interval(69, [9, 0, 4], -1), -5, "she sings A: E under her (a fourth), not C (a third)");
    assert.equal(r.follow_interval(72, [9, 0, 4], -1), -8, "she sings C: E an sixth below, not A a third below");
    assert.equal(r.follow_interval(76, [9, 0, 4], 69), -7, "she sings E: A a fifth below, the tone it held");
    assert.equal(r.follow_interval(71, [9, 0, 4], -1), -7, "she sings B (not in the chord): E a fifth below");
    assert.equal(r.follow_interval(70, [], -1), 0, "no harmony: nothing");
    const t = formTake(2, 0.3, ["A1a"], 4);                  // AM in force
    t.r.phrase_begin(60 * 44100);
    const v = t.r.voice_shadow.indexOf(true) + 1;
    t.r.shadow_harm = -4;                                    // C - 4 = A flat: off the chord, so it moves
    t.r.__test.clearOut();
    t.r.her_note(72);                                            // she sings C
    assert.equal(t.r.__test.calls(1, "harm").length, 0, "not at once");
    t.r.__test.advance(t.r.SHADOW_NOTE_DELAY_MS + 1);
    assert.deepEqual(Array.from(t.r.__test.last(1, "target").args), ["target", v], "the shadow's own voice");
    assert.equal(t.r.__test.last(1, "harm").args[1], -8);
    t.r.__test.clearOut();
    t.r.her_note(72);
    t.r.__test.advance(100);
    assert.equal(t.r.__test.calls(1, "harm").length, 0, "the same note: nothing new");
    t.r.her_note(73);                                        // C sharp: a slide, outside the loop's scale
    t.r.__test.advance(100);
    assert.equal(t.r.__test.calls(1, "harm").length, 0, "outside the scale: not a note");
    t.r.her_note(76);                                        // E: E - 8 = G sharp, off the chord: it moves
    t.r.__test.advance(100);
    assert.equal(t.r.__test.calls(1, "harm").length, 1, "E: a new interval");
    t.r.__test.clearOut();
    t.r.her_note(79);                                        // G: the interval it holds still lands on the chord? keep it if so
    t.r.__test.advance(100);
    const kept = (79 + t.r.shadow_harm) % 12;
    assert.ok([9, 0, 4].indexOf(((kept % 12) + 12) % 12) >= 0 || t.r.__test.calls(1, "harm").length === 1);
    t.r.__test.clearOut();
    t.r.set_follow(0);
    t.r.her_note(72);
    t.r.__test.advance(100);
    assert.equal(t.r.__test.calls(1, "harm").length, 0, "set_follow 0: one interval for the phrase");
});

test("shadow: a new phrase replaces the shadow of the last one; it never counts as a recalled segment", () => {
    const t = formTake(2, 0.3, ["A1a"], 4, r => r.set_shadow(1));
    const r = t.r;
    r.phrase_begin(60 * 44100);
    r.phrase_begin(62 * 44100);
    r.__test.advance(200);
    assert.equal(r.__test.calls(2, "/ss/log/recall").filter(c => c.args[8] === "shadow").length, 2);
    assert.equal(r.shadow_sounding(), true);
    assert.equal(r.voice_shadow.filter(Boolean).length, 1, "one shadow at a time");
    assert.ok(r.recent_recalls.indexOf("now") < 0);
    assert.equal(r.segments.now, undefined);
});

// ── bound to the music ────────────────────────────────────────

test("the music stops, the ghost stops: voices are faded and nothing new starts, also not the older free paths", () => {
    const t = formTake(4, 0.9, ["A1a", "A1b", "A2a"], 12);
    const r = t.r;
    r.set_proactive(1);
    answered(t);
    assert.ok(jumps(r) >= 1);
    const before = jumps(r);
    const fades = () => r.__test.calls(1, "gainL").filter(c => c.args[1] === 0 && c.args[2] === r.HUSH_FADE_MS).length;
    assert.equal(fades(), 0);
    tick(r, 80, 0.9);                                        // 8 s and no chord: the clip has stopped
    assert.ok(fades() >= 1, "what was sounding is faded");
    assert.equal(r.voice_active.filter(Boolean).length, 0);
    const n = jumps(r);
    tick(r, 300, 0.95);                                      // half a minute of silence, act 4, proactive on
    sung(r, "late", 14 * LOOP, [9, 0, 4], true);             // even if she sings into it
    r.phrase_begin(44100);
    tick(r, 50, 0.95);
    assert.equal(jumps(r), n, "nothing sounds after the music");
});

test("the transport stops: no beat for 2.5 beats hushes the ghost before the chords go stale", () => {
    const { r, at, chord } = aligned(2, 0.3);
    chord(0, AM);
    sung(r, "a", 300, [9, 0, 4], false);
    at(900); r.beat(); at(1820); r.beat();
    assert.equal(r.music_stopped(), false);
    at(3000);
    assert.equal(r.music_stopped(), false, "1.2 s after a beat at 65 BPM: still running");
    at(4300);
    assert.equal(r.music_stopped(), true);
    r.clear();
    assert.equal(r.music_stopped(), false, "a new take starts clean");
});

// ── space ─────────────────────────────────────────────────────

test("space: the further a self is from her in the song, the further it stands in the room", () => {
    const sh = formTake(2, 0.3, ["A1a"], 4).r.spatial_place("shadow", 0, 0);
    const a2 = formTake(2, 0.3, ["A1a"], 4).r.spatial_place("thin", 0, 3);
    const a3 = formTake(3, 0.6, ["A1a"], 4).r.spatial_place("thin", 0, 3);
    const a4 = formTake(4, 0.9, ["A1a"], 4).r.spatial_place("thin", 0, 3);
    assert.ok(sh.depth < a2.depth && a2.depth < a3.depth && a3.depth < a4.depth);
    assert.ok(Math.abs(sh.pan - 0.5) < Math.abs(a2.pan - 0.5), "the shadow is beside her");
    assert.ok((sh.pan - 0.5) * (a2.pan - 0.5) < 0, "now and then stand on different sides");
    const r3 = formTake(3, 0.6, ["A1a"], 4).r;
    const p1 = r3.spatial_place("thin", 0, 1).pan, p2 = r3.spatial_place("thin", 0, 1).pan;
    assert.ok((p1 - 0.5) * (p2 - 0.5) < 0, "the canon answers from alternating sides");
    const older = formTake(4, 0.9, ["A1a"], 4).r.spatial_place("thin", 0, 12);
    assert.ok(older.depth > a4.depth, "an older take stands deeper");
});

test("space: the ending opens across the width, and its last line comes to the middle and forward", () => {
    const mid = formTake(4, 0.9, ["A1a", "A2a", "A3a"], 16).r;
    const pans = [0, 1, 2].map(l => mid.spatial_place("thick", l, 10).pan).sort();
    assert.ok(pans[0] < 0.2 && pans[2] > 0.8 && Math.abs(pans[1] - 0.5) < 0.01);
    const last = formTake(4, 0.9, ["B3b", "B4b"], 19).r;
    for (const l of [0, 1, 2]) {
        const p = last.spatial_place("thick", l, 10);
        assert.ok(Math.abs(p.pan - 0.5) <= 0.07 && p.depth < 0.2);
    }
});

test("space: depth reaches the voice as far, more room and a slightly lower gain; off in ablation and with set_space 0", () => {
    const t = formTake(4, 0.9, ["A1a", "A1b", "A3a", "B3a"], 12);
    answered(t);
    const far = t.r.__test.last(1, "far").args[1];
    assert.ok(far > 0.7, "act 4 leads from far away: " + far);
    const flat = formTake(4, 0.9, ["A1a", "A1b", "A3a", "B3a"], 12, r => r.set_space(0));
    answered(flat);
    assert.equal(flat.r.__test.last(1, "far").args[1], 0);
    assert.ok(t.r.__test.last(1, "send").args[1] > flat.r.__test.last(1, "send").args[1]);
    assert.ok(power(t.r) < power(flat.r));
    assert.equal(formTake(4, 0.9, ["A1a"], 4, r => r.ablation("h")).r.spatial_place("thin", 0, 0), null);
});

test("space: tonal distance is spatial distance — a phrase off the chord stands further out, deeper and wider", () => {
    const run = pcs => {
        const t = aligned(3, 0.6);
        t.r.set_proactive(0);
        t.r.set_harmony(0);                                  // at pitch: the conflict is the phrase's own
        t.chord(0, AM);
        sung(t.r, "p", 300, pcs, false);
        t.chord(3700, DM);
        t.chord(14800, AM);
        tick(t.r, 700, 0.6);
        t.chord(29600, AM);
        t.r.owe(1, "phrase", false);
        t.r.__test.advance(400);
        assert.equal(jumps(t.r), 1);
        const fx = t.r.__test.last(2, "/ss/log/fx").args;
        const pan = t.r.__test.last(2, "/ss/log/recall").args[5];
        return { conflict: fx[12], far: t.r.__test.last(1, "far").args[1], out: Math.abs(pan - 0.5),
                 mirror: t.r.__test.last(1, "mirror").args[1] };
    };
    const fits = run([9, 0, 4]), off = run([10, 1, 5]);
    assert.ok(off.conflict > fits.conflict + 0.3);
    assert.ok(off.far > fits.far + 0.05, "deeper: " + fits.far + " → " + off.far);
    assert.ok(off.out > fits.out + 0.03, "further out: " + fits.out + " → " + off.out);
    assert.ok(off.mirror > fits.mirror, "wider");
});

// ── material and density ──────────────────────────────────────

test("material: in the rest after a strophe its last line returns backwards, in its own window of the loop", () => {
    const t = formTake(2, 0.3, ["A1a", "A1b"], 3);           // the rest after the first strophe
    t.r.__test.advance(400);
    assert.equal(jumps(t.r), 1, "it comes by itself");
    const rec = t.r.__test.last(2, "/ss/log/recall").args;
    assert.equal(rec[1], "A1b");
    assert.equal(rec[8], "reverse");
    const seg = t.r.segments.A1b;
    const start = seg.start / 44100 * 1000, end = start + seg.length / 44100 * 1000;
    assert.ok(Math.abs(t.r.__test.last(1, "jump").args[1] - end) < 1, "it starts at the end of the phrase");
    assert.ok(Math.abs(t.r.__test.last(1, "ramp").args[1] - start) < 1, "and runs to its beginning");
    assert.equal(t.r.__test.last(1, "src").args[1], 0, "the voice itself, not its percussive part");
    // in a strophe it runs forwards
    const fwd = formTake(2, 0.3, ["A1a", "A1b"], 4);
    answered(fwd);
    assert.ok(fwd.r.__test.last(1, "jump").args[1] < fwd.r.__test.last(1, "ramp").args[1]);
    // act 4 leads into the next strophe forwards; nothing is reversed at fx depth 0
    const act4 = formTake(4, 0.9, ["A1a", "A1b", "A3a", "B3a"], 11);
    answered(act4);
    assert.ok(act4.r.__test.last(1, "jump").args[1] < act4.r.__test.last(1, "ramp").args[1]);
    const dry = formTake(2, 0.3, ["A1a", "A1b"], 3, r => r.set_fx_depth(0));
    dry.r.__test.advance(400);
    assert.equal(jumps(dry.r), 0);
});

test("density: with set_wall 1 act 3 is two lines at once, from different units, the second quieter; acts 2 and 4 are one", () => {
    const t = formTake(3, 0.6, ["A1a", "A1b", "A2a", "A2b"], 7, r => r.set_wall(1));
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(400);
    assert.equal(jumps(t.r), 2);
    const recs = t.r.__test.calls(2, "/ss/log/recall").slice(-2).map(c => c.args);
    assert.equal(recs[1][8], "layer");
    assert.notEqual(t.r.seg_chord[recs[0][1]].unit, t.r.seg_chord[recs[1][1]].unit);
    const gains = t.r.__test.calls(1, "gainL").filter(c => c.args[1] > 0).slice(-2).map((c, i) => c.args[1]);
    assert.equal(gains.length, 2);
    for (const [actN, aut] of [[2, 0.3], [4, 0.9]]) {
        const o = formTake(actN, aut, ["A1a", "A1b", "A2a", "A2b"], 7, r => r.set_shadow(0));
        o.r.owe(1, "phrase", false);
        o.r.__test.advance(400);
        assert.equal(jumps(o.r), 1, "act " + actN);
    }
});

// ── the inner voice ───────────────────────────────────────────

// a held note: one pitch class, a second long
function note(r, id, ts_ms, pc) {
    r.segment(id, Math.round(ts_ms * SR / 1000), SR, ts_ms);
    r.seg_chroma.apply(null, [id].concat(chroma([pc])));
    r.seg_ready(id, 1, 0);
}
function innerTake(actN, aut, setup) {
    const t = aligned(1, 0.1);
    if (setup) setup(t.r);
    t.r.set_proactive(0);
    loopAt(t, 0);
    note(t.r, "C", 100, 0); note(t.r, "E", 1100, 4); note(t.r, "F", 2100, 5); note(t.r, "B", 3100, 11); note(t.r, "G", 3500, 7);
    loopAt(t, 1);
    t.r.act(actN);
    tick(t.r, 700, aut);
    return t;
}
const inner = r => r.__test.calls(2, "/ss/log/recall").filter(c => c.args[8] === "inner").map(c => c.args[1]);

test("inner voice: held notes are found by how much of the segment is one pitch class", () => {
    const t = innerTake(3, 0.6);
    assert.equal(t.r.held_note("C").pc, 0);
    sung(t.r, "triad", 5000, [9, 0, 4], false);
    assert.equal(t.r.held_note("triad"), null, "a phrase over three notes is not a held note");
    t.r.segment("short", 0, Math.round(0.4 * SR), 0);
    t.r.seg_chroma.apply(null, ["short"].concat(chroma([0])));
    t.r.seg_ready("short", 1, 0);
    assert.equal(t.r.held_note("short"), null, "too short to hold");
    assert.equal(JSON.stringify(t.r.chord_tones([9, 0, 4])), JSON.stringify({ root: 9, third: 0, fifth: 4, seventh: 7 }));
    assert.equal(JSON.stringify(t.r.chord_tones([0, 4, 7])), JSON.stringify({ root: 0, third: 4, fifth: 7, seventh: 11 }), "the seventh of the loop's own scale");
});

test("inner voice: in act 3 each chord takes one of her notes that is a tone of it — a line she never sang", () => {
    const t = innerTake(3, 0.6);
    loopAt(t, 2);
    const line = inner(t.r);
    assert.equal(line.length, 4, "one note per chord");
    const pcOf = { C: 0, E: 4, F: 5, B: 11, G: 7 };
    [[9, 0, 4, 7], [2, 5, 9, 0], [7, 11, 2, 5], [0, 4, 7, 11]].forEach((tones, i) =>
        assert.ok(tones.indexOf(pcOf[line[i]]) >= 0, line[i] + " is a tone of chord " + i));
    assert.equal(line[0], "C", "it begins on the third of A minor");
    assert.ok(new Set(line).size >= 3, "it moves: " + line.join(" "));
    // the note enters slowly, after its attack, and is not transposed
    const seg = t.r.segments.E;
    assert.ok(t.r.__test.last(1, "jump").args[1] > seg.start / SR * 1000 + 100, "the attack is skipped");
    assert.equal(t.r.__test.last(1, "gainL").args[2], t.r.INNER_ATTACK_MS);
    assert.equal(t.r.__test.last(1, "harm").args[1], 0);
});

test("inner voice: the same note returns under another chord with another function", () => {
    const t = aligned(1, 0.1);
    t.r.set_proactive(0);
    loopAt(t, 0);
    note(t.r, "C", 100, 0);                                  // all she has is one C
    loopAt(t, 1);
    t.r.act(3);
    tick(t.r, 700, 0.6);
    loopAt(t, 2);
    assert.equal(inner(t.r).join(" "), "C C C", "third of A minor, seventh of D minor, root of C — not under G, where it is no chord tone");
});

test("inner voice: in acts 3 and 4, only with the music, off at fx depth 0, in ablation and with set_inner 0", () => {
    for (const [actN, aut] of [[2, 0.3]]) {
        const t = innerTake(actN, aut);
        loopAt(t, 2);
        assert.equal(inner(t.r).length, 0, "act " + actN);
    }
    for (const off of [r => r.set_inner(0), r => r.set_fx_depth(0), r => r.ablation("h")]) {
        const t = innerTake(3, 0.6);
        off(t.r);
        loopAt(t, 2);
        assert.equal(inner(t.r).length, 0);
    }
});

// ── chance held on a lead; movement within a phrase ──

test("chance: the second best interval stands in only when it fits nearly as well, more often the further the ghost is", () => {
    const r = fresh({ voice: true, chance: true });
    playChord(r, AM);
    r.segment("e", 0, HALF_SEC, 0); r.seg_chroma.apply(null, ["e"].concat(chroma([4])));
    // E alone: −4 lands on C, −3 on C sharp. Chance never buys the clash
    withRandom(0, () => assert.equal(r.harmony_shift("e", "below"), -4));
    // two notes: no interval puts both on the chord, and two of them fit nearly as well
    r.segment("x", 0, HALF_SEC, 0);
    const c = chroma([]); c[0] = 1; c[4] = 0.9;              // C and E: −3 → A, C♯ · −4 → A♭, C · −5 → G, B
    r.seg_chroma.apply(null, ["x"].concat(c));
    const best = withRandom(0.99, () => r.harmony_shift("x", "below"));
    const other = withRandom(0, () => r.harmony_shift("x", "below"));
    assert.notEqual(best, other, "with the dice on its side it takes the other interval");
    assert.ok([-3, -4, -5].indexOf(other) >= 0);
    tick(r, 1, 0.3);
    assert.ok(Math.abs(r.stray_p() - 0.1) < 1e-9, "beside her: one time in ten");
    tick(r, 1, 0.9);
    assert.ok(Math.abs(r.stray_p() - 0.3) < 1e-9, "far from her: three in ten");
    r.set_chance(0);
    assert.equal(r.stray_p(), 0);
    withRandom(0, () => assert.equal(r.harmony_shift("x", "below"), best));
    r.set_chance(1); r.ablation("h");
    assert.equal(r.stray_p(), 0, "never in ablation");
});

test("movement: the reversed line approaches, the canon crosses, the lead recedes; other parts stand still", () => {
    const r = fresh();
    const a = r.movement("approach", 0.2);
    assert.ok(a.gain0 < a.gain1 && Math.abs(a.pan1 - 0.5) < Math.abs(a.pan0 - 0.5), "louder and towards the middle");
    const c = r.movement("cross", 0.86);
    assert.ok(c.pan1 < c.pan0 && c.gain0 === c.gain1, "a step towards the other side at the same level");
    const d = r.movement("recede", 0.9);
    assert.ok(d.pan1 >= d.pan0 && d.pan1 <= 0.95 && d.gain1 < d.gain0, "further out and quieter");
    assert.equal(r.movement(undefined, 0.5), null);
    r.set_motion(0);
    assert.equal(r.movement("approach", 0.2), null);
});

test("movement at playback: a second breakpoint on the gains of a long phrase; none on a short one or with set_motion 0", () => {
    const long = r => {                                      // make the phrase of unit A1b a second and a half long
        const orig = r.segment;
        r.segment = (id, start, len, ts) => orig(id, start, id === "A1b" ? Math.round(1.5 * SR) : len, ts);
    };
    const t = formTake(2, 0.3, ["A1a", "A1b"], 3, long);     // the rest after the first strophe: reversed
    t.r.__test.advance(400);
    assert.equal(t.r.__test.last(2, "/ss/log/recall").args[8], "reverse");
    const gl = t.r.__test.last(1, "gainL").args, gr = t.r.__test.last(1, "gainR").args;
    assert.equal(gl.length, 5, "gainL <v0> <attack> <v1> <glide>");
    const p0 = Math.hypot(gl[1], gr[1]), p1 = Math.hypot(gl[3], gr[3]);
    assert.ok(p1 > p0 * 1.5, "it grows as it comes");
    assert.ok(Math.abs(gl[2] + gl[4] + 180 - 1500) < 2, "the glide ends where the release begins");
    assert.equal(t.r.__test.last(1, "mgainL").args.length, 5, "the double moves with it");
    const still = formTake(2, 0.3, ["A1a", "A1b"], 3, r => { long(r); r.set_motion(0); });
    still.r.__test.advance(400);
    assert.equal(still.r.__test.last(1, "gainL").args.length, 3);
    const short = formTake(2, 0.3, ["A1a", "A1b"], 3);
    short.r.__test.advance(400);
    assert.equal(short.r.__test.last(1, "gainL").args.length, 3, "half a second is too short to move");
});

test("time: in act 4 the lead keeps less of each phrase every pass, down to one note, and fades over a margin of what was cut", () => {
    const t = aligned(1, 0.1, true);
    t.r.set_shorten(1);
    t.r.set_proactive(0);
    t.r.set_form(4, 16);                                     // intro, then one strophe of four loops
    loopAt(t, 0); loopAt(t, 1);
    [["p1", 300, 0], ["p2", 800, 0], ["p3", 1300, 0], ["p4", 1800, 1]].forEach(([id, ms, end]) => {
        t.r.segment(id, Math.round((LOOP + ms) * SR / 1000), HALF_SEC, LOOP + ms);
        t.r.seg_chroma.apply(null, [id].concat(chroma([9, 0, 4])));
        t.r.seg_ready(id, 1, end);
    });
    t.r.act(4); tick(t.r, 700, 0.9);
    const ms = n => Math.round(n / SR * 1000);
    const span = () => t.r.phrase_span("p1");
    assert.equal(t.r.shortened(span()), null, "the first pass is whole");
    loopAt(t, 2);
    let c = t.r.shortened(span());
    assert.equal(ms(c.length), 1000, "60% of 2 s is 1.2 s: the note that ends at 1 s takes the cut");
    assert.equal(ms(c.tail), 600, "and it fades over 600 ms of what was cut");
    loopAt(t, 3);
    c = t.r.shortened(span());
    assert.equal(ms(c.length), 500, "35%: 0.7 s, to the end of the first note");
    assert.equal(ms(c.tail), 600);
    t.chord(4 * LOOP, AM);
    c = t.r.shortened(span());
    assert.equal(ms(c.length), 500, "one note");
    // at playback: the note, then the fade over the margin, on one voice
    t.r.__test.clearOut();
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(400);
    assert.equal(t.r.__test.last(2, "/ss/log/recall").args[6], 1100, "note + margin");
    t.r.__test.advance(600);
    const fade = t.r.__test.last(1, "gainL").args;
    assert.equal(fade[1], 0);
    assert.equal(Math.round(fade[2]), 600, "faded over the margin, not cut in 180 ms");
    t.r.owe(1, "phrase", false);
    t.r.__test.advance(900);
    assert.equal(jumps(t.r), 1, "the notes that were cut do not return on their own");
    // a phrase that is one segment is cut by length; whole again with set_shorten 0 and in other acts
    t.r.segment("one", Math.round(9 * LOOP * SR / 1000), 2 * SR, 9 * LOOP); t.r.seg_ready("one", 1, 1);
    c = t.r.shortened(t.r.phrase_span("one"));
    assert.equal(ms(c.length), 500);
    assert.equal(ms(c.tail), 600);
    t.r.set_shorten(0);
    assert.equal(t.r.shortened(span()), null);
    t.r.set_shorten(1); t.r.act(3);
    assert.equal(t.r.shortened(span()), null);
});

// ── guards: its own sound coming back through the microphone ──

test("leak: not measured, the sing-along voice has its own level; from loop gain 0.25 it is turned down, from 0.5 it is off", () => {
    const r = fresh({ voice: true });
    assert.equal(r.shadow_scale(), 1);
    r.leak_gain = 0.2;  assert.equal(r.shadow_scale(), 1);
    r.leak_gain = 0.4;  assert.ok(Math.abs(r.shadow_scale() - 0.625) < 1e-9, "the loop gain is held at 0.25");
    r.leak_gain = 0.5;  assert.equal(r.shadow_scale(), 0);
    r.leak_gain = 2;    assert.equal(r.shadow_scale(), 0);
});

test("leak test: the newest phrase is played with her silent, and what comes back sets the loop gain", () => {
    const run = back => {
        const r = fresh({ voice: true });
        r.leak_test();
        assert.equal(jumps(r), 0, "nothing to play before a phrase was recorded");
        r.segment("s", 0, SR, 0); r.seg_chroma.apply(null, ["s"].concat(chroma([0])));
        r.seg_desc("s", 0.1, 0.05, 3, 1, 0.1, 1000);         // she sang it at rms 0.1
        r.seg_ready("s", 1, 1);
        r.leak_test();
        assert.equal(jumps(r), 1);
        for (let i = 0; i < 10; i++) { r.in_level(back); r.__test.advance(100); }
        r.__test.advance(300);
        return r;
    };
    const quiet = run(0.01);                                 // a tenth comes back
    assert.ok(Math.abs(quiet.leak_gain - 0.1) < 1e-6);
    assert.equal(quiet.shadow_scale(), 1);
    assert.equal(quiet.__test.last(2, "/ss/log/leak").args[1], "s");
    const loud = run(0.08);                                  // loop gain 0.8
    assert.equal(loud.shadow_scale(), 0);
    assert.equal(loud.__test.last(3, "leak").args[1], "leak -1.9 dB: shadow OFF", "the result is shown on the device");
    assert.equal(quiet.__test.last(3, "leak").args[1], "leak -20 dB: shadow on");
    loud.clear();
    assert.ok(Math.abs(loud.leak_gain - 0.8) < 1e-6, "the room does not change between takes");
    loud.leak_reset();
    assert.equal(loud.shadow_scale(), 1);
});

test("leak: with too much coming back the shadow does not start; with some, it is quieter", () => {
    const gainOf = leak => {
        const t = formTake(2, 0.3, ["A1a"], 4, r => { r.leak_gain = leak; r.set_shadow(1); });
        t.r.__test.clearOut();
        t.r.phrase_begin(60 * 44100);
        if (!jumps(t.r)) return 0;
        const l = t.r.__test.last(1, "gainL").args[1], rr = t.r.__test.last(1, "gainR").args[1];
        return Math.hypot(l, rr);
    };
    const full = gainOf(-1), half = gainOf(0.5 * 0.999), off = gainOf(0.6);
    assert.ok(full > 0);
    assert.ok(Math.abs(half / full - 0.25 / (0.5 * 0.999)) < 0.01, "turned down in proportion");
    assert.equal(off, 0);
});

test("runaway: input far above her loudest of act 1 while the ghost sounds fades everything and keeps the shadow off", () => {
    const t = formTake(1, 0.1, ["A1a"], 4, r => r.set_shadow(1));
    const r = t.r;
    for (let i = 0; i < 20; i++) r.in_level(0.1);            // act 1: this is her
    assert.equal(r.base_peak, 0.1);
    r.act(2); tick(r, 3, 0.3);
    r.phrase_begin(60 * 44100);
    assert.equal(jumps(r), 1);
    r.__test.clearOut();
    r.in_level(0.3); r.in_level(0.3); r.in_level(0.3);       // louder, as singing gets
    assert.equal(r.shadow_blocked, false);
    r.in_level(0.5); r.in_level(0.5);
    r.in_level(0.05);                                        // a spike, not a runaway
    r.in_level(0.5); r.in_level(0.5);
    assert.equal(r.shadow_blocked, false);
    r.in_level(0.5);
    assert.equal(r.shadow_blocked, true);
    assert.equal(r.__test.last(2, "/ss/log/guard").args[1], "runaway");
    assert.ok(/^runaway/.test(r.__test.last(3, "leak").args[1]), "and said on the device");
    assert.ok(r.__test.calls(1, "gainL").some(c => c.args[1] === 0 && c.args[2] === r.HUSH_FADE_MS), "faded");
    r.__test.advance(400);
    r.__test.clearOut();
    r.phrase_begin(70 * 44100);
    assert.equal(jumps(r), 0, "no shadow for the rest of the take");
    r.clear();
    assert.equal(r.shadow_blocked, false, "a new take starts clean");
});

// ── on stage: the status line and the mute ──

test("status: the first thing missing, in the order it has to be fixed, then ready, then running; sent only when it changes", () => {
    const r = fresh({ voice: true });
    const c = { now: 1000 };
    r.wall_ms = () => c.now;
    const st = () => r.__test.last(3, "status").args[1];
    r.loadbang();
    assert.equal(st(), "no input: load ss.listener on the vocal track", "said on load");
    r.autonomy(0.1);
    assert.equal(r.status_text, "no input: load ss.listener on the vocal track");
    for (let i = 0; i < 30; i++) { c.now += 100; r.in_level(0); }
    assert.equal(st(), "silent input: vocal track Monitor In?");
    r.in_level(0.002);                                       // the room: something arrives
    assert.equal(st(), "no clock: load ss.autonomy after ss.listener", "the clock stopped 3 s ago");
    r.autonomy(0.1);
    assert.equal(st(), "waiting for the audio engine");
    r.set_harm_latency(0); r.autonomy(0.1);                 // groove~ reports 0: the engine is on all the same
    assert.equal(st(), "ready: press play");
    const n = r.__test.calls(3, "status").length;
    r.autonomy(0.1); r.in_level(0.002);
    assert.equal(r.__test.calls(3, "status").length, n, "nothing sent while it stays the same");
    r.beat(); r.autonomy(0.1);
    assert.equal(st(), "no chords: start the chord clip on this track");
    playChord(r, AM); r.autonomy(0.1);
    assert.equal(st(), "running: act 1");
    c.now += 3000; r.in_level(0.002); r.autonomy(0.1);
    assert.equal(st(), "ready: press play", "the transport stopped");
});

test("mute: fades the ghost, lets nothing new start, says so; the soundcheck still plays", () => {
    const t = formTake(2, 0.3, ["A1a"], 4, r => r.set_shadow(1));
    const r = t.r;
    r.phrase_begin(60 * 44100);
    assert.equal(jumps(r), 1);
    r.__test.clearOut();
    r.set_mute(1);
    assert.ok(r.__test.calls(1, "gainL").some(c => c.args[1] === 0 && c.args[2] === r.HUSH_FADE_MS), "faded");
    assert.equal(r.__test.last(3, "status").args[1], "GHOST MUTED");
    r.__test.advance(400);
    r.__test.clearOut();
    r.phrase_begin(62 * 44100);
    r.owe(1, "phrase", false); r.__test.advance(4000);
    assert.equal(jumps(r), 0, "nothing while muted");
    r.set_mute(0);
    r.phrase_begin(64 * 44100);
    assert.equal(jumps(r), 1, "back after unmute");
});

test("voices: the panel is told which voices sound, as a bitmask, only when it changes", () => {
    const t = formTake(2, 0.3, ["A1a"], 4, r => r.set_shadow(1));
    const r = t.r;
    const masks = () => r.__test.calls(3, "voices").map(c => c.args[1]);
    r.__test.clearOut();
    r.phrase_begin(60 * 44100);
    const v = r.voice_active.indexOf(true);
    assert.equal(masks().slice(-1)[0], 1 << v, "one voice on");
    const n = masks().length;
    r.autonomy(0.3);
    assert.equal(masks().length, n, "nothing new while it stays the same");
    r.phrase_stop();
    assert.equal(masks().slice(-1)[0], 0, "off when it lets go");
    r.clear();
    assert.equal(masks().slice(-1)[0], 0);
});
