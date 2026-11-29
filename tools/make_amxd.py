#!/usr/bin/env python3
"""
Build the Max for Live devices from the patches.

Live loads .amxd, not .maxpat. An unfrozen .amxd is the patcher JSON
behind a 32-byte header, so the three devices can be written straight
from m4l/ss.<name>.maxpat instead of being pasted into an empty device
by hand. Run this after any change to a device patch:

    python3 tools/make_amxd.py

The devices are written next to their patches (m4l/ss.<name>.amxd), where
the js, poly~ and pfft~ objects find the files they need. They are build
products and are not tracked.
"""

import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
M4L = os.path.join(HERE, "..", "m4l")

# device type tag in the header: audio effect, instrument, MIDI effect
AUDIO_EFFECT, INSTRUMENT = b"aaaa", b"iiii"

DEVICES = {
    "ss.listener": AUDIO_EFFECT,
    "ss.autonomy": AUDIO_EFFECT,
    "ss.recall": INSTRUMENT,      # takes MIDI, so it sits on a MIDI track
}


# A device saved by Max carries a "project" block in its patcher (the device
# type repeated as amxdtype). Without it Live's Max tries to make a project
# of the file and posts "a project without a name is like a day without
# sunshine. fatal." on every load. The block below is the one Max writes.
def project(kind):
    return {
        "version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
        "viewrect": [25.0, 124.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
        "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": []}, "layout": {},
        "searchpath": {}, "detailsvisible": 0, "amxdtype": struct.unpack(">I", kind)[0],
        "readonly": 0, "devpathtype": 0, "devpath": ".", "sortmode": 0, "viewmode": 0,
        "includepackages": 0,
    }


def build(name, kind):
    src = os.path.join(M4L, name + ".maxpat")
    dst = os.path.join(M4L, name + ".amxd")
    with open(src, "rb") as f:
        patch = json.loads(f.read().decode("utf-8"))   # refuse to wrap a broken patch
    p = patch["patcher"]
    p.setdefault("project", project(kind))
    for key, value in (("latency", 0), ("is_mpe", 0), ("minimum_live_version", ""),
                       ("minimum_max_version", ""), ("platform_compatibility", 0)):
        p.setdefault(key, value)
    body = json.dumps(patch, indent=1, ensure_ascii=False).encode("utf-8") + b"\n\x00"
    header = (b"ampf" + struct.pack("<I", 4) + kind +
              b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0) +
              b"ptch" + struct.pack("<I", len(body)))
    with open(dst, "wb") as f:
        f.write(header + body)
    return dst, len(header) + len(body)


def main():
    for name, kind in DEVICES.items():
        dst, size = build(name, kind)
        print("%-22s %7d bytes" % (os.path.basename(dst), size))
    print("Reopen the Live Set to load them (it refers to these files; no need to drag them in again).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
