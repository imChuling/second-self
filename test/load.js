// - Runs one m4l/*_logic.js in a vm context with the Max stubs.
// - Returns the context: the script's top-level functions and vars are on it (ctx.onset(...)).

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
