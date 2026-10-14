/*
    ss_memory_logic.js — Second Self Memory Manager

    Three-layer buffer organization with topology graph:
        Origin:    first 30s of performance (fixed, never evicted)
        Recent:    5-60s ago (active working memory)
        Immediate: 0-5s ago (too fresh for harmony recall, used for mirror/echo)

    Memory topology: a TIV distance graph between segments enables
    "associative jumps" — at high autonomy, recall can follow graph
    edges to harmonically distant segments, creating genuine
    anti-looper behavior (cf. 物化, wuhua — transformation).

    Lives inside ss.memory.maxpat as [js ss_memory_logic.js].

    Inlets:
        0 — messages:
            segment <id> <start> <length> <timestamp_ms>   (from ss.listener)
            seg_chroma <id> <c0..c11>                        (from ss.listener)
            seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur>
            act <1-4>                                        (from ss.autonomy)
            autonomy <0.-1.>                                 (from ss.autonomy)
            tick                                             (periodic update)

    Outlets:
        0 — available_ids, associative: assoc <from_id> <to_id> <distance>
        1 — layer_counts: origin <n> recent <n> immediate <n>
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

// ── topology graph ────────────────────────────────────────────
// TIV-based distance graph for associative jumps.
// seg_tivs[id] = [12 TIV values] for computing pairwise distances.
// topo_edges[id] = [{ target, distance }] sorted by distance descending.
// At high autonomy, recall requests an "associative jump" from a
// given segment to its most distant available neighbor.

var seg_tivs   = {};       // { id: [12 floats] }
var seg_descs  = {};       // { id: { rms, zcr, crest, entropy, flux, dur_ms } }
var topo_edges = {};       // { id: [{ target, distance }] }
var TOPO_MAX_EDGES = 8;    // keep top-N most distant neighbors per segment
var TWO_PI_OVER_12 = 2 * Math.PI / 12;
var TIV_WEIGHTS = [3, 8, 11.5, 15, 14.5, 7.5];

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

// ── chroma / descriptor receivers ─────────────────────────────

function chroma_to_tiv(chroma) {
    var total = 0;
    var i, k, n;
    for (i = 0; i < 12; i++) total += chroma[i];
    if (total <= 0) {
        var zeros = [];
        for (i = 0; i < 12; i++) zeros.push(0);
        return zeros;
    }
    var norm = [];
    for (i = 0; i < 12; i++) norm.push(chroma[i] / total);
    var tiv = [];
    for (k = 1; k <= 6; k++) {
        var re = 0;
        var im = 0;
        for (n = 0; n < 12; n++) {
            var angle = TWO_PI_OVER_12 * k * n;
            re += norm[n] * Math.cos(angle);
            im -= norm[n] * Math.sin(angle);
        }
        var w = TIV_WEIGHTS[k - 1];
        tiv.push(re * w);
        tiv.push(im * w);
    }
    return tiv;
}

function tiv_distance(a, b) {
    var dist = 0;
    for (var i = 0; i < 12; i++) {
        var d = a[i] - b[i];
        dist += d * d;
    }
    return Math.sqrt(dist);
}

function seg_chroma() {
    var args = arrayfromargs(arguments);
    if (args.length < 13) return;
    var id = args[0];
    var chroma = [];
    for (var i = 1; i <= 12; i++) chroma.push(args[i]);
    var tiv = chroma_to_tiv(chroma);
    seg_tivs[id] = tiv;
    rebuild_edges_for(id);
}

function seg_desc() {
    var args = arrayfromargs(arguments);
    if (args.length < 7) return;
    seg_descs[args[0]] = {
        rms:     args[1],
        zcr:     args[2],
        crest:   args[3],
        entropy: args[4],
        flux:    args[5],
        dur_ms:  args[6]
    };
}

// ── topology graph maintenance ────────────────────────────────

function rebuild_edges_for(new_id) {
    var new_tiv = seg_tivs[new_id];
    if (!new_tiv) return;

    topo_edges[new_id] = [];
    for (var i = 0; i < all_segments.length; i++) {
        var other_id = all_segments[i].id;
        if (other_id === new_id) continue;
        var other_tiv = seg_tivs[other_id];
        if (!other_tiv) continue;

        var dist = tiv_distance(new_tiv, other_tiv);

        insert_edge(new_id, other_id, dist);
        insert_edge(other_id, new_id, dist);
    }
}

function insert_edge(from_id, to_id, dist) {
    if (!topo_edges[from_id]) topo_edges[from_id] = [];
    var edges = topo_edges[from_id];

    // sorted by distance descending (most distant first for associative jumps)
    var inserted = false;
    for (var i = 0; i < edges.length; i++) {
        if (dist > edges[i].distance) {
            edges.splice(i, 0, { target: to_id, distance: dist });
            inserted = true;
            break;
        }
    }
    if (!inserted) edges.push({ target: to_id, distance: dist });
    if (edges.length > TOPO_MAX_EDGES) edges.length = TOPO_MAX_EDGES;
}

function get_associative_jump(from_id) {
    var edges = topo_edges[from_id];
    if (!edges || edges.length === 0) return null;

    // find the most distant AVAILABLE segment
    for (var i = 0; i < edges.length; i++) {
        if (is_seg_available(edges[i].target)) {
            outlet(0, "assoc", from_id, edges[i].target, edges[i].distance);
            outlet(2, "/ss/memory/assoc", from_id, edges[i].target, edges[i].distance);
            return edges[i].target;
        }
    }
    return null;
}

function is_seg_available(seg_id) {
    for (var i = 0; i < all_segments.length; i++) {
        if (all_segments[i].id !== seg_id) continue;
        var seg = all_segments[i];
        var age = elapsed_ms - seg.timestamp_ms;
        if (age < IMMEDIATE_WINDOW_MS) return current_act <= 2;
        if (seg.timestamp_ms <= ORIGIN_DURATION_MS) return current_act >= 2;
        if (age < RECENT_MAX_AGE_MS) return true;
        return autonomy_level > 0.4;
    }
    return false;
}

// ── utilities ──────────────────────────────────────────────────

function clear() {
    all_segments  = [];
    elapsed_ms    = 0;
    first_seg_ts  = -1;
    current_act   = 1;
    autonomy_level = 0.0;
    seg_tivs   = {};
    seg_descs  = {};
    topo_edges = {};
    post("ss.memory: cleared\n");
}

function get_counts() {
    tick();
}

function loadbang() {
    post("ss.memory: ready\n");
}
