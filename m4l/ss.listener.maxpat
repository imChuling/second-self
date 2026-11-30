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
   1120.0,
   568.0
  ],
  "openinpresentation": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "devicewidth": 240.0,
  "description": "Second Self — Listener/Analyzer. Records, detects onsets, extracts chroma, builds dataset.",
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
     "id": "obj-3006",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      752.0,
      72.0,
      336.0,
      160.0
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
      24.0,
      68.0,
      470.0,
      138.0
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
      520.0,
      68.0,
      156.0,
      138.0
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
      24.0,
      212.0,
      216.0,
      227.0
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
      256.0,
      220.0,
      130.0,
      58.0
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
      256.0,
      292.0,
      416.0,
      90.0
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
      256.0,
      428.0,
      384.0,
      109.0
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
      380.8,
      20.0
     ],
     "text": "ss.listener: record, slice and analyse her voice"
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
      528.0,
      96.0,
      95.0,
      22.0
     ],
     "text": "live.thisdevice"
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      208.0,
      96.0,
      65.0,
      22.0
     ],
     "text": "plugin~"
    }
   },
   {
    "box": {
     "activebgcolor": [
      0.0,
      0.0,
      0.0,
      0.0
     ],
     "activebgoncolor": [
      1.0,
      0.349019607843137,
      0.372549019607843,
      1.0
     ],
     "bgcolor": [
      0.0,
      0.0,
      0.0,
      0.0
     ],
     "bordercolor": [
      0.0,
      0.0,
      0.0,
      0.0
     ],
     "focusbordercolor": [
      0.0,
      0.0,
      0.0,
      0.0
     ],
     "id": "obj-7",
     "maxclass": "live.toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      168.0,
      240.0,
      24.0,
      24.0
     ],
     "presentation": 1,
     "presentation_rect": [
      32.0,
      24.0,
      48.0,
      48.0
     ],
     "saved_attribute_attributes": {
      "activebgcolor": {
       "expression": ""
      },
      "activebgoncolor": {
       "expression": "themecolor.live_record"
      },
      "bgcolor": {
       "expression": ""
      },
      "bordercolor": {
       "expression": ""
      },
      "focusbordercolor": {
       "expression": ""
      },
      "valueof": {
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_longname": "REC",
       "parameter_mmax": 1,
       "parameter_modmode": 0,
       "parameter_shortname": "REC",
       "parameter_type": 2
      }
     },
     "varname": "REC"
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-8",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      760.0,
      96.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      30.0,
      4.0,
      56.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "RECORD",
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
     "id": "obj-15",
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
      264.0,
      352.0,
      220.0,
      22.0
     ],
     "saved_object_attributes": {
      "filename": "ss_listener_logic.js",
      "parameter_enable": 0
     },
     "text": "js ss_listener_logic.js @autowatch 1"
    }
   },
   {
    "box": {
     "bgcolor": [
      0.0,
      0.0,
      0.0,
      0.0
     ],
     "fontname": "Ableton Sans Medium",
     "fontsize": 14.0,
     "id": "obj-21",
     "ignoreclick": 1,
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      416.0,
      504.0,
      55.0,
      25.0
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      84.0,
      68.0,
      25.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_lcd_control_fg"
      }
     },
     "textcolor": [
      0.931948395395052,
      0.771744459193783,
      0.523883756405412,
      1.0
     ],
     "triangle": 0
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-22",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      872.0,
      96.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      38.0,
      88.0,
      72.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_display_scale_text"
      }
     },
     "text": "SEGMENTS",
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
     "id": "obj-26",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      416.0,
      136.0,
      70.0,
      22.0
     ],
     "text": "plugout~"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      "int"
     ],
     "patching_rect": [
      528.0,
      136.0,
      75.0,
      22.0
     ],
     "text": "adstatus sr"
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      528.0,
      176.0,
      140.0,
      22.0
     ],
     "text": "prepend set_samplerate"
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      32.0,
      136.0,
      65.0,
      22.0
     ],
     "text": "cross~ 85."
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      32.0,
      176.0,
      65.0,
      22.0
     ],
     "text": "cross~ 85."
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "live.toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      128.0,
      240.0,
      24.0,
      24.0
     ],
     "presentation": 1,
     "presentation_rect": [
      40.0,
      128.0,
      16.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "AUTO",
       "parameter_mmax": 1,
       "parameter_modmode": 0,
       "parameter_shortname": "AUTO",
       "parameter_type": 2
      }
     },
     "varname": "AUTO"
    }
   },
   {
    "box": {
     "fontname": "Ableton Sans Medium",
     "fontsize": 8.0,
     "id": "obj-64",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      984.0,
      96.0,
      104.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      100.0,
      128.0,
      128.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "play starts the take",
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
     "id": "obj-96",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 5,
     "outlettype": [
      "signal",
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
       680.0,
       902.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          40.0,
          208.0,
          165.0,
          22.0
         ],
         "text": "buffer~ ss_corpus 480000 1"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 3,
         "outlettype": [
          "bang",
          "bang",
          ""
         ],
         "patching_rect": [
          40.0,
          640.0,
          50.0,
          22.0
         ],
         "text": "sel 1 0"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          168.0,
          728.0,
          40.0,
          22.0
         ],
         "text": "start"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          40.0,
          728.0,
          110.0,
          22.0
         ],
         "text": "record~ ss_corpus"
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "int",
          "bang"
         ],
         "patching_rect": [
          96.0,
          680.0,
          40.0,
          22.0
         ],
         "text": "t 1 b"
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "int",
          "bang"
         ],
         "patching_rect": [
          40.0,
          680.0,
          40.0,
          22.0
         ],
         "text": "t 0 b"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          40.0,
          768.0,
          74.0,
          22.0
         ],
         "text": "snapshot~ 0"
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          824.0,
          80.0,
          22.0
         ],
         "text": "prepend stop"
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          224.0,
          208.0,
          212.0,
          22.0
         ],
         "text": "buffer~ ss_corpus_p 480000 1"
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
          96.0,
          264.0,
          29.5,
          22.0
         ],
         "text": "0"
        }
       },
       {
        "box": {
         "id": "obj-65",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          "bang"
         ],
         "patching_rect": [
          40.0,
          264.0,
          40.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "obj-66",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          320.0,
          90.0,
          22.0
         ],
         "text": "path live_set"
        }
       },
       {
        "box": {
         "id": "obj-67",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          376.0,
          70.0,
          22.0
         ],
         "text": "live.path"
        }
       },
       {
        "box": {
         "id": "obj-68",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          144.0,
          320.0,
          130.0,
          22.0
         ],
         "text": "property is_playing"
        }
       },
       {
        "box": {
         "id": "obj-69",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          416.0,
          90.0,
          22.0
         ],
         "saved_object_attributes": {
          "_persistence": 0
         },
         "text": "live.observer"
        }
       },
       {
        "box": {
         "id": "obj-70",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "int",
          "int"
         ],
         "patching_rect": [
          600.0,
          472.0,
          50.0,
          22.0
         ],
         "text": "change"
        }
       },
       {
        "box": {
         "id": "obj-71",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          536.0,
          60.0,
          22.0
         ],
         "text": "gate 1 1"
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
          40.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from cross~ 85.",
         "id": "obj-20001",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          88.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from AUTO",
         "id": "obj-20002",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          128.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from REC",
         "id": "obj-20003",
         "index": 4,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to snapshot~, snapshot~ 0",
         "id": "obj-20004",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          1014.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_listener_logic.js @autowatch 1",
         "id": "obj-20005",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          1014.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to REC",
         "id": "obj-20006",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          1014.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to REC",
         "id": "obj-20007",
         "index": 4,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          1014.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_listener_logic.js @autowatch 1",
         "id": "obj-20008",
         "index": 5,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          224.0,
          1014.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-20009",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          428.8,
          20.0
         ],
         "text": "RECORD: play starts the take; the filtered voice goes into ss_corpus"
        }
       },
       {
        "box": {
         "id": "obj-20010",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          184.0,
          88.0,
          20.0
         ],
         "text": "-> ss_voice"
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
          704.0,
          88.0,
          20.0
         ],
         "text": "-> ss_voice"
        }
       },
       {
        "box": {
         "id": "obj-20012",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          444.0,
          208.0,
          88.0,
          20.0
         ],
         "text": "-> ss_voice"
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
          82.0,
          120.0,
          20.0
         ],
         "text": "<- live.thisdevice"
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
          104.0,
          96.0,
          20.0
         ],
         "text": "<- cross~ 85."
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
          126.0,
          64.0,
          20.0
         ],
         "text": "<- AUTO"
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
          148.0,
          64.0,
          20.0
         ],
         "text": "<- REC"
        }
       },
       {
        "box": {
         "id": "obj-20017",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          898.0,
          80.0,
          20.0
         ],
         "text": "-> p onsets"
        }
       },
       {
        "box": {
         "id": "obj-20018",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          920.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20019",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          942.0,
          64.0,
          20.0
         ],
         "text": "-> REC"
        }
       },
       {
        "box": {
         "id": "obj-20020",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          964.0,
          64.0,
          20.0
         ],
         "text": "-> REC"
        }
       },
       {
        "box": {
         "id": "obj-20021",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          224.0,
          986.0,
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
          "obj-20008",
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
          "obj-20004",
          0
         ],
         "midpoints": [
          49.5,
          752.0,
          32.0,
          752.0,
          32.0,
          888.0,
          49.5,
          888.0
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
          "obj-33",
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
          "obj-51",
          0
         ],
         "midpoints": [
          49.5,
          184.0,
          32.0,
          184.0,
          32.0,
          256.0,
          105.5,
          256.0
         ],
         "order": 0,
         "source": [
          "obj-20000",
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
         "midpoints": [
          49.5,
          184.0,
          32.0,
          184.0,
          32.0,
          256.0,
          49.5,
          256.0
         ],
         "order": 1,
         "source": [
          "obj-20000",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          0
         ],
         "midpoints": [
          97.5,
          184.0,
          32.0,
          184.0,
          32.0,
          720.0,
          49.5,
          720.0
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
          "obj-71",
          0
         ],
         "midpoints": [
          137.5,
          184.0,
          32.0,
          184.0,
          32.0,
          528.0,
          49.5,
          528.0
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
          "obj-9",
          0
         ],
         "midpoints": [
          185.5,
          184.0,
          32.0,
          184.0,
          32.0,
          624.0,
          49.5,
          624.0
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
          "obj-10",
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
          "obj-11",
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
          "obj-11",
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
          "obj-33",
          0
         ],
         "midpoints": [
          70.5,
          712.0,
          0.0,
          712.0,
          0.0,
          768.0,
          49.5,
          768.0
         ],
         "source": [
          "obj-32",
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
          "obj-33",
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
          "obj-34",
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
          105.5,
          288.0,
          32.0,
          288.0,
          32.0,
          888.0,
          185.5,
          888.0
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
          "obj-66",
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
          "obj-68",
          0
         ],
         "source": [
          "obj-65",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-67",
          0
         ],
         "source": [
          "obj-66",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-69",
          1
         ],
         "source": [
          "obj-67",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-69",
          0
         ],
         "midpoints": [
          153.5,
          400.0,
          49.5,
          400.0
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
          "obj-70",
          0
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
          "obj-71",
          1
         ],
         "midpoints": [
          609.5,
          560.0,
          8.0,
          560.0,
          8.0,
          576.0,
          90.5,
          576.0
         ],
         "source": [
          "obj-70",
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
         "midpoints": [
          49.5,
          560.0,
          32.0,
          560.0,
          32.0,
          888.0,
          137.5,
          888.0
         ],
         "source": [
          "obj-71",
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
          "obj-9",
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
          "obj-9",
          1
         ]
        }
       }
      ]
     },
     "patching_rect": [
      40.0,
      280.0,
      150.0,
      22.0
     ],
     "text": "p record"
    }
   },
   {
    "box": {
     "id": "obj-97",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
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
       760.0,
       902.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          ""
         ],
         "patching_rect": [
          40.0,
          394.0,
          390.0,
          22.0
         ],
         "text": "fluid.onsetslice~ @metric 5 @threshold 0.2 @minslicelength 30"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          40.0,
          746.0,
          74.0,
          22.0
         ],
         "text": "snapshot~ 0"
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
          128.0,
          802.0,
          87.0,
          22.0
         ],
         "text": "prepend onset"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          "bang"
         ],
         "patching_rect": [
          40.0,
          450.0,
          45.0,
          22.0
         ],
         "text": "edge~"
        }
       },
       {
        "box": {
         "id": "obj-44",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          40.0,
          242.0,
          135.0,
          22.0
         ],
         "text": "average~ 1024 rms"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          128.0,
          298.0,
          72.0,
          22.0
         ],
         "text": ">~ 0.003"
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          40.0,
          354.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-56",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          40.0,
          186.0,
          120.0,
          22.0
         ],
         "text": "metro 20 @active 1"
        }
       },
       {
        "box": {
         "id": "obj-57",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          "bang"
         ],
         "patching_rect": [
          192.0,
          242.0,
          40.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "obj-58",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          40.0,
          298.0,
          70.0,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "obj-59",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          128.0,
          746.0,
          70.0,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "obj-60",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          802.0,
          70.0,
          22.0
         ],
         "text": "pack 0. 0."
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          850.0,
          90.0,
          22.0
         ],
         "text": "prepend level"
        }
       },
       {
        "box": {
         "id": "obj-62",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          178.0,
          184.8,
          20.0
         ],
         "text": "gate follows tonight's level"
        }
       },
       {
        "box": {
         "id": "obj-87",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          440.0,
          394.0,
          172.6,
          20.0
         ],
         "text": "onset = new spectral shape"
        }
       },
       {
        "box": {
         "comment": "from plugin~",
         "id": "obj-20000",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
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
         "comment": "from p record",
         "id": "obj-20001",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          88.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from p out: count, rebuild, gate",
         "id": "obj-20002",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          128.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_listener_logic.js @autowatch 1",
         "id": "obj-20003",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          966.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_listener_logic.js @autowatch 1",
         "id": "obj-20004",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          966.0,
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
          404.4,
          20.0
         ],
         "text": "ONSETS: level gate, onsets, her pitch; level and position to the js"
        }
       },
       {
        "box": {
         "id": "obj-20006",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          82.0,
          80.0,
          20.0
         ],
         "text": "<- plugin~"
        }
       },
       {
        "box": {
         "id": "obj-20007",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          104.0,
          80.0,
          20.0
         ],
         "text": "<- p record"
        }
       },
       {
        "box": {
         "id": "obj-20008",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          126.0,
          64.0,
          20.0
         ],
         "text": "<- p out"
        }
       },
       {
        "box": {
         "id": "obj-20009",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          916.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20010",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          128.0,
          938.0,
          88.0,
          20.0
         ],
         "text": "-> js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-90",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          440.0,
          186.0,
          320.0,
          22.0
         ],
         "text": "fluid.pitch~ @algorithm 2 @minfreq 80 @maxfreq 1000",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-91",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          440.0,
          226.0,
          80.0,
          22.0
         ],
         "text": "speedlim 40",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-92",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          440.0,
          266.0,
          88.0,
          22.0
         ],
         "text": "prepend pitch",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-93",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          536.0,
          226.0,
          160.0,
          20.0
         ],
         "text": "her pitch, for the shadow"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-28",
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
          "obj-20004",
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
          "obj-44",
          0
         ],
         "order": 1,
         "source": [
          "obj-20000",
          0
         ],
         "midpoints": [
          50.0,
          86.0,
          32.0,
          86.0,
          32.0,
          234.0,
          50.0,
          234.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-46",
          0
         ],
         "order": 0,
         "source": [
          "obj-20000",
          0
         ],
         "midpoints": [
          50.0,
          86.0,
          32.0,
          86.0,
          32.0,
          346.0,
          50.0,
          346.0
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
          "obj-20001",
          0
         ],
         "midpoints": [
          98.0,
          86.0,
          32.0,
          86.0,
          32.0,
          738.0,
          50.0,
          738.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-59",
          0
         ],
         "order": 0,
         "source": [
          "obj-20001",
          0
         ],
         "midpoints": [
          98.0,
          86.0,
          32.0,
          86.0,
          32.0,
          738.0,
          138.0,
          738.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-45",
          1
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
          "obj-13",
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
          "obj-45",
          0
         ],
         "order": 0,
         "source": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "order": 1,
         "source": [
          "obj-44",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-46",
          1
         ],
         "source": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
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
          "obj-57",
          0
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
          "obj-58",
          0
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
          "obj-59",
          0
         ],
         "source": [
          "obj-57",
          1
         ],
         "midpoints": [
          222.0,
          272.0,
          32.0,
          272.0,
          32.0,
          738.0,
          138.0,
          738.0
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
          "obj-58",
          0
         ],
         "midpoints": [
          50.0,
          328.0,
          32.0,
          328.0,
          32.0,
          794.0,
          50.0,
          794.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-60",
          1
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
          "obj-60",
          0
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
          "obj-61",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20000",
          0
         ],
         "destination": [
          "obj-90",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-90",
          0
         ],
         "destination": [
          "obj-91",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-91",
          0
         ],
         "destination": [
          "obj-92",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-92",
          0
         ],
         "destination": [
          "obj-20003",
          0
         ],
         "midpoints": [
          450.0,
          296.0,
          432.0,
          296.0,
          432.0,
          958.0,
          50.0,
          958.0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      264.0,
      248.0,
      114.0,
      22.0
     ],
     "text": "p onsets"
    }
   },
   {
    "box": {
     "id": "obj-98",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 2,
     "outlettype": [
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
       1120.0,
       902.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          40.0,
          112.0,
          150.0,
          22.0
         ],
         "text": "buffer~ _chroma_temp 1 1"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          208.0,
          112.0,
          147.0,
          22.0
         ],
         "text": "buffer~ _mean_temp 12 1"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          232.0,
          864.0,
          514.0,
          22.0
         ],
         "text": "fluid.bufchroma~ @source ss_corpus @features _chroma_temp @numchroma 12 @blocking 1"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          912.0,
          133.0,
          22.0
         ],
         "text": "prepend analysis_done"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          864.0,
          175.0,
          22.0
         ],
         "text": "fluid.dataset~ ss_descriptors"
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          984.0,
          912.0,
          110.0,
          22.0
         ],
         "text": "fit ss_descriptors"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          88.0,
          1000.0,
          130.0,
          22.0
         ],
         "text": "fluid.kdtree~ ss_tree"
        }
       },
       {
        "box": {
         "id": "obj-37",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          368.0,
          112.0,
          149.0,
          22.0
         ],
         "text": "buffer~ _p_temp 1 1"
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "bang"
         ],
         "patching_rect": [
          536.0,
          112.0,
          149.0,
          22.0
         ],
         "text": "buffer~ _h_temp 1 1"
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          768.0,
          864.0,
          121.0,
          22.0
         ],
         "text": "route hpss comp"
        }
       },
       {
        "box": {
         "id": "obj-40",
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
          192.0,
          912.0,
          500.0,
          22.0
         ],
         "text": "fluid.bufhpss~ @source ss_corpus @harmonic _h_temp @percussive _p_temp @blocking 0"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          1048.0,
          422.0,
          22.0
         ],
         "text": "fluid.bufcompose~ @source _p_temp @destination ss_corpus_p @blocking 1"
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          40.0,
          1000.0,
          28.0,
          22.0
         ],
         "text": "t b"
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          40.0,
          1104.0,
          28.0,
          22.0
         ],
         "text": "t b"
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
          40.0,
          1144.0,
          70.0,
          22.0
         ],
         "text": "hpss_done"
        }
       },
       {
        "box": {
         "id": "obj-42",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          712.0,
          944.0,
          221.4,
          20.0
         ],
         "text": "[t b]: keeps bufcompose~ on target"
        }
       },
       {
        "box": {
         "id": "obj-50",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          480.0,
          1040.0,
          312.0,
          20.0
         ],
         "text": "non-blocking: js waits for hpss_done  -> ss_voice"
        }
       },
       {
        "box": {
         "id": "obj-88",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          840.0,
          81.1,
          20.0
         ],
         "text": "per segment"
        }
       },
       {
        "box": {
         "comment": "from js ss_listener_logic.js @autowatch 1",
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
         "comment": "from js ss_listener_logic.js @autowatch 1",
         "id": "obj-20001",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          232.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from js ss_listener_logic.js @autowatch 1",
         "id": "obj-20002",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          768.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "from p out: count, rebuild, gate",
         "id": "obj-20003",
         "index": 4,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          984.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_listener_logic.js @autowatch 1",
         "id": "obj-20004",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          1268.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to js ss_listener_logic.js @autowatch 1",
         "id": "obj-20005",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          88.0,
          1268.0,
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
          373.9,
          20.0
         ],
         "text": "ANALYSIS: chroma, percussive split and dataset, per segment"
        }
       },
       {
        "box": {
         "id": "obj-20007",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          840.0,
          72.0,
          20.0
         ],
         "text": "-> ss_tree"
        }
       },
       {
        "box": {
         "id": "obj-20008",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          226.0,
          1000.0,
          80.0,
          20.0
         ],
         "text": "-> ss.recall"
        }
       },
       {
        "box": {
         "id": "obj-20009",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          74.0,
          53.0,
          88.0,
          20.0
         ],
         "text": "<- js outlet 3"
        }
       },
       {
        "box": {
         "id": "obj-20010",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          266.0,
          53.0,
          88.0,
          20.0
         ],
         "text": "<- js outlet 1"
        }
       },
       {
        "box": {
         "id": "obj-20011",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          802.0,
          53.0,
          88.0,
          20.0
         ],
         "text": "<- js outlet 5"
        }
       },
       {
        "box": {
         "id": "obj-20012",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1018.0,
          53.0,
          64.0,
          20.0
         ],
         "text": "<- p out"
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
          1218.0,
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
          88.0,
          1240.0,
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
          "obj-20004",
          0
         ],
         "midpoints": [
          49.5,
          944.0,
          32.0,
          944.0,
          32.0,
          1208.0,
          49.5,
          1208.0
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
          0
         ],
         "midpoints": [
          49.5,
          88.0,
          32.0,
          88.0,
          32.0,
          856.0,
          49.5,
          856.0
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
          "obj-16",
          0
         ],
         "midpoints": [
          241.5,
          88.0,
          200.0,
          88.0,
          200.0,
          856.0,
          241.5,
          856.0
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
          "obj-39",
          0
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
          "obj-23",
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
          "obj-25",
          0
         ],
         "midpoints": [
          993.5,
          968.0,
          97.5,
          968.0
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
          "obj-41",
          0
         ],
         "midpoints": [
          828.5,
          1024.0,
          49.5,
          1024.0
         ],
         "source": [
          "obj-39",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-43",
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
          "obj-48",
          0
         ],
         "source": [
          "obj-41",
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
          "obj-43",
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
         "source": [
          "obj-48",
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
          "obj-49",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      264.0,
      456.0,
      132.0,
      22.0
     ],
     "text": "p analysis"
    }
   },
   {
    "box": {
     "id": "obj-99",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 3,
     "outlettype": [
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
       448.0,
       360.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          112.0,
          103.0,
          22.0
         ],
         "text": "send ss_segment"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 4,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          160.0,
          112.0,
          135.0,
          22.0
         ],
         "text": "route count rebuild gate"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          152.0,
          152.0,
          140.0,
          22.0
         ],
         "text": "udpsend 127.0.0.1 9000"
        }
       },
       {
        "box": {
         "comment": "from js ss_listener_logic.js @autowatch 1",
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
         "comment": "from js ss_listener_logic.js @autowatch 1",
         "id": "obj-20001",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          160.0,
          48.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to number",
         "id": "obj-20002",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          298.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to p onsets",
         "id": "obj-20003",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          208.0,
          298.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "to p analysis",
         "id": "obj-20004",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          248.0,
          298.0,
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
          331.2,
          20.0
         ],
         "text": "OUT: the segment bus, the segment count, the OSC log"
        }
       },
       {
        "box": {
         "id": "obj-20006",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          88.0,
          160.0,
          20.0
         ],
         "text": "-> ss.autonomy, ss.recall"
        }
       },
       {
        "box": {
         "id": "obj-20007",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          152.0,
          120.0,
          20.0
         ],
         "text": "-> osc_logger.py"
        }
       },
       {
        "box": {
         "id": "obj-20008",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          74.0,
          53.0,
          88.0,
          20.0
         ],
         "text": "<- js outlet 2"
        }
       },
       {
        "box": {
         "id": "obj-20009",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          194.0,
          53.0,
          88.0,
          20.0
         ],
         "text": "<- js outlet 4"
        }
       },
       {
        "box": {
         "id": "obj-20010",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          226.0,
          80.0,
          20.0
         ],
         "text": "-> number"
        }
       },
       {
        "box": {
         "id": "obj-20011",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          208.0,
          248.0,
          80.0,
          20.0
         ],
         "text": "-> p onsets"
        }
       },
       {
        "box": {
         "id": "obj-20012",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          248.0,
          270.0,
          88.0,
          20.0
         ],
         "text": "-> p analysis"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-20002",
          0
         ],
         "midpoints": [
          169.5,
          144.0,
          144.0,
          144.0,
          144.0,
          216.0,
          169.5,
          216.0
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
          "obj-20003",
          0
         ],
         "midpoints": [
          246.83333333333331,
          144.0,
          296.0,
          144.0,
          296.0,
          216.0,
          217.5,
          216.0
         ],
         "source": [
          "obj-20",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20004",
          0
         ],
         "midpoints": [
          208.16666666666666,
          144.0,
          296.0,
          144.0,
          296.0,
          216.0,
          257.5,
          216.0
         ],
         "source": [
          "obj-20",
          1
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
          "obj-20",
          3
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
          "obj-20",
          0
         ],
         "source": [
          "obj-20001",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      416.0,
      456.0,
      114.0,
      22.0
     ],
     "text": "p out"
    }
   },
   {
    "box": {
     "id": "obj-100",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      264.0,
      320.0,
      319.0,
      20.0
     ],
     "text": "out: 1 chroma  2 bus  3 dataset  4 status  5 split"
    }
   },
   {
    "box": {
     "id": "obj-101",
     "maxclass": "live.meter~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "int"
     ],
     "patching_rect": [
      360.0,
      136.0,
      12.0,
      60.0
     ],
     "presentation": 1,
     "presentation_rect": [
      8.0,
      24.0,
      12.0,
      128.0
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
     "id": "obj-102",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      760.0,
      128.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      4.0,
      24.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "IN",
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
     "fontsize": 14.0,
     "id": "obj-103",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      408.0,
      200.0,
      23.0
     ],
     "presentation": 1,
     "presentation_rect": [
      94.0,
      44.0,
      134.0,
      23.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_lcd_control_fg"
      }
     },
     "text": "READY",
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
      872.0,
      128.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      88.0,
      24.0,
      144.0,
      48.0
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
      984.0,
      128.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      94.0,
      26.0,
      60.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_display_scale_text"
      }
     },
     "text": "STATE",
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
     "id": "obj-210",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      32.0,
      328.0,
      40.0,
      22.0
     ],
     "text": "sel 1"
    }
   },
   {
    "box": {
     "id": "obj-211",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      32.0,
      368.0,
      101.0,
      22.0
     ],
     "text": "set RECORDING"
    }
   },
   {
    "box": {
     "id": "obj-212",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      144.0,
      368.0,
      80.0,
      22.0
     ],
     "text": "set READY"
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
      760.0,
      160.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      32.0,
      80.0,
      200.0,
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
     "id": "obj-203",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      872.0,
      160.0,
      88.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      60.0,
      128.0,
      36.0,
      16.0
     ],
     "saved_attribute_attributes": {
      "textcolor": {
       "expression": "themecolor.live_control_fg_zombie"
      }
     },
     "text": "AUTO",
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
      1.0,
      0.349019607843137,
      0.372549019607843,
      1.0
     ],
     "id": "obj-214",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      760.0,
      192.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      46.0,
      38.0,
      20.0,
      20.0
     ],
     "proportion": 0.39,
     "rounded": 24,
     "saved_attribute_attributes": {
      "bgfillcolor": {
       "expression": "themecolor.live_record"
      }
     }
    }
   },
   {
    "box": {
     "background": 1,
     "id": "obj-213",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      984.0,
      160.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      32.0,
      24.0,
      48.0,
      48.0
     ],
     "rounded": 3,
     "saved_attribute_attributes": {
      "bgfillcolor": {
       "expression": "themecolor.live_control_bg"
      }
     }
    }
   },
   {
    "box": {
     "background": 1,
     "id": "obj-215",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      872.0,
      192.0,
      40.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      32.0,
      120.0,
      200.0,
      32.0
     ],
     "rounded": 3,
     "saved_attribute_attributes": {
      "bgfillcolor": {
       "expression": "themecolor.live_control_bg"
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-3100",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      260.0,
      430.0,
      152.0,
      20.0
     ],
     "text": "ANALYSIS AND OUT",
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
      260.0,
      294.0,
      64.0,
      20.0
     ],
     "text": "LOGIC",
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
      260.0,
      222.0,
      72.0,
      20.0
     ],
     "text": "ONSETS",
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
      28.0,
      214.0,
      72.0,
      20.0
     ],
     "text": "RECORD",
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
      524.0,
      70.0,
      72.0,
      20.0
     ],
     "text": "DEVICE",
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
      28.0,
      70.0,
      64.0,
      20.0
     ],
     "text": "INPUT",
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
      756.0,
      74.0,
      104.0,
      20.0
     ],
     "text": "PANEL ONLY",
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
      16.0,
      40.0,
      472.0,
      20.0
     ],
     "text": "mic, ss_form -> [ss.listener] -> ss_segment, ss_corpus, ss_tree"
    }
   },
   {
    "box": {
     "id": "obj-3108",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      306.0,
      96.0,
      20.0
     ],
     "text": "-> ss_corpus"
    }
   },
   {
    "box": {
     "id": "obj-3109",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      264.0,
      482.0,
      160.0,
      20.0
     ],
     "text": "-> ss_tree, ss_corpus_p"
    }
   },
   {
    "box": {
     "id": "obj-3110",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440.0,
      482.0,
      192.0,
      20.0
     ],
     "text": "-> ss_segment, osc_logger.py"
    }
   },
   {
    "box": {
     "id": "obj-220",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      504.0,
      296.0,
      64.0,
      22.0
     ],
     "text": "r ss_form",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-221",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      576.0,
      296.0,
      88.0,
      20.0
     ],
     "text": "<- ss.recall"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-98",
      2
     ],
     "source": [
      "obj-15",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-98",
      0
     ],
     "source": [
      "obj-15",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-98",
      1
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
      "obj-99",
      1
     ],
     "source": [
      "obj-15",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-99",
      0
     ],
     "source": [
      "obj-15",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-29",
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
      "obj-96",
      0
     ],
     "midpoints": [
      537.5,
      126.0,
      256.0,
      126.0,
      256.0,
      272.0,
      49.5,
      272.0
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
      "obj-211",
      0
     ],
     "source": [
      "obj-210",
      0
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
      "obj-210",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-103",
      0
     ],
     "source": [
      "obj-211",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-103",
      0
     ],
     "source": [
      "obj-212",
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
     "source": [
      "obj-29",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-101",
      0
     ],
     "order": 1,
     "source": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-26",
      1
     ],
     "source": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-26",
      0
     ],
     "order": 0,
     "source": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-53",
      0
     ],
     "order": 3,
     "source": [
      "obj-3",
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
     "order": 2,
     "source": [
      "obj-3",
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
      "obj-30",
      0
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
      "obj-53",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-96",
      1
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
      "obj-96",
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
      "obj-210",
      0
     ],
     "midpoints": [
      177.5,
      272.0,
      32.0,
      272.0,
      32.0,
      320.0,
      41.5,
      320.0
     ],
     "order": 1,
     "source": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-96",
      3
     ],
     "order": 0,
     "source": [
      "obj-7",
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
      "obj-96",
      4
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
      "obj-96",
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
      "obj-96",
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
      "obj-96",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-97",
      1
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
      "obj-15",
      0
     ],
     "source": [
      "obj-97",
      1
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
      "obj-97",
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
      "obj-98",
      1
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
      "obj-98",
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
      "obj-99",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-97",
      2
     ],
     "midpoints": [
      473.0,
      486.0,
      492.0,
      486.0,
      492.0,
      240.0,
      368.5,
      240.0
     ],
     "source": [
      "obj-99",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-98",
      3
     ],
     "source": [
      "obj-99",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-220",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-63": [
    "AUTO",
    "AUTO",
    0
   ],
   "obj-7": [
    "REC",
    "REC",
    0
   ],
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "fluid.bufchroma~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.bufcompose~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.bufhpss~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.dataset~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.kdtree~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.onsetslice~.mxo",
    "type": "iLaX"
   },
   {
    "name": "ss_listener_logic.js",
    "bootpath": "~/Desktop/SS/m4l",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   }
  ],
  "autosave": 0
 }
}