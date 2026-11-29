"use strict";
// Structural checks on the Max patches themselves. The logic tests run
// the js files under node and never open a patch, so a patchcord into
// an inlet that does not exist, a missing abstraction or a message the
// js has no function for would only show up as red text in Max.

const { test } = require("node:test");
const assert = require("node:assert/strict");
const fs = require("fs");
const path = require("path");

const DIR = path.join(__dirname, "..", "m4l");
const PATCHES = fs.readdirSync(DIR).filter(f => f.endsWith(".maxpat"));

function load(file) {
    return JSON.parse(fs.readFileSync(path.join(DIR, file), "utf8")).patcher;
}
// every patcher in a file, subpatchers included: [{ where, patcher }]
function patchers(file) {
    const out = [];
    (function walk(p, where) {
        out.push({ where, patcher: p });
        (p.boxes || []).forEach(b => {
            if (b.box.patcher) walk(b.box.patcher, where + " / " + (b.box.text || b.box.id));
        });
    })(load(file), file);
    return out;
}
// object and message boxes only: a comment is prose, not an object name
function boxes(file) {
    return patchers(file).flatMap(p => (p.patcher.boxes || []).map(b => b.box))
        .filter(b => b.maxclass !== "comment");
}
function jsFunctions(file) {
    const src = fs.readFileSync(path.join(DIR, file), "utf8");
    return new Set((src.match(/^function\s+([A-Za-z_]\w*)/gm) || []).map(s => s.split(/\s+/)[1]));
}

test("there are patches to check", () => {
    assert.ok(PATCHES.length >= 6, "found " + PATCHES.join(", "));
});

test("every patch is valid JSON with boxes and lines", () => {
    PATCHES.forEach(f => {
        const p = load(f);
        assert.ok(Array.isArray(p.boxes) && p.boxes.length > 0, f);
        assert.ok(Array.isArray(p.lines), f);
    });
});

test("every patchcord joins two existing boxes at an inlet and outlet they have", () => {
    PATCHES.forEach(f => patchers(f).forEach(({ where, patcher }) => {
        const byId = {};
        patcher.boxes.forEach(b => { byId[b.box.id] = b.box; });
        patcher.lines.forEach(l => {
            const [sid, so] = l.patchline.source;
            const [did, di] = l.patchline.destination;
            assert.ok(byId[sid], where + ": cord from missing box " + sid);
            assert.ok(byId[did], where + ": cord to missing box " + did);
            assert.ok(so < byId[sid].numoutlets,
                where + ": [" + byId[sid].text + "] has no outlet " + so);
            assert.ok(di < byId[did].numinlets,
                where + ": [" + byId[did].text + "] has no inlet " + di);
        });
    }));
});

test("box ids are unique inside each patcher", () => {
    PATCHES.forEach(f => patchers(f).forEach(({ where, patcher }) => {
        const ids = patcher.boxes.map(b => b.box.id);
        assert.equal(new Set(ids).size, ids.length, where);
    }));
});

test("every js, poly~ and pfft~ file a patch names is in m4l/", () => {
    PATCHES.forEach(f => boxes(f).forEach(b => {
        const w = (b.text || "").split(/\s+/);
        let need = null;
        if (w[0] === "js") need = w[1];
        if (w[0] === "poly~" || w[0] === "pfft~") need = w[1] + ".maxpat";
        if (need) assert.ok(fs.existsSync(path.join(DIR, need)), f + ": [" + b.text + "] needs " + need);
    }));
});

test("devices do not give plugin~ / plugout~ a channel argument", () => {
    PATCHES.filter(f => f.startsWith("ss.")).forEach(f => boxes(f).forEach(b => {
        if (/^plug(in|out)~\s+\S/.test(b.text || "")) assert.fail(f + ": [" + b.text + "]");
    }));
});

test("no gen~: the processing stays visible patching", () => {
    PATCHES.forEach(f => boxes(f).forEach(b => {
        assert.ok(!/^(mc\.)?gen~/.test(b.text || ""), f + ": [" + b.text + "]");
    }));
});

