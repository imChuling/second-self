#!/usr/bin/env python3
"""
OSC Event Logger for Second Self

Captures all /ss/log/* OSC messages and writes them to timestamped CSV files
in the logs/ directory. Run alongside Ableton during rehearsal or performance.

Every address under /ss/log/ is recorded, including ones this file has no
column names for yet (they get arg1..argN), so a log added to a device is
never silently dropped.

Usage:
    python tools/osc_logger.py [--port 9000] [--outdir logs]

Dependencies:
    pip install python-osc
"""

import argparse
import csv
import os
import sys
import time
from datetime import datetime
from pythonosc import dispatcher, osc_server

# Recorded besides everything under /ss/log/ (see handle_other)
EXTRA_ADDRESSES = [
    "/ss/recall/quantize",
    "/ss/recall/assoc",
]

HEADERS = {
    "/ss/log/recall":      ["timestamp", "seg_id", "strategy", "voice", "autonomy", "pan", "dur_ms", "tension", "source"],
    "/ss/log/fx":          ["timestamp", "seg_id", "voice", "fx_depth", "smear_ms", "shadow", "send", "erode", "dissolve"],
    "/ss/log/act":         ["timestamp", "prev_act", "new_act", "name", "autonomy"],
    "/ss/log/autonomy":    ["timestamp", "autonomy", "act", "vocal_density", "silence_ms", "dynamics"],
    "/ss/log/onset":       ["timestamp", "seg_id", "start_samp", "length_samp", "timestamp_ms", "count"],
    "/ss/log/analysis":    ["timestamp", "seg_id", "chroma_frames", "chroma_bins"],
    "/ss/log/descriptors": ["timestamp", "seg_id", "rms", "zcr", "crest", "entropy", "flux", "dur_ms"],
    "/ss/log/memory":      ["timestamp", "elapsed_ms", "act", "autonomy", "origin", "recent", "immediate", "available"],
    "/ss/recall/quantize": ["timestamp", "waited_ms"],
    "/ss/recall/assoc":    ["timestamp", "from_id", "to_id", "tiv_distance"],
}


class Logger:
    def __init__(self, outdir):
        self.outdir = outdir
        self.session_id = datetime.now().strftime("%Y%m%d_%H%M%S")
        self.writers = {}
        self.files = {}
        self.count = 0
        os.makedirs(outdir, exist_ok=True)

    def get_writer(self, address, nargs=0):
        if address not in self.writers:
            tag = address.split("/")[-1]
            path = os.path.join(self.outdir, f"{self.session_id}_{tag}.csv")
            f = open(path, "w", newline="")
            w = csv.writer(f)
            header = HEADERS.get(address)
            if header is None:
                header = ["timestamp"] + [f"arg{i + 1}" for i in range(nargs)]
            elif nargs > len(header) - 1:
                # the device sends more fields than are named here: keep them
                header = header + [f"arg{i + 1}" for i in range(len(header) - 1, nargs)]
            w.writerow(header)
            self.files[address] = f
            self.writers[address] = w
            print(f"  -> {path}")
        return self.writers[address]

    def handle(self, address, *args):
        w = self.get_writer(address, len(args))
        row = [time.time()] + list(args)
        w.writerow(row)
        self.count += 1
        if self.count % 100 == 0:
            self.flush()

    def handle_other(self, address, *args):
        """Default handler: anything under /ss/log/ is a log, known or not."""
        if address.startswith("/ss/log/"):
            self.handle(address, *args)

    def flush(self):
        for f in self.files.values():
            f.flush()

    def close(self):
        for f in self.files.values():
            f.close()


def main():
    parser = argparse.ArgumentParser(description="Second Self OSC Logger")
    parser.add_argument("--port", type=int, default=9000)
    parser.add_argument("--outdir", default="logs")
    args = parser.parse_args()

    logger = Logger(args.outdir)

    disp = dispatcher.Dispatcher()
    for addr in EXTRA_ADDRESSES:
        disp.map(addr, logger.handle)
    disp.set_default_handler(logger.handle_other)

    server = osc_server.ThreadingOSCUDPServer(("0.0.0.0", args.port), disp)
    print(f"Second Self OSC Logger")
    print(f"  Listening on port {args.port}")
    print(f"  Writing to {args.outdir}/")
    print(f"  Session: {logger.session_id}")
    print(f"  Press Ctrl+C to stop\n")

    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print(f"\nStopped. {logger.count} events logged.")
        logger.close()


if __name__ == "__main__":
    main()
