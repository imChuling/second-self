"""
Second Self — TouchDesigner OSC Receiver Setup

Place this in a Text DAT, then run it from an Execute DAT (onStart)
to create the CHOP/DAT network for receiving OSC from Ableton.

OSC port: 9000 (must match Ableton's udpsend)

Creates:
    /project1/ss_osc_in          — OSC In CHOP (port 9000)
    /project1/ss_autonomy        — Select CHOP: /ss/autonomy (float 0-1)
    /project1/ss_act             — Select CHOP: /ss/act (int 1-4)
    /project1/ss_recall          — Select CHOP: /ss/recall (seg_id, ts, autonomy, pan)
    /project1/ss_memory_layers   — Select CHOP: /ss/memory/layers (origin, recent, immediate)
"""


def setup_osc_receiver():
    root = op("/project1")

    # OSC In CHOP
    osc_in = root.create(oscInCHOP, "ss_osc_in")
    osc_in.par.port = 9000
    osc_in.par.active = True
    osc_in.nodeX = 0
    osc_in.nodeY = 0

    # Select CHOPs for key channels
    channels = {
        "ss_autonomy":      "/ss/autonomy",
        "ss_act":            "/ss/act",
        "ss_recall":         "/ss/recall",
        "ss_memory_layers":  "/ss/memory/layers",
    }

    x_offset = 300
    for i, (name, pattern) in enumerate(channels.items()):
        sel = root.create(selectCHOP, name)
        sel.par.chop = osc_in.path
        sel.par.channames = pattern + "*"
        sel.nodeX = x_offset
        sel.nodeY = i * -120

    print("SS OSC receiver network created on port 9000")


# Run on project start
# setup_osc_receiver()
