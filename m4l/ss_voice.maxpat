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
   173.0,
   1715.0,
   608.0
  ],
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      16.0,
      88.0,
      40.4,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "in 1"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 16,
     "numoutlets": 17,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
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
     "patching_rect": [
      16.0,
      120.0,
      1520.0,
      22.0
     ],
     "text": "route jump ramp gainL gainR mgainL mgainR mirror erode ring ghost smear send harm src far hseg"
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      208.0,
      168.0,
      80.0,
      22.0
     ],
     "text": "s #0_gainL"
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      304.0,
      168.0,
      80.0,
      22.0
     ],
     "text": "s #0_gainR"
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      400.0,
      168.0,
      86.6,
      22.0
     ],
     "text": "s #0_mgainL"
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      496.0,
      168.0,
      86.6,
      22.0
     ],
     "text": "s #0_mgainR"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      592.0,
      168.0,
      86.6,
      22.0
     ],
     "text": "s #0_mirror"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      688.0,
      168.0,
      80.0,
      22.0
     ],
     "text": "s #0_erode"
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      784.0,
      168.0,
      73.4,
      22.0
     ],
     "text": "s #0_ring"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      880.0,
      168.0,
      80.0,
      22.0
     ],
     "text": "s #0_ghost"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      976.0,
      168.0,
      80.0,
      22.0
     ],
     "text": "s #0_smear"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1072.0,
      168.0,
      73.4,
      22.0
     ],
     "text": "s #0_send"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      16.0,
      168.0,
      47.0,
      22.0
     ],
     "text": "t f b"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      232.0,
      200.0,
      80.0,
      22.0
     ],
     "text": "s #0_onset"
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      112.0,
      168.0,
      47.0,
      22.0
     ],
     "text": "t l l"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
     ],
     "patching_rect": [
      328.0,
      200.0,
      80.0,
      22.0
     ],
     "text": "unpack f f"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      368.0,
      248.0,
      66.8,
      22.0
     ],
     "text": "s #0_dur"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      16.0,
      200.0,
      66.8,
      22.0
     ],
     "text": "line~ 0."
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "signal",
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
       173.0,
       752.0,
       528.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "playhead",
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
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          16.0,
          126.0,
          113.0,
          22.0
         ],
         "text": "play~ ss_corpus"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          160.0,
          126.0,
          126.2,
          22.0
         ],
         "text": "play~ ss_corpus_p"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "signal",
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
           90.0,
           173.0,
           1536.0,
           712.0
          ],
          "gridsize": [
           15.0,
           15.0
          ],
          "boxes": [
           {
            "box": {
             "comment": "playhead (ms, signal)",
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
              64.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "id": "obj-2",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "bang"
             ],
             "patching_rect": [
              960.0,
              64.0,
              66.8,
              22.0
             ],
             "text": "loadbang"
            }
           },
           {
            "box": {
             "id": "obj-3",
             "linecount": 3,
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              960.0,
              126.0,
              260.0,
              49.0
             ],
             "text": "setvalue 1 14.7059, setvalue 2 12.987, setvalue 3 11.6279, setvalue 4 10.5263, setvalue 5 9.61538, setvalue 6 8.92857"
            }
           },
           {
            "box": {
             "id": "obj-4",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              960.0,
              206.0,
              119.6,
              22.0
             ],
             "text": "mc.sig~ @chans 6"
            }
           },
           {
            "box": {
             "id": "obj-5",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "bang"
             ],
             "patching_rect": [
              232.0,
              174.0,
              66.8,
              22.0
             ],
             "text": "loadbang"
            }
           },
           {
            "box": {
             "id": "obj-6",
             "linecount": 3,
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              232.0,
              206.0,
              260.0,
              49.0
             ],
             "text": "setvalue 1 0.97237, setvalue 2 0.439939, setvalue 3 0.78043, setvalue 4 0.233445, setvalue 5 0.898028, setvalue 6 0.625243"
            }
           },
           {
            "box": {
             "id": "obj-7",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              232.0,
              286.0,
              119.6,
              22.0
             ],
             "text": "mc.sig~ @chans 6"
            }
           },
           {
            "box": {
             "id": "obj-8",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "bang"
             ],
             "patching_rect": [
              648.0,
              174.0,
              66.8,
              22.0
             ],
             "text": "loadbang"
            }
           },
           {
            "box": {
             "id": "obj-9",
             "linecount": 3,
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              648.0,
              206.0,
              260.0,
              49.0
             ],
             "text": "setvalue 1 0.233445, setvalue 2 0.898028, setvalue 3 0.625243, setvalue 4 0.97237, setvalue 5 0.439939, setvalue 6 0.78043"
            }
           },
           {
            "box": {
             "id": "obj-10",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              648.0,
              286.0,
              119.6,
              22.0
             ],
             "text": "mc.sig~ @chans 6"
            }
           },
           {
            "box": {
             "id": "obj-11",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              960.0,
              254.0,
              80.0,
              22.0
             ],
             "text": "mc.phasor~"
            }
           },
           {
            "box": {
             "id": "obj-12",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              1056.0,
              286.0,
              93.2,
              22.0
             ],
             "text": "mc.cycle~ 0."
            }
           },
           {
            "box": {
             "id": "obj-13",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              1056.0,
              334.0,
              80.0,
              22.0
             ],
             "text": "mc.*~ -0.5"
            }
           },
           {
            "box": {
             "id": "obj-14",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              1056.0,
              366.0,
              73.4,
              22.0
             ],
             "text": "mc.+~ 0.5"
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
              304.0,
              64.0,
              80.0,
              22.0
             ],
             "text": "r #0_smear"
            }
           },
           {
            "box": {
             "id": "obj-16",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              112.0,
              64.0,
              132.8,
              22.0
             ],
             "text": "mc.noise~ @chans 6"
            }
           },
           {
            "box": {
             "id": "obj-17",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              112.0,
              126.0,
              66.8,
              22.0
             ],
             "text": "mc.*~ 0."
            }
           },
           {
            "box": {
             "id": "obj-18",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              960.0,
              286.0,
              73.4,
              22.0
             ],
             "text": "mc.!-~ 1."
            }
           },
           {
            "box": {
             "id": "obj-19",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              112.0,
              334.0,
              86.6,
              22.0
             ],
             "text": "mc.sah~ 0.5"
            }
           },
           {
            "box": {
             "id": "obj-20",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              16.0,
              126.0,
              73.4,
              22.0
             ],
             "text": "mc.dup~ 6"
            }
           },
           {
            "box": {
             "id": "obj-21",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              16.0,
              366.0,
              47.0,
              22.0
             ],
             "text": "mc.+~"
            }
           },
           {
            "box": {
             "id": "obj-22",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "multichannelsignal",
              "",
              ""
             ],
             "patching_rect": [
              16.0,
              414.0,
              132.8,
              22.0
             ],
             "text": "mc.play~ ss_corpus"
            }
           },
           {
            "box": {
             "id": "obj-23",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              16.0,
              446.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-24",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              16.0,
              494.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-25",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              16.0,
              526.0,
              179.0,
              22.0
             ],
             "text": "mc.mixdown~ 1 @autogain 0"
            }
           },
           {
            "box": {
             "id": "obj-26",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              232.0,
              414.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-27",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              232.0,
              446.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-28",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              232.0,
              494.0,
              179.0,
              22.0
             ],
             "text": "mc.mixdown~ 1 @autogain 0"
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
              232.0,
              526.0,
              99.8,
              22.0
             ],
             "text": "maximum~ 0.25"
            }
           },
           {
            "box": {
             "id": "obj-30",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              232.0,
              574.0,
              47.0,
              22.0
             ],
             "text": "sqrt~"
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
              16.0,
              606.0,
              36.0,
              22.0
             ],
             "text": "/~"
            }
           },
           {
            "box": {
             "id": "obj-32",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              440.0,
              494.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-33",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              440.0,
              526.0,
              179.0,
              22.0
             ],
             "text": "mc.mixdown~ 1 @autogain 0"
            }
           },
           {
            "box": {
             "id": "obj-34",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              648.0,
              414.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-35",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              648.0,
              446.0,
              47.0,
              22.0
             ],
             "text": "mc.*~"
            }
           },
           {
            "box": {
             "id": "obj-36",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "multichannelsignal"
             ],
             "patching_rect": [
              648.0,
              494.0,
              179.0,
              22.0
             ],
             "text": "mc.mixdown~ 1 @autogain 0"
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
              648.0,
              526.0,
              99.8,
              22.0
             ],
             "text": "maximum~ 0.25"
            }
           },
           {
            "box": {
             "id": "obj-38",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              648.0,
              574.0,
              47.0,
              22.0
             ],
             "text": "sqrt~"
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
              440.0,
              606.0,
              36.0,
              22.0
             ],
             "text": "/~"
            }
           },
           {
            "box": {
             "id": "obj-40",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              1296.0,
              64.0,
              80.0,
              22.0
             ],
             "text": "r #0_onset"
            }
           },
           {
            "box": {
             "id": "obj-41",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "float"
             ],
             "patching_rect": [
              1424.0,
              126.0,
              53.6,
              22.0
             ],
             "text": "/ 175."
            }
           },
           {
            "box": {
             "id": "obj-42",
             "maxclass": "newobj",
             "numinlets": 3,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              1424.0,
              174.0,
              86.6,
              22.0
             ],
             "text": "clip 0. 0.8"
            }
           },
           {
            "box": {
             "id": "obj-43",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "float"
             ],
             "patching_rect": [
              1296.0,
              206.0,
              36.0,
              22.0
             ],
             "text": "f"
            }
           },
           {
            "box": {
             "id": "obj-44",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              1296.0,
              254.0,
              73.4,
              22.0
             ],
             "text": "0, $1 150"
            }
           },
           {
            "box": {
             "id": "obj-45",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              1296.0,
              286.0,
              66.8,
              22.0
             ],
             "text": "line~ 0."
            }
           },
           {
            "box": {
             "comment": "L",
             "id": "obj-46",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              16.0,
              654.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "comment": "R",
             "id": "obj-47",
             "index": 2,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              440.0,
              654.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "comment": "amount (signal)",
             "id": "obj-48",
             "index": 3,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              1296.0,
              654.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "fontface": 1,
             "fontsize": 12.0,
             "id": "obj-71",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              16.0,
              16.0,
              475.0,
              20.0
             ],
             "text": "BODY CLOUD: 6 grain streams on one MC cord   playhead -> L, R, wet"
            }
           },
           {
            "box": {
             "id": "obj-72",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              1088.0,
              206.0,
              96.0,
              20.0
             ],
             "text": "6 clock rates"
            }
           },
           {
            "box": {
             "id": "obj-73",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              1160.0,
              286.0,
              104.0,
              20.0
             ],
             "text": "Hann window"
            }
           },
           {
            "box": {
             "id": "obj-74",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              184.0,
              126.0,
              104.0,
              20.0
             ],
             "text": "offset x smear"
            }
           },
           {
            "box": {
             "id": "obj-75",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              208.0,
              326.0,
              162.0,
              20.0
             ],
             "text": "held while window is 0"
            }
           },
           {
            "box": {
             "id": "obj-76",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              288.0,
              406.0,
              123.0,
              20.0
             ],
             "text": "power normalise"
            }
           },
           {
            "box": {
             "id": "obj-77",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              1384.0,
              246.0,
              104.0,
              20.0
             ],
             "text": "wet in 150 ms"
            }
           },
           {
            "box": {
             "id": "obj-78",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              16.0,
              390.0,
              88.0,
              20.0
             ],
             "text": "<- ss.listener"
            }
           },
           {
            "box": {
             "id": "obj-79",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              16.0,
              98.0,
              88.0,
              20.0
             ],
             "text": "<- playhead"
            }
           },
           {
            "box": {
             "id": "obj-80",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              50.0,
              659.0,
              72.0,
              20.0
             ],
             "text": "-> cloud L"
            }
           },
           {
            "box": {
             "id": "obj-81",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              474.0,
              659.0,
              80.0,
              20.0
             ],
             "text": "-> cloud R"
            }
           },
           {
            "box": {
             "id": "obj-82",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              1330.0,
              659.0,
              56.0,
              20.0
             ],
             "text": "-> wet"
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-20",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-32",
              1
             ],
             "order": 1,
             "source": [
              "obj-10",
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
             "order": 0,
             "source": [
              "obj-10",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-12",
              1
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
              "obj-18",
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
              "obj-13",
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
              "obj-23",
              0
             ],
             "midpoints": [
              1065.5,
              446.0,
              25.5,
              446.0
             ],
             "order": 2,
             "source": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-26",
              0
             ],
             "order": 1,
             "source": [
              "obj-14",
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
             "order": 0,
             "source": [
              "obj-14",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-17",
              1
             ],
             "order": 1,
             "source": [
              "obj-15",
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
             "order": 0,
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
              "obj-19",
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
              "obj-21",
              1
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
              "obj-3",
              0
             ],
             "source": [
              "obj-2",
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
             "order": 1,
             "source": [
              "obj-23",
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
             "order": 0,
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
              "obj-31",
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
              "obj-27",
              1
             ],
             "order": 0,
             "source": [
              "obj-26",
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
             "order": 1,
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
             "source": [
              "obj-29",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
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
              1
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
              "obj-46",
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
              "obj-39",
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
             "order": 0,
             "source": [
              "obj-34",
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
             "order": 1,
             "source": [
              "obj-34",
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
              "obj-47",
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
              "obj-11",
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
              "obj-42",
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
              "obj-43",
              1
             ],
             "source": [
              "obj-42",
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
             "source": [
              "obj-43",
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
             "source": [
              "obj-44",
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
              "obj-45",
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
              "obj-24",
              1
             ],
             "midpoints": [
              241.5,
              318.0,
              208.0,
              318.0,
              208.0,
              478.0,
              53.5,
              478.0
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
              "obj-26",
              1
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
              "obj-10",
              0
             ],
             "source": [
              "obj-9",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          320.0,
          126.0,
          150.0,
          22.0
         ],
         "text": "p body_cloud"
        }
       },
       {
        "box": {
         "comment": "dry",
         "id": "obj-5",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          404.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "P",
         "id": "obj-6",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          404.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "wet",
         "id": "obj-7",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          304.0,
          404.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "cloud L",
         "id": "obj-8",
         "index": 4,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          360.0,
          404.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "cloud R",
         "id": "obj-9",
         "index": 5,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          416.0,
          404.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          496.0,
          64.0,
          60.0,
          22.0
         ],
         "text": "r #0_src"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          496.0,
          126.0,
          45.0,
          22.0
         ],
         "text": "== 0"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          496.0,
          174.0,
          55.0,
          22.0
         ],
         "text": "sig~ 1."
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
          568.0,
          174.0,
          55.0,
          22.0
         ],
         "text": "sig~ 0."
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
          16.0,
          206.0,
          40.0,
          22.0
         ],
         "text": "*~"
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
          160.0,
          206.0,
          40.0,
          22.0
         ],
         "text": "*~"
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
          16.0,
          254.0,
          40.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-31",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          460.0,
          20.0
         ],
         "text": "SOURCES: what the voice reads   playhead -> dry, P, wet, cloud L, R"
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          552.0,
          126.0,
          139.0,
          20.0
         ],
         "text": "src 0: the recording"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          632.0,
          166.0,
          93.0,
          20.0
         ],
         "text": "src 1: P only"
        }
       },
       {
        "box": {
         "id": "obj-34",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          468.0,
          250.0,
          33.0
         ],
         "text": "NOTE\n- src switches only while the voice is at gain 0"
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          48.0,
          72.0,
          88.0,
          20.0
         ],
         "text": "<- ss.listener"
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          72.0,
          88.0,
          20.0
         ],
         "text": "<- ss.listener"
        }
       },
       {
        "box": {
         "id": "obj-37",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          98.0,
          72.0,
          20.0
         ],
         "text": "<- line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          288.0,
          160.0,
          20.0
         ],
         "text": "-> p II_words, p IV_voice"
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          310.0,
          96.0,
          20.0
         ],
         "text": "-> p II_words"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          304.0,
          332.0,
          96.0,
          20.0
         ],
         "text": "-> p II_words"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          360.0,
          354.0,
          96.0,
          20.0
         ],
         "text": "-> p II_words"
        }
       },
       {
        "box": {
         "id": "obj-42",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          416.0,
          376.0,
          96.0,
          20.0
         ],
         "text": "-> p II_words"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "order": 2,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "order": 1,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "order": 0,
         "source": [
          "obj-1",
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
         "order": 1,
         "source": [
          "obj-14",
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
         "midpoints": [
          505.5,
          88.0,
          577.5,
          88.0
         ],
         "order": 0,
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
          "obj-18",
          1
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
          "obj-19",
          1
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
          "obj-20",
          0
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
          "obj-20",
          1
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
          "obj-18",
          0
         ],
         "source": [
          "obj-2",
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
          "obj-20",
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
          "obj-6",
          0
         ],
         "midpoints": [
          169.5,
          156.0,
          208.0,
          156.0,
          208.0,
          396.0,
          249.5,
          396.0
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
          "obj-7",
          0
         ],
         "source": [
          "obj-4",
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
          "obj-4",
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
          "obj-4",
          1
         ]
        }
       }
      ]
     },
     "patching_rect": [
      16.0,
      248.0,
      200.0,
      22.0
     ],
     "text": "p sources"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "newobj",
     "numinlets": 5,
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
       173.0,
       600.0,
       616.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "dry",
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
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "P",
         "id": "obj-2",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          80.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "wet",
         "id": "obj-3",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          360.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "cloud L",
         "id": "obj-4",
         "index": 4,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          416.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "cloud R",
         "id": "obj-5",
         "index": 5,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          480.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          240.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_erode"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          144.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_onset"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          144.0,
          214.0,
          36.0,
          22.0
         ],
         "text": "f"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          144.0,
          262.0,
          73.4,
          22.0
         ],
         "text": "0, $1 250"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          144.0,
          294.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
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
          80.0,
          342.0,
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
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          374.0,
          36.0,
          22.0
         ],
         "text": "-~"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          360.0,
          374.0,
          47.0,
          22.0
         ],
         "text": "sqrt~"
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
          304.0,
          342.0,
          53.6,
          22.0
         ],
         "text": "!-~ 1."
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          304.0,
          374.0,
          47.0,
          22.0
         ],
         "text": "sqrt~"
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
          16.0,
          422.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          416.0,
          422.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          16.0,
          454.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "comment": "L",
         "id": "obj-19",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          502.0,
          30.0,
          30.0
         ]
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
          488.0,
          422.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          120.0,
          454.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "comment": "R",
         "id": "obj-22",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          502.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-38",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          475.0,
          20.0
         ],
         "text": "II WORDS: consonants and breath leave   dry, P, wet, cloud L, R -> L, R"
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          184.0,
          214.0,
          112.0,
          20.0
         ],
         "text": "k, held to onset"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          334.0,
          45.0,
          20.0
         ],
         "text": "k x P"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          374.0,
          78.0,
          20.0
         ],
         "text": "dry - k x P"
        }
       },
       {
        "box": {
         "id": "obj-42",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          208.0,
          374.0,
          91.0,
          20.0
         ],
         "text": "sqrt(1 - wet)"
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          416.0,
          374.0,
          70.0,
          20.0
         ],
         "text": "sqrt(wet)"
        }
       },
       {
        "box": {
         "id": "obj-44",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          558.0,
          199.0,
          33.0
         ],
         "text": "NOTE\n- P must be sample-aligned with dry"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          98.0,
          88.0,
          20.0
         ],
         "text": "<- p sources"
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
          120.0,
          88.0,
          20.0
         ],
         "text": "<- p sources"
        }
       },
       {
        "box": {
         "id": "obj-47",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          360.0,
          142.0,
          88.0,
          20.0
         ],
         "text": "<- p sources"
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          416.0,
          164.0,
          88.0,
          20.0
         ],
         "text": "<- p sources"
        }
       },
       {
        "box": {
         "id": "obj-49",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          480.0,
          186.0,
          88.0,
          20.0
         ],
         "text": "<- p sources"
        }
       },
       {
        "box": {
         "id": "obj-50",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          507.0,
          72.0,
          20.0
         ],
         "text": "-> p harm"
        }
       },
       {
        "box": {
         "id": "obj-51",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          154.0,
          507.0,
          72.0,
          20.0
         ],
         "text": "-> p harm"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-12",
          0
         ],
         "source": [
          "obj-1",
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
         "source": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          1
         ],
         "source": [
          "obj-11",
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
          "obj-12",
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
         "order": 1,
         "source": [
          "obj-13",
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
          "obj-18",
          0
         ],
         "order": 1,
         "source": [
          "obj-16",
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
         "order": 0,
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
          1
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
         "source": [
          "obj-18",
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
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-21",
          1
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
          "obj-13",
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
          "obj-14",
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
          "obj-17",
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
          "obj-20",
          1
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
          "obj-8",
          1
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
          "obj-10",
          0
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      16.0,
      280.0,
      200.0,
      22.0
     ],
     "text": "p II_words"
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
       173.0,
       816.0,
       576.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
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
          64.0,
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
          80.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          148.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          196.0,
          53.6,
          22.0
         ],
         "text": "*~ 0.5"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          256.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_onset"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          200.0,
          148.0,
          60.2,
          22.0
         ],
         "text": "0, 1 30"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          200.0,
          196.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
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
          228.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "tapconnect"
         ],
         "patching_rect": [
          16.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "tapin~ 200"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          560.0,
          64.0,
          66.8,
          22.0
         ],
         "text": "r #0_dur"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "float"
         ],
         "patching_rect": [
          560.0,
          148.0,
          47.0,
          22.0
         ],
         "text": "t f f"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          560.0,
          196.0,
          66.8,
          22.0
         ],
         "text": "* 0.0045"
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
          560.0,
          228.0,
          47.0,
          22.0
         ],
         "text": "+ 22."
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          560.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "pack 0. 0."
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          560.0,
          308.0,
          73.4,
          22.0
         ],
         "text": "22, $1 $2"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          560.0,
          356.0,
          73.4,
          22.0
         ],
         "text": "line~ 22."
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
          16.0,
          388.0,
          80.0,
          22.0
         ],
         "text": "tapout~ 22"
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
          16.0,
          436.0,
          106.4,
          22.0
         ],
         "text": "onepole~ 3000."
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          400.0,
          356.0,
          86.6,
          22.0
         ],
         "text": "r #0_mirror"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          336.0,
          388.0,
          36.0,
          22.0
         ],
         "text": "f"
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          336.0,
          436.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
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
          16.0,
          468.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "comment": "double",
         "id": "obj-23",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          516.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          304.0,
          228.0,
          40.0,
          22.0
         ],
         "text": "clear"
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-43",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          312.0,
          20.0
         ],
         "text": "I MIRROR: a late, dark double   L, R -> double"
        }
       },
       {
        "box": {
         "id": "obj-44",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          148.0,
          49.0,
          20.0
         ],
         "text": "L + R"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          228.0,
          150.0,
          20.0
         ],
         "text": "input opens in 30 ms"
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          344.0,
          228.0,
          105.0,
          20.0
         ],
         "text": "empty the line"
        }
       },
       {
        "box": {
         "id": "obj-47",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          632.0,
          188.0,
          156.0,
          20.0
         ],
         "text": "drift, about 8 cents flat"
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          104.0,
          388.0,
          103.0,
          20.0
         ],
         "text": "22 ms behind"
        }
       },
       {
        "box": {
         "id": "obj-49",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          98.0,
          72.0,
          20.0
         ],
         "text": "<- p harm"
        }
       },
       {
        "box": {
         "id": "obj-50",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          120.0,
          72.0,
          20.0
         ],
         "text": "<- p harm"
        }
       },
       {
        "box": {
         "id": "obj-51",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          521.0,
          80.0,
          20.0
         ],
         "text": "-> p output"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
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
          "obj-10",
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
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          1
         ],
         "midpoints": [
          597.5,
          180.0,
          630.5,
          180.0
         ],
         "source": [
          "obj-11",
          1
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
          "obj-22",
          0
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
          "obj-20",
          1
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
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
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
          1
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
          0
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
          "obj-4",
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
          "obj-9",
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
          "obj-8",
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
          "obj-20",
          0
         ],
         "midpoints": [
          265.5,
          88.0,
          345.5,
          88.0
         ],
         "order": 0,
         "source": [
          "obj-5",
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
         "order": 1,
         "source": [
          "obj-5",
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
         "order": 2,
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
          1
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
          "obj-17",
          0
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      160.0,
      360.0,
      120.0,
      22.0
     ],
     "text": "p I_mirror"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "newobj",
     "numinlets": 0,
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
       173.0,
       392.0,
       472.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          120.0,
          64.0,
          73.4,
          22.0
         ],
         "text": "r #0_ring"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          16.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_onset"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          16.0,
          96.0,
          36.0,
          22.0
         ],
         "text": "f"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          16.0,
          144.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120.0,
          176.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120.0,
          224.0,
          53.6,
          22.0
         ],
         "text": "!-~ 1."
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120.0,
          256.0,
          47.0,
          22.0
         ],
         "text": "sqrt~"
        }
       },
       {
        "box": {
         "comment": "ring",
         "id": "obj-8",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          356.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "keep",
         "id": "obj-9",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          356.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-22",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          350.0,
          20.0
         ],
         "text": "III BODY: how much goes to the sieve   -> ring, keep"
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          96.0,
          130.0,
          20.0
         ],
         "text": "ring, held to onset"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          176.0,
          55.0,
          20.0
         ],
         "text": "ring^2"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          256.0,
          157.0,
          20.0
         ],
         "text": "keep = sqrt(1 - ring^2)"
        }
       },
       {
        "box": {
         "id": "obj-26",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          412.0,
          211.0,
          33.0
         ],
         "text": "NOTE\n- ring jumps at the onset, never ramps"
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          306.0,
          80.0,
          20.0
         ],
         "text": "-> p output"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          328.0,
          80.0,
          20.0
         ],
         "text": "-> p output"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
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
          "obj-5",
          1
         ],
         "order": 0,
         "source": [
          "obj-4",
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
         "order": 1,
         "source": [
          "obj-4",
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
         "order": 2,
         "source": [
          "obj-4",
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
          "obj-9",
          0
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      440.0,
      360.0,
      120.0,
      22.0
     ],
     "text": "p III_body"
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "numinlets": 1,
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
       1008.0,
       902.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "dry",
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
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          16.0,
          96.0,
          350.6,
          22.0
         ],
         "text": "fluid.pitch~ @algorithm 2 @minfreq 80 @maxfreq 1000"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          400.0,
          96.0,
          113.0,
          22.0
         ],
         "text": "fluid.loudness~"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "float"
         ],
         "patching_rect": [
          16.0,
          144.0,
          80.0,
          22.0
         ],
         "text": "unpack f f"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "float",
          "float"
         ],
         "patching_rect": [
          400.0,
          144.0,
          80.0,
          22.0
         ],
         "text": "unpack f f"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          112.0,
          176.0,
          47.0,
          22.0
         ],
         "text": "> 0.5"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          400.0,
          176.0,
          93.2,
          22.0
         ],
         "text": "clip -90. 6."
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          400.0,
          224.0,
          53.6,
          22.0
         ],
         "text": "> -45."
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          112.0,
          256.0,
          36.0,
          22.0
         ],
         "text": "*"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          16.0,
          304.0,
          66.8,
          22.0
         ],
         "text": "gate 1 0"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          16.0,
          336.0,
          106.4,
          22.0
         ],
         "text": "clip 50. 2000."
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          16.0,
          384.0,
          80.0,
          22.0
         ],
         "text": "pack 0. 30"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          16.0,
          416.0,
          80.0,
          22.0
         ],
         "text": "line~ 220."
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
          520.0,
          224.0,
          47.0,
          22.0
         ],
         "text": "dbtoa"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          400.0,
          304.0,
          40.4,
          22.0
         ],
         "text": "* 0."
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          400.0,
          336.0,
          80.0,
          22.0
         ],
         "text": "pack 0. 40"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          400.0,
          384.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          304.0,
          304.0,
          60.2,
          22.0
         ],
         "text": "* -0.85"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          304.0,
          336.0,
          40.4,
          22.0
         ],
         "text": "+ 1."
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          520.0,
          384.0,
          40.4,
          22.0
         ],
         "text": "* 0."
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          520.0,
          416.0,
          80.0,
          22.0
         ],
         "text": "pack 0. 60"
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          520.0,
          464.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          640.0,
          496.0,
          53.6,
          22.0
         ],
         "text": "noise~"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          520.0,
          496.0,
          93.2,
          22.0
         ],
         "text": "maximum~ 80."
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          520.0,
          544.0,
          47.0,
          22.0
         ],
         "text": "*~ 2."
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "newobj",
         "numinlets": 4,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          520.0,
          576.0,
          126.2,
          22.0
         ],
         "text": "reson~ 1. 400. 6."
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
          520.0,
          624.0,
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
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          520.0,
          656.0,
          53.6,
          22.0
         ],
         "text": "*~ 0."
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
          16.0,
          496.0,
          60.2,
          22.0
         ],
         "text": "phasor~"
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
          112.0,
          496.0,
          53.6,
          22.0
         ],
         "text": "cycle~"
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
          416.0,
          53.6,
          22.0
         ],
         "text": "*~ 1.5"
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
          400.0,
          464.0,
          53.6,
          22.0
         ],
         "text": "+~ 0.1"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          112.0,
          544.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          16.0,
          576.0,
          36.0,
          22.0
         ],
         "text": "+~"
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
          16.0,
          624.0,
          73.4,
          22.0
         ],
         "text": "cycle~ 0."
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
          16.0,
          656.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          16.0,
          704.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          760.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_onset"
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          864.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_ghost"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          760.0,
          96.0,
          36.0,
          22.0
         ],
         "text": "f"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          760.0,
          144.0,
          73.4,
          22.0
         ],
         "text": "0, $1 400"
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
          "bang"
         ],
         "patching_rect": [
          760.0,
          176.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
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
          760.0,
          736.0,
          53.6,
          22.0
         ],
         "text": "*~ 1.4"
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
          16.0,
          736.0,
          66.8,
          22.0
         ],
         "text": "bitsafe~"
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
          16.0,
          784.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          864.0,
          224.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-47",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          864.0,
          256.0,
          53.6,
          22.0
         ],
         "text": "!-~ 1."
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          864.0,
          304.0,
          47.0,
          22.0
         ],
         "text": "sqrt~"
        }
       },
       {
        "box": {
         "comment": "tone",
         "id": "obj-49",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          816.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "keep",
         "id": "obj-50",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          864.0,
          816.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          464.0,
          47.0,
          22.0
         ],
         "text": "*~ 1."
        }
       },
       {
        "box": {
         "id": "obj-62",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          200.0,
          416.0,
          95.0,
          22.0
         ],
         "text": "r #0_harmratio"
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-82",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          368.0,
          20.0
         ],
         "text": "IV VOICE: a pure tone sings her line   dry -> tone, keep"
        }
       },
       {
        "box": {
         "id": "obj-83",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          152.0,
          256.0,
          57.0,
          20.0
         ],
         "text": "voiced"
        }
       },
       {
        "box": {
         "id": "obj-84",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          104.0,
          416.0,
          81.0,
          20.0
         ],
         "text": "pitch glide"
        }
       },
       {
        "box": {
         "id": "obj-85",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          288.0,
          376.0,
          110.0,
          20.0
         ],
         "text": "loudness glide"
        }
       },
       {
        "box": {
         "id": "obj-86",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          152.0,
          536.0,
          150.0,
          20.0
         ],
         "text": "brighter when louder"
        }
       },
       {
        "box": {
         "id": "obj-87",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          584.0,
          656.0,
          111.0,
          20.0
         ],
         "text": "breath path, off"
        }
       },
       {
        "box": {
         "id": "obj-88",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          832.0,
          176.0,
          103.0,
          20.0
         ],
         "text": "ghost amount"
        }
       },
       {
        "box": {
         "id": "obj-89",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          880.0,
          227.0,
          33.0
         ],
         "text": "NOTE\n- loudness is -inf on silence: keep the clip"
        }
       },
       {
        "box": {
         "id": "obj-90",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          69.0,
          88.0,
          20.0
         ],
         "text": "<- p sources"
        }
       },
       {
        "box": {
         "id": "obj-91",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          821.0,
          80.0,
          20.0
         ],
         "text": "-> p output"
        }
       },
       {
        "box": {
         "id": "obj-92",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          898.0,
          821.0,
          80.0,
          20.0
         ],
         "text": "-> p output"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "order": 1,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "order": 0,
         "source": [
          "obj-1",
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
          "obj-10",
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
         "source": [
          "obj-12",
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
         "order": 1,
         "source": [
          "obj-14",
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
          "obj-31",
          0
         ],
         "order": 0,
         "source": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-36",
          1
         ],
         "midpoints": [
          409.5,
          408.0,
          192.0,
          408.0,
          192.0,
          656.0,
          42.5,
          656.0
         ],
         "order": 1,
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
         "source": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          1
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
          "obj-4",
          0
         ],
         "source": [
          "obj-2",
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
          "obj-27",
          1
         ],
         "midpoints": [
          529.5,
          488.0,
          520.0,
          488.0,
          520.0,
          608.0,
          546.5,
          608.0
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
          "obj-26",
          0
         ],
         "midpoints": [
          649.5,
          526.0,
          594.8,
          526.0,
          594.8,
          568.0,
          529.5,
          568.0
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
          "obj-26",
          2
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
         "source": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-37",
          1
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
          "obj-34",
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
          "obj-33",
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
          1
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
          1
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
          "obj-36",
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
          "obj-44",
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
          "obj-40",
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
          "obj-40",
          1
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
          "obj-10",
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
          "obj-6",
          0
         ],
         "source": [
          "obj-4",
          1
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
          "obj-42",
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
          "obj-43",
          0
         ],
         "order": 2,
         "source": [
          "obj-42",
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
          "obj-46",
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
          "obj-45",
          1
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
          "obj-45",
          0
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
          "obj-49",
          0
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
          "obj-47",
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
          "obj-48",
          0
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
          "obj-50",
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
          "obj-7",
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
          "obj-9",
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
          "obj-24",
          0
         ],
         "order": 0,
         "source": [
          "obj-61",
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
         "order": 2,
         "source": [
          "obj-61",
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
         "order": 1,
         "source": [
          "obj-61",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-61",
          1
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
          "obj-14",
          0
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
          "obj-8",
          0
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
          "obj-9",
          1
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
          "obj-10",
          0
         ],
         "order": 2,
         "source": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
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
         "destination": [
          "obj-18",
          0
         ],
         "order": 1,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      304.0,
      280.0,
      120.0,
      22.0
     ],
     "text": "p IV_voice"
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "newobj",
     "numinlets": 7,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "signal",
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
       173.0,
       1120.0,
       720.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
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
          64.0,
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
          400.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "double",
         "id": "obj-3",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          760.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "tone",
         "id": "obj-4",
         "index": 4,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          816.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "keep IV",
         "id": "obj-5",
         "index": 5,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          880.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "ring",
         "id": "obj-6",
         "index": 6,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          944.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "keep III",
         "id": "obj-7",
         "index": 7,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          1000.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          200.0,
          258.0,
          80.0,
          22.0
         ],
         "text": "r #0_gainL"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          200.0,
          306.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          576.0,
          258.0,
          80.0,
          22.0
         ],
         "text": "r #0_gainR"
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
          "bang"
         ],
         "patching_rect": [
          576.0,
          306.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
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
          288.0,
          258.0,
          86.6,
          22.0
         ],
         "text": "r #0_mgainL"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          288.0,
          306.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          672.0,
          258.0,
          86.6,
          22.0
         ],
         "text": "r #0_mgainR"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          672.0,
          306.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          880.0,
          338.0,
          73.4,
          22.0
         ],
         "text": "r #0_send"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          880.0,
          386.0,
          66.8,
          22.0
         ],
         "text": "line~ 0."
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
          16.0,
          258.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          306.0,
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
          16.0,
          338.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          288.0,
          338.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          16.0,
          386.0,
          36.0,
          22.0
         ],
         "text": "+~"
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
          400.0,
          258.0,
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
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          400.0,
          306.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          400.0,
          338.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          672.0,
          338.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          400.0,
          386.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          418.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          418.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          400.0,
          418.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          576.0,
          418.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          760.0,
          418.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          760.0,
          466.0,
          53.6,
          22.0
         ],
         "text": "*~ 0.5"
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
          760.0,
          498.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "comment": "direct L",
         "id": "obj-35",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          664.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "direct R",
         "id": "obj-36",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          400.0,
          664.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "reverb send L",
         "id": "obj-37",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          464.0,
          664.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "reverb send R",
         "id": "obj-38",
         "index": 4,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          576.0,
          664.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "ring send",
         "id": "obj-39",
         "index": 5,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          760.0,
          664.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-54",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          465.0,
          20.0
         ],
         "text": "OUTPUT: placed, double opposite, sends   7 ins -> direct, room, sieve"
        }
       },
       {
        "box": {
         "id": "obj-55",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          258.0,
          112.0,
          20.0
         ],
         "text": "voice x keep IV"
        }
       },
       {
        "box": {
         "id": "obj-56",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          298.0,
          55.0,
          20.0
         ],
         "text": "+ tone"
        }
       },
       {
        "box": {
         "id": "obj-57",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          378.0,
          48.0,
          20.0
         ],
         "text": "pre L"
        }
       },
       {
        "box": {
         "id": "obj-58",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          440.0,
          378.0,
          50.0,
          20.0
         ],
         "text": "pre R"
        }
       },
       {
        "box": {
         "id": "obj-59",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          418.0,
          148.0,
          20.0
         ],
         "text": "direct = pre x keep III"
        }
       },
       {
        "box": {
         "id": "obj-60",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          800.0,
          418.0,
          88.0,
          20.0
         ],
         "text": "to the sieve"
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          98.0,
          72.0,
          20.0
         ],
         "text": "<- p harm"
        }
       },
       {
        "box": {
         "id": "obj-62",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          400.0,
          120.0,
          72.0,
          20.0
         ],
         "text": "<- p harm"
        }
       },
       {
        "box": {
         "id": "obj-63",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          760.0,
          142.0,
          88.0,
          20.0
         ],
         "text": "<- p I_mirror"
        }
       },
       {
        "box": {
         "id": "obj-64",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          816.0,
          164.0,
          96.0,
          20.0
         ],
         "text": "<- p IV_voice"
        }
       },
       {
        "box": {
         "id": "obj-65",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          880.0,
          186.0,
          96.0,
          20.0
         ],
         "text": "<- p IV_voice"
        }
       },
       {
        "box": {
         "id": "obj-66",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          944.0,
          208.0,
          88.0,
          20.0
         ],
         "text": "<- p III_body"
        }
       },
       {
        "box": {
         "id": "obj-67",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1000.0,
          230.0,
          88.0,
          20.0
         ],
         "text": "<- p III_body"
        }
       },
       {
        "box": {
         "id": "obj-68",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          548.0,
          56.0,
          20.0
         ],
         "text": "-> p far"
        }
       },
       {
        "box": {
         "id": "obj-69",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          400.0,
          570.0,
          56.0,
          20.0
         ],
         "text": "-> p far"
        }
       },
       {
        "box": {
         "id": "obj-70",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          464.0,
          592.0,
          72.0,
          20.0
         ],
         "text": "-> out~ 3"
        }
       },
       {
        "box": {
         "id": "obj-71",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          576.0,
          614.0,
          72.0,
          20.0
         ],
         "text": "-> out~ 4"
        }
       },
       {
        "box": {
         "id": "obj-72",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          760.0,
          636.0,
          72.0,
          20.0
         ],
         "text": "-> out~ 5"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-18",
          0
         ],
         "source": [
          "obj-1",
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
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-25",
          1
         ],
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
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-21",
          1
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
          "obj-26",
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
          "obj-29",
          1
         ],
         "order": 1,
         "source": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-31",
          1
         ],
         "order": 0,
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
         "source": [
          "obj-18",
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
          "obj-19",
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
          "obj-2",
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
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          1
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
          "obj-28",
          0
         ],
         "order": 2,
         "source": [
          "obj-22",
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
          "obj-22",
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
         "order": 0,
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
          "obj-25",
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
         "source": [
          "obj-26",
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
         "order": 2,
         "source": [
          "obj-27",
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
          "obj-32",
          1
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
          "obj-35",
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
          "obj-37",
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
          "obj-21",
          0
         ],
         "midpoints": [
          769.5,
          338.0,
          297.5,
          338.0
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
          0
         ],
         "midpoints": [
          769.5,
          338.0,
          681.5,
          338.0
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
          "obj-36",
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
          "obj-38",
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
          "obj-39",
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
          "obj-19",
          1
         ],
         "midpoints": [
          825.5,
          290.0,
          42.5,
          290.0
         ],
         "order": 1,
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-24",
          1
         ],
         "midpoints": [
          825.5,
          290.0,
          426.5,
          290.0
         ],
         "order": 0,
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          1
         ],
         "order": 1,
         "source": [
          "obj-5",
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
         "order": 0,
         "source": [
          "obj-5",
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
         "midpoints": [
          953.5,
          258.0,
          872.0,
          258.0,
          872.0,
          498.0,
          786.5,
          498.0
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
          "obj-28",
          1
         ],
         "midpoints": [
          1009.5,
          418.0,
          42.5,
          418.0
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
          "obj-30",
          1
         ],
         "midpoints": [
          1009.5,
          418.0,
          426.5,
          418.0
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
          "obj-20",
          1
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      16.0,
      408.0,
      420.0,
      22.0
     ],
     "text": "p output"
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      16.0,
      488.0,
      53.6,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "out~ 1"
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      120.0,
      488.0,
      53.6,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "out~ 2"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      224.0,
      488.0,
      53.6,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "out~ 3"
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      320.0,
      488.0,
      53.6,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "out~ 4"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      416.0,
      488.0,
      53.6,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "out~ 5"
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 3,
     "outlettype": [
      "signal",
      "signal",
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
       34.0,
       138.0,
       1880.0,
       980.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "words L",
         "id": "obj-3",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "words R",
         "id": "obj-4",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          80.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          480.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "r #0_harm"
        }
       },
       {
        "box": {
         "id": "obj-6",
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
          480.0,
          148.0,
          120.0,
          22.0
         ],
         "text": "t f f f f"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          672.0,
          196.0,
          50.0,
          22.0
         ],
         "text": "* 100."
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          480.0,
          196.0,
          45.0,
          22.0
         ],
         "text": "+ 69."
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
          672.0,
          228.0,
          110.0,
          22.0
         ],
         "text": "pitchshiftcent $1"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          480.0,
          228.0,
          40.0,
          22.0
         ],
         "text": "mtof"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          600.0,
          276.0,
          45.0,
          22.0
         ],
         "text": "== 0"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          480.0,
          276.0,
          50.0,
          22.0
         ],
         "text": "/ 440."
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          600.0,
          548.0,
          55.0,
          22.0
         ],
         "text": "sig~ 1."
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          480.0,
          308.0,
          95.0,
          22.0
         ],
         "text": "s #0_harmratio"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "signal"
         ],
         "patching_rect": [
          144.0,
          484.0,
          420.0,
          22.0
         ],
         "text": "groove~ #0_hb @timestretch 1 @mode monophonic @quality best @loop 0"
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1312.0,
          420.0,
          80.0,
          22.0
         ],
         "text": "r #0_onset"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1312.0,
          484.0,
          32.0,
          22.0
         ],
         "text": "0"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1024.0,
          516.0,
          40.0,
          22.0
         ],
         "text": "1 30"
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          1024.0,
          548.0,
          60.0,
          22.0
         ],
         "text": "line~ 0."
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "float",
          "int",
          "int"
         ],
         "patching_rect": [
          1640.0,
          64.0,
          70.0,
          22.0
         ],
         "text": "dspstate~"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          ""
         ],
         "patching_rect": [
          1640.0,
          148.0,
          45.0,
          22.0
         ],
         "text": "sel 1"
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          1640.0,
          196.0,
          65.0,
          22.0
         ],
         "text": "delay 200"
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
          1640.0,
          228.0,
          80.0,
          22.0
         ],
         "text": "getlatency 1"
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
          16.0,
          596.0,
          40.0,
          22.0
         ],
         "text": "*~"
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
          80.0,
          596.0,
          40.0,
          22.0
         ],
         "text": "*~"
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
          144.0,
          596.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          628.0,
          40.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          80.0,
          628.0,
          40.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "comment": "L",
         "id": "obj-42",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          840.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "R",
         "id": "obj-43",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          840.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "latency (ms)",
         "id": "obj-44",
         "index": 3,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1640.0,
          840.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-64",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          520.0,
          20.0
         ],
         "text": "HARM: the phrase at an interval   L, R -> L, R, shadow latency (ms)"
        }
       },
       {
        "box": {
         "id": "obj-65",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          672.0,
          148.0,
          136.0,
          20.0
         ],
         "text": "interval, semitones"
        }
       },
       {
        "box": {
         "id": "obj-67",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          360.0,
          276.0,
          120.0,
          20.0
         ],
         "text": "ratio for the tone"
        }
       },
       {
        "box": {
         "id": "obj-68",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1400.0,
          420.0,
          166.0,
          20.0
         ],
         "text": "gates of both paths"
        }
       },
       {
        "box": {
         "id": "obj-69",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1072.0,
          516.0,
          144.0,
          20.0
         ],
         "text": "open when copied"
        }
       },
       {
        "box": {
         "id": "obj-70",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1728.0,
          228.0,
          164.0,
          20.0
         ],
         "text": "ask again after DSP on"
        }
       },
       {
        "box": {
         "id": "obj-71",
         "linecount": 3,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          892.0,
          400.0,
          47.0
         ],
         "text": "NOTE\n- harm 0: both shifted paths closed, dry passes x 1\n- groove~ reads only #0_hb: on ss_corpus record~ stalls Max"
        }
       },
       {
        "box": {
         "id": "obj-72",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          98.0,
          96.0,
          20.0
         ],
         "text": "<- p II_words"
        }
       },
       {
        "box": {
         "id": "obj-73",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          120.0,
          96.0,
          20.0
         ],
         "text": "<- p II_words"
        }
       },
       {
        "box": {
         "id": "obj-74",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          796.0,
          144.0,
          20.0
         ],
         "text": "-> p I_mirror, p output"
        }
       },
       {
        "box": {
         "id": "obj-75",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          816.0,
          144.0,
          20.0
         ],
         "text": "-> p I_mirror, p output"
        }
       },
       {
        "box": {
         "id": "obj-76",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1640.0,
          816.0,
          64.0,
          20.0
         ],
         "text": "-> out 1"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          768.0,
          276.0,
          220.0,
          22.0
         ],
         "text": "expr exp(-$f1*0.057762265)*1.026",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          768.0,
          308.0,
          72.0,
          22.0
         ],
         "text": "formant $1",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-77",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          768.0,
          248.0,
          160.0,
          20.0
         ],
         "text": "formants back, 2.6% over"
        }
       },
       {
        "box": {
         "id": "obj-47",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          64.0,
          72.0,
          22.0
         ],
         "text": "r #0_hseg",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1024.0,
          100.0,
          40.0,
          22.0
         ],
         "text": "t l l",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-51",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          148.0,
          208.0,
          22.0
         ],
         "text": "startframe $1, numframes $2, bang",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-52",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          196.0,
          440.0,
          22.0
         ],
         "text": "fluid.bufcompose~ @source ss_corpus @destination #0_hb @destgain 0 @blocking 1",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-53",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          228.0,
          32.0,
          22.0
         ],
         "text": "t b",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-49",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          1024.0,
          260.0,
          48.0,
          22.0
         ],
         "text": "zl reg",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-54",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          292.0,
          248.0,
          22.0
         ],
         "text": "startframe $1, numframes $2, gain $5, bang",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-55",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          324.0,
          440.0,
          22.0
         ],
         "text": "fluid.bufcompose~ @source ss_corpus_p @destination #0_hb @destgain 1 @blocking 1",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-56",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1024.0,
          356.0,
          32.0,
          22.0
         ],
         "text": "t b",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-50",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          1024.0,
          388.0,
          48.0,
          22.0
         ],
         "text": "zl reg",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-57",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 5,
         "patching_rect": [
          1024.0,
          420.0,
          112.0,
          22.0
         ],
         "text": "unpack 0 0 0 0. 0.",
         "outlettype": [
          "",
          "",
          "",
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-58",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1112.0,
          452.0,
          56.0,
          22.0
         ],
         "text": "sig~ 0.",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-59",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1488.0,
          100.0,
          120.0,
          22.0
         ],
         "text": "buffer~ #0_hb 9000",
         "outlettype": [
          "float",
          "bang"
         ]
        }
       },
       {
        "box": {
         "id": "obj-78",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1472.0,
          196.0,
          96.0,
          20.0
         ],
         "text": "<- ss.listener"
        }
       },
       {
        "box": {
         "id": "obj-79",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1472.0,
          324.0,
          96.0,
          20.0
         ],
         "text": "<- ss.listener"
        }
       },
       {
        "box": {
         "id": "obj-80",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1104.0,
          100.0,
          112.0,
          20.0
         ],
         "text": "copy, then erode"
        }
       },
       {
        "box": {
         "id": "obj-81",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1176.0,
          420.0,
          104.0,
          20.0
         ],
         "text": "rate, position"
        }
       },
       {
        "box": {
         "id": "obj-120",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 3,
         "patching_rect": [
          144.0,
          404.0,
          300.0,
          22.0
         ],
         "text": "pitchshift~ 2",
         "outlettype": [
          "signal",
          "signal",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-118",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          528.0,
          364.0,
          60.0,
          22.0
         ],
         "text": "loadbang",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-119",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          528.0,
          404.0,
          340.0,
          22.0
         ],
         "text": "quality best, constantlatency 1, reportlatency 1, enabled 0",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-107",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          600.0,
          196.0,
          40.0,
          22.0
         ],
         "text": "!= 0",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-111",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "patching_rect": [
          600.0,
          228.0,
          56.0,
          22.0
         ],
         "text": "t i i i",
         "outlettype": [
          "",
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-113",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          664.0,
          364.0,
          72.0,
          22.0
         ],
         "text": "enabled $1",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-122",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1312.0,
          452.0,
          40.0,
          22.0
         ],
         "text": "t b b",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-124",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1360.0,
          516.0,
          32.0,
          22.0
         ],
         "text": "0",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-125",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1408.0,
          516.0,
          40.0,
          22.0
         ],
         "text": "stop",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-123",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          1456.0,
          580.0,
          32.0,
          22.0
         ],
         "text": "f",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-126",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          1456.0,
          612.0,
          40.0,
          22.0
         ],
         "text": "sel 1",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-127",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          1456.0,
          644.0,
          56.0,
          22.0
         ],
         "text": "delay 0",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-128",
         "maxclass": "message",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1456.0,
          676.0,
          40.0,
          22.0
         ],
         "text": "1 30",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-129",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          1456.0,
          708.0,
          56.0,
          22.0
         ],
         "text": "line~ 0.",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-152",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1312.0,
          148.0,
          40.0,
          22.0
         ],
         "text": "t b b",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-160",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1520.0,
          676.0,
          136.0,
          20.0
         ],
         "text": "reopen after latency"
        }
       },
       {
        "box": {
         "id": "obj-161",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          144.0,
          380.0,
          104.0,
          20.0
         ],
         "text": "the shadow: live"
        }
       },
       {
        "box": {
         "id": "obj-162",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          600.0,
          484.0,
          104.0,
          20.0
         ],
         "text": "copied phrases"
        }
       },
       {
        "box": {
         "id": "obj-130",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          880.0,
          516.0,
          88.0,
          22.0
         ],
         "text": "route latency",
         "outlettype": [
          "",
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-132",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          880.0,
          548.0,
          128.0,
          22.0
         ],
         "text": "translate samples ms",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-138",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          208.0,
          740.0,
          40.0,
          22.0
         ],
         "text": "*~",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-139",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          272.0,
          740.0,
          40.0,
          22.0
         ],
         "text": "*~",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-150",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          16.0,
          772.0,
          40.0,
          22.0
         ],
         "text": "+~",
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-151",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          80.0,
          772.0,
          40.0,
          22.0
         ],
         "text": "+~",
         "outlettype": [
          ""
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
          "obj-9",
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
          "obj-17",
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
          "obj-16",
          0
         ],
         "midpoints": [
          610.0,
          306.0,
          872.0,
          306.0,
          872.0,
          540.0,
          610.0,
          540.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          2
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
          "obj-20",
          0
         ],
         "midpoints": [
          682.0,
          258.0,
          452.0,
          258.0,
          452.0,
          476.0,
          154.0,
          476.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          3
         ],
         "destination": [
          "obj-45",
          0
         ],
         "midpoints": [
          590.0,
          178.0,
          664.0,
          178.0,
          664.0,
          268.0,
          778.0,
          268.0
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
          "obj-46",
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
          "obj-20",
          0
         ],
         "midpoints": [
          778.0,
          338.0,
          472.0,
          338.0,
          472.0,
          476.0,
          154.0,
          476.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-47",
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
          1
         ],
         "destination": [
          "obj-49",
          1
         ],
         "midpoints": [
          1054.0,
          130.0,
          1016.0,
          130.0,
          1016.0,
          252.0,
          1062.0,
          252.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-48",
          1
         ],
         "destination": [
          "obj-50",
          1
         ],
         "midpoints": [
          1054.0,
          130.0,
          1016.0,
          130.0,
          1016.0,
          380.0,
          1062.0,
          380.0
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
          "obj-51",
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
          "obj-53",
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
          "obj-56",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-56",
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
          "obj-57",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-57",
          2
         ],
         "destination": [
          "obj-58",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-58",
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
          "obj-57",
          3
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
          "obj-57",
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
          "obj-24",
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
          "obj-3",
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
          "obj-4",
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
          "obj-16",
          0
         ],
         "destination": [
          "obj-36",
          1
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
          "obj-37",
          1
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
          "obj-38",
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
          "obj-38",
          1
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
          "obj-40",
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
          "obj-41",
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
          "obj-40",
          1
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
          "obj-41",
          1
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
          "obj-34",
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
          "obj-6",
          1
         ],
         "destination": [
          "obj-107",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-107",
          0
         ],
         "destination": [
          "obj-111",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-111",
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
          "obj-111",
          1
         ],
         "destination": [
          "obj-123",
          1
         ],
         "midpoints": [
          628.0,
          258.0,
          1016.0,
          258.0,
          1016.0,
          572.0,
          1478.0,
          572.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-111",
          2
         ],
         "destination": [
          "obj-113",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-113",
          0
         ],
         "destination": [
          "obj-120",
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
          "obj-120",
          0
         ],
         "midpoints": [
          682.0,
          258.0,
          452.0,
          258.0,
          452.0,
          396.0,
          154.0,
          396.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-118",
          0
         ],
         "destination": [
          "obj-119",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-119",
          0
         ],
         "destination": [
          "obj-120",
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
          "obj-120",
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
          "obj-120",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-120",
          0
         ],
         "destination": [
          "obj-138",
          0
         ],
         "midpoints": [
          154.0,
          434.0,
          136.0,
          434.0,
          136.0,
          732.0,
          218.0,
          732.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-120",
          1
         ],
         "destination": [
          "obj-139",
          0
         ],
         "midpoints": [
          294.0,
          434.0,
          136.0,
          434.0,
          136.0,
          732.0,
          282.0,
          732.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-129",
          0
         ],
         "destination": [
          "obj-138",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-129",
          0
         ],
         "destination": [
          "obj-139",
          1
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
          "obj-150",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-138",
          0
         ],
         "destination": [
          "obj-150",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-150",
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
          "obj-41",
          0
         ],
         "destination": [
          "obj-151",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-139",
          0
         ],
         "destination": [
          "obj-151",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-151",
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
          "obj-21",
          0
         ],
         "destination": [
          "obj-122",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-122",
          1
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
          "obj-122",
          1
         ],
         "destination": [
          "obj-124",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-122",
          1
         ],
         "destination": [
          "obj-125",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-122",
          0
         ],
         "destination": [
          "obj-123",
          0
         ],
         "midpoints": [
          1322.0,
          482.0,
          1400.0,
          482.0,
          1400.0,
          572.0,
          1466.0,
          572.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-123",
          0
         ],
         "destination": [
          "obj-126",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-126",
          0
         ],
         "destination": [
          "obj-127",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-127",
          0
         ],
         "destination": [
          "obj-128",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-128",
          0
         ],
         "destination": [
          "obj-129",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-124",
          0
         ],
         "destination": [
          "obj-129",
          0
         ],
         "midpoints": [
          1370.0,
          546.0,
          1400.0,
          546.0,
          1400.0,
          700.0,
          1466.0,
          700.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-125",
          0
         ],
         "destination": [
          "obj-127",
          0
         ],
         "midpoints": [
          1418.0,
          546.0,
          1448.0,
          546.0,
          1448.0,
          636.0,
          1466.0,
          636.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-47",
          0
         ],
         "destination": [
          "obj-152",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-152",
          0
         ],
         "destination": [
          "obj-124",
          0
         ],
         "midpoints": [
          1322.0,
          178.0,
          1472.0,
          178.0,
          1472.0,
          508.0,
          1370.0,
          508.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-152",
          1
         ],
         "destination": [
          "obj-125",
          0
         ],
         "midpoints": [
          1342.0,
          178.0,
          1472.0,
          178.0,
          1472.0,
          508.0,
          1418.0,
          508.0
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
          "obj-120",
          0
         ],
         "midpoints": [
          1650.0,
          258.0,
          996.0,
          258.0,
          996.0,
          396.0,
          154.0,
          396.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-120",
          2
         ],
         "destination": [
          "obj-130",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-130",
          0
         ],
         "destination": [
          "obj-132",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-132",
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
          "obj-132",
          0
         ],
         "destination": [
          "obj-127",
          1
         ]
        }
       }
      ]
     },
     "patching_rect": [
      16.0,
      328.0,
      120.0,
      22.0
     ],
     "text": "p harm"
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1168.0,
      168.0,
      73.0,
      22.0
     ],
     "text": "s #0_harm"
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      520.0,
      488.0,
      45.0,
      22.0
     ],
     "saved_object_attributes": {
      "attr_comment": ""
     },
     "text": "out 1"
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1256.0,
      168.0,
      65.0,
      22.0
     ],
     "text": "s #0_src"
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1352.0,
      168.0,
      60.0,
      22.0
     ],
     "text": "s #0_far"
    }
   },
   {
    "box": {
     "id": "obj-41",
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
       120.0,
       120.0,
       984.0,
       584.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "direct L",
         "id": "obj-3",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          16.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "direct R",
         "id": "obj-4",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          328.0,
          64.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          640.0,
          64.0,
          60.0,
          22.0
         ],
         "text": "r #0_far"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          544.0,
          64.0,
          75.0,
          22.0
         ],
         "text": "r #0_onset"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          544.0,
          96.0,
          36.0,
          22.0
         ],
         "text": "f"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "float",
          "float",
          "float"
         ],
         "patching_rect": [
          544.0,
          144.0,
          60.0,
          22.0
         ],
         "text": "t f f f"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          544.0,
          256.0,
          45.0,
          22.0
         ],
         "text": "== 0."
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          608.0,
          256.0,
          45.0,
          22.0
         ],
         "text": "!= 0."
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          680.0,
          176.0,
          80.0,
          22.0
         ],
         "text": "* -1.519826"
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
          544.0,
          336.0,
          55.0,
          22.0
         ],
         "text": "sig~ 1."
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          608.0,
          336.0,
          55.0,
          22.0
         ],
         "text": "sig~ 0."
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
          680.0,
          224.0,
          140.0,
          22.0
         ],
         "text": "expr exp($f1)*24860.2"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680.0,
          256.0,
          105.0,
          22.0
         ],
         "text": "clip 100. 20000."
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
          64.0,
          304.0,
          105.0,
          22.0
         ],
         "text": "onepole~ 20000."
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          64.0,
          336.0,
          105.0,
          22.0
         ],
         "text": "onepole~ 20000."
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
          368.0,
          304.0,
          105.0,
          22.0
         ],
         "text": "onepole~ 20000."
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
          368.0,
          336.0,
          105.0,
          22.0
         ],
         "text": "onepole~ 20000."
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
          16.0,
          384.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          80.0,
          384.0,
          36.0,
          22.0
         ],
         "text": "*~"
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
          16.0,
          416.0,
          36.0,
          22.0
         ],
         "text": "+~"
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
          328.0,
          384.0,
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
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          392.0,
          384.0,
          36.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          328.0,
          416.0,
          36.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "comment": "L",
         "id": "obj-26",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          464.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "R",
         "id": "obj-27",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          328.0,
          464.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontface": 1,
         "fontsize": 12.0,
         "id": "obj-40",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          16.0,
          16.0,
          334.0,
          20.0
         ],
         "text": "FAR: distance takes the top off   direct L, R -> L, R"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          584.0,
          96.0,
          98.0,
          20.0
         ],
         "text": "held to onset"
        }
       },
       {
        "box": {
         "id": "obj-42",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          768.0,
          176.0,
          187.0,
          20.0
         ],
         "text": "cutoff 16 kHz x (3.5/16)^far"
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          176.0,
          296.0,
          135.0,
          20.0
         ],
         "text": "12 dB/oct, no peak"
        }
       },
       {
        "box": {
         "id": "obj-44",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          672.0,
          336.0,
          102.0,
          20.0
         ],
         "text": "far 0: dry only"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          520.0,
          240.0,
          33.0
         ],
         "text": "NOTE\n- direct outs only: the sends stay untouched"
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          69.0,
          80.0,
          20.0
         ],
         "text": "<- p output"
        }
       },
       {
        "box": {
         "id": "obj-47",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          362.0,
          69.0,
          80.0,
          20.0
         ],
         "text": "<- p output"
        }
       },
       {
        "box": {
         "id": "obj-48",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          469.0,
          72.0,
          20.0
         ],
         "text": "-> out~ 1"
        }
       },
       {
        "box": {
         "id": "obj-49",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          362.0,
          469.0,
          72.0,
          20.0
         ],
         "text": "-> out~ 2"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-13",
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
          "obj-14",
          0
         ],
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
          1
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
          "obj-23",
          1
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
          "obj-21",
          1
         ],
         "order": 1,
         "source": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-24",
          1
         ],
         "order": 0,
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
          1
         ],
         "order": 3,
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
          1
         ],
         "midpoints": [
          689.5,
          336.0,
          159.5,
          336.0
         ],
         "order": 2,
         "source": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          1
         ],
         "order": 1,
         "source": [
          "obj-15",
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
         "order": 0,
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
          "obj-21",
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
          0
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
          "obj-24",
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
          "obj-22",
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
          1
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
          "obj-26",
          0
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
          "obj-25",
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
          1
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
          "obj-25",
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
          "obj-20",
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
          "obj-18",
          0
         ],
         "order": 0,
         "source": [
          "obj-4",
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
         "order": 1,
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          1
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
          "obj-10",
          0
         ],
         "source": [
          "obj-8",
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
          "obj-8",
          2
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
          "obj-12",
          0
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      16.0,
      440.0,
      120.0,
      22.0
     ],
     "text": "p far"
    }
   },
   {
    "box": {
     "fontface": 1,
     "fontsize": 12.0,
     "id": "obj-56",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      16.0,
      16.0,
      482.0,
      20.0
     ],
     "text": "ss_voice: one voice of poly~ ss_voice 8   messages -> 5 signals, latency"
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      96.0,
      200.0,
      108.0,
      20.0
     ],
     "text": "playhead (ms)"
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1544.0,
      120.0,
      147.0,
      20.0
     ],
     "text": "one send per setting"
    }
   },
   {
    "box": {
     "id": "obj-59",
     "linecount": 3,
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      24.0,
      536.0,
      321.0,
      47.0
     ],
     "text": "NOTE\n- fx depth 0 = plain playback, sample-identical\n- outs: 1/2 direct, 3/4 reverb, 5 sieve; out 1 = shifter latency"
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      16.0,
      40.0,
      496.0,
      20.0
     ],
     "text": "ss.recall poly~ -> [ss_voice] -> p master, ss_reverb, ss_sieve, js"
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      16.0,
      224.0,
      176.0,
      20.0
     ],
     "text": "<- ss_corpus, ss_corpus_p"
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "newobj",
     "text": "s #0_hseg",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1432.0,
      168.0,
      72.0,
      22.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-2",
      0
     ],
     "source": [
      "obj-1",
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
      "obj-13",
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
      1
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
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      4
     ],
     "source": [
      "obj-19",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      3
     ],
     "source": [
      "obj-19",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      2
     ],
     "source": [
      "obj-19",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      1
     ],
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      0
     ],
     "order": 1,
     "source": [
      "obj-19",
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
     "order": 0,
     "source": [
      "obj-19",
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
      "obj-2",
      9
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
      "obj-2",
      10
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
      "obj-2",
      11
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
      "obj-2",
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
      "obj-2",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-3",
      0
     ],
     "source": [
      "obj-2",
      2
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
      "obj-2",
      12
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
      "obj-2",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-4",
      0
     ],
     "source": [
      "obj-2",
      3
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
      "obj-2",
      14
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
      "obj-2",
      4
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
      "obj-2",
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
      "obj-2",
      6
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
      "obj-2",
      7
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
      "obj-2",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      1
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
      "obj-36",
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
      "obj-24",
      2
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
      "obj-24",
      6
     ],
     "source": [
      "obj-22",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-24",
      5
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
      4
     ],
     "source": [
      "obj-23",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-24",
      3
     ],
     "midpoints": [
      313.5,
      392.0,
      226.0,
      392.0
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
      "obj-27",
      0
     ],
     "source": [
      "obj-24",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-28",
      0
     ],
     "source": [
      "obj-24",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-29",
      0
     ],
     "source": [
      "obj-24",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-41",
      1
     ],
     "source": [
      "obj-24",
      1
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
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-21",
      1
     ],
     "order": 0,
     "source": [
      "obj-36",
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
     "order": 0,
     "source": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-24",
      1
     ],
     "order": 1,
     "source": [
      "obj-36",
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
     "order": 1,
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
      126.5,
      352.0,
      568.0,
      352.0,
      568.0,
      472.0,
      529.5,
      472.0
     ],
     "source": [
      "obj-36",
      2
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
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-26",
      0
     ],
     "source": [
      "obj-41",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      15
     ],
     "destination": [
      "obj-42",
      0
     ]
    }
   }
  ],
  "dependency_cache": [
   {
    "name": "fluid.loudness~.mxo",
    "type": "iLaX"
   },
   {
    "name": "fluid.pitch~.mxo",
    "type": "iLaX"
   }
  ],
  "autosave": 0
 }
}