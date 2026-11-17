{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 8,
   "minor": 6,
   "revision": 5,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100.0,
   100.0,
   900.0,
   700.0
  ],
  "bglocked": 0,
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 240.0,
  "description": "Second Self — Listener/Analyzer. Records, detects onsets, extracts chroma, builds dataset.",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "=== ss.listener ===\nRecord · Onset · Chroma · Dataset",
     "id": "obj-1",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      12.0,
      250.0,
      34.0
     ],
     "fontsize": 13.0,
     "fontface": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "live.thisdevice",
     "id": "obj-2",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      600.0,
      12.0,
      95.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugin~",
     "id": "obj-3",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      30.0,
      60.0,
      65.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ ss_corpus 480000 1",
     "id": "obj-4",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      450.0,
      60.0,
      165.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ _chroma_temp 1 1",
     "id": "obj-5",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      450.0,
      90.0,
      150.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ _mean_temp 12 1",
     "id": "obj-6",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      450.0,
      120.0,
      147.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.toggle",
     "id": "obj-7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      30.0,
      105.0,
      24.0,
      24.0
     ],
     "presentation": 1,
     "presentation_rect": [
      10.0,
      10.0,
      28.0,
      28.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_longname": "REC",
       "parameter_mmax": 1,
       "parameter_shortname": "REC",
       "parameter_type": 2
      }
     },
     "varname": "REC"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "REC",
     "id": "obj-8",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      60.0,
      108.0,
      35.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      42.0,
      14.0,
      35.0,
      20.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1 0",
     "id": "obj-9",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      110.0,
      105.0,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "start",
     "id": "obj-10",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      150.0,
      170.0,
      40.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "record~ ss_corpus",
     "id": "obj-12",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      30.0,
      185.0,
      110.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.onsetslice~ @metric 5 @threshold 0.2 @minslicelength 30",
     "id": "obj-13",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      200.0,
      185.0,
      390.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 0",
     "id": "obj-14",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      235.0,
      72.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend onset",
     "id": "obj-15",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      275.0,
      87.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js ss_listener_logic.js @autowatch 1",
     "id": "obj-16",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      320.0,
      220.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufchroma~ @source ss_corpus @features _chroma_temp @numchroma 12 @blocking 1",
     "id": "obj-17",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      30.0,
      380.0,
      420.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend analysis_done",
     "id": "obj-18",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      415.0,
      130.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "send ss_segment",
     "id": "obj-19",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      120.0,
      355.0,
      100.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.dataset~ ss_descriptors",
     "id": "obj-20",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      230.0,
      355.0,
      175.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route count rebuild",
     "id": "obj-21",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      420.0,
      355.0,
      120.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "number",
     "id": "obj-22",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "patching_rect": [
      420.0,
      390.0,
      55.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      100.0,
      14.0,
      55.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "segs",
     "id": "obj-22b",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      480.0,
      392.0,
      35.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      158.0,
      16.0,
      35.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "fit ss_descriptors",
     "id": "obj-23",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500.0,
      390.0,
      110.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "udpsend 127.0.0.1 9000",
     "id": "obj-24",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      550.0,
      355.0,
      140.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.kdtree~ ss_tree",
     "id": "obj-25",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500.0,
      425.0,
      130.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugout~",
     "id": "obj-26",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      620.0,
      70.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "onset detector: Cosine metric (spectral shape, level-independent) · gate: only input above ~−50 dBFS reaches it, so room noise between phrases is not sliced",
     "id": "obj-27",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      200.0,
      210.0,
      420.0,
      33.0
     ],
     "textcolor": [
      0.5,
      0.5,
      0.5,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "id": "obj-30",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      200.0,
      150.0,
      45.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "adstatus sr",
     "id": "obj-31",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      500.0,
      45.0,
      75.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set_samplerate",
     "id": "obj-32",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500.0,
      75.0,
      140.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "newobj",
     "text": "t 1 b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "bang"
     ],
     "patching_rect": [
      110.0,
      140.0,
      40.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "newobj",
     "text": "t 0 b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "bang"
     ],
     "patching_rect": [
      200.0,
      140.0,
      40.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "newobj",
     "text": "snapshot~ 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      250.0,
      185.0,
      72.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "newobj",
     "text": "prepend stop",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      250.0,
      215.0,
      80.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "comment",
     "text": "stop: snapshot the record position first, so the last phrase becomes a segment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330.0,
      185.0,
      260.0,
      33.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ ss_corpus_p 480000 1",
     "id": "obj-41",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      630.0,
      60.0,
      212.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ _p_temp 1 1",
     "id": "obj-42",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      630.0,
      90.0,
      149.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ _h_temp 1 1",
     "id": "obj-43",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      630.0,
      120.0,
      149.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route hpss comp",
     "id": "obj-44",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      250.0,
      450.0,
      121.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufhpss~ @source ss_corpus @harmonic _h_temp @percussive _p_temp @blocking 0",
     "id": "obj-45",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      250.0,
      485.0,
      470.0,
      22.0
     ],
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufcompose~ @source _p_temp @destination ss_corpus_p @blocking 1",
     "id": "obj-46",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      250.0,
      545.0,
      420.0,
      22.0
     ],
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "obj-47",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      250.0,
      575.0,
      470.0,
      33.0
     ],
     "text": "transient split per segment: percussive part → ss_corpus_p at the same frames (H + P = source, −79 dB); ss.recall's erode plays dry − k·P · [t b]: bufhpss~ reports 'buffer _h_temp', which would retarget bufcompose~"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "id": "obj-48",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      250.0,
      515.0,
      28.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "average~ 1024 rms",
     "id": "obj-50",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      200.0,
      60.0,
      135.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": ">~ 0.003",
     "id": "obj-51",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      200.0,
      90.0,
      72.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "id": "obj-52",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      200.0,
      120.0,
      40.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "level gate",
     "id": "obj-53",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      300.0,
      90.0,
      80.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "id": "obj-54",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      250.0,
      575.0,
      28.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "hpss_done",
     "id": "obj-55",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      250.0,
      605.0,
      70.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "bufhpss~ runs @blocking 0 (a 4 s segment takes ~60 ms; it must not hold Max's main thread). bufcompose~ answers when P is in place → hpss_done: the js starts the next segment only when chroma and split are both back.",
     "id": "obj-56",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      330.0,
      575.0,
      420.0,
      47.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0",
     "id": "obj-57",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      75.0,
      29.5,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "REC is a live.toggle: map it to a MIDI pedal (CMD-M). Reset to off when the device loads, so a saved Live set never starts recording by itself.",
     "id": "obj-58",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      100.0,
      70.0,
      330.0,
      33.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      1
     ],
     "destination": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      2
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      3
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      1
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      2
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      1
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      1
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      1
     ],
     "destination": [
      "obj-37",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      1
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-26",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      4
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      1
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-52",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      0
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   }
  ],
  "dependency_cache": [
   {
    "name": "ss_listener_logic.js",
    "bootpath": ".",
    "type": "TEXT"
   }
  ],
  "autosave": 0
 }
}