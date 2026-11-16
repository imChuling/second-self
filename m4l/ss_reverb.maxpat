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
		"rect": [ 60.0, 60.0, 2747.0, 968.0 ],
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
					"patching_rect": [ 168.0, 58.0, 47.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "in~ 2",
					"id": "obj-2",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 237.0, 58.0, 47.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~",
					"id": "obj-3",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 190.0, 104.0, 36.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.5",
					"id": "obj-4",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 168.0, 150.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "tapin~ 100",
					"id": "obj-5",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 133.0, 196.0, 80.0, 22.0 ],
					"outlettype": [ "tapconnect" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "tapout~ 24",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 98.0, 242.0, 80.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "allpass~ 10 4.77 0.62",
					"id": "obj-7",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 27.0, 288.0, 152.6, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "allpass~ 10 3.59 0.62",
					"id": "obj-8",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 334.0, 152.6, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "allpass~ 20 12.73 0.55",
					"id": "obj-9",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 380.0, 159.2, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "allpass~ 20 9.31 0.55",
					"id": "obj-10",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 426.0, 152.6, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 886.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 1, setvalue 2 -1, setvalue 3 1, setvalue 4 -1, setvalue 5 1, setvalue 6 -1, setvalue 7 1, setvalue 8 -1",
					"id": "obj-12",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 792.0, 104.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 737.0, 150.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-14",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1266.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 31.71, setvalue 2 37.11, setvalue 3 41.13, setvalue 4 43.69, setvalue 5 53.03, setvalue 6 59.93, setvalue 7 67.27, setvalue 8 73.79",
					"id": "obj-15",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 1221.0, 104.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-16",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1167.0, 150.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1545.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 0.35, setvalue 2 0, setvalue 3 -0.27, setvalue 4 0, setvalue 5 0, setvalue 6 -0.35, setvalue 7 0, setvalue 8 0.27",
					"id": "obj-18",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 1503.0, 104.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-19",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1449.0, 150.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-20",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 342.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 0.912772, setvalue 2 0.898695, setvalue 3 0.888357, setvalue 4 0.881835, setvalue 5 0.858445, setvalue 6 0.841565, setvalue 7 0.823972, setvalue 8 0.808654",
					"id": "obj-21",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 248.0, 104.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-22",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 244.0, 150.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-23",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1827.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 1, setvalue 2 -1, setvalue 3 1, setvalue 4 -1, setvalue 5 1, setvalue 6 -1, setvalue 7 1, setvalue 8 -1",
					"id": "obj-24",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 1785.0, 104.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-25",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1731.0, 150.0, 119.6, 22.0 ],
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
					"patching_rect": [ 2109.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "setvalue 1 1, setvalue 2 1, setvalue 3 -1, setvalue 4 -1, setvalue 5 1, setvalue 6 1, setvalue 7 -1, setvalue 8 -1",
					"id": "obj-27",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 2067.0, 104.0, 260.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.sig~ @chans 8",
					"id": "obj-28",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 2013.0, 150.0, 119.6, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.dup~ 8",
					"id": "obj-29",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 472.0, 73.4, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-30",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 360.0, 518.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.+~",
					"id": "obj-31",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 342.0, 564.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.tapin~ 200",
					"id": "obj-32",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 297.0, 610.0, 99.8, 22.0 ],
					"outlettype": [ "tapconnect" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "cycle~ 0.31",
					"id": "obj-33",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1158.0, 58.0, 86.6, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.dup~ 8",
					"id": "obj-34",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 1126.0, 104.0, 73.4, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-35",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1269.0, 196.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.+~",
					"id": "obj-36",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1199.0, 242.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.tapout~ 50",
					"id": "obj-37",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 703.0, 656.0, 99.8, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.onepole~ 4200.",
					"id": "obj-38",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 645.0, 702.0, 126.19999999999999, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-39",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 426.0, 748.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.unpack~ 8",
					"id": "obj-40",
					"numinlets": 1,
					"numoutlets": 8,
					"patching_rect": [ 266.0, 794.0, 330.0, 22.0 ],
					"outlettype": [ "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "matrix~ 8 8",
					"id": "obj-41",
					"numinlets": 8,
					"numoutlets": 9,
					"patching_rect": [ 277.0, 840.0, 330.0, 22.0 ],
					"outlettype": [ "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "list" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-42",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 624.0, 58.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "0 0 0.353553, 0 1 0.353553, 0 2 0.353553, 0 3 0.353553, 0 4 0.353553, 0 5 0.353553, 0 6 0.353553, 0 7 0.353553, 1 0 0.353553, 1 1 -0.353553, 1 2 0.353553, 1 3 -0.353553, 1 4 0.353553, 1 5 -0.353553, 1 6 0.353553, 1 7 -0.353553, 2 0 0.353553, 2 1 0.353553, 2 2 -0.353553, 2 3 -0.353553, 2 4 0.353553, 2 5 0.353553, 2 6 -0.353553, 2 7 -0.353553, 3 0 0.353553, 3 1 -0.353553, 3 2 -0.353553, 3 3 0.353553, 3 4 0.353553, 3 5 -0.353553, 3 6 -0.353553, 3 7 0.353553, 4 0 0.353553, 4 1 0.353553, 4 2 0.353553, 4 3 0.353553, 4 4 -0.353553, 4 5 -0.353553, 4 6 -0.353553, 4 7 -0.353553, 5 0 0.353553, 5 1 -0.353553, 5 2 0.353553, 5 3 -0.353553, 5 4 -0.353553, 5 5 0.353553, 5 6 -0.353553, 5 7 0.353553, 6 0 0.353553, 6 1 0.353553, 6 2 -0.353553, 6 3 -0.353553, 6 4 -0.353553, 6 5 -0.353553, 6 6 0.353553, 6 7 0.353553, 7 0 0.353553, 7 1 -0.353553, 7 2 -0.353553, 7 3 0.353553, 7 4 -0.353553, 7 5 0.353553, 7 6 0.353553, 7 7 -0.353553",
					"id": "obj-43",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 530.0, 104.0, 240.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.pack~ 8",
					"id": "obj-44",
					"numinlets": 8,
					"numoutlets": 1,
					"patching_rect": [ 257.0, 886.0, 330.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-45",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1198.0, 702.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.mixdown~ 1 @autogain 0",
					"id": "obj-46",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1114.0, 748.0, 179.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.3",
					"id": "obj-47",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1092.0, 794.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 1",
					"id": "obj-48",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1070.0, 840.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.*~",
					"id": "obj-49",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1339.0, 702.0, 47.0, 22.0 ],
					"outlettype": [ "multichannelsignal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "mc.mixdown~ 1 @autogain 0",
					"id": "obj-50",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1315.0, 748.0, 179.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.3",
					"id": "obj-51",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 1293.0, 794.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 2",
					"id": "obj-52",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1271.0, 840.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_reverb — 8-line feedback delay network in MSP (poly~ ss_reverb 1); one MC cord carries all eight lines",
					"id": "obj-53",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 2327.0, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "pre-delay 24 ms → four diffusing allpasses.",
					"id": "obj-54",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 2377.0, 58.0, 330.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "lines 31.7–73.8 ms, slow modulation (0.31 Hz, ≤0.35 ms), HF damping 4.2 kHz, decay per pass for RT60 2.4 s.",
					"id": "obj-55",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 2377.0, 88.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "matrix~ 8 8 = Hadamard × 1/√8: energy-preserving mix fed back into the lines (the feedback cord returns to mc.+~).",
					"id": "obj-56",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 2377.0, 158.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "out: two orthogonal sign patterns of the lines → decorrelated L / R.",
					"id": "obj-57",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 2377.0, 228.0, 330.0, 40.0 ]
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
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-3", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-4", 0 ]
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
					"source": [ "obj-6", 0 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-7", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 0 ],
					"destination": [ "obj-9", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-10", 0 ]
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
					"source": [ "obj-12", 0 ],
					"destination": [ "obj-13", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 0 ],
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
					"source": [ "obj-17", 0 ],
					"destination": [ "obj-18", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-18", 0 ],
					"destination": [ "obj-19", 0 ]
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
					"source": [ "obj-23", 0 ],
					"destination": [ "obj-24", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 0 ],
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
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-29", 0 ]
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
					"source": [ "obj-13", 0 ],
					"destination": [ "obj-30", 1 ]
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
					"source": [ "obj-31", 0 ],
					"destination": [ "obj-32", 0 ]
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
					"source": [ "obj-19", 0 ],
					"destination": [ "obj-35", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-16", 0 ],
					"destination": [ "obj-36", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-35", 0 ],
					"destination": [ "obj-36", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-32", 0 ],
					"destination": [ "obj-37", 0 ]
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
			},
			{
				"patchline": {
					"source": [ "obj-22", 0 ],
					"destination": [ "obj-39", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-39", 0 ],
					"destination": [ "obj-40", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 0 ],
					"destination": [ "obj-41", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 1 ],
					"destination": [ "obj-41", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 2 ],
					"destination": [ "obj-41", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 3 ],
					"destination": [ "obj-41", 3 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 4 ],
					"destination": [ "obj-41", 4 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 5 ],
					"destination": [ "obj-41", 5 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 6 ],
					"destination": [ "obj-41", 6 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 7 ],
					"destination": [ "obj-41", 7 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-42", 0 ],
					"destination": [ "obj-43", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-43", 0 ],
					"destination": [ "obj-41", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 0 ],
					"destination": [ "obj-44", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 1 ],
					"destination": [ "obj-44", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 2 ],
					"destination": [ "obj-44", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 3 ],
					"destination": [ "obj-44", 3 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 4 ],
					"destination": [ "obj-44", 4 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 5 ],
					"destination": [ "obj-44", 5 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 6 ],
					"destination": [ "obj-44", 6 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 7 ],
					"destination": [ "obj-44", 7 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-44", 0 ],
					"destination": [ "obj-31", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-37", 0 ],
					"destination": [ "obj-45", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-25", 0 ],
					"destination": [ "obj-45", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-45", 0 ],
					"destination": [ "obj-46", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-46", 0 ],
					"destination": [ "obj-47", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-47", 0 ],
					"destination": [ "obj-48", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-37", 0 ],
					"destination": [ "obj-49", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-28", 0 ],
					"destination": [ "obj-49", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-49", 0 ],
					"destination": [ "obj-50", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-50", 0 ],
					"destination": [ "obj-51", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-51", 0 ],
					"destination": [ "obj-52", 0 ]
				}
			}
		]
	}
}
