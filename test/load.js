// Load one of m4l/*_logic.js into an isolated vm context with Max stubs.
// Returns the context: top-level functions and vars of the script are
// properties on it (ctx.onset(...), ctx.autonomy_level, ...).

"use strict";

var fs = require("fs");
var path = require("path");
var vm = require("vm");
var makeSandbox = require("./max_stub").makeSandbox;

function load(name, opts) {
    var file = path.join(__dirname, "..", "m4l", name);
    var src = fs.readFileSync(file, "utf8");
    var sandbox = makeSandbox(opts);
    var ctx = vm.createContext(sandbox);
    vm.runInContext(src, ctx, { filename: name });
    return ctx;
}

module.exports = { load: load };
