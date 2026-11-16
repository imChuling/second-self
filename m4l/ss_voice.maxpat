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
		"rect": [ 60.0, 60.0, 1220.8, 484.0 ],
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
					"text": "in 1",
					"id": "obj-1",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 80.0, 40.4, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route jump ramp gainL gainR smear shadow send erode dissolve",
					"id": "obj-2",
					"numinlets": 2,
					"numoutlets": 10,
					"patching_rect": [ 20.0, 126.0, 470.0, 22.0 ],
					"outlettype": [ "", "", "", "", "", "", "", "", "", "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_gainL",
					"id": "obj-3",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 89.0, 172.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_gainR",
					"id": "obj-4",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 191.0, 172.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_smear",
					"id": "obj-5",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 293.0, 172.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_shadow",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 395.0, 172.0, 86.6, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_send",
					"id": "obj-7",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 504.0, 172.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_erode",
					"id": "obj-8",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 599.0, 172.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_dissolve",
					"id": "obj-9",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 701.0, 172.0, 99.8, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t f b",
					"id": "obj-10",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [ 20.0, 172.0, 47.0, 22.0 ],
					"outlettype": [ "float", "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_onset",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 109.0, 218.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~ 0.",
					"id": "obj-12",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 20.0, 218.0, 66.8, 22.0 ],
					"outlettype": [ "signal", "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p sources",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 8,
					"patching_rect": [ 20.0, 264.0, 330.0, 22.0 ],
					"outlettype": [ "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal" ],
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
						"rect": [ 60.0, 60.0, 1055.0, 240.0 ],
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
									"maxclass": "inlet",
									"id": "obj-1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 20.0, 58.0, 30.0, 30.0 ],
									"comment": "playhead"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "play~ ss_corpus",
									"id": "obj-2",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [ 20.0, 104.0, 113.0, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "play~ ss_corpus_p",
									"id": "obj-3",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [ 155.0, 104.0, 126.19999999999999, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "p body_cloud",
									"id": "obj-4",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [ 303.0, 104.0, 150.0, 22.0 ],
									"outlettype": [ "signal", "signal", "signal" ],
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
										"rect": [ 60.0, 60.0, 1586.0, 768.0 ],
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
													"maxclass": "inlet",
													"id": "obj-1",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 395.0, 80.0, 30.0, 30.0 ],
													"comment": "playhead (ms, signal)"
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "loadbang",
													"id": "obj-2",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 458.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 14.7059, setvalue 2 12.987, setvalue 3 11.6279, setvalue 4 10.5263, setvalue 5 9.61538, setvalue 6 8.92857",
													"id": "obj-3",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 548.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-4",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 493.0, 172.0, 119.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "loadbang",
													"id": "obj-5",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 20.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 0.97237, setvalue 2 0.439939, setvalue 3 0.78043, setvalue 4 0.233445, setvalue 5 0.898028, setvalue 6 0.625243",
													"id": "obj-6",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 20.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-7",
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
													"id": "obj-8",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 772.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 0.233445, setvalue 2 0.898028, setvalue 3 0.625243, setvalue 4 0.97237, setvalue 5 0.439939, setvalue 6 0.78043",
													"id": "obj-9",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 906.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-10",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 900.0, 172.0, 119.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.phasor~",
													"id": "obj-11",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 458.0, 218.0, 80.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.cycle~ 0.",
													"id": "obj-12",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 522.0, 264.0, 93.19999999999999, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~ -0.5",
													"id": "obj-13",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 513.0, 310.0, 80.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.+~ 0.5",
													"id": "obj-14",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 481.0, 356.0, 73.4, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "r #0_smear",
													"id": "obj-15",
													"numinlets": 0,
													"numoutlets": 1,
													"patching_rect": [ 670.0, 80.0, 80.0, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.noise~ @chans 6",
													"id": "obj-16",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 241.0, 80.0, 132.8, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~ 0.",
													"id": "obj-17",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 459.0, 126.0, 66.8, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.!-~ 1.",
													"id": "obj-18",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 426.0, 264.0, 73.4, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sah~ 0.5",
													"id": "obj-19",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 404.0, 310.0, 86.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.dup~ 6",
													"id": "obj-20",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 364.0, 126.0, 73.4, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.+~",
													"id": "obj-21",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 366.0, 356.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.play~ ss_corpus",
													"id": "obj-22",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 304.0, 402.0, 132.8, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-23",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 374.0, 448.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-24",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 179.0, 494.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-25",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 94.0, 540.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-26",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 232.0, 402.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-27",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 214.0, 448.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-28",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 248.0, 494.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "maximum~ 0.25",
													"id": "obj-29",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 295.0, 540.0, 99.8, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "sqrt~",
													"id": "obj-30",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 277.0, 586.0, 47.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "/~",
													"id": "obj-31",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 172.0, 632.0, 36.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-32",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 619.0, 494.0, 47.0, 22.0 ],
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
													"patching_rect": [ 534.0, 540.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-34",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 672.0, 402.0, 47.0, 22.0 ],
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
													"patching_rect": [ 654.0, 448.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-36",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 688.0, 494.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "maximum~ 0.25",
													"id": "obj-37",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 735.0, 540.0, 99.8, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "sqrt~",
													"id": "obj-38",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 717.0, 586.0, 47.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "/~",
													"id": "obj-39",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 612.0, 632.0, 36.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "r #0_onset",
													"id": "obj-40",
													"numinlets": 0,
													"numoutlets": 1,
													"patching_rect": [ 635.0, 172.0, 80.0, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "/ 175.",
													"id": "obj-41",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 830.0, 126.0, 53.599999999999994, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "clip 0. 0.8",
													"id": "obj-42",
													"numinlets": 3,
													"numoutlets": 1,
													"patching_rect": [ 792.0, 172.0, 86.6, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "f",
													"id": "obj-43",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 700.0, 218.0, 36.0, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "0, $1 150",
													"id": "obj-44",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 668.0, 264.0, 73.4, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "line~ 0.",
													"id": "obj-45",
													"numinlets": 2,
													"numoutlets": 2,
													"patching_rect": [ 640.0, 310.0, 66.8, 22.0 ],
													"outlettype": [ "signal", "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "outlet",
													"id": "obj-46",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 162.0, 678.0, 30.0, 30.0 ],
													"comment": "L"
												}
											},
											{
												"box": {
													"maxclass": "outlet",
													"id": "obj-47",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 602.0, 678.0, 30.0, 30.0 ],
													"comment": "R"
												}
											},
											{
												"box": {
													"maxclass": "outlet",
													"id": "obj-48",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 630.0, 356.0, 30.0, 30.0 ],
													"comment": "amount (signal)"
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "BODY CLOUD — six grain streams on one MC cord, each with its own clock (68–112 ms) and stereo place",
													"id": "obj-49",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 20.0, 20.0, 1166.0, 20.0 ],
													"fontface": 1
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "in: playhead (ms) · out: L, R, wet (signal)",
													"id": "obj-50",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 20.0, 42.0, 1166.0, 20.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "clocks: mc.phasor~ per stream at its own rate → Hann window (mc.cycle~ on the phase).",
													"id": "obj-51",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1216.0, 80.0, 330.0, 40.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "offset: mc.noise~ × smear, latched by mc.sah~ when the stream's phase wraps — the window is 0 there, so offsets never click.",
													"id": "obj-52",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1216.0, 130.0, 330.0, 60.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "read: playhead + offset → mc.play~ ss_corpus.",
													"id": "obj-53",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1216.0, 200.0, 330.0, 20.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "sum per side normalised by power √Σ(w·g)²: grains at different offsets add incoherently.",
													"id": "obj-54",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1216.0, 230.0, 330.0, 40.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "wet = 0.8·smear/140, ramps from 0 over 150 ms after each onset: the recall starts as itself, then frays.",
													"id": "obj-55",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1216.0, 280.0, 330.0, 60.0 ]
												}
											}
										],
										"lines": [
											{
												"patchline": {
													"source": [ "obj-2", 0 ],
													"destination": [ "obj-3", 0 ]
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
													"source": [ "obj-4", 0 ],
													"destination": [ "obj-11", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-11", 0 ],
													"destination": [ "obj-12", 1 ]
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
													"source": [ "obj-13", 0 ],
													"destination": [ "obj-14", 0 ]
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
													"source": [ "obj-15", 0 ],
													"destination": [ "obj-17", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-11", 0 ],
													"destination": [ "obj-18", 0 ]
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
													"source": [ "obj-18", 0 ],
													"destination": [ "obj-19", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-1", 0 ],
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
													"source": [ "obj-19", 0 ],
													"destination": [ "obj-21", 1 ]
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
													"source": [ "obj-14", 0 ],
													"destination": [ "obj-23", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-22", 0 ],
													"destination": [ "obj-23", 1 ]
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
													"source": [ "obj-7", 0 ],
													"destination": [ "obj-24", 1 ]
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
													"source": [ "obj-14", 0 ],
													"destination": [ "obj-26", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-7", 0 ],
													"destination": [ "obj-26", 1 ]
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
													"source": [ "obj-26", 0 ],
													"destination": [ "obj-27", 1 ]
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
													"source": [ "obj-28", 0 ],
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
													"source": [ "obj-25", 0 ],
													"destination": [ "obj-31", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-30", 0 ],
													"destination": [ "obj-31", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-23", 0 ],
													"destination": [ "obj-32", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-10", 0 ],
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
													"source": [ "obj-14", 0 ],
													"destination": [ "obj-34", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-10", 0 ],
													"destination": [ "obj-34", 1 ]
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
													"source": [ "obj-34", 0 ],
													"destination": [ "obj-35", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-35", 0 ],
													"destination": [ "obj-36", 0 ]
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
													"source": [ "obj-33", 0 ],
													"destination": [ "obj-39", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-38", 0 ],
													"destination": [ "obj-39", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-15", 0 ],
													"destination": [ "obj-41", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-41", 0 ],
													"destination": [ "obj-42", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-42", 0 ],
													"destination": [ "obj-43", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-40", 0 ],
													"destination": [ "obj-43", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-43", 0 ],
													"destination": [ "obj-44", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-44", 0 ],
													"destination": [ "obj-45", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-31", 0 ],
													"destination": [ "obj-46", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-39", 0 ],
													"destination": [ "obj-47", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-45", 0 ],
													"destination": [ "obj-48", 0 ]
												}
											}
										]
									}
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "p shadow_cloud",
									"id": "obj-5",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [ 475.0, 104.0, 150.0, 22.0 ],
									"outlettype": [ "signal", "signal", "signal" ],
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
										"rect": [ 60.0, 60.0, 2334.6, 906.0 ],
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
													"maxclass": "inlet",
													"id": "obj-1",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 419.0, 80.0, 30.0, 30.0 ],
													"comment": "playhead (ms, signal)"
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "loadbang",
													"id": "obj-2",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 1169.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 8.19672, setvalue 2 7.63359, setvalue 3 7.14286, setvalue 4 6.71141, setvalue 5 6.32911, setvalue 6 5.98802",
													"id": "obj-3",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 1197.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-4",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 708.0, 172.0, 119.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "loadbang",
													"id": "obj-5",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 887.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 0.92388, setvalue 2 0.522499, setvalue 3 0.760406, setvalue 4 0.382683, setvalue 5 0.85264, setvalue 6 0.649448",
													"id": "obj-6",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 915.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-7",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 566.0, 172.0, 119.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "loadbang",
													"id": "obj-8",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 1451.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 0.382683, setvalue 2 0.85264, setvalue 3 0.649448, setvalue 4 0.92388, setvalue 5 0.522499, setvalue 6 0.760406",
													"id": "obj-9",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 1479.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-10",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 849.0, 172.0, 119.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.phasor~",
													"id": "obj-11",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 473.0, 218.0, 80.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.cycle~ 0.",
													"id": "obj-12",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 567.0, 264.0, 93.19999999999999, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~ -0.5",
													"id": "obj-13",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 488.0, 310.0, 80.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.+~ 0.5",
													"id": "obj-14",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 523.0, 356.0, 73.4, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "r #0_smear",
													"id": "obj-15",
													"numinlets": 0,
													"numoutlets": 1,
													"patching_rect": [ 490.0, 80.0, 80.0, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.noise~ @chans 6",
													"id": "obj-16",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 274.0, 126.0, 132.8, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~ 0.",
													"id": "obj-17",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 336.0, 172.0, 66.8, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "clip 0. 30.",
													"id": "obj-18",
													"numinlets": 3,
													"numoutlets": 1,
													"patching_rect": [ 525.0, 126.0, 86.6, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.!-~ 1.",
													"id": "obj-19",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 472.0, 264.0, 73.4, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sah~ 0.5",
													"id": "obj-20",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 364.0, 310.0, 86.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.dup~ 6",
													"id": "obj-21",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 429.0, 126.0, 73.4, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.+~",
													"id": "obj-22",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 366.0, 356.0, 47.0, 22.0 ],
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
													"patching_rect": [ 605.0, 80.0, 66.8, 22.0 ],
													"outlettype": [ "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "setvalue 1 -61, setvalue 2 -65.5, setvalue 3 -70, setvalue 4 -74.5, setvalue 5 -79, setvalue 6 -83.5",
													"id": "obj-24",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 633.0, 126.0, 260.0, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.sig~ @chans 6",
													"id": "obj-25",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 425.0, 172.0, 119.6, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-26",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 403.0, 264.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.+~",
													"id": "obj-27",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 384.0, 402.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.play~ ss_corpus",
													"id": "obj-28",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 403.0, 448.0, 132.8, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-29",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 427.0, 494.0, 47.0, 22.0 ],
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
													"patching_rect": [ 297.0, 540.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-31",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 316.0, 586.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-32",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 557.0, 402.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-33",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 557.0, 448.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-34",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 496.0, 494.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "maximum~ 0.25",
													"id": "obj-35",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 472.0, 540.0, 99.8, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "sqrt~",
													"id": "obj-36",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 517.0, 586.0, 47.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "/~",
													"id": "obj-37",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 400.0, 632.0, 36.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-38",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 594.0, 540.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-39",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 598.0, 586.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-40",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 678.0, 402.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.*~",
													"id": "obj-41",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 678.0, 448.0, 47.0, 22.0 ],
													"outlettype": [ "multichannelsignal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "mc.mixdown~ 1 @autogain 0",
													"id": "obj-42",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 697.0, 494.0, 179.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "maximum~ 0.25",
													"id": "obj-43",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 754.0, 540.0, 99.8, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "sqrt~",
													"id": "obj-44",
													"numinlets": 1,
													"numoutlets": 1,
													"patching_rect": [ 799.0, 586.0, 47.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "/~",
													"id": "obj-45",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 682.0, 632.0, 36.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "onepole~ 110.",
													"id": "obj-46",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 404.0, 678.0, 99.8, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "-~",
													"id": "obj-47",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 423.0, 724.0, 36.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "onepole~ 2600.",
													"id": "obj-48",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 436.0, 770.0, 106.39999999999999, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "onepole~ 110.",
													"id": "obj-49",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 686.0, 678.0, 99.8, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "-~",
													"id": "obj-50",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 705.0, 724.0, 36.0, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "onepole~ 2600.",
													"id": "obj-51",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 718.0, 770.0, 106.39999999999999, 22.0 ],
													"outlettype": [ "signal" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "r #0_onset",
													"id": "obj-52",
													"numinlets": 0,
													"numoutlets": 1,
													"patching_rect": [ 1726.0, 80.0, 80.0, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "r #0_shadow",
													"id": "obj-53",
													"numinlets": 0,
													"numoutlets": 1,
													"patching_rect": [ 1828.0, 80.0, 86.6, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "f",
													"id": "obj-54",
													"numinlets": 2,
													"numoutlets": 1,
													"patching_rect": [ 1761.0, 126.0, 36.0, 22.0 ],
													"outlettype": [ "" ]
												}
											},
											{
												"box": {
													"maxclass": "message",
													"text": "0, $1 350",
													"id": "obj-55",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [ "" ],
													"patching_rect": [ 1380.0, 172.0, 73.4, 22.0 ]
												}
											},
											{
												"box": {
													"maxclass": "newobj",
													"text": "line~ 0.",
													"id": "obj-56",
													"numinlets": 2,
													"numoutlets": 2,
													"patching_rect": [ 1411.0, 218.0, 66.8, 22.0 ],
													"outlettype": [ "signal", "bang" ]
												}
											},
											{
												"box": {
													"maxclass": "outlet",
													"id": "obj-57",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 484.0, 816.0, 30.0, 30.0 ],
													"comment": "L"
												}
											},
											{
												"box": {
													"maxclass": "outlet",
													"id": "obj-58",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 766.0, 816.0, 30.0, 30.0 ],
													"comment": "R"
												}
											},
											{
												"box": {
													"maxclass": "outlet",
													"id": "obj-59",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1440.0, 264.0, 30.0, 30.0 ],
													"comment": "amount (signal)"
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "SHADOW CLOUD — six octave-down grain streams (122–167 ms); each grain reads at half speed",
													"id": "obj-60",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 20.0, 20.0, 1914.6, 20.0 ],
													"fontface": 1
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "in: playhead (ms) · out: L, R, shadow amount (signal)",
													"id": "obj-61",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 20.0, 42.0, 1914.6, 20.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "clocks: mc.phasor~ per stream at its own rate → Hann window (mc.cycle~ on the phase).",
													"id": "obj-62",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1964.6, 80.0, 330.0, 40.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "offset: mc.noise~ × smear, latched by mc.sah~ when the stream's phase wraps — the window is 0 there, so offsets never click.",
													"id": "obj-63",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1964.6, 130.0, 330.0, 60.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "read: playhead + offset − ½·grain·phase → mc.play~ ss_corpus: half speed inside each grain = one octave down; every pitch class is kept, so the harmony the kdtree matched still holds.",
													"id": "obj-64",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1964.6, 200.0, 330.0, 80.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "sum per side normalised by power √Σ(w·g)²: grains at different offsets add incoherently.",
													"id": "obj-65",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1964.6, 290.0, 330.0, 40.0 ]
												}
											},
											{
												"box": {
													"maxclass": "comment",
													"text": "shadow band-limited ~110 Hz–2.6 kHz; fades in over 350 ms after each onset.",
													"id": "obj-66",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [ 1964.6, 340.0, 330.0, 40.0 ]
												}
											}
										],
										"lines": [
											{
												"patchline": {
													"source": [ "obj-2", 0 ],
													"destination": [ "obj-3", 0 ]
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
													"source": [ "obj-4", 0 ],
													"destination": [ "obj-11", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-11", 0 ],
													"destination": [ "obj-12", 1 ]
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
													"source": [ "obj-13", 0 ],
													"destination": [ "obj-14", 0 ]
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
													"source": [ "obj-15", 0 ],
													"destination": [ "obj-18", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-18", 0 ],
													"destination": [ "obj-17", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-11", 0 ],
													"destination": [ "obj-19", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-17", 0 ],
													"destination": [ "obj-20", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-19", 0 ],
													"destination": [ "obj-20", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-1", 0 ],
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
													"source": [ "obj-20", 0 ],
													"destination": [ "obj-22", 1 ]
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
													"source": [ "obj-11", 0 ],
													"destination": [ "obj-26", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-25", 0 ],
													"destination": [ "obj-26", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-22", 0 ],
													"destination": [ "obj-27", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-26", 0 ],
													"destination": [ "obj-27", 1 ]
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
													"source": [ "obj-14", 0 ],
													"destination": [ "obj-29", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-28", 0 ],
													"destination": [ "obj-29", 1 ]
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
													"source": [ "obj-7", 0 ],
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
													"source": [ "obj-14", 0 ],
													"destination": [ "obj-32", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-7", 0 ],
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
													"source": [ "obj-32", 0 ],
													"destination": [ "obj-33", 1 ]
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
													"source": [ "obj-35", 0 ],
													"destination": [ "obj-36", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-31", 0 ],
													"destination": [ "obj-37", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-36", 0 ],
													"destination": [ "obj-37", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-29", 0 ],
													"destination": [ "obj-38", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-10", 0 ],
													"destination": [ "obj-38", 1 ]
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
													"source": [ "obj-14", 0 ],
													"destination": [ "obj-40", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-10", 0 ],
													"destination": [ "obj-40", 1 ]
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
													"source": [ "obj-40", 0 ],
													"destination": [ "obj-41", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-41", 0 ],
													"destination": [ "obj-42", 0 ]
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
													"destination": [ "obj-44", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-39", 0 ],
													"destination": [ "obj-45", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-44", 0 ],
													"destination": [ "obj-45", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-37", 0 ],
													"destination": [ "obj-46", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-37", 0 ],
													"destination": [ "obj-47", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-46", 0 ],
													"destination": [ "obj-47", 1 ]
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
													"source": [ "obj-45", 0 ],
													"destination": [ "obj-49", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-45", 0 ],
													"destination": [ "obj-50", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-49", 0 ],
													"destination": [ "obj-50", 1 ]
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
													"source": [ "obj-53", 0 ],
													"destination": [ "obj-54", 1 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-52", 0 ],
													"destination": [ "obj-54", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-54", 0 ],
													"destination": [ "obj-55", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-55", 0 ],
													"destination": [ "obj-56", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-48", 0 ],
													"destination": [ "obj-57", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-51", 0 ],
													"destination": [ "obj-58", 0 ]
												}
											},
											{
												"patchline": {
													"source": [ "obj-56", 0 ],
													"destination": [ "obj-59", 0 ]
												}
											}
										]
									}
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-6",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 150.0, 30.0, 30.0 ],
									"comment": "dry"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-7",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 145.0, 150.0, 30.0, 30.0 ],
									"comment": "cloud L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-8",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 293.0, 150.0, 30.0, 30.0 ],
									"comment": "P"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-9",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 363.0, 150.0, 30.0, 30.0 ],
									"comment": "shadow L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-10",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 433.0, 150.0, 30.0, 30.0 ],
									"comment": "wet"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-11",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 485.0, 150.0, 30.0, 30.0 ],
									"comment": "shadow amount"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-12",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 537.0, 150.0, 30.0, 30.0 ],
									"comment": "cloud R"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-13",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 605.0, 150.0, 30.0, 30.0 ],
									"comment": "shadow R"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "SOURCES — what the voice reads: the recording, its transient part, two grain clouds",
									"id": "obj-14",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "play~ ss_corpus: the dry reference (fx depth 0 = only this).",
									"id": "obj-15",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 685.0, 58.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "play~ ss_corpus_p: the segment's percussive part, from fluid.bufhpss~ in ss.listener (H + P = source, −79 dB).",
									"id": "obj-16",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 685.0, 108.0, 330.0, 60.0 ]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-2", 0 ]
								}
							},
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
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-5", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-6", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-7", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
									"destination": [ "obj-8", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
									"destination": [ "obj-9", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 2 ],
									"destination": [ "obj-10", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 2 ],
									"destination": [ "obj-11", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 1 ],
									"destination": [ "obj-12", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 1 ],
									"destination": [ "obj-13", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p mix",
					"id": "obj-14",
					"numinlets": 8,
					"numoutlets": 2,
					"patching_rect": [ 20.0, 310.0, 330.0, 22.0 ],
					"outlettype": [ "signal", "signal" ],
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
						"rect": [ 60.0, 60.0, 1267.0, 562.0 ],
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
									"maxclass": "inlet",
									"id": "obj-1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 311.0, 242.0, 30.0, 30.0 ],
									"comment": "dry"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-2",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 342.0, 104.0, 30.0, 30.0 ],
									"comment": "cloud L"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-3",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 379.0, 196.0, 30.0, 30.0 ],
									"comment": "P"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-4",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 384.0, 58.0, 30.0, 30.0 ],
									"comment": "shadow L"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-5",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 449.0, 58.0, 30.0, 30.0 ],
									"comment": "wet"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-6",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 552.0, 58.0, 30.0, 30.0 ],
									"comment": "shadow amount"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-7",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 706.0, 104.0, 30.0, 30.0 ],
									"comment": "cloud R"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-8",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 817.0, 58.0, 30.0, 30.0 ],
									"comment": "shadow R"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_erode",
									"id": "obj-9",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 715.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_onset",
									"id": "obj-10",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 613.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f",
									"id": "obj-11",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 648.0, 104.0, 36.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0, $1 250",
									"id": "obj-12",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 567.0, 150.0, 73.4, 22.0 ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-13",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 436.0, 196.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-14",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 394.0, 242.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "-~",
									"id": "obj-15",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 352.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sqrt~",
									"id": "obj-16",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 497.0, 104.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "!-~ 1.",
									"id": "obj-17",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 421.0, 104.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sqrt~",
									"id": "obj-18",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 429.0, 150.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-19",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 365.0, 334.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ -0.3",
									"id": "obj-20",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 566.0, 104.0, 60.199999999999996, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 1.",
									"id": "obj-21",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 498.0, 150.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-22",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 295.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-23",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 308.0, 380.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-24",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 363.0, 104.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.9",
									"id": "obj-25",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 353.0, 150.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-26",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 321.0, 426.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-27",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 662.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-28",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 448.0, 380.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-29",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 758.0, 104.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.9",
									"id": "obj-30",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 720.0, 150.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-31",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 461.0, 426.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-32",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 334.0, 472.0, 30.0, 30.0 ],
									"comment": "L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-33",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 474.0, 472.0, 30.0, 30.0 ],
									"comment": "R"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "MIX — erode, equal-power dry ↔ cloud, shadow underneath",
									"id": "obj-34",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 847.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "erode: dry − k·P. k fades in over 250 ms after the onset, so the attack stays clear; then consonants and breath fall away.",
									"id": "obj-35",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 897.0, 58.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "dry ↔ cloud: √(1−wet), √wet — exactly 1 and 0 at wet 0, so fx depth 0 is sample-identical.",
									"id": "obj-36",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 897.0, 128.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "shadow: body × (1 − 0.3·shadow) + shadow × 0.9.",
									"id": "obj-37",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 897.0, 178.0, 330.0, 20.0 ]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [ "obj-9", 0 ],
									"destination": [ "obj-11", 1 ]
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
									"source": [ "obj-12", 0 ],
									"destination": [ "obj-13", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
									"destination": [ "obj-14", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-13", 0 ],
									"destination": [ "obj-14", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-15", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-14", 0 ],
									"destination": [ "obj-15", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
									"destination": [ "obj-16", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
									"destination": [ "obj-17", 0 ]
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
									"source": [ "obj-15", 0 ],
									"destination": [ "obj-19", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-18", 0 ],
									"destination": [ "obj-19", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-6", 0 ],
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
									"source": [ "obj-16", 0 ],
									"destination": [ "obj-22", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-22", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-19", 0 ],
									"destination": [ "obj-23", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-22", 0 ],
									"destination": [ "obj-23", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-21", 0 ],
									"destination": [ "obj-23", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-6", 0 ],
									"destination": [ "obj-24", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-24", 1 ]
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
									"source": [ "obj-23", 0 ],
									"destination": [ "obj-26", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-25", 0 ],
									"destination": [ "obj-26", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-16", 0 ],
									"destination": [ "obj-27", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-7", 0 ],
									"destination": [ "obj-27", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-19", 0 ],
									"destination": [ "obj-28", 0 ]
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
									"source": [ "obj-21", 0 ],
									"destination": [ "obj-28", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-6", 0 ],
									"destination": [ "obj-29", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-8", 0 ],
									"destination": [ "obj-29", 1 ]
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
									"source": [ "obj-28", 0 ],
									"destination": [ "obj-31", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-30", 0 ],
									"destination": [ "obj-31", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-26", 0 ],
									"destination": [ "obj-32", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-31", 0 ],
									"destination": [ "obj-33", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p output",
					"id": "obj-15",
					"numinlets": 2,
					"numoutlets": 6,
					"patching_rect": [ 20.0, 356.0, 330.0, 22.0 ],
					"outlettype": [ "signal", "signal", "signal", "signal", "signal", "signal" ],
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
						"rect": [ 60.0, 60.0, 944.0, 424.0 ],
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
									"maxclass": "inlet",
									"id": "obj-1",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 139.0, 150.0, 30.0, 30.0 ],
									"comment": "L"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-2",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 372.0, 150.0, 30.0, 30.0 ],
									"comment": "R"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_gainL",
									"id": "obj-3",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 121.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_gainR",
									"id": "obj-4",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 444.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_send",
									"id": "obj-5",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 226.0, 58.0, 73.4, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_dissolve",
									"id": "obj-6",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 322.0, 58.0, 99.8, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack 0. 30",
									"id": "obj-7",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 156.0, 104.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-8",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 191.0, 150.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack 0. 30",
									"id": "obj-9",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 436.0, 104.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-10",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 424.0, 150.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-11",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 258.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-12",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 347.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-13",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 293.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "!-~ 1.",
									"id": "obj-14",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 306.0, 196.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sqrt~",
									"id": "obj-15",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 328.0, 242.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-16",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 149.0, 196.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-17",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 225.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-18",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 102.0, 242.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-19",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 160.0, 242.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-20",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 382.0, 196.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-21",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 335.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-22",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 270.0, 242.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-23",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 397.0, 242.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-24",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 115.0, 334.0, 30.0, 30.0 ],
									"comment": "direct L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-25",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 173.0, 334.0, 30.0, 30.0 ],
									"comment": "direct R"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-26",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 215.0, 288.0, 30.0, 30.0 ],
									"comment": "reverb send L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-27",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 283.0, 288.0, 30.0, 30.0 ],
									"comment": "reverb send R"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-28",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 325.0, 288.0, 30.0, 30.0 ],
									"comment": "dissolve send L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-29",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 393.0, 288.0, 30.0, 30.0 ],
									"comment": "dissolve send R"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "OUTPUT — pan gains (30 ms signal ramps), sends set per recall (no carry-over)",
									"id": "obj-30",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "outs 1/2 direct · 3/4 reverb send · 5/6 dissolve send.",
									"id": "obj-31",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 574.0, 58.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "direct × √(1 − dissolve²): dry + dissolve stay power-constant; exactly 1 at dissolve 0.",
									"id": "obj-32",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 574.0, 108.0, 330.0, 40.0 ]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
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
									"source": [ "obj-4", 0 ],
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
									"source": [ "obj-5", 0 ],
									"destination": [ "obj-11", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-6", 0 ],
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
									"source": [ "obj-12", 0 ],
									"destination": [ "obj-13", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-13", 0 ],
									"destination": [ "obj-14", 0 ]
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
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-16", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-8", 0 ],
									"destination": [ "obj-16", 1 ]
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
									"source": [ "obj-15", 0 ],
									"destination": [ "obj-17", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-16", 0 ],
									"destination": [ "obj-18", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-11", 0 ],
									"destination": [ "obj-18", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-16", 0 ],
									"destination": [ "obj-19", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-12", 0 ],
									"destination": [ "obj-19", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-20", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-10", 0 ],
									"destination": [ "obj-20", 1 ]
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
									"source": [ "obj-15", 0 ],
									"destination": [ "obj-21", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-20", 0 ],
									"destination": [ "obj-22", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-11", 0 ],
									"destination": [ "obj-22", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-20", 0 ],
									"destination": [ "obj-23", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-12", 0 ],
									"destination": [ "obj-23", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-17", 0 ],
									"destination": [ "obj-24", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-21", 0 ],
									"destination": [ "obj-25", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-18", 0 ],
									"destination": [ "obj-26", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-22", 0 ],
									"destination": [ "obj-27", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-19", 0 ],
									"destination": [ "obj-28", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-23", 0 ],
									"destination": [ "obj-29", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 1",
					"id": "obj-16",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 402.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 2",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 96.0, 402.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 3",
					"id": "obj-18",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 171.0, 402.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 4",
					"id": "obj-19",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 247.0, 402.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 5",
					"id": "obj-20",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 322.0, 402.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 6",
					"id": "obj-21",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 398.0, 402.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_voice — one recall voice (poly~ ss_voice 8). It only ever reads the singer's own recording.",
					"id": "obj-22",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 800.8, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "At fx depth 0 (smear = shadow = erode = dissolve = 0): out = play~ ss_corpus × pan gain, sample for sample.",
					"id": "obj-23",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 42.0, 800.8, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "control: every parameter goes to a voice-local [s #0_…]; onset = each new recall (jump).",
					"id": "obj-24",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 850.8, 80.0, 330.0, 40.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "five processes along one arc, mirror → transformation: smear (grain cloud) · shadow (octave below) · erode (consonants fall away) · send (reverb distance) · dissolve (spectral melt).",
					"id": "obj-25",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 850.8, 130.0, 330.0, 80.0 ]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [ "obj-1", 0 ],
					"destination": [ "obj-2", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 2 ],
					"destination": [ "obj-3", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 3 ],
					"destination": [ "obj-4", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 4 ],
					"destination": [ "obj-5", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 5 ],
					"destination": [ "obj-6", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 6 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 7 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 8 ],
					"destination": [ "obj-9", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 1 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-12", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 1 ],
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
					"source": [ "obj-13", 0 ],
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 1 ],
					"destination": [ "obj-14", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 2 ],
					"destination": [ "obj-14", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 3 ],
					"destination": [ "obj-14", 3 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 4 ],
					"destination": [ "obj-14", 4 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 5 ],
					"destination": [ "obj-14", 5 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 6 ],
					"destination": [ "obj-14", 6 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 7 ],
					"destination": [ "obj-14", 7 ]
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
					"source": [ "obj-14", 1 ],
					"destination": [ "obj-15", 1 ]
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
					"source": [ "obj-15", 1 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 2 ],
					"destination": [ "obj-18", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 3 ],
					"destination": [ "obj-19", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 4 ],
					"destination": [ "obj-20", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 5 ],
					"destination": [ "obj-21", 0 ]
				}
			}
		]
	}
}
