{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 0,
   "revision": 9,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   34.0,
   101.0,
   1642.0,
   704.0
  ],
  "openinpresentation": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "devicewidth": 440.0,
  "description": "Second Self — Harmony-Aware Recall (Max Instrument, on a MIDI track). MIDI chord → chroma query → kdtree retrieval → 8-voice poly~ stereo playback with autonomy-driven panning. Also owns the memory-layer model.",
  "boxes": [
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3009",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1472.0,
      72.0,
      408.0,
      216.0
     ],
     "rounded": 4,
     "varname": "band_9"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3008",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      76.0,
      116.0,
      162.0
     ],
     "rounded": 4,
     "varname": "band_8"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3007",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      168.0,
      76.0,
      166.0,
      199.0
     ],
     "rounded": 4,
     "varname": "band_7"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3006",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      252.0,
      86.0,
      86.0
     ],
     "rounded": 4,
     "varname": "band_6"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3005",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      408.0,
      124.0,
      324.0,
      114.0
     ],
     "rounded": 4,
     "varname": "band_5"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3004",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      744.0,
      76.0,
      414.0,
      191.0
     ],
     "rounded": 4,
     "varname": "band_4"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3003",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      296.0,
      276.0,
      471.70000000000005,
      58.0
     ],
     "rounded": 4,
     "varname": "band_3"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3002",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      348.0,
      242.0,
      226.0
     ],
     "rounded": 4,
     "varname": "band_2"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3001",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      296.0,
      348.0,
      507.0,
      330.0
     ],
     "rounded": 4,
     "varname": "band_1"
    }
   },
   {
    "box": {
     "background": 1,
     "bgcolor": [
      0.5,
      0.5,
      0.5,
      0.09
     ],
     "id": "obj-3000",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      848.0,
      348.0,
      618.0,
      227.0
     ],
     "rounded": 4,
     "varname": "band_0"
    }
   },
   {
    "box": {
     "fontface": 1,
     "fontsize": 12.0,
     "id": "obj-1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      16.0,
      16.0,
      418.8,
      20.0
     ],
     "text": "ss.recall (instrument): chords in, her voice back out"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
     ],
     "patching_rect": [
      176.0,
      104.0,
      95.0,
      22.0
     ],
     "text": "live.thisdevice"
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      40.0,
      104.0,
      45.0,
      22.0
     ],
     "text": "midiin"
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 8,
     "outlettype": [
      "",
      "",
      "",
      "int",
      "int",
      "",
      "int",
      ""
     ],
     "patching_rect": [
      40.0,
      152.0,
      100.0,
      22.0
     ],
     "text": "midiparse"
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      40.0,
      208.0,
      82.0,
      22.0
     ],
     "text": "prepend note"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      304.0,
      304.0,
      210.0,
      22.0
     ],
     "saved_object_attributes": {
      "filename": "ss_recall_logic.js",
      "parameter_enable": 0
     },
     "text": "js ss_recall_logic.js @autowatch 1"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      40.0,
      376.0,
      130.0,
      22.0
     ],
     "text": "fluid.kdtree~ ss_tree"
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      40.0,
      464.0,
      127.0,
      22.0
     ],
     "text": "prepend recall_result"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "",
      ""
     ],
     "patching_rect": [
      304.0,
      376.0,
      160.0,
      22.0
     ],
     "text": "poly~ ss_voice 8"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      304.0,
      648.0,
      70.0,
      22.0
     ],
     "text": "plugout~"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1056.0,
      376.0,
      140.0,
      22.0
     ],
     "text": "udpsend 127.0.0.1 9000"
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      912.0,
      208.0,
      68.0,
      22.0
     ],
     "text": "strategy h"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      832.0,
      208.0,
      65.0,
      22.0
     ],
     "text": "strategy a"
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      992.0,
      208.0,
      63.0,
      22.0
     ],
     "text": "strategy r"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      544.0,
      152.0,
      24.0,
      24.0
     ],
     "presentation": 1,
     "presentation_rect": [
      336.0,
      152.0,
      16.0,
      16.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-30",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1480.0,
      96.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      302.0,
      152.0,
      32.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "SYNC",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      40.0,
      424.0,
      90.0,
      22.0
     ],
     "text": "route knearest"
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      416.0,
      536.0,
      135.0,
      22.0
     ],
     "text": "poly~ ss_reverb 1"
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      464.0,
      440.0,
      140.0,
      22.0
     ],
     "text": "pfft~ ss_sieve 8192 4"
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       134.0,
       101.0,
       600.0,
       1198.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3002",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          8.0,
          160.0,
          567.0,
          272.0
         ],
         "rounded": 4,
         "varname": "band_2"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3001",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          8.0,
          348.0,
          378.4,
          338.0
         ],
         "rounded": 4,
         "varname": "band_1"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3000",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          8.0,
          768.0,
          567.0,
          522.0
         ],
         "rounded": 4,
         "varname": "band_0"
        }
       },
       {
        "box": {
         "comment": "L",
         "id": "obj-1",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          80.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "R",
         "id": "obj-2",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          72.0,
          80.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          476.0,
          40.4,
          22.0
         ],
         "text": "abs~"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          208.0,
          476.0,
          40.4,
          22.0
         ],
         "text": "abs~"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "linecount": 2,
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          88.0,
          524.0,
          66.8,
          35.0
         ],
         "text": "maximum~"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          40.0,
          572.0,
          99.8,
          22.0
         ],
         "text": "slide~ 1 2400"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          612.0,
          106.4,
          22.0
         ],
         "text": "maximum~ 0.891"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          660.0,
          73.4,
          22.0
         ],
         "text": "!/~ 0.891"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          708.0,
          139.4,
          22.0
         ],
         "text": "rampsmooth~ 4800 96"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          80.0,
          476.0,
          106.4,
          22.0
         ],
         "text": "delay~ 192 192"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          40.0,
          796.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          24.0,
          836.0,
          40.4,
          22.0
         ],
         "text": "abs~"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          884.0,
          106.4,
          22.0
         ],
         "text": "minimum~ 0.891"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          144.0,
          884.0,
          66.8,
          22.0
         ],
         "text": "-~ 0.891"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          112.0,
          932.0,
          86.6,
          22.0
         ],
         "text": "maximum~ 0."
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          80.0,
          972.0,
          66.8,
          22.0
         ],
         "text": "*~ 9.174"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          64.0,
          1020.0,
          47.0,
          22.0
         ],
         "text": "tanh~"
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          32.0,
          1068.0,
          66.8,
          22.0
         ],
         "text": "*~ 0.109"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          1116.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          88.0,
          836.0,
          53.6,
          22.0
         ],
         "text": ">=~ 0."
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          240.0,
          884.0,
          47.0,
          22.0
         ],
         "text": "*~ 2."
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          216.0,
          932.0,
          47.0,
          22.0
         ],
         "text": "-~ 1."
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          104.0,
          1164.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          48.0,
          1204.0,
          119.6,
          22.0
         ],
         "text": "clip~ -0.98 0.98"
        }
       },
       {
        "box": {
         "comment": "L",
         "id": "obj-25",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          1252.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          272.0,
          476.0,
          106.4,
          22.0
         ],
         "text": "delay~ 192 192"
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          136.0,
          796.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          160.0,
          836.0,
          40.4,
          22.0
         ],
         "text": "abs~"
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          304.0,
          884.0,
          106.4,
          22.0
         ],
         "text": "minimum~ 0.891"
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          432.0,
          884.0,
          66.8,
          22.0
         ],
         "text": "-~ 0.891"
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          400.0,
          932.0,
          86.6,
          22.0
         ],
         "text": "maximum~ 0."
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          368.0,
          972.0,
          66.8,
          22.0
         ],
         "text": "*~ 9.174"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          352.0,
          1020.0,
          47.0,
          22.0
         ],
         "text": "tanh~"
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          320.0,
          1068.0,
          66.8,
          22.0
         ],
         "text": "*~ 0.109"
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          304.0,
          1116.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          224.0,
          836.0,
          53.6,
          22.0
         ],
         "text": ">=~ 0."
        }
       },
       {
        "box": {
         "id": "obj-37",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          520.0,
          884.0,
          47.0,
          22.0
         ],
         "text": "*~ 2."
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          504.0,
          932.0,
          47.0,
          22.0
         ],
         "text": "-~ 1."
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          392.0,
          1164.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          336.0,
          1204.0,
          119.6,
          22.0
         ],
         "text": "clip~ -0.98 0.98"
        }
       },
       {
        "box": {
         "comment": "R",
         "id": "obj-41",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          328.0,
          1252.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-42",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          360.0,
          20.0
         ],
         "text": "MASTER: tone, then a limiter transparent below -1 dBFS"
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          516.0,
          87.2,
          20.0
         ],
         "text": "peak of L, R"
        }
       },
       {
        "box": {
         "id": "obj-44",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          152.0,
          564.0,
          93.3,
          20.0
         ],
         "text": "50 ms release"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          104.0,
          660.0,
          129.9,
          20.0
         ],
         "text": "gain: 1 below 0.891"
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          500.0,
          75.0,
          20.0
         ],
         "text": "look-ahead"
        }
       },
       {
        "box": {
         "id": "obj-47",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          1020.0,
          68.9,
          20.0
         ],
         "text": "soft knee"
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          184.0,
          1204.0,
          75.0,
          20.0
         ],
         "text": "last guard"
        }
       },
       {
        "box": {
         "id": "obj-3100",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          12.0,
          770.0,
          168.0,
          20.0
         ],
         "text": "SOFT KNEE, L AND R",
         "varname": "band_label_0"
        }
       },
       {
        "box": {
         "id": "obj-3101",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          12.0,
          350.0,
          128.0,
          20.0
         ],
         "text": "PEAK AND GAIN",
         "varname": "band_label_1"
        }
       },
       {
        "box": {
         "id": "obj-3102",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          114.0,
          240.0,
          20.0
         ],
         "text": "<- poly~ ss_voice, poly~ ss_reverb, ..."
        }
       },
       {
        "box": {
         "id": "obj-3103",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          72.0,
          136.0,
          240.0,
          20.0
         ],
         "text": "<- poly~ ss_voice, poly~ ss_reverb, ..."
        }
       },
       {
        "box": {
         "id": "obj-3104",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          74.0,
          1257.0,
          160.0,
          20.0
         ],
         "text": "-> plugout~, live.meter~"
        }
       },
       {
        "box": {
         "id": "obj-3105",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          362.0,
          1257.0,
          160.0,
          20.0
         ],
         "text": "-> plugout~, live.meter~"
        }
       },
       {
        "box": {
         "id": "obj-3106",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          12.0,
          162.0,
          56.0,
          20.0
         ],
         "text": "TONE",
         "varname": "band_label_2"
        }
       },
       {
        "box": {
         "id": "obj-60",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          16.0,
          192.0,
          72.0,
          22.0
         ],
         "text": "mc.pack~ 2",
         "outlettype": [
          "multichannelsignal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 5,
         "patching_rect": [
          200.0,
          200.0,
          128.0,
          22.0
         ],
         "text": "filtercoeff~ highpass",
         "outlettype": [
          "signal",
          "signal",
          "signal",
          "signal",
          "signal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-62",
         "maxclass": "newobj",
         "numinlets": 6,
         "numoutlets": 1,
         "patching_rect": [
          16.0,
          240.0,
          80.0,
          22.0
         ],
         "text": "mc.biquad~",
         "outlettype": [
          "multichannelsignal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-63",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 5,
         "patching_rect": [
          200.0,
          280.0,
          136.0,
          22.0
         ],
         "text": "filtercoeff~ peaknotch",
         "outlettype": [
          "signal",
          "signal",
          "signal",
          "signal",
          "signal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-64",
         "maxclass": "newobj",
         "numinlets": 6,
         "numoutlets": 1,
         "patching_rect": [
          16.0,
          320.0,
          80.0,
          22.0
         ],
         "text": "mc.biquad~",
         "outlettype": [
          "multichannelsignal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-65",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 5,
         "patching_rect": [
          200.0,
          352.0,
          136.0,
          22.0
         ],
         "text": "filtercoeff~ highshelf",
         "outlettype": [
          "signal",
          "signal",
          "signal",
          "signal",
          "signal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-66",
         "maxclass": "newobj",
         "numinlets": 6,
         "numoutlets": 1,
         "patching_rect": [
          16.0,
          392.0,
          80.0,
          22.0
         ],
         "text": "mc.biquad~",
         "outlettype": [
          "multichannelsignal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-67",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          16.0,
          432.0,
          80.0,
          22.0
         ],
         "text": "mc.unpack~ 2",
         "outlettype": [
          "signal",
          "signal"
         ]
        }
       },
       {
        "box": {
         "id": "obj-68",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          168.0,
          88.0,
          22.0
         ],
         "text": "loadmess 120",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-69",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          312.0,
          168.0,
          96.0,
          22.0
         ],
         "text": "loadmess 0.707",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-70",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          248.0,
          96.0,
          22.0
         ],
         "text": "loadmess 3000",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-71",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          312.0,
          248.0,
          96.0,
          22.0
         ],
         "text": "loadmess 0.708",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-72",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          424.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "loadmess 0.9",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-73",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          320.0,
          96.0,
          22.0
         ],
         "text": "loadmess 8000",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-74",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          312.0,
          320.0,
          88.0,
          22.0
         ],
         "text": "loadmess 0.63",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-75",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          424.0,
          320.0,
          72.0,
          22.0
         ],
         "text": "loadmess 1.",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-76",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          352.0,
          200.0,
          112.0,
          20.0
         ],
         "text": "under 120 Hz out"
        }
       },
       {
        "box": {
         "id": "obj-77",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          352.0,
          280.0,
          88.0,
          20.0
         ],
         "text": "3 kHz -3 dB"
        }
       },
       {
        "box": {
         "id": "obj-78",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          352.0,
          352.0,
          112.0,
          20.0
         ],
         "text": "over 8 kHz -4 dB"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-11",
          0
         ],
         "source": [
          "obj-10",
          0
         ],
         "midpoints": [
          90.0,
          506.0,
          16.0,
          506.0,
          16.0,
          788.0,
          50.0,
          788.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          0
         ],
         "order": 1,
         "source": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          0
         ],
         "order": 0,
         "source": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          0
         ],
         "order": 1,
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "order": 0,
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-19",
          0
         ],
         "source": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          0
         ],
         "source": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          0
         ],
         "source": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          0
         ],
         "source": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          0
         ],
         "source": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-19",
          1
         ],
         "source": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-23",
          0
         ],
         "source": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-21",
          0
         ],
         "source": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          0
         ],
         "source": [
          "obj-21",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-23",
          1
         ],
         "source": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-24",
          0
         ],
         "source": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-25",
          0
         ],
         "source": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-27",
          0
         ],
         "source": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-28",
          0
         ],
         "order": 1,
         "source": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-36",
          0
         ],
         "order": 0,
         "source": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-29",
          0
         ],
         "order": 1,
         "source": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-30",
          0
         ],
         "order": 0,
         "source": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-35",
          0
         ],
         "source": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-31",
          0
         ],
         "source": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-32",
          0
         ],
         "source": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-33",
          0
         ],
         "source": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-34",
          0
         ],
         "source": [
          "obj-33",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-35",
          1
         ],
         "source": [
          "obj-34",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-39",
          0
         ],
         "source": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-37",
          0
         ],
         "source": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-38",
          0
         ],
         "source": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-39",
          1
         ],
         "source": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-40",
          0
         ],
         "source": [
          "obj-39",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          1
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-41",
          0
         ],
         "source": [
          "obj-40",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          0
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          0
         ],
         "source": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          1
         ],
         "order": 1,
         "source": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-27",
          1
         ],
         "order": 0,
         "source": [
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
          "obj-60",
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
          "obj-60",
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
          "obj-62",
          0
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
          "obj-64",
          0
         ],
         "destination": [
          "obj-66",
          0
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
          "obj-67",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          0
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
          "obj-61",
          1
         ],
         "destination": [
          "obj-62",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          2
         ],
         "destination": [
          "obj-62",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          3
         ],
         "destination": [
          "obj-62",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          4
         ],
         "destination": [
          "obj-62",
          5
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
          "obj-64",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          1
         ],
         "destination": [
          "obj-64",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          2
         ],
         "destination": [
          "obj-64",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          3
         ],
         "destination": [
          "obj-64",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-63",
          4
         ],
         "destination": [
          "obj-64",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          0
         ],
         "destination": [
          "obj-66",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          1
         ],
         "destination": [
          "obj-66",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          2
         ],
         "destination": [
          "obj-66",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          3
         ],
         "destination": [
          "obj-66",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-65",
          4
         ],
         "destination": [
          "obj-66",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
          0
         ],
         "destination": [
          "obj-61",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-69",
          0
         ],
         "destination": [
          "obj-61",
          2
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
          "obj-63",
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
          "obj-63",
          1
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
          "obj-63",
          2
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
          "obj-65",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-74",
          0
         ],
         "destination": [
          "obj-65",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-75",
          0
         ],
         "destination": [
          "obj-65",
          2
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
          "obj-10",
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
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-67",
          1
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
          "obj-67",
          1
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      304.0,
      600.0,
      110.0,
      22.0
     ],
     "text": "p master"
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      464.0,
      488.0,
      50.0,
      22.0
     ],
     "text": "*~ 0.3"
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      528.0,
      488.0,
      50.0,
      22.0
     ],
     "text": "*~ 0.3"
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      752.0,
      208.0,
      70.0,
      22.0
     ],
     "text": "strategy m"
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1064.0,
      208.0,
      86.0,
      22.0
     ],
     "text": "strategy auto"
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      752.0,
      240.0,
      78.0,
      22.0
     ],
     "text": "ablation r"
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      848.0,
      240.0,
      78.0,
      22.0
     ],
     "text": "ablation a"
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      928.0,
      240.0,
      78.0,
      22.0
     ],
     "text": "ablation h"
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1024.0,
      240.0,
      78.0,
      22.0
     ],
     "text": "ablation off"
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      40.0,
      520.0,
      170.0,
      22.0
     ],
     "text": "buffer~ ss_chroma_sieve 1 1"
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 10.0,
     "id": "obj-66",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      856.0,
      416.0,
      266.8,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      62.0,
      44.0,
      206.0,
      18.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_lcd_control_fg"
      }
     },
     "text": "loop - waiting for the chord clip",
     "textcolor": [
      0.931948395395052,
      0.771744459193783,
      0.523883756405412,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "live.numbox",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      416.0,
      152.0,
      44.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      392.0,
      152.0,
      40.0,
      15.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "align shift",
       "parameter_mmax": 200.0,
       "parameter_mmin": -200.0,
       "parameter_modmode": 0,
       "parameter_shortname": "shift",
       "parameter_type": 0,
       "parameter_unitstyle": 2
      }
     },
     "varname": "shift"
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-70",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1616.0,
      96.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      358.0,
      152.0,
      32.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "SHIFT",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "live.numbox",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      480.0,
      152.0,
      44.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      8.0,
      130.0,
      56.0,
      15.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_initial": [
        2.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "ghost gain",
       "parameter_mmax": 4.0,
       "parameter_modmode": 0,
       "parameter_shortname": "ghost",
       "parameter_type": 0,
       "parameter_unitstyle": 1
      }
     },
     "varname": "ghost"
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-76",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1752.0,
      96.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      112.0,
      64.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "GHOST GAIN",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "live.text",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      600.0,
      152.0,
      60.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      72.0,
      128.0,
      64.0,
      18.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "val1",
        "val2"
       ],
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "harmony",
       "parameter_mmax": 1,
       "parameter_modmode": 0,
       "parameter_shortname": "harmony",
       "parameter_type": 2
      }
     },
     "text": "OFF",
     "texton": "ON",
     "varname": "harmony"
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "int",
      "int"
     ],
     "patching_rect": [
      640.0,
      440.0,
      61.0,
      22.0
     ],
     "text": "change 0."
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      640.0,
      480.0,
      155.0,
      22.0
     ],
     "text": "prepend set_harm_latency"
    }
   },
   {
    "box": {
     "id": "obj-110",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       744.0,
       576.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          552.0,
          112.0,
          162.0,
          22.0
         ],
         "text": "buffer~ _query_chroma 12 1"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          328.0,
          115.0,
          22.0
         ],
         "text": "receive ss_segment"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          112.0,
          122.0,
          22.0
         ],
         "text": "receive ss_autonomy"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          168.0,
          110.0,
          22.0
         ],
         "text": "prepend autonomy"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          112.0,
          88.0,
          22.0
         ],
         "text": "receive ss_act"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          168.0,
          168.0,
          72.0,
          22.0
         ],
         "text": "prepend act"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          280.0,
          112.0,
          190.0,
          22.0
         ],
         "text": "metro 4n @active 1 @quantize 4n"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          256.0,
          168.0,
          38.0,
          22.0
         ],
         "text": "beat"
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          "int"
         ],
         "patching_rect": [
          312.0,
          168.0,
          75.0,
          22.0
         ],
         "text": "adstatus sr"
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          208.0,
          140.0,
          22.0
         ],
         "text": "prepend set_samplerate"
        }
       },
       {
        "box": {
         "comment": "from live.thisdevice",
         "id": "obj-20000",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          312.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20001",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          518.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20002",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          518.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20003",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          518.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20004",
         "index": 4,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          518.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20005",
         "index": 5,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          256.0,
          518.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-20006",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          404.4,
          20.0
         ],
         "text": "INPUTS: autonomy, act, segments, beat and bar, sample rate, to the js"
        }
       },
       {
        "box": {
         "id": "obj-20007",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          163.0,
          328.0,
          88.0,
          20.0
         ],
         "text": "<- ss.listener"
        }
       },
       {
        "box": {
         "id": "obj-20008",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          88.0,
          104.0,
          20.0
         ],
         "text": "<- ss.autonomy"
        }
       },
       {
        "box": {
         "id": "obj-20009",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          88.0,
          104.0,
          20.0
         ],
         "text": "<- ss.autonomy"
        }
       },
       {
        "box": {
         "id": "obj-20010",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          346.0,
          53.0,
          120.0,
          20.0
         ],
         "text": "<- live.thisdevice"
        }
       },
       {
        "box": {
         "id": "obj-20011",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          402.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20012",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          424.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20013",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          446.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20014",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          468.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20015",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          256.0,
          490.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 9,
         "patching_rect": [
          416.0,
          168.0,
          64.0,
          22.0
         ],
         "text": "transport",
         "outlettype": [
          "int",
          "int",
          "float",
          "float",
          "float",
          "list",
          "int",
          "float",
          "list"
         ]
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          416.0,
          208.0,
          64.0,
          22.0
         ],
         "text": "pack 0 0",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-42",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          416.0,
          248.0,
          104.0,
          22.0
         ],
         "text": "prepend songpos",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          488.0,
          168.0,
          128.0,
          20.0
         ],
         "text": "Live's bar and beat"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-20001",
          0
         ],
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20002",
          0
         ],
         "source": [
          "obj-14",
          0
         ],
         "midpoints": [
          50.0,
          198.0,
          32.0,
          198.0,
          32.0,
          510.0,
          98.0,
          510.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          0
         ],
         "source": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20004",
          0
         ],
         "source": [
          "obj-16",
          0
         ],
         "midpoints": [
          178.0,
          198.0,
          188.0,
          198.0,
          188.0,
          510.0,
          186.0,
          510.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-31",
          0
         ],
         "source": [
          "obj-20000",
          0
         ],
         "midpoints": [
          322.0,
          86.0,
          272.0,
          86.0,
          272.0,
          160.0,
          322.0,
          160.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-25",
          0
         ],
         "source": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20005",
          0
         ],
         "source": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-32",
          0
         ],
         "source": [
          "obj-31",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20003",
          0
         ],
         "source": [
          "obj-32",
          0
         ],
         "midpoints": [
          50.0,
          238.0,
          32.0,
          238.0,
          32.0,
          510.0,
          138.0,
          510.0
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
       },
       {
        "patchline": {
         "source": [
          "obj-40",
          1
         ],
         "destination": [
          "obj-41",
          1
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
          "obj-42",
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
          "obj-20005",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      176.0,
      208.0,
      150.0,
      22.0
     ],
     "text": "p inputs"
    }
   },
   {
    "box": {
     "id": "obj-111",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 9,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       1248.0,
       664.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1008.0,
          230.0,
          75.0,
          22.0
         ],
         "text": "loadmess 1"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          304.0,
          326.0,
          135.0,
          22.0
         ],
         "text": "prepend set_beat_sync"
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          326.0,
          114.0,
          22.0
         ],
         "text": "set_fx_depth 1"
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          326.0,
          114.0,
          22.0
         ],
         "text": "set_fx_depth 0"
        }
       },
       {
        "box": {
         "format": 6,
         "id": "obj-37",
         "maxclass": "flonum",
         "maximum": 1.0,
         "minimum": 0.0,
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          808.0,
          230.0,
          50.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          512.0,
          286.0,
          156.0,
          22.0
         ],
         "text": "prepend set_fx_depth"
        }
       },
       {
        "box": {
         "id": "obj-69",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          286.0,
          150.0,
          22.0
         ],
         "text": "prepend set_align_shift"
        }
       },
       {
        "box": {
         "id": "obj-77",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          208.0,
          286.0,
          145.0,
          22.0
         ],
         "text": "prepend set_ghost_gain"
        }
       },
       {
        "box": {
         "id": "obj-79",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          286.0,
          125.0,
          22.0
         ],
         "text": "prepend set_harmony"
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          880.0,
          222.0,
          75.0,
          20.0
         ],
         "text": "0 = bypass"
        }
       },
       {
        "box": {
         "comment": "from shift",
         "id": "obj-20000",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from ghost",
         "id": "obj-20001",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          208.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from toggle",
         "id": "obj-20002",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          304.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from harmony",
         "id": "obj-20003",
         "index": 4,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20004",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20005",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20006",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20007",
         "index": 4,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          224.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20008",
         "index": 5,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          304.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20009",
         "index": 6,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          368.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20010",
         "index": 7,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          512.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to toggle",
         "id": "obj-20011",
         "index": 8,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1008.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-20012",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          264.1,
          20.0
         ],
         "text": "CONTROLS: each one is a message to the js"
        }
       },
       {
        "box": {
         "comment": "from mute",
         "id": "obj-20013",
         "index": 5,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1112.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20014",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1112.0,
          286.0,
          105.0,
          22.0
         ],
         "text": "prepend set_mute"
        }
       },
       {
        "box": {
         "comment": "to js ss_recall_logic.js @autowatch 1",
         "id": "obj-20015",
         "index": 9,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1112.0,
          604.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20016",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          82.0,
          56.0,
          20.0
         ],
         "text": "<- shift"
        }
       },
       {
        "box": {
         "id": "obj-20017",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          208.0,
          104.0,
          64.0,
          20.0
         ],
         "text": "<- ghost"
        }
       },
       {
        "box": {
         "id": "obj-20018",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          304.0,
          126.0,
          72.0,
          20.0
         ],
         "text": "<- toggle"
        }
       },
       {
        "box": {
         "id": "obj-20019",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          368.0,
          148.0,
          88.0,
          20.0
         ],
         "text": "<- harmony"
        }
       },
       {
        "box": {
         "id": "obj-20020",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1112.0,
          170.0,
          64.0,
          20.0
         ],
         "text": "<- mute"
        }
       },
       {
        "box": {
         "id": "obj-20021",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          400.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20022",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          422.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20023",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          444.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20024",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          224.0,
          466.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20025",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          304.0,
          488.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20026",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          368.0,
          510.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20027",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          512.0,
          532.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20028",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1008.0,
          554.0,
          72.0,
          20.0
         ],
         "text": "-> toggle"
        }
       },
       {
        "box": {
         "id": "obj-20029",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1112.0,
          576.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-69",
          0
         ],
         "source": [
          "obj-20000",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-77",
          0
         ],
         "source": [
          "obj-20001",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-28",
          0
         ],
         "midpoints": [
          313.5,
          206.0,
          352.0,
          206.0,
          352.0,
          318.0,
          313.5,
          318.0
         ],
         "source": [
          "obj-20002",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-79",
          0
         ],
         "source": [
          "obj-20003",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20014",
          0
         ],
         "source": [
          "obj-20013",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20015",
          0
         ],
         "source": [
          "obj-20014",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20011",
          0
         ],
         "source": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20008",
          0
         ],
         "source": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20004",
          0
         ],
         "source": [
          "obj-35",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20006",
          0
         ],
         "source": [
          "obj-36",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-38",
          0
         ],
         "midpoints": [
          817.5,
          310.0,
          136.0,
          310.0,
          136.0,
          326.0,
          521.5,
          326.0
         ],
         "source": [
          "obj-37",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20010",
          0
         ],
         "source": [
          "obj-38",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20005",
          0
         ],
         "midpoints": [
          49.5,
          310.0,
          32.0,
          310.0,
          32.0,
          390.0,
          97.5,
          390.0
         ],
         "source": [
          "obj-69",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20007",
          0
         ],
         "midpoints": [
          217.5,
          310.0,
          168.0,
          310.0,
          168.0,
          390.0,
          233.5,
          390.0
         ],
         "source": [
          "obj-77",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20009",
          0
         ],
         "midpoints": [
          377.5,
          310.0,
          448.0,
          310.0,
          448.0,
          390.0,
          377.5,
          390.0
         ],
         "source": [
          "obj-79",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      416.0,
      208.0,
      204.0,
      22.0
     ],
     "text": "p controls"
    }
   },
   {
    "box": {
     "id": "obj-112",
     "maxclass": "newobj",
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
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       101.0,
       1568.0,
       902.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-110",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1424.0,
          164.0,
          120.0,
          602.0
         ],
         "rounded": 4,
         "varname": "band_0"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3004",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          32.0,
          156.0,
          436.0,
          610.0
         ],
         "rounded": 4,
         "varname": "band_4"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3003",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          528.0,
          180.0,
          146.0,
          586.0
         ],
         "rounded": 4,
         "varname": "band_3"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3002",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          704.0,
          180.0,
          106.0,
          586.0
         ],
         "rounded": 4,
         "varname": "band_2"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3001",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          872.0,
          164.0,
          440.0,
          602.0
         ],
         "rounded": 4,
         "varname": "band_1"
        }
       },
       {
        "box": {
         "background": 1,
         "bgcolor": [
          0.5,
          0.5,
          0.5,
          0.09
         ],
         "id": "obj-3000",
         "maxclass": "panel",
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1312.0,
          164.0,
          96.0,
          602.0
         ],
         "rounded": 4,
         "varname": "band_0"
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 7,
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
          40.0,
          112.0,
          280.0,
          22.0
         ],
         "text": "route match strategy form leak status voices rest"
        }
       },
       {
        "box": {
         "id": "obj-54",
         "maxclass": "newobj",
         "numinlets": 4,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          248.0,
          360.0,
          22.0
         ],
         "text": "if $i4 == 1 then set loop $i1 · ending else out2 $i1 $i2 $i3"
        }
       },
       {
        "box": {
         "id": "obj-55",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          336.0,
          420.0,
          22.0
         ],
         "text": "if $i2 < 0 && $i1 == 0 then set loop $i1 · intro else out2 $i1 $i2 $i3"
        }
       },
       {
        "box": {
         "id": "obj-56",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          440.0,
          350.0,
          22.0
         ],
         "text": "if $i2 < 0 then set loop $i1 · rest else out2 $i1 $i2 $i3"
        }
       },
       {
        "box": {
         "id": "obj-57",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "int",
          "int"
         ],
         "patching_rect": [
          40.0,
          480.0,
          90.0,
          22.0
         ],
         "text": "unpack 0 0 0"
        }
       },
       {
        "box": {
         "id": "obj-58",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          40.0,
          528.0,
          30.0,
          22.0
         ],
         "text": "+ 1"
        }
       },
       {
        "box": {
         "id": "obj-59",
         "maxclass": "newobj",
         "numinlets": 5,
         "numoutlets": 5,
         "outlettype": [
          "bang",
          "bang",
          "bang",
          "bang",
          ""
         ],
         "patching_rect": [
          88.0,
          528.0,
          90.0,
          22.0
         ],
         "text": "sel 0 1 2 3"
        }
       },
       {
        "box": {
         "id": "obj-60",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          576.0,
          34.0,
          22.0
         ],
         "text": "A1"
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          88.0,
          576.0,
          34.0,
          22.0
         ],
         "text": "A2"
        }
       },
       {
        "box": {
         "id": "obj-62",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          144.0,
          576.0,
          34.0,
          22.0
         ],
         "text": "B1"
        }
       },
       {
        "box": {
         "id": "obj-63",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          192.0,
          576.0,
          34.0,
          22.0
         ],
         "text": "B2"
        }
       },
       {
        "box": {
         "id": "obj-64",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          616.0,
          230.0,
          22.0
         ],
         "text": "sprintf loop %ld · strophe %ld · %s"
        }
       },
       {
        "box": {
         "id": "obj-65",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          664.0,
          80.0,
          22.0
         ],
         "text": "prepend set"
        }
       },
       {
        "box": {
         "id": "obj-72",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "int",
          "int",
          "int"
         ],
         "patching_rect": [
          40.0,
          192.0,
          100.0,
          22.0
         ],
         "text": "unpack 0 0 0 0"
        }
       },
       {
        "box": {
         "id": "obj-73",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "int",
          "int"
         ],
         "patching_rect": [
          40.0,
          288.0,
          90.0,
          22.0
         ],
         "text": "unpack 0 0 0"
        }
       },
       {
        "box": {
         "id": "obj-74",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "int",
          "int"
         ],
         "patching_rect": [
          40.0,
          384.0,
          90.0,
          22.0
         ],
         "text": "unpack 0 0 0"
        }
       },
       {
        "box": {
         "id": "obj-67",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          184.0,
          190.9,
          20.0
         ],
         "text": "[if] needs [unpack] before it"
        }
       },
       {
        "box": {
         "comment": "from js ss_recall_logic.js @autowatch 1",
         "id": "obj-20000",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to the form line",
         "id": "obj-20001",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to the form line",
         "id": "obj-20002",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to the form line",
         "id": "obj-20003",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to the form line",
         "id": "obj-20004",
         "index": 4,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-20005",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          347.0,
          20.0
         ],
         "text": "FORM: song position, status, leak, voices, rest -> text, ss_form"
        }
       },
       {
        "box": {
         "id": "obj-20006",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          536.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "prepend set"
        }
       },
       {
        "box": {
         "comment": "to the leak readout",
         "id": "obj-20007",
         "index": 5,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          536.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20008",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          536.0,
          288.0,
          130.0,
          20.0
         ],
         "text": "leak test result"
        }
       },
       {
        "box": {
         "id": "obj-20009",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          712.0,
          208.0,
          80.0,
          22.0
         ],
         "text": "prepend set"
        }
       },
       {
        "box": {
         "comment": "to the status line",
         "id": "obj-20010",
         "index": 6,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          712.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20011",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          712.0,
          248.0,
          90.0,
          20.0
         ],
         "text": "status line"
        }
       },
       {
        "box": {
         "id": "obj-75",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 8,
         "outlettype": [
          "int",
          "int",
          "int",
          "int",
          "int",
          "int",
          "int",
          "int"
         ],
         "patching_rect": [
          880.0,
          192.0,
          400.0,
          22.0
         ],
         "text": "t i i i i i i i i"
        }
       },
       {
        "box": {
         "id": "obj-76",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          880.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 1"
        }
       },
       {
        "box": {
         "id": "obj-90",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          880.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-77",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          936.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 2"
        }
       },
       {
        "box": {
         "id": "obj-91",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          936.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-78",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          992.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 4"
        }
       },
       {
        "box": {
         "id": "obj-92",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          992.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-79",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1040.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 8"
        }
       },
       {
        "box": {
         "id": "obj-93",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1040.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-80",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1096.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 16"
        }
       },
       {
        "box": {
         "id": "obj-94",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1096.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-81",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1152.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 32"
        }
       },
       {
        "box": {
         "id": "obj-95",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1152.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-82",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1208.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 64"
        }
       },
       {
        "box": {
         "id": "obj-96",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1208.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-83",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1264.0,
          240.0,
          40.0,
          22.0
         ],
         "text": "& 128"
        }
       },
       {
        "box": {
         "id": "obj-97",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1264.0,
          296.0,
          40.0,
          22.0
         ],
         "text": "!= 0"
        }
       },
       {
        "box": {
         "id": "obj-84",
         "maxclass": "newobj",
         "numinlets": 8,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          880.0,
          344.0,
          400.0,
          22.0
         ],
         "text": "pack 0 0 0 0 0 0 0 0"
        }
       },
       {
        "box": {
         "comment": "to the voice lights",
         "id": "obj-85",
         "index": 7,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          880.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-86",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1320.0,
          192.0,
          80.0,
          22.0
         ],
         "text": "prepend set"
        }
       },
       {
        "box": {
         "comment": "to the strategy readout",
         "id": "obj-87",
         "index": 8,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1320.0,
          912.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-88",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          880.0,
          400.0,
          130.0,
          20.0
         ],
         "text": "which voices sound"
        }
       },
       {
        "box": {
         "id": "obj-100",
         "maxclass": "newobj",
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
          536.0,
          208.0,
          120.0,
          22.0
         ],
         "text": "regexp ^leak:?.(.*)"
        }
       },
       {
        "box": {
         "id": "obj-3100",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1316.0,
          166.0,
          88.0,
          20.0
         ],
         "text": "STRATEGY",
         "varname": "band_label_0"
        }
       },
       {
        "box": {
         "id": "obj-3101",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          876.0,
          166.0,
          72.0,
          20.0
         ],
         "text": "VOICES",
         "varname": "band_label_1"
        }
       },
       {
        "box": {
         "id": "obj-3102",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          708.0,
          182.0,
          72.0,
          20.0
         ],
         "text": "STATUS",
         "varname": "band_label_2"
        }
       },
       {
        "box": {
         "id": "obj-3103",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          532.0,
          182.0,
          56.0,
          20.0
         ],
         "text": "LEAK",
         "varname": "band_label_3"
        }
       },
       {
        "box": {
         "id": "obj-3104",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          36.0,
          158.0,
          96.0,
          20.0
         ],
         "text": "LOOP LINE",
         "varname": "band_label_4"
        }
       },
       {
        "box": {
         "id": "obj-20012",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          74.0,
          53.0,
          88.0,
          20.0
         ],
         "text": "<- js outlet 4"
        }
       },
       {
        "box": {
         "id": "obj-20013",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          730.0,
          80.0,
          20.0
         ],
         "text": "-> form line"
        }
       },
       {
        "box": {
         "id": "obj-20014",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          752.0,
          80.0,
          20.0
         ],
         "text": "-> form line"
        }
       },
       {
        "box": {
         "id": "obj-20015",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          774.0,
          80.0,
          20.0
         ],
         "text": "-> form line"
        }
       },
       {
        "box": {
         "id": "obj-20016",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          796.0,
          80.0,
          20.0
         ],
         "text": "-> form line"
        }
       },
       {
        "box": {
         "id": "obj-20017",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          536.0,
          818.0,
          104.0,
          20.0
         ],
         "text": "-> leak readout"
        }
       },
       {
        "box": {
         "id": "obj-20018",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          712.0,
          840.0,
          88.0,
          20.0
         ],
         "text": "-> status line"
        }
       },
       {
        "box": {
         "id": "obj-20019",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          880.0,
          862.0,
          72.0,
          20.0
         ],
         "text": "-> unpack"
        }
       },
       {
        "box": {
         "id": "obj-20020",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1320.0,
          884.0,
          128.0,
          20.0
         ],
         "text": "-> strategy readout"
        }
       },
       {
        "box": {
         "id": "obj-111",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1428.0,
          166.0,
          56.0,
          20.0
         ],
         "text": "REST",
         "varname": "band_label_0"
        }
       },
       {
        "box": {
         "id": "obj-112",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1432.0,
          200.0,
          80.0,
          22.0
         ],
         "text": "prepend rest",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-113",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1432.0,
          248.0,
          64.0,
          22.0
         ],
         "text": "s ss_form",
         "outlettype": []
        }
       },
       {
        "box": {
         "id": "obj-114",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1432.0,
          272.0,
          104.0,
          20.0
         ],
         "text": "-> ss.listener"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-20006",
          0
         ],
         "source": [
          "obj-100",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20006",
          0
         ],
         "source": [
          "obj-100",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-100",
          0
         ],
         "source": [
          "obj-18",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20009",
          0
         ],
         "source": [
          "obj-18",
          4
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-72",
          0
         ],
         "source": [
          "obj-18",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-75",
          0
         ],
         "source": [
          "obj-18",
          5
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-86",
          0
         ],
         "source": [
          "obj-18",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          0
         ],
         "source": [
          "obj-20000",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20007",
          0
         ],
         "source": [
          "obj-20006",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20010",
          0
         ],
         "source": [
          "obj-20009",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20001",
          0
         ],
         "midpoints": [
          49.5,
          278.0,
          32.0,
          278.0,
          32.0,
          720.0,
          49.5,
          720.0
         ],
         "source": [
          "obj-54",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-73",
          0
         ],
         "source": [
          "obj-54",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20002",
          0
         ],
         "midpoints": [
          49.5,
          366.0,
          32.0,
          366.0,
          32.0,
          720.0,
          97.5,
          720.0
         ],
         "source": [
          "obj-55",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-74",
          0
         ],
         "source": [
          "obj-55",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20003",
          0
         ],
         "midpoints": [
          49.5,
          470.0,
          32.0,
          470.0,
          32.0,
          720.0,
          137.5,
          720.0
         ],
         "source": [
          "obj-56",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-57",
          0
         ],
         "source": [
          "obj-56",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "source": [
          "obj-57",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-59",
          0
         ],
         "source": [
          "obj-57",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-64",
          0
         ],
         "midpoints": [
          49.5,
          510.0,
          32.0,
          510.0,
          32.0,
          608.0,
          49.5,
          608.0
         ],
         "source": [
          "obj-57",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-64",
          1
         ],
         "midpoints": [
          49.5,
          558.0,
          82.0,
          558.0,
          82.0,
          608.0,
          155.0,
          608.0
         ],
         "source": [
          "obj-58",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-60",
          0
         ],
         "source": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-61",
          0
         ],
         "source": [
          "obj-59",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-62",
          0
         ],
         "source": [
          "obj-59",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-63",
          0
         ],
         "source": [
          "obj-59",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-64",
          2
         ],
         "source": [
          "obj-60",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-64",
          2
         ],
         "source": [
          "obj-61",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-64",
          2
         ],
         "source": [
          "obj-62",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-64",
          2
         ],
         "source": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-65",
          0
         ],
         "source": [
          "obj-64",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20004",
          0
         ],
         "source": [
          "obj-65",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-54",
          3
         ],
         "source": [
          "obj-72",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-54",
          2
         ],
         "source": [
          "obj-72",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-54",
          1
         ],
         "source": [
          "obj-72",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-54",
          0
         ],
         "source": [
          "obj-72",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-55",
          2
         ],
         "source": [
          "obj-73",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-55",
          1
         ],
         "source": [
          "obj-73",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-55",
          0
         ],
         "source": [
          "obj-73",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-56",
          2
         ],
         "source": [
          "obj-74",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-56",
          1
         ],
         "source": [
          "obj-74",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-56",
          0
         ],
         "source": [
          "obj-74",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-76",
          0
         ],
         "source": [
          "obj-75",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-77",
          0
         ],
         "source": [
          "obj-75",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-78",
          0
         ],
         "source": [
          "obj-75",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-79",
          0
         ],
         "source": [
          "obj-75",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-80",
          0
         ],
         "source": [
          "obj-75",
          4
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-81",
          0
         ],
         "source": [
          "obj-75",
          5
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-82",
          0
         ],
         "source": [
          "obj-75",
          6
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-83",
          0
         ],
         "source": [
          "obj-75",
          7
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-90",
          0
         ],
         "source": [
          "obj-76",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-91",
          0
         ],
         "source": [
          "obj-77",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-92",
          0
         ],
         "source": [
          "obj-78",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-93",
          0
         ],
         "source": [
          "obj-79",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-94",
          0
         ],
         "source": [
          "obj-80",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-95",
          0
         ],
         "source": [
          "obj-81",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-96",
          0
         ],
         "source": [
          "obj-82",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-97",
          0
         ],
         "source": [
          "obj-83",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-85",
          0
         ],
         "source": [
          "obj-84",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-87",
          0
         ],
         "source": [
          "obj-86",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          0
         ],
         "source": [
          "obj-90",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          1
         ],
         "source": [
          "obj-91",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          2
         ],
         "source": [
          "obj-92",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          3
         ],
         "source": [
          "obj-93",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          4
         ],
         "source": [
          "obj-94",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          5
         ],
         "source": [
          "obj-95",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          6
         ],
         "source": [
          "obj-96",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-84",
          7
         ],
         "source": [
          "obj-97",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          6
         ],
         "destination": [
          "obj-112",
          0
         ],
         "midpoints": [
          272.8571428571429,
          144.0,
          1442.0,
          144.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-112",
          0
         ],
         "destination": [
          "obj-113",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      856.0,
      376.0,
      132.0,
      22.0
     ],
     "text": "p form"
    }
   },
   {
    "box": {
     "id": "obj-113",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      520.0,
      304.0,
      239.7,
      20.0
     ],
     "text": "out: 1 query  2 voices  3 log  4 form"
    }
   },
   {
    "box": {
     "id": "obj-114",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      40.0,
      312.0,
      70.0,
      22.0
     ],
     "text": "leak_test"
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-115",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      928.0,
      504.0,
      265.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      220.0,
      129.0,
      210.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_lcd_control_fg"
      }
     },
     "text": "not measured",
     "textcolor": [
      0.931948395395052,
      0.771744459193783,
      0.523883756405412,
      1.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 14.0,
     "id": "obj-116",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      928.0,
      544.0,
      300.0,
      23.0
     ],
     "presentation": 1,
     "presentation_rect": [
      62.0,
      10.0,
      278.0,
      23.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_lcd_control_fg"
      }
     },
     "text": "silent input: vocal track Monitor In?",
     "textcolor": [
      0.931948395395052,
      0.771744459193783,
      0.523883756405412,
      1.0
     ]
    }
   },
   {
    "box": {
     "activebgoncolor": [
      1.0,
      0.349019607843137,
      0.372549019607843,
      1.0
     ],
     "fontsize": 14.0,
     "id": "obj-117",
     "maxclass": "live.text",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      680.0,
      152.0,
      44.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      352.0,
      6.0,
      80.0,
      56.0
     ],
     "saved_attribute_attributes": {
      "activebgoncolor": {
       "expression": "themecolor.live_record"
      },
      "valueof": {
       "parameter_enum": [
        "val1",
        "val2"
       ],
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "mute",
       "parameter_mmax": 1,
       "parameter_modmode": 0,
       "parameter_shortname": "mute",
       "parameter_type": 2
      }
     },
     "text": "MUTE",
     "texton": "MUTED",
     "varname": "mute"
    }
   },
   {
    "box": {
     "id": "obj-119",
     "maxclass": "live.meter~",
     "numinlets": 1,
     "numoutlets": 2,
     "orientation": 1,
     "outlettype": [
      "float",
      "int"
     ],
     "patching_rect": [
      416.0,
      648.0,
      60.0,
      6.0
     ],
     "presentation": 1,
     "presentation_rect": [
      176.0,
      84.0,
      256.0,
      10.0
     ],
     "slidercolor": [
      0.079348079365577,
      0.07934804057877,
      0.079348050547289,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-120",
     "maxclass": "live.meter~",
     "numinlets": 1,
     "numoutlets": 2,
     "orientation": 1,
     "outlettype": [
      "float",
      "int"
     ],
     "patching_rect": [
      416.0,
      664.0,
      60.0,
      6.0
     ],
     "presentation": 1,
     "presentation_rect": [
      176.0,
      98.0,
      256.0,
      10.0
     ],
     "slidercolor": [
      0.079348079365577,
      0.07934804057877,
      0.079348050547289,
      1.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-121",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1296.0,
      416.0,
      120.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      270.0,
      45.0,
      70.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_lcd_control_fg_alt"
      }
     },
     "text": "auto",
     "textcolor": [
      0.618934978328545,
      0.744701397656435,
      0.953750108255376,
      1.0
     ],
     "textjustification": 2
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-122",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1480.0,
      128.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      66.0,
      60.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "VOICES",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-123",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1616.0,
      128.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      174.0,
      66.0,
      40.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "OUT",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-124",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1752.0,
      128.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      152.0,
      48.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "RESEARCH",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "angle": 270.0,
     "background": 1,
     "bgcolor": [
      0.079348079365577,
      0.07934804057877,
      0.079348050547289,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.172137147130865,
      0.17213710084121,
      0.172137112999252,
      1.0
     ],
     "id": "obj-200",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1480.0,
      160.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      8.0,
      6.0,
      336.0,
      32.0
     ],
     "proportion": 0.39,
     "rounded": 3,
     "saved_attribute_attributes": {
      "bgfillcolor": {
       "expression": "themecolor.live_lcd_bg"
      },
      "bordercolor": {
       "expression": "themecolor.live_lcd_frame"
      }
     }
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-201",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1616.0,
      160.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      14.0,
      14.0,
      48.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_display_scale_text"
      }
     },
     "text": "STATUS",
     "textcolor": [
      0.657821949875413,
      0.657821776867812,
      0.657821821776255,
      1.0
     ]
    }
   },
   {
    "box": {
     "angle": 270.0,
     "background": 1,
     "bgcolor": [
      0.079348079365577,
      0.07934804057877,
      0.079348050547289,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.172137147130865,
      0.17213710084121,
      0.172137112999252,
      1.0
     ],
     "id": "obj-202",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1752.0,
      160.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      8.0,
      44.0,
      336.0,
      18.0
     ],
     "proportion": 0.39,
     "rounded": 3,
     "saved_attribute_attributes": {
      "bgfillcolor": {
       "expression": "themecolor.live_lcd_bg"
      },
      "bordercolor": {
       "expression": "themecolor.live_lcd_frame"
      }
     }
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-203",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1480.0,
      192.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      14.0,
      45.0,
      48.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_display_scale_text"
      }
     },
     "text": "FORM",
     "textcolor": [
      0.657821949875413,
      0.657821776867812,
      0.657821821776255,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-230",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 8,
     "outlettype": [
      "int",
      "int",
      "int",
      "int",
      "int",
      "int",
      "int",
      "int"
     ],
     "patching_rect": [
      1256.0,
      448.0,
      200.0,
      22.0
     ],
     "text": "unpack 0 0 0 0 0 0 0 0"
    }
   },
   {
    "box": {
     "id": "obj-210",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1256.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      8.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-211",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1280.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      28.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-212",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1312.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      48.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-213",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1336.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      68.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-214",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1360.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      88.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-215",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1384.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      108.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-216",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1408.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      128.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-217",
     "ignoreclick": 1,
     "maxclass": "led",
     "numinlets": 1,
     "numoutlets": 1,
     "offcolor": [
      0.257038688706909,
      0.257038620357998,
      0.25703863821866,
      1.0
     ],
     "oncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1440.0,
      496.0,
      18.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      148.0,
      84.0,
      12.0,
      12.0
     ],
     "saved_attribute_attributes": {
      "offcolor": {
       "expression": "themecolor.live_led_bg"
      },
      "oncolor": {
       "expression": "themecolor.live_control_selection"
      }
     }
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-220",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1616.0,
      256.0,
      144.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      96.0,
      168.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "1        2       3        4       5        6       7        8",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-204",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1752.0,
      192.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      70.0,
      112.0,
      64.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "HARMONY",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-205",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1480.0,
      224.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      142.0,
      112.0,
      64.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "LEAK TEST",
     "textcolor": [
      0.57636836783545,
      0.576368229540612,
      0.576368265679262,
      1.0
     ]
    }
   },
   {
    "box": {
     "angle": 270.0,
     "background": 1,
     "bgcolor": [
      0.079348079365577,
      0.07934804057877,
      0.079348050547289,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.172137147130865,
      0.17213710084121,
      0.172137112999252,
      1.0
     ],
     "id": "obj-206",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1616.0,
      224.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      216.0,
      128.0,
      216.0,
      18.0
     ],
     "proportion": 0.39,
     "rounded": 3,
     "saved_attribute_attributes": {
      "bgfillcolor": {
       "expression": "themecolor.live_lcd_bg"
      },
      "bordercolor": {
       "expression": "themecolor.live_lcd_frame"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-207",
     "maxclass": "live.line",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1752.0,
      224.0,
      40.0,
      5.0
     ],
     "presentation": 1,
     "presentation_rect": [
      8.0,
      148.0,
      424.0,
      5.0
     ]
    }
   },
   {
    "box": {
     "bgcolor": [
      0.279471418544607,
      0.279471350143365,
      0.279471368104493,
      1.0
     ],
     "button": 1,
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "htabcolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "id": "obj-231",
     "margin": 2,
     "maxclass": "tab",
     "multiline": 0,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      856.0,
      104.0,
      140.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      56.0,
      152.0,
      136.0,
      16.0
     ],
     "rounded": 2.0,
     "saved_attribute_attributes": {
      "bgcolor": {
       "expression": "themecolor.live_surface_bg"
      },
      "htabcolor": {
       "expression": "themecolor.live_control_selection"
      },
      "tabcolor": {
       "expression": "themecolor.live_control_bg"
      },
      "textcolor": {
       "expression": "themecolor.live_control_fg"
      }
     },
     "spacing_x": 2.0,
     "tabcolor": [
      0.261531128329206,
      0.261531061881087,
      0.261531079296546,
      1.0
     ],
     "tabs": [
      "m",
      "a",
      "h",
      "r",
      "auto"
     ],
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-232",
     "maxclass": "newobj",
     "numinlets": 6,
     "numoutlets": 6,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      856.0,
      144.0,
      110.0,
      22.0
     ],
     "text": "sel 0 1 2 3 4"
    }
   },
   {
    "box": {
     "bgcolor": [
      0.279471418544607,
      0.279471350143365,
      0.279471368104493,
      1.0
     ],
     "button": 1,
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "htabcolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "id": "obj-233",
     "margin": 2,
     "maxclass": "tab",
     "multiline": 0,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1040.0,
      104.0,
      110.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      200.0,
      152.0,
      96.0,
      16.0
     ],
     "rounded": 2.0,
     "saved_attribute_attributes": {
      "bgcolor": {
       "expression": "themecolor.live_surface_bg"
      },
      "htabcolor": {
       "expression": "themecolor.live_control_selection"
      },
      "tabcolor": {
       "expression": "themecolor.live_control_bg"
      },
      "textcolor": {
       "expression": "themecolor.live_control_fg"
      }
     },
     "spacing_x": 2.0,
     "tabcolor": [
      0.261531128329206,
      0.261531061881087,
      0.261531079296546,
      1.0
     ],
     "tabs": [
      "R",
      "A",
      "H",
      "off"
     ],
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-234",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      1040.0,
      144.0,
      100.0,
      22.0
     ],
     "text": "sel 0 1 2 3"
    }
   },
   {
    "box": {
     "bgcolor": [
      0.261531128329206,
      0.261531061881087,
      0.261531079296546,
      1.0
     ],
     "bgoncolor": [
      0.9,
      0.65,
      0.05,
      1.0
     ],
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-240",
     "maxclass": "textbutton",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      40.0,
      280.0,
      64.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      144.0,
      128.0,
      64.0,
      18.0
     ],
     "rounded": 3.0,
     "saved_attribute_attributes": {
      "bgcolor": {
       "expression": "themecolor.live_control_bg"
      },
      "bgoncolor": {
       "expression": "themecolor.live_control_selection"
      },
      "textcolor": {
       "expression": "themecolor.live_control_fg"
      },
      "textoncolor": {
       "expression": "themecolor.live_control_fg_on"
      },
      "textovercolor": {
       "expression": "themecolor.live_control_fg"
      }
     },
     "text": "MEASURE",
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ],
     "textoncolor": [
      0.079348079365577,
      0.07934804057877,
      0.079348050547289,
      1.0
     ],
     "textovercolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-3100",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      852.0,
      350.0,
      144.0,
      20.0
     ],
     "text": "FORM AND LIGHTS",
     "varname": "band_label_0"
    }
   },
   {
    "box": {
     "id": "obj-3101",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      300.0,
      350.0,
      152.0,
      20.0
     ],
     "text": "VOICES AND AUDIO",
     "varname": "band_label_1"
    }
   },
   {
    "box": {
     "id": "obj-3102",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      36.0,
      350.0,
      64.0,
      20.0
     ],
     "text": "QUERY",
     "varname": "band_label_2"
    }
   },
   {
    "box": {
     "id": "obj-3103",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      300.0,
      278.0,
      64.0,
      20.0
     ],
     "text": "LOGIC",
     "varname": "band_label_3"
    }
   },
   {
    "box": {
     "id": "obj-3104",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      748.0,
      78.0,
      88.0,
      20.0
     ],
     "text": "RESEARCH",
     "varname": "band_label_4"
    }
   },
   {
    "box": {
     "id": "obj-3105",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      412.0,
      126.0,
      88.0,
      20.0
     ],
     "text": "CONTROLS",
     "varname": "band_label_5"
    }
   },
   {
    "box": {
     "id": "obj-3106",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      36.0,
      254.0,
      96.0,
      20.0
     ],
     "text": "LEAK TEST",
     "varname": "band_label_6"
    }
   },
   {
    "box": {
     "id": "obj-3107",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      172.0,
      78.0,
      72.0,
      20.0
     ],
     "text": "DEVICE",
     "varname": "band_label_7"
    }
   },
   {
    "box": {
     "id": "obj-3108",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      36.0,
      78.0,
      56.0,
      20.0
     ],
     "text": "MIDI",
     "varname": "band_label_8"
    }
   },
   {
    "box": {
     "id": "obj-3109",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1476.0,
      74.0,
      104.0,
      20.0
     ],
     "text": "PANEL ONLY",
     "varname": "band_label_9"
    }
   },
   {
    "box": {
     "id": "obj-3110",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      16.0,
      40.0,
      520.0,
      20.0
     ],
     "text": "ss_segment, ss_autonomy, ss_act, chords -> [ss.recall] -> out, ss_form"
    }
   },
   {
    "box": {
     "id": "obj-3111",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      178.0,
      376.0,
      88.0,
      20.0
     ],
     "text": "<- ss.listener"
    }
   },
   {
    "box": {
     "id": "obj-3112",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      546.0,
      96.0,
      20.0
     ],
     "text": "js -> ss_sieve"
    }
   },
   {
    "box": {
     "id": "obj-3113",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      472.0,
      376.0,
      88.0,
      20.0
     ],
     "text": "-> ss_voice"
    }
   },
   {
    "box": {
     "id": "obj-3114",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      368.0,
      440.0,
      88.0,
      20.0
     ],
     "text": "-> ss_sieve"
    }
   },
   {
    "box": {
     "id": "obj-3115",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      559.0,
      536.0,
      88.0,
      20.0
     ],
     "text": "-> ss_reverb"
    }
   },
   {
    "box": {
     "id": "obj-3116",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1204.0,
      376.0,
      120.0,
      20.0
     ],
     "text": "-> osc_logger.py"
    }
   },
   {
    "box": {
     "id": "obj-3117",
     "linecount": 2,
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      176.0,
      234.0,
      120.0,
      33.0
     ],
     "text": "<- ss_segment,\nss_autonomy, ss_act"
    }
   },
   {
    "box": {
     "id": "obj-260",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1000.0,
      396.0,
      80.0,
      20.0
     ],
     "text": "-> ss_form"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-34",
      1
     ],
     "midpoints": [
      384.0,
      512.0,
      541.5,
      512.0
     ],
     "source": [
      "obj-10",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      0
     ],
     "source": [
      "obj-10",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-41",
      0
     ],
     "source": [
      "obj-10",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      1
     ],
     "source": [
      "obj-10",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-80",
      0
     ],
     "source": [
      "obj-10",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-110",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-110",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-110",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-110",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      0
     ],
     "source": [
      "obj-111",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-115",
      0
     ],
     "source": [
      "obj-112",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-116",
      0
     ],
     "source": [
      "obj-112",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-121",
      0
     ],
     "source": [
      "obj-112",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-230",
      0
     ],
     "source": [
      "obj-112",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-66",
      0
     ],
     "source": [
      "obj-112",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-66",
      0
     ],
     "source": [
      "obj-112",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-66",
      0
     ],
     "source": [
      "obj-112",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-66",
      0
     ],
     "source": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      4
     ],
     "source": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      921.5,
      240.0,
      313.5,
      240.0
     ],
     "source": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-110",
      0
     ],
     "order": 2,
     "source": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-68",
      0
     ],
     "order": 1,
     "source": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-75",
      0
     ],
     "order": 0,
     "source": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      841.5,
      240.0,
      313.5,
      240.0
     ],
     "source": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      1001.5,
      240.0,
      313.5,
      240.0
     ],
     "source": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-210",
      0
     ],
     "source": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-211",
      0
     ],
     "source": [
      "obj-230",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-212",
      0
     ],
     "source": [
      "obj-230",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-213",
      0
     ],
     "source": [
      "obj-230",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-214",
      0
     ],
     "source": [
      "obj-230",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-215",
      0
     ],
     "source": [
      "obj-230",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-216",
      0
     ],
     "source": [
      "obj-230",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-217",
      0
     ],
     "source": [
      "obj-230",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-232",
      0
     ],
     "source": [
      "obj-231",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-19",
      0
     ],
     "source": [
      "obj-232",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      0
     ],
     "source": [
      "obj-232",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-21",
      0
     ],
     "source": [
      "obj-232",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-46",
      0
     ],
     "source": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      0
     ],
     "source": [
      "obj-232",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-234",
      0
     ],
     "source": [
      "obj-233",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-48",
      0
     ],
     "midpoints": [
      1049.5,
      174.0,
      905.0,
      174.0,
      905.0,
      232.0,
      761.5,
      232.0
     ],
     "source": [
      "obj-234",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-49",
      0
     ],
     "midpoints": [
      1069.75,
      174.0,
      984.0,
      174.0,
      984.0,
      232.0,
      857.5,
      232.0
     ],
     "source": [
      "obj-234",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-50",
      0
     ],
     "midpoints": [
      1090.0,
      174.0,
      988.0,
      174.0,
      988.0,
      232.0,
      937.5,
      232.0
     ],
     "source": [
      "obj-234",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-51",
      0
     ],
     "midpoints": [
      1110.25,
      174.0,
      1063.0,
      174.0,
      1063.0,
      232.0,
      1033.5,
      232.0
     ],
     "source": [
      "obj-234",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-114",
      0
     ],
     "source": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      2
     ],
     "source": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-9",
      0
     ],
     "source": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      1
     ],
     "source": [
      "obj-34",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-5",
      0
     ],
     "source": [
      "obj-4",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      1
     ],
     "midpoints": [
      594.5,
      528.0,
      404.5,
      528.0
     ],
     "order": 1,
     "source": [
      "obj-41",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "order": 1,
     "source": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-43",
      0
     ],
     "order": 0,
     "source": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-44",
      0
     ],
     "order": 0,
     "source": [
      "obj-41",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      1
     ],
     "order": 1,
     "source": [
      "obj-42",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      0
     ],
     "order": 1,
     "source": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-119",
      0
     ],
     "order": 0,
     "source": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-120",
      0
     ],
     "midpoints": [
      404.5,
      630.0,
      408.0,
      630.0,
      408.0,
      656.0,
      425.5,
      656.0
     ],
     "order": 0,
     "source": [
      "obj-42",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      0
     ],
     "source": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      1
     ],
     "source": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      1073.5,
      240.0,
      313.5,
      240.0
     ],
     "source": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      761.5,
      288.0,
      313.5,
      288.0
     ],
     "source": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      857.5,
      288.0,
      313.5,
      288.0
     ],
     "source": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-6",
      0
     ],
     "source": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      937.5,
      288.0,
      313.5,
      288.0
     ],
     "source": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      0
     ],
     "source": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-10",
      0
     ],
     "source": [
      "obj-7",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-112",
      0
     ],
     "source": [
      "obj-7",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-17",
      0
     ],
     "source": [
      "obj-7",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-8",
      0
     ],
     "source": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      1
     ],
     "source": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      3
     ],
     "source": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-33",
      0
     ],
     "source": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-81",
      0
     ],
     "source": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      649.5,
      512.0,
      608.0,
      512.0,
      608.0,
      296.0,
      313.5,
      296.0
     ],
     "source": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      49.5,
      496.0,
      176.0,
      496.0,
      176.0,
      296.0,
      313.5,
      296.0
     ],
     "source": [
      "obj-9",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-117": [
    "mute",
    "mute",
    0
   ],
   "obj-68": [
    "align shift",
    "shift",
    0
   ],
   "obj-75": [
    "ghost gain",
    "ghost",
    0
   ],
   "obj-78": [
    "harmony",
    "harmony",
    0
   ],
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "fluid.kdtree~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.loudness~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.pitch~.mxo",
    "type": "iLaX"
   },
   {
    "name": "ss_recall_logic.js",
    "bootpath": "~/Desktop/SS/m4l",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "ss_reverb.maxpat",
    "bootpath": "~/Desktop/SS/m4l",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "ss_sieve.maxpat",
    "bootpath": "~/Desktop/SS/m4l",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "ss_voice.maxpat",
    "bootpath": "~/Desktop/SS/m4l",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   }
  ],
  "autosave": 0
 }
}