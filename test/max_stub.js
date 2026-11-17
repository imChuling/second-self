// Minimal stand-ins for the Max 8 js globals used by m4l/*_logic.js,
// so the logic can run under plain node. Only the surface the scripts
// actually touch is implemented.

"use strict";

function makeSandbox(opts) {
    opts = opts || {};
    var out = [];            // every outlet() call: { outlet, args }
    var posts = [];          // every post() call
    var tasks = [];          // pending Task objects
    var now = 0;             // scheduler clock in ms
    var buffers = {};        // name → { channels, frames, data[ch][frame] }

    function getBuffer(name) {
        if (!buffers[name]) buffers[name] = { channels: 1, frames: 0, data: [[]] };
        return buffers[name];
    }

    function resize(name, channels, frames) {
        var b = getBuffer(name);
        b.channels = channels;
        b.frames = frames;
        b.data = [];
        for (var c = 0; c < channels; c++) {
            var ch = [];
            for (var f = 0; f < frames; f++) ch.push(0);
            b.data.push(ch);
        }
        return b;
    }

    function Buffer(name) {
        this.name = name;
        getBuffer(name);
    }
    // Max: channels 1-indexed, frames 0-indexed
    Buffer.prototype.peek = function (ch, frame) {
        var b = getBuffer(this.name);
        var row = b.data[ch - 1];
        if (!row || frame < 0 || frame >= row.length) return 0;
        return row[frame];
    };
    Buffer.prototype.poke = function (ch, frame, val) {
        var b = getBuffer(this.name);
        if (!b.data[ch - 1]) return;
        if (frame >= b.data[ch - 1].length) {
            b.frames = frame + 1;
            for (var c = 0; c < b.channels; c++) {
                while (b.data[c].length < b.frames) b.data[c].push(0);
            }
        }
        b.data[ch - 1][frame] = val;
    };
    Buffer.prototype.framecount   = function () { return getBuffer(this.name).frames; };
    Buffer.prototype.channelcount = function () { return getBuffer(this.name).channels; };
    Buffer.prototype.send = function (msg, arg) {
        if (msg === "sizeinsamps") resize(this.name, getBuffer(this.name).channels, arg);
    };

    function Task(fn) {
        this.fn = fn;
        this.due = -1;
        this.cancelled = false;
    }
    Task.prototype.schedule = function (ms) {
        this.due = now + ms;
        this.cancelled = false;
        tasks.push(this);
    };
    Task.prototype.cancel = function () { this.cancelled = true; };

    // advance the scheduler clock and fire due tasks in order
    function advance(ms) {
        now += ms;
        var fire = tasks.filter(function (t) { return !t.cancelled && t.due <= now; })
                        .sort(function (a, b) { return a.due - b.due; });
        tasks = tasks.filter(function (t) { return t.cancelled || t.due > now; });
        fire.forEach(function (t) { t.fn(); });
    }

    // Deliberately only what Max 8's js actually provides. Max has no
    // sample-rate global, so none is defined here — referencing one must fail.
    var sandbox = {
        Buffer: Buffer,
        Task: Task,
        Math: Math,
        outlet: function () {
            var args = Array.prototype.slice.call(arguments);
            // Max: outlet(n, array) sends the array as one list
            var rest = args.slice(1);
            if (rest.length === 1 && Array.isArray(rest[0])) rest = rest[0].slice();
            out.push({ outlet: args[0], args: rest });
        },
        post: function () { posts.push(Array.prototype.slice.call(arguments).join("")); },
        arrayfromargs: function (args) { return Array.prototype.slice.call(args); },
        parseInt: parseInt,
        parseFloat: parseFloat,
        isNaN: isNaN,
        Array: Array,
        Object: Object,
        String: String,
        Number: Number,
        Function: Function,
        // test hooks
        __test: {
            out: out,
            posts: posts,
            advance: advance,
            clock: function () { return now; },
            buffers: buffers,
            resizeBuffer: resize,
            clearOut: function () { out.length = 0; },
            calls: function (outletIdx, selector) {
                return out.filter(function (o) {
                    return o.outlet === outletIdx && (selector === undefined || o.args[0] === selector);
                });
            },
            last: function (outletIdx, selector) {
                var c = this.calls(outletIdx, selector);
                return c.length ? c[c.length - 1] : null;
            }
        }
    };
    return sandbox;
}

module.exports = { makeSandbox: makeSandbox };
