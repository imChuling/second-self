"use strict";
const { test } = require("node:test");
const assert = require("node:assert/strict");
const { load } = require("./load");

function fresh() {
    const a = load("ss_autonomy_logic.js");
    a.loadbang();
    a.__test.clearOut();
    return a;
}
function ticks(a, n, density) {
    for (let i = 0; i < n; i++) {
        if (density !== undefined) a.density(density);
        a.tick();
    }
}
function lastAutonomy(a) { return a.__test.last(0).args[0]; }

test("act baselines and ranges", () => {
    const a = fresh();
    ticks(a, 1);
    assert.equal(lastAutonomy(a), 0.10);
    a.act(3); ticks(a, 1);
    assert.equal(lastAutonomy(a), 0.60);
    assert.equal(a.__test.last(1).args[0], 3);
    assert.deepEqual(a.__test.last(2, "/ss/act").args, ["/ss/act", 3, "Wall"]);
});

test("sustained silence raises autonomy, clamped to the act range", () => {
    const a = fresh();
    a.set_auto_act(0);
    ticks(a, 100, 0.0);                      // 10s silence -> full +0.20 offset
    assert.equal(lastAutonomy(a), 0.20);     // act 1 max, not 0.30
});

test("dense singing lowers autonomy", () => {
    const a = fresh();
    a.set_auto_act(0);
    a.act(2);
    ticks(a, 20, 1.0);
    assert.equal(lastAutonomy(a), 0.15);     // 0.30 - 0.15
});

test("dynamics normalization is gain-invariant and neutral on silence", () => {
    const loud = fresh(), quiet = fresh();
    [0.1, 0.05, 0.1].forEach(v => loud.dynamics(v));
    [0.01, 0.005, 0.01].forEach(v => quiet.dynamics(v));
    assert.ok(Math.abs(loud.dynamics_level - quiet.dynamics_level) < 1e-9);
    assert.equal(loud.dynamics_level, 1);
    const silent = fresh();
    silent.dynamics(0);
    assert.equal(silent.dynamics_level, 0.5);
});

test("1→2 fires after 6 onsets and 44s, not before", () => {
    const a = fresh();
    for (let i = 0; i < 5; i++) a.onset_notify(i + 1);
    ticks(a, 450, 0.5);                      // 45s with only 5 onsets
    assert.equal(a.current_act, 1);
    a.onset_notify(6);
    ticks(a, 1, 0.5);
    assert.equal(a.current_act, 2);
    assert.deepEqual(a.__test.last(2, "/ss/log/act").args.slice(0, 3), ["/ss/log/act", 1, 2]);
});

test("1→2 needs 44s even with enough onsets", () => {
    const a = fresh();                       // loadbang already ticked once (elapsed = 100)
    for (let i = 0; i < 10; i++) a.onset_notify(i + 1);
    ticks(a, 438, 0.5);                      // elapsed = 43.9s
    assert.equal(a.current_act, 1);
    ticks(a, 1, 0.5);                        // 44.0s
    assert.equal(a.current_act, 2);
});

test("2→3 needs both density and dynamics above threshold", () => {
    const a = fresh();
    a.act(2);
    ticks(a, 890, 0.6);                      // 89s dense, dynamics neutral 0.5
    assert.equal(a.current_act, 2);
    for (let i = 0; i < 5; i++) a.dynamics(0.3);   // loudest so far -> level 1.0
    ticks(a, 1, 0.6);
    assert.equal(a.current_act, 3);
});

test("3→4 respects the 8s cooldown after a manual act change", () => {
    const a = fresh();
    a.set_auto_act(0);
    ticks(a, 1650, 0.0);                     // 165s of silence -> silence_ratio ~ 1
    a.set_auto_act(1);
    a.act(3);                                // manual override at 165s
    ticks(a, 79, 0.0);                       // 7.9s later
    assert.equal(a.current_act, 3);
    ticks(a, 1, 0.0);
    assert.equal(a.current_act, 4);
});

test("transitions are forward-only and can be disabled", () => {
    const a = fresh();
    a.act(4);
    for (let i = 0; i < 20; i++) a.onset_notify(i);
    ticks(a, 300, 0.9);
    assert.equal(a.current_act, 4);
    const b = fresh();
    b.set_auto_act(0);
    for (let i = 0; i < 20; i++) b.onset_notify(i);
    ticks(b, 300, 0.5);
    assert.equal(b.current_act, 1);
});

test("set_threshold retunes a transition at runtime", () => {
    const a = fresh();
    a.set_threshold("to_2", "min_onsets", 2);
    a.set_threshold("to_2", "min_elapsed_ms", 1000);
    a.onset_notify(1); a.onset_notify(2);
    ticks(a, 81, 0.5);                       // past 8s cooldown + 1s
    assert.equal(a.current_act, 2);
});

test("vocal density is the share of time with voice, whatever the mic gain", () => {
    const quiet = fresh(), loud = fresh();
    quiet.set_auto_act(0); loud.set_auto_act(0);
    for (let i = 0; i < 20; i++) {
        quiet.density(i % 2 ? 0.03 : 0.0);   // -30 dBFS peaks, half the time
        loud.density(i % 2 ? 0.9 : 0.0);
    }
    assert.equal(quiet.vocal_density, 0.5);
    assert.equal(loud.vocal_density, 0.5);
});

test("a quiet singer can reach act 3", () => {
    const a = fresh();
    a.act(2);
    for (let i = 0; i < 5; i++) a.dynamics(0.02);
    ticks(a, 891, 0.05);                     // 89s of soft continuous singing
    assert.equal(a.current_act, 3);
});

test("clear: a new take restarts the arc and every clock", () => {
    const a = fresh();
    a.set_auto_act(0);
    ticks(a, 1200, 0.0);                     // device sat loaded for 2 minutes
    for (let i = 0; i < 9; i++) a.onset_notify(i + 1);
    a.act(4);
    a.set_auto_act(1);
    a.__test.clearOut();
    a.clear();
    assert.equal(a.current_act, 1);
    assert.equal(a.__test.last(1).args[0], 1, "recall is told");
    assert.equal(a.elapsed_ms, 0);
    assert.equal(a.total_silence_ms, 0);
    assert.equal(a.onset_count, 0);
    for (let i = 0; i < 6; i++) a.onset_notify(i + 1);
    ticks(a, 439, 0.5);
    assert.equal(a.current_act, 1, "44s are counted from the take, not from loading");
    ticks(a, 1, 0.5);
    assert.equal(a.current_act, 2);
});

test("clear in act 1 still re-announces the act", () => {
    const a = fresh();
    a.__test.clearOut();
    a.clear();
    assert.equal(a.__test.last(1).args[0], 1);
});

test("silence is relative: a quiet mic still counts as singing; steady leakage counts as silence", () => {
    const a = fresh();
    for (let i = 0; i < 80; i++) a.density(0.0003);          // a quiet room, 8 s
    for (let i = 0; i < 20; i++) a.density(0.006);           // she sings into a weak built-in mic
    assert.ok(a.vocal_density > 0.9, "quiet singing is singing: " + a.vocal_density);
    assert.equal(a.silence_ms, 0);
    const b = fresh();
    for (let i = 0; i < 20; i++) b.density(0.3);             // she sang loud
    for (let i = 0; i < 120; i++) b.density(0.01);           // then only accompaniment leaking in
    assert.ok(b.vocal_density < 0.1, "leakage is not singing: " + b.vocal_density);
    assert.ok(b.silence_ms >= 2000);
});
