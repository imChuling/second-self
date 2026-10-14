/*
    ss_memory_logic.js — Second Self Memory Manager

    Three-layer buffer organization:
        Origin:    first 30s of performance (fixed, never evicted)
        Recent:    5-60s ago (active working memory)
        Immediate: 0-5s ago (too fresh for harmony recall, used for mirror/echo)

    Lives inside ss.memory.maxpat as [js ss_memory_logic.js].

    Inlets:
        0 — messages:
            segment <id> <start> <length> <timestamp_ms>   (from ss.listener)
            act <1-4>                                        (from ss.autonomy)
            autonomy <0.-1.>                                 (from ss.autonomy)
            tick                                             (periodic update)
            seg_chroma / seg_desc / onset_notify             (shared ss_segment bus — ignored here)

    Outlets:
        0 — available <n>
        1 — layers <origin> <recent> <immediate> <old>
        2 — to OSC: /ss/memory/*
*/

autowatch = 1;
inlets  = 1;
outlets = 3;

// ── configuration ──────────────────────────────────────────────

var ORIGIN_DURATION_MS   = 30000;   // first 30 seconds
var IMMEDIATE_WINDOW_MS  = 5000;    // last 5 seconds
var RECENT_MAX_AGE_MS    = 60000;   // 60 seconds ago
var MAX_RECENT_SEGMENTS  = 80;      // eviction threshold
var TICK_INTERVAL_MS     = 500;     // metro period — must match Max metro

// ── state ──────────────────────────────────────────────────────

var all_segments  = [];    // { id, start, length, timestamp_ms, layer }
var elapsed_ms    = 0;     // performance elapsed time
var current_act   = 1;
var autonomy_level = 0.0;
var first_seg_ts  = -1;    // timestamp of first segment (for clock sync)

// ── segment registration ──────────────────────────────────────

function segment(id, start, length, ts_ms) {
    if (first_seg_ts < 0) {
        first_seg_ts = ts_ms;
        elapsed_ms = 0;
    }
    all_segments.push({
        id:           id,
        start:        start,
        length:       length,
        timestamp_ms: ts_ms - first_seg_ts,
        layer:        "immediate"
    });
}

// The ss_segment bus also carries these; memory does not use them.
// Empty handlers keep Max from logging "no function" errors.
function seg_chroma()   {}
function seg_desc()     {}
function onset_notify() {}

// ── periodic update ────────────────────────────────────────────

function act(n)       { current_act = Math.max(1, Math.min(4, n)); }
function autonomy(v)  { autonomy_level = v; }

function tick() {
    elapsed_ms += TICK_INTERVAL_MS;
    // reclassify all segments by age
    var origin_count    = 0;
    var recent_count    = 0;
    var immediate_count = 0;
    var available       = [];

    for (var i = 0; i < all_segments.length; i++) {
        var seg = all_segments[i];
        var age = elapsed_ms - seg.timestamp_ms;

        if (age < IMMEDIATE_WINDOW_MS) {
            seg.layer = "immediate";
            immediate_count++;
            if (current_act <= 2) {
                available.push(seg.id);
            }
        } else if (seg.timestamp_ms <= ORIGIN_DURATION_MS) {
            seg.layer = "origin";
            origin_count++;
            if (current_act >= 2) {
                available.push(seg.id);
            }
        } else if (age < RECENT_MAX_AGE_MS) {
            seg.layer = "recent";
            recent_count++;
            available.push(seg.id);
        } else {
            seg.layer = "old";
            // old segments available at higher autonomy
            if (autonomy_level > 0.4) {
                available.push(seg.id);
            }
        }
    }

    // eviction: if recent layer is too full, remove oldest recent
    if (recent_count > MAX_RECENT_SEGMENTS) {
        evict_oldest_recent(recent_count - MAX_RECENT_SEGMENTS);
    }

    // output
    outlet(0, "available", available.length);
    outlet(1, "layers", origin_count, recent_count, immediate_count, all_segments.length - origin_count - recent_count - immediate_count);
    outlet(2, "/ss/memory/layers", origin_count, recent_count, immediate_count);
    outlet(2, "/ss/memory/total", all_segments.length);
    outlet(2, "/ss/memory/available", available.length);
    outlet(2, "/ss/log/memory", elapsed_ms, current_act, autonomy_level, origin_count, recent_count, immediate_count, available.length);
}

function evict_oldest_recent(n) {
    var kept = [];
    var evicted = 0;
    for (var i = 0; i < all_segments.length; i++) {
        if (evicted < n && all_segments[i].layer === "recent") {
            evicted++;
        } else {
            kept.push(all_segments[i]);
        }
    }
    all_segments = kept;
}

// ── utilities ──────────────────────────────────────────────────

function clear() {
    all_segments  = [];
    elapsed_ms    = 0;
    first_seg_ts  = -1;
    current_act   = 1;
    autonomy_level = 0.0;
    post("ss.memory: cleared\n");
}

function get_counts() {
    tick();
}

function loadbang() {
    post("ss.memory: ready\n");
}
