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
   950.0,
   800.0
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
  "devicewidth": 280.0,
  "description": "Second Self — Harmony-Aware Recall (Max Instrument, on a MIDI track). MIDI chord → chroma query → kdtree retrieval → 8-voice poly~ stereo playback with autonomy-driven panning. Also owns the memory-layer model.",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "=== ss.recall (Max Instrument) ===\nMIDI → Chroma Query → KDTree → 8-Voice Stereo Playback · Memory Layers",
     "id": "obj-1",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      12.0,
      340.0,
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
      650.0,
      12.0,
      95.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ _query_chroma 12 1",
     "id": "obj-4",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      500.0,
      55.0,
      162.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiin",
     "id": "obj-5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      30.0,
      95.0,
      45.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiparse",
     "id": "obj-6",
     "numinlets": 1,
     "numoutlets": 8,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      130.0,
      100.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend note",
     "id": "obj-7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      170.0,
      82.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js ss_recall_logic.js @autowatch 1",
     "id": "obj-8",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      220.0,
      210.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.kdtree~ ss_tree",
     "id": "obj-9",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      265.0,
      130.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend recall_result",
     "id": "obj-10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      300.0,
      127.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "poly~ ss_voice 8",
     "id": "obj-11",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "patching_rect": [
      30.0,
      370.0,
      160.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugout~",
     "id": "obj-16",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      505.0,
      70.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive ss_segment",
     "id": "obj-17",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400.0,
      130.0,
      115.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive ss_autonomy",
     "id": "obj-18",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400.0,
      195.0,
      122.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend autonomy",
     "id": "obj-20",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400.0,
      225.0,
      110.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "receive ss_act",
     "id": "obj-33",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      560.0,
      195.0,
      88.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend act",
     "id": "obj-34",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      560.0,
      225.0,
      72.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "udpsend 127.0.0.1 9000",
     "id": "obj-21",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      400.0,
      265.0,
      140.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route match strategy",
     "id": "obj-22",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      400.0,
      310.0,
      127.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "strategy h",
     "id": "obj-23",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400.0,
      370.0,
      68.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      10.0,
      10.0,
      68.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "strategy a",
     "id": "obj-24",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      480.0,
      370.0,
      65.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      85.0,
      10.0,
      65.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "strategy r",
     "id": "obj-25",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      555.0,
      370.0,
      63.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      10.0,
      63.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Strategy (a click pins it; auto = follow the acts 1→M 2→A 3,4→H): M mirror · A recency · H harmony · R random (ablation only)",
     "id": "obj-26",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      400.0,
      400.0,
      120.0,
      74.0
     ],
     "textcolor": [
      0.5,
      0.5,
      0.5,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      10.0,
      68.0,
      260.0,
      33.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "poly~ sums all 8 voices internally → stereo out. Instrument device: no audio input, the vocal is heard on its own track.",
     "id": "obj-27",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      150.0,
      372.0,
      420.0,
      34.0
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
     "text": "metro 4n @active 1 @quantize 4n",
     "id": "obj-40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      700.0,
      130.0,
      190.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "beat",
     "id": "obj-41",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700.0,
      165.0,
      38.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "id": "obj-42",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700.0,
      215.0,
      75.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "id": "obj-43",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      700.0,
      245.0,
      24.0,
      24.0
     ],
     "presentation": 1,
     "presentation_rect": [
      235.0,
      10.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set_beat_sync",
     "id": "obj-44",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700.0,
      280.0,
      135.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "beat sync: recalls wait for Live's next beat (1.5 s fallback if the transport is stopped)",
     "id": "obj-45",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700.0,
      310.0,
      230.0,
      34.0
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
     "maxclass": "comment",
     "text": "sync",
     "id": "obj-46",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      730.0,
      248.0,
      40.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      262.0,
      12.0,
      40.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "adstatus sr",
     "id": "obj-47",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      650.0,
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
     "id": "obj-48",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      650.0,
      75.0,
      140.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "newobj",
     "text": "route knearest",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      175.0,
      265.0,
      90.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "obj-50",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      200.0,
      405.0,
      135.0,
      22.0
     ],
     "text": "poly~ ss_reverb 1",
     "outlettype": [
      "signal",
      "signal"
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "id": "obj-51",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      650.0,
      110.0,
      114.0,
      22.0
     ],
     "text": "set_fx_depth 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "id": "obj-52",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      760.0,
      110.0,
      114.0,
      22.0
     ],
     "text": "set_fx_depth 0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "id": "obj-53",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      650.0,
      140.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "obj-54",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      650.0,
      170.0,
      156.0,
      22.0
     ],
     "text": "prepend set_fx_depth",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "voice processing depth: 1 = arc on (default), 0 = bypass (use 0 for R/A/H ablation)",
     "id": "obj-55",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      650.0,
      200.0,
      280.0,
      33.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "voice outs 1/2 direct · 3/4 → ss_reverb (the room) · 5 → ss_sieve (III)",
     "id": "obj-57",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      200.0,
      431.0,
      360.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pfft~ ss_sieve 4096 4",
     "id": "obj-60",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      530.0,
      405.0,
      140.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p master",
     "id": "obj-62",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      30.0,
      470.0,
      110.0,
      22.0
     ],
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
       60.0,
       60.0,
       990.0,
       930.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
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
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "boxes": [
       {
        "box": {
         "maxclass": "inlet",
         "id": "obj-1",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          58.0,
          30.0,
          30.0
         ],
         "comment": "L"
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "id": "obj-2",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          72.0,
          58.0,
          30.0,
          30.0
         ],
         "comment": "R"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "abs~",
         "id": "obj-3",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          104.0,
          40.4,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "abs~",
         "id": "obj-4",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          211.0,
          104.0,
          40.4,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "maximum~",
         "id": "obj-5",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          87.0,
          150.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "slide~ 1 2400",
         "id": "obj-6",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          42.0,
          196.0,
          99.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "maximum~ 0.891",
         "id": "obj-7",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          242.0,
          106.39999999999999,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "!/~ 0.891",
         "id": "obj-8",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          288.0,
          73.4,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "rampsmooth~ 4800 96",
         "id": "obj-9",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          334.0,
          139.39999999999998,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "delay~ 192 192",
         "id": "obj-10",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          82.0,
          104.0,
          106.39999999999999,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "id": "obj-11",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          38.0,
          380.0,
          36.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "abs~",
         "id": "obj-12",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          23.0,
          426.0,
          40.4,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "minimum~ 0.891",
         "id": "obj-13",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          472.0,
          106.39999999999999,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "-~ 0.891",
         "id": "obj-14",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          148.0,
          472.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "maximum~ 0.",
         "id": "obj-15",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          110.0,
          518.0,
          86.6,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 9.174",
         "id": "obj-16",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          82.0,
          564.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "tanh~",
         "id": "obj-17",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          63.0,
          610.0,
          47.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.109",
         "id": "obj-18",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          35.0,
          656.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "+~",
         "id": "obj-19",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          702.0,
          36.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": ">=~ 0.",
         "id": "obj-20",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          85.0,
          426.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 2.",
         "id": "obj-21",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          237.0,
          472.0,
          47.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "-~ 1.",
         "id": "obj-22",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          219.0,
          518.0,
          47.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "id": "obj-23",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          106.0,
          748.0,
          36.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -0.98 0.98",
         "id": "obj-24",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          52.0,
          794.0,
          119.6,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "id": "obj-25",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          42.0,
          840.0,
          30.0,
          30.0
         ],
         "comment": "L"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "delay~ 192 192",
         "id": "obj-26",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          273.0,
          104.0,
          106.39999999999999,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "id": "obj-27",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          134.0,
          380.0,
          36.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "abs~",
         "id": "obj-28",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          161.0,
          426.0,
          40.4,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "minimum~ 0.891",
         "id": "obj-29",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          306.0,
          472.0,
          106.39999999999999,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "-~ 0.891",
         "id": "obj-30",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          435.0,
          472.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "maximum~ 0.",
         "id": "obj-31",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          396.0,
          518.0,
          86.6,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 9.174",
         "id": "obj-32",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          368.0,
          564.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "tanh~",
         "id": "obj-33",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          349.0,
          610.0,
          47.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 0.109",
         "id": "obj-34",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          321.0,
          656.0,
          66.8,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "+~",
         "id": "obj-35",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          301.0,
          702.0,
          36.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": ">=~ 0.",
         "id": "obj-36",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          223.0,
          426.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~ 2.",
         "id": "obj-37",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          523.0,
          472.0,
          47.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "-~ 1.",
         "id": "obj-38",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          505.0,
          518.0,
          47.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "*~",
         "id": "obj-39",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          390.0,
          748.0,
          36.0,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "clip~ -0.98 0.98",
         "id": "obj-40",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          335.0,
          794.0,
          119.6,
          22.0
         ],
         "outlettype": [
          "signal"
         ]
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "id": "obj-41",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          325.0,
          840.0,
          30.0,
          30.0
         ],
         "comment": "R"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "MASTER — safety limiter on the device output: transparent below −1 dBFS, never above it",
         "id": "obj-42",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          20.0,
          700.0,
          20.0
         ],
         "fontface": 1
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "envelope: peak of |L|, |R| with instant attack and 50 ms release (slide~ 1 2400).",
         "id": "obj-43",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          58.0,
          330.0,
          40.0
         ]
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "gain = 0.891 / max(envelope, 0.891): exactly 1 below the threshold.",
         "id": "obj-44",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          108.0,
          330.0,
          40.0
         ]
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "the gain falls over 96 samples (rampsmooth~ 4800 96) while the audio waits 192 (delay~, 4 ms): it is fully down",
         "id": "obj-45",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          158.0,
          330.0,
          60.0
         ]
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "before the crest arrives, flanks included. Release 100 ms.",
         "id": "obj-46",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          228.0,
          330.0,
          40.0
         ]
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "text": "what still gets past goes through a soft knee: identical below 0.891, tanh-rounded above (never reaching 1). clip~ ±0.98: last guard.",
         "id": "obj-47",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          278.0,
          330.0,
          60.0
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-3",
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
          "obj-4",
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
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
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
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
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
          "obj-1",
          0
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
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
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
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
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
          "obj-12",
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
          "obj-13",
          0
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
          "obj-18",
          0
         ],
         "destination": [
          "obj-19",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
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
          "obj-20",
          0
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
          "obj-19",
          0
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
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          1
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
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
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
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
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
          "obj-27",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
          0
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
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
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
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
          "obj-33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-33",
          0
         ],
         "destination": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-29",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-27",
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
          0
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
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-35",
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
          "obj-38",
          0
         ],
         "destination": [
          "obj-39",
          1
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
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          0
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~ 0.3",
     "id": "obj-63",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      530.0,
      440.0,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~ 0.3",
     "id": "obj-64",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      590.0,
      440.0,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "voice out 5 → ss_sieve (III: only the chord's pitch classes of her voice pass; the js writes the mask into buffer~ ss_chroma_sieve when the chord in force changes; 30 % of it also into the room). Everything → [p master] (safety limiter, −1 dBFS) → plugout~.",
     "id": "obj-65",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530.0,
      470.0,
      400.0,
      47.0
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
     "maxclass": "message",
     "text": "strategy m",
     "id": "obj-66",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      630.0,
      370.0,
      70.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      10.0,
      40.0,
      68.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "strategy auto",
     "id": "obj-67",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      710.0,
      370.0,
      86.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      85.0,
      40.0,
      86.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ablation r",
     "id": "obj-70",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      630.0,
      300.0,
      78.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      10.0,
      108.0,
      62.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ablation a",
     "id": "obj-71",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      712.0,
      300.0,
      78.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      108.0,
      62.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ablation h",
     "id": "obj-72",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      794.0,
      300.0,
      78.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      142.0,
      108.0,
      62.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ablation off",
     "id": "obj-73",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      876.0,
      300.0,
      78.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      208.0,
      108.0,
      62.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Ablation: one click sets a whole condition (strategy pinned, processing 0, one layer, no proactive recall, centred, no random gain); off restores. /ss/log/config records every change.",
     "id": "obj-74",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      630.0,
      270.0,
      330.0,
      33.0
     ],
     "textcolor": [
      0.5,
      0.5,
      0.5,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      10.0,
      132.0,
      265.0,
      33.0
     ],
     "fontsize": 9.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ ss_chroma_sieve 1 1",
     "id": "obj-75",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      690.0,
      405.0,
      170.0,
      22.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-7",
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
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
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
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      1
     ],
     "destination": [
      "obj-11",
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
      "obj-8",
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
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      2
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
      "obj-8",
      3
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
      "obj-23",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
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
      "obj-8",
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
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
      1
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
      "obj-8",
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
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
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
      "obj-11",
      2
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
      "obj-11",
      3
     ],
     "destination": [
      "obj-50",
      1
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
      "obj-8",
      0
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
      "obj-8",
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
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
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
      "obj-11",
      0
     ],
     "destination": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      1
     ],
     "destination": [
      "obj-62",
      1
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
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      1
     ],
     "destination": [
      "obj-62",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      1
     ],
     "destination": [
      "obj-62",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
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
      "obj-62",
      1
     ],
     "destination": [
      "obj-16",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      1
     ],
     "destination": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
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
      "obj-64",
      0
     ],
     "destination": [
      "obj-50",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-73",
      0
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      4
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   }
  ],
  "dependency_cache": [
   {
    "name": "ss_recall_logic.js",
    "bootpath": ".",
    "type": "TEXT"
   },
   {
    "name": "ss_voice.maxpat",
    "bootpath": ".",
    "type": "JSON"
   },
   {
    "name": "ss_reverb.maxpat",
    "bootpath": ".",
    "type": "JSON"
   },
   {
    "name": "ss_sieve.maxpat",
    "bootpath": ".",
    "type": "JSON"
   }
  ],
  "autosave": 0
 }
}