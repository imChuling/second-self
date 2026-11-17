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
		"rect": [ 60.0, 60.0, 2364.0, 668.0 ],
		"bglocked": 0,
		"openinpresentation": 0,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [ 15.0, 15.0 ],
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
					"maxclass": "newobj",
					"text": "in~ 1",
					"id": "obj-1",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 492.0, 80.0, 47.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "in 1",
					"id": "obj-2",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [ 691.0, 80.0, 40.4, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "onepole~ 120.",
					"id": "obj-3",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 447.0, 126.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "-~",
					"id": "obj-4",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 457.0, 172.0, 36.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "onepole~ 3500.",
					"id": "obj-5",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 408.0, 218.0, 106.39999999999999, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.dup~ 8",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 377.0, 264.0, 73.4, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route ring_delay ring_fb ring_gain",
					"id": "obj-7",
					"numinlets": 2,
					"numoutlets": 4,
					"patching_rect": [ 576.0, 126.0, 240.0, 22.0 ],
					"outlettype": [ "", "", "", "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.comb~ 20 5 0 0 0",
					"id": "obj-8",
					"numinlets": 5,
					"numoutlets": 1,
					"patching_rect": [ 627.0, 356.0, 160.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-9",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 811.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "listfunnel 1",
					"id": "obj-10",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 534.0, 172.0, 93.19999999999999, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend setvalue",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 537.0, 218.0, 119.6, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-12",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 632.0, 264.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 5, setvalue 2 5, setvalue 3 5, setvalue 4 5, setvalue 5 5, setvalue 6 5, setvalue 7 5, setvalue 8 5",
					"id": "obj-13",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 838.0, 126.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.slide~ 2400 2400",
					"id": "obj-14",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 568.0, 310.0, 139.39999999999998, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "listfunnel 1",
					"id": "obj-15",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 649.0, 172.0, 93.19999999999999, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend setvalue",
					"id": "obj-16",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 678.0, 218.0, 119.6, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1057.0, 264.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 0, setvalue 2 0, setvalue 3 0, setvalue 4 0, setvalue 5 0, setvalue 6 0, setvalue 7 0, setvalue 8 0",
					"id": "obj-18",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 1402.0, 126.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.slide~ 2400 2400",
					"id": "obj-19",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 1012.0, 310.0, 139.39999999999998, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "listfunnel 1",
					"id": "obj-20",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 764.0, 172.0, 93.19999999999999, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend setvalue",
					"id": "obj-21",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 820.0, 218.0, 119.6, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-22",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 915.0, 264.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 0, setvalue 2 0, setvalue 3 0, setvalue 4 0, setvalue 5 0, setvalue 6 0, setvalue 7 0, setvalue 8 0",
					"id": "obj-23",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 1120.0, 126.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.slide~ 2400 2400",
					"id": "obj-24",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 850.0, 310.0, 139.39999999999998, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.onepole~ 5000.",
					"id": "obj-25",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 569.0, 402.0, 126.19999999999999, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-26",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 1, setvalue 2 0.3, setvalue 3 1, setvalue 4 0.3, setvalue 5 1, setvalue 6 0.3, setvalue 7 1, setvalue 8 0.3",
					"id": "obj-27",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 20.0, 126.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-28",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 172.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-29",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1503.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 0.3, setvalue 2 1, setvalue 3 0.3, setvalue 4 1, setvalue 5 0.3, setvalue 6 1, setvalue 7 0.3, setvalue 8 1",
					"id": "obj-30",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 1684.0, 126.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-31",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1629.0, 172.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-32",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 276.0, 448.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.mixdown~ 1 @autogain 0",
					"id": "obj-33",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 191.0, 494.0, 179.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.5",
					"id": "obj-34",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 169.0, 540.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 1",
					"id": "obj-35",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 148.0, 586.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-36",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1080.0, 448.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.mixdown~ 1 @autogain 0",
					"id": "obj-37",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 996.0, 494.0, 179.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.5",
					"id": "obj-38",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 974.0, 540.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 2",
					"id": "obj-39",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 952.0, 586.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_resonance — eight comb filters tuned to the chord being played (poly~ ss_resonance 1, on the ring send bus)",
					"id": "obj-40",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 1944.0, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_recall_logic.js sends ring_delay / ring_fb / ring_gain (8 values each) whenever the harmony changes",
					"id": "obj-41",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 42.0, 1944.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "each comb: y = b·x[n−D] + c·y[n−D], D = one period of a chord tone (pitch classes in two octaves, MIDI 48–71).",
					"id": "obj-42",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1994.0, 80.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "c is set per string for the same RT60 (1.6 s, longer in Act 4); b = 1 − c, so a comb passes its harmonics at unity",
					"id": "obj-43",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1994.0, 150.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "and everything between them falls away: the voice rings only where the chord is.",
					"id": "obj-44",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1994.0, 220.0, 330.0, 40.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "the comb input is band-limited 120 Hz – 3.5 kHz; retuning slides over 50 ms.",
					"id": "obj-45",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1994.0, 270.0, 330.0, 40.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "odd combs lean left, even right; each pitch class sits on both sides in different octaves.",
					"id": "obj-46",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1994.0, 320.0, 330.0, 40.0 ]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [ "obj-1", 0 ],
					"destination": [ "obj-3", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-1", 0 ],
					"destination": [ "obj-4", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-4", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-4", 0 ],
					"destination": [ "obj-5", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-5", 0 ],
					"destination": [ "obj-6", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-6", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-7", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 0 ],
					"destination": [ "obj-12", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-13", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 0 ],
					"destination": [ "obj-12", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-12", 0 ],
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 0 ],
					"destination": [ "obj-8", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-7", 1 ],
					"destination": [ "obj-15", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 0 ],
					"destination": [ "obj-16", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-16", 0 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-18", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-18", 0 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-17", 0 ],
					"destination": [ "obj-19", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 0 ],
					"destination": [ "obj-8", 4 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-7", 2 ],
					"destination": [ "obj-20", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-20", 0 ],
					"destination": [ "obj-21", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-21", 0 ],
					"destination": [ "obj-22", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-23", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 0 ],
					"destination": [ "obj-22", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-22", 0 ],
					"destination": [ "obj-24", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 0 ],
					"destination": [ "obj-8", 3 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 0 ],
					"destination": [ "obj-25", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-26", 0 ],
					"destination": [ "obj-27", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-27", 0 ],
					"destination": [ "obj-28", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-29", 0 ],
					"destination": [ "obj-30", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-30", 0 ],
					"destination": [ "obj-31", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-25", 0 ],
					"destination": [ "obj-32", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-28", 0 ],
					"destination": [ "obj-32", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-32", 0 ],
					"destination": [ "obj-33", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-33", 0 ],
					"destination": [ "obj-34", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-34", 0 ],
					"destination": [ "obj-35", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-25", 0 ],
					"destination": [ "obj-36", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-31", 0 ],
					"destination": [ "obj-36", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-36", 0 ],
					"destination": [ "obj-37", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-37", 0 ],
					"destination": [ "obj-38", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-38", 0 ],
					"destination": [ "obj-39", 0 ]
				}
			}
		]
	}
}