// message boxes and prepend objects wired straight into a device's js
// must name a function that js defines, or Max logs "no function"
test("every message a device sends straight into its js has a function there", () => {
    PATCHES.filter(f => f.startsWith("ss.")).forEach(f => {
        const p = load(f);
        const byId = {};
        p.boxes.forEach(b => { byId[b.box.id] = b.box; });
        const js = p.boxes.map(b => b.box).find(b => /^js\s/.test(b.text || ""));
        assert.ok(js, f + " has a js object");
        const fns = jsFunctions(js.text.split(/\s+/)[1]);
        p.lines.forEach(l => {
            if (l.patchline.destination[0] !== js.id) return;
            const src = byId[l.patchline.source[0]];
            const w = (src.text || "").split(/\s+/);
            let sel = null;
            if (src.maxclass === "message") sel = w[0];
            if (w[0] === "prepend") sel = w[1];
            if (sel && /^[A-Za-z_]\w*$/.test(sel)) {
                assert.ok(fns.has(sel), f + ": [" + src.text + "] → js has no function " + sel);
            }
        });
    });
});

// Pd objects that look plausible in a Max patch but do not exist there:
// Max loads them as broken boxes (found once: a [spigot] in the pitch gate)
test("no Pd-only objects", () => {
    const PD = new Set(["spigot", "moses", "osc~", "lop~", "hip~", "bp~", "vcf~", "tabread~", "tabread4~", "vline~", "metro~", "env~", "expr~"]);
    for (const f of PATCHES) for (const b of boxes(f)) {
        if (b.maxclass !== "newobj") continue;
        const name = (b.text || "").split(/\s+/)[0];
        assert.ok(!PD.has(name), f + ": [" + b.text + "] is a Pd object");
    }
});

test("the text in every patch is in English: no CJK characters in comments or object boxes", () => {
    PATCHES.forEach(file => patchers(file).forEach(({ where, patcher }) => {
        (patcher.boxes || []).forEach(b => {
            ["text", "comment", "annotation"].forEach(k => {
                if (typeof b.box[k] === "string")
                    assert.ok(!/[⺀-鿿＀-￯]/.test(b.box[k]), where + " " + b.box.id + ": " + b.box[k].slice(0, 60));
            });
        });
    }));
});

test("comments are labels, not paragraphs: one to three short lines, and no step lists or number badges", () => {
    PATCHES.forEach(file => patchers(file).forEach(({ where, patcher }) => {
        const ends = new Set();
        (patcher.lines || []).forEach(l => { ends.add(l.patchline.source[0]); ends.add(l.patchline.destination[0]); });
        (patcher.boxes || []).map(b => b.box).filter(b => b.maxclass === "comment" && !ends.has(b.id)).forEach(b => {
            const lines = b.text.split("\n");
            assert.ok(lines.length <= 3, where + ": " + b.text.slice(0, 40));
            lines.forEach(l => assert.ok(l.length <= 72, where + ": " + l));
            assert.ok(!/^\d+$/.test(b.text) && !/^READ IN ORDER/.test(b.text), where + ": " + b.text.slice(0, 40));
        });
    }));
});

test("patches read as hand-made: plain object ids, plain characters in comments, hover text on every inlet and outlet", () => {
    PATCHES.forEach(file => patchers(file).forEach(({ where, patcher }) => {
        (patcher.boxes || []).forEach(b => {
            assert.ok(/^obj-\d+$/.test(b.box.id), where + ": id " + b.box.id);
            if (b.box.maxclass === "comment") assert.ok(/^[\x00-\x7f]*$/.test(b.box.text), where + ": " + b.box.text.slice(0, 50));
            if (where !== file && (b.box.maxclass === "inlet" || b.box.maxclass === "outlet"))
                assert.ok(b.box.comment, where + ": an " + b.box.maxclass + " without hover text");
        });
    }));
});

// a named link to another patch must say where its other end is
test("every s / r / buffer~ / fluid.dataset~ / fluid.kdtree~ named ss_* has an arrow label near it", () => {
    const LINK = /^(s|send|r|receive|buffer~|fluid\.dataset~|fluid\.kdtree~)\s+ss_/;
    const centre = r => [r[0] + r[2] / 2, r[1] + r[3] / 2];
    PATCHES.forEach(file => patchers(file).forEach(({ where, patcher }) => {
        const all = (patcher.boxes || []).map(b => b.box);
        const labels = all.filter(b => b.maxclass === "comment" && /->|<-/.test(b.text || ""));
        all.filter(b => b.maxclass === "newobj" && LINK.test(b.text || "")).forEach(b => {
            const [x, y] = centre(b.patching_rect);
            const near = labels.some(c => {
                const [cx, cy] = centre(c.patching_rect);
                return Math.hypot(cx - x, cy - y) <= 200;
            });
            assert.ok(near, where + ": [" + b.text + "] has no -> / <- label within 200 px");
        });
    }));
});
