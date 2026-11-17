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
		"rect": [ 60.0, 60.0, 1582.4, 552.0 ],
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
					"patching_rect": [ 20.0, 102.0, 40.4, 22.0 ],
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route jump ramp gainL gainR mgainL mgainR mirror erode ring ghost smear send",
					"id": "obj-2",
					"numinlets": 2,
					"numoutlets": 13,
					"patching_rect": [ 20.0, 148.0, 640.0, 22.0 ],
					"outlettype": [ "", "", "", "", "", "", "", "", "", "", "", "", "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_gainL",
					"id": "obj-3",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 158.0, 194.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_gainR",
					"id": "obj-4",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 260.0, 194.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_mgainL",
					"id": "obj-5",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 362.0, 194.0, 86.6, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_mgainR",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 471.0, 194.0, 86.6, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_mirror",
					"id": "obj-7",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 579.0, 194.0, 86.6, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_erode",
					"id": "obj-8",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 688.0, 194.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_ring",
					"id": "obj-9",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 790.0, 194.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_ghost",
					"id": "obj-10",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 885.0, 194.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_smear",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 987.0, 194.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_send",
					"id": "obj-12",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1089.0, 194.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t f b",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [ 20.0, 194.0, 47.0, 22.0 ],
					"outlettype": [ "float", "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_onset",
					"id": "obj-14",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 115.0, 240.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t l l",
					"id": "obj-15",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [ 89.0, 194.0, 47.0, 22.0 ],
					"outlettype": [ "", "" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "unpack f f",
					"id": "obj-16",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [ 217.0, 240.0, 80.0, 22.0 ],
					"outlettype": [ "float", "float" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "s #0_dur",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 258.0, 286.0, 66.8, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~ 0.",
					"id": "obj-18",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 26.0, 240.0, 66.8, 22.0 ],
					"outlettype": [ "signal", "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p sources",
					"id": "obj-19",
					"numinlets": 1,
					"numoutlets": 5,
					"patching_rect": [ 20.0, 286.0, 200.0, 22.0 ],
					"outlettype": [ "signal", "signal", "signal", "signal", "signal" ],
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
						"rect": [ 60.0, 60.0, 883.0, 288.0 ],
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
									"maxclass": "outlet",
									"id": "obj-5",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 150.0, 30.0, 30.0 ],
									"comment": "dry"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-6",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 145.0, 150.0, 30.0, 30.0 ],
									"comment": "P"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-7",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 293.0, 150.0, 30.0, 30.0 ],
									"comment": "wet"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-8",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 363.0, 150.0, 30.0, 30.0 ],
									"comment": "cloud L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-9",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 433.0, 150.0, 30.0, 30.0 ],
									"comment": "cloud R"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "SOURCES — what the voice reads: the recording, its percussive part, a light grain cloud",
									"id": "obj-10",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "play~ ss_corpus: the phrase as it was sung (fx depth 0 = only this).",
									"id": "obj-11",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 513.0, 58.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "play~ ss_corpus_p: the same frames' percussive part (consonants, breath noise), split offline by fluid.bufhpss~ in ss.listener.",
									"id": "obj-12",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 513.0, 108.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "p body_cloud: a light fray (Act 2 only, ≤ 45 ms) — background, never the lead.",
									"id": "obj-13",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 513.0, 178.0, 330.0, 40.0 ]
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
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-5", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
									"destination": [ "obj-6", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 2 ],
									"destination": [ "obj-7", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-8", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 1 ],
									"destination": [ "obj-9", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p II_words",
					"id": "obj-20",
					"numinlets": 5,
					"numoutlets": 2,
					"patching_rect": [ 162.0, 332.0, 200.0, 22.0 ],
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
						"rect": [ 60.0, 60.0, 903.0, 516.0 ],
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
									"patching_rect": [ 51.0, 242.0, 30.0, 30.0 ],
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
									"patching_rect": [ 87.0, 196.0, 30.0, 30.0 ],
									"comment": "P"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-3",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 93.0, 58.0, 30.0, 30.0 ],
									"comment": "wet"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-4",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 167.0, 104.0, 30.0, 30.0 ],
									"comment": "cloud L"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-5",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 284.0, 104.0, 30.0, 30.0 ],
									"comment": "cloud R"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_erode",
									"id": "obj-6",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 403.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_onset",
									"id": "obj-7",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 301.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f",
									"id": "obj-8",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 336.0, 104.0, 36.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0, $1 250",
									"id": "obj-9",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 256.0, 150.0, 73.4, 22.0 ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-10",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 145.0, 196.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-11",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 103.0, 242.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "-~",
									"id": "obj-12",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 61.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sqrt~",
									"id": "obj-13",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 215.0, 104.0, 47.0, 22.0 ],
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
									"patching_rect": [ 139.0, 104.0, 53.599999999999994, 22.0 ],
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
									"patching_rect": [ 129.0, 150.0, 47.0, 22.0 ],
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
									"patching_rect": [ 74.0, 334.0, 36.0, 22.0 ],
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
									"patching_rect": [ 71.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-18",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 58.0, 380.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-19",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 71.0, 426.0, 30.0, 30.0 ],
									"comment": "L"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-20",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 198.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-21",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 116.0, 380.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-22",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 129.0, 426.0, 30.0, 30.0 ],
									"comment": "R"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "II  WORDS — erode: dry − k·P. The consonants and breath noise fall away; the vowels, the line, the voice remain",
									"id": "obj-23",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "k fades in over 250 ms after each onset, so the attack is still heard: the phrase begins as itself, then loses its words.",
									"id": "obj-24",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 533.0, 58.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "P is sample-aligned (same frames of ss_corpus_p), so the subtraction leaves no echo or comb.",
									"id": "obj-25",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 533.0, 128.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "dry ↔ cloud: √(1−wet), √wet — exactly 1 and 0 at wet 0, so fx depth 0 is sample-identical.",
									"id": "obj-26",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 533.0, 178.0, 330.0, 40.0 ]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [ "obj-6", 0 ],
									"destination": [ "obj-8", 1 ]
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
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-11", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-10", 0 ],
									"destination": [ "obj-11", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-12", 0 ]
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
									"source": [ "obj-3", 0 ],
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
									"source": [ "obj-14", 0 ],
									"destination": [ "obj-15", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-12", 0 ],
									"destination": [ "obj-16", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-15", 0 ],
									"destination": [ "obj-16", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-13", 0 ],
									"destination": [ "obj-17", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 0 ],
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
									"source": [ "obj-17", 0 ],
									"destination": [ "obj-18", 1 ]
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
									"source": [ "obj-13", 0 ],
									"destination": [ "obj-20", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
									"destination": [ "obj-20", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-16", 0 ],
									"destination": [ "obj-21", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-20", 0 ],
									"destination": [ "obj-21", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-21", 0 ],
									"destination": [ "obj-22", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p I_mirror",
					"id": "obj-21",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 304.0, 378.0, 120.0, 22.0 ],
					"outlettype": [ "signal" ],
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
						"rect": [ 60.0, 60.0, 821.8, 630.0 ],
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
									"patching_rect": [ 20.0, 80.0, 30.0, 30.0 ],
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
									"patching_rect": [ 72.0, 80.0, 30.0, 30.0 ],
									"comment": "R"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-3",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 33.0, 126.0, 36.0, 22.0 ],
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
									"patching_rect": [ 20.0, 172.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_onset",
									"id": "obj-5",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 124.0, 80.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0, 1 30",
									"id": "obj-6",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 99.0, 126.0, 60.199999999999996, 22.0 ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-7",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 96.0, 172.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-8",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 45.0, 218.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 200",
									"id": "obj-9",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 264.0, 80.0, 22.0 ],
									"outlettype": [ "tapconnect" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_dur",
									"id": "obj-10",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 335.0, 80.0, 66.8, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t f f",
									"id": "obj-11",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [ 316.0, 126.0, 47.0, 22.0 ],
									"outlettype": [ "float", "float" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "* 0.0045",
									"id": "obj-12",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 288.0, 172.0, 66.8, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 22.",
									"id": "obj-13",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 269.0, 218.0, 47.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack 0. 0.",
									"id": "obj-14",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 276.0, 264.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "22, $1 $2",
									"id": "obj-15",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 244.0, 310.0, 73.4, 22.0 ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 22.",
									"id": "obj-16",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 213.0, 356.0, 73.4, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 22",
									"id": "obj-17",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 81.0, 402.0, 80.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 3000.",
									"id": "obj-18",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 33.0, 448.0, 106.39999999999999, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_mirror",
									"id": "obj-19",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 226.0, 80.0, 86.6, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f",
									"id": "obj-20",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 181.0, 126.0, 36.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-21",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 184.0, 172.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-22",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 96.0, 494.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-23",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 86.0, 540.0, 30.0, 30.0 ],
									"comment": "double"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "I  MIRROR — nothing is taken: a faint, dimmer double of the voice, 22 ms behind, on the other side",
									"id": "obj-24",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "in: L, R (the voice) · out: double (mono; p output places it opposite the voice, mgainL/R)",
									"id": "obj-25",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 42.0, 700.0, 20.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "22 ms and a 3 kHz low-pass: a reflection rather than a copy — at 12 ms it comb-filtered against the voice (audible flutter).",
									"id": "obj-26",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 451.8, 80.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "over the phrase the tap falls behind by 4.5 ms per second: it reads 0.45 % slow, about 8 cents flat —",
									"id": "obj-27",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 451.8, 150.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "the mirror is a little late and a little low, the first sign it is not her.",
									"id": "obj-28",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 451.8, 220.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "its input fades in over 30 ms after each jump (as the voice does), so the playhead jump never enters the delay line.",
									"id": "obj-29",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 451.8, 270.0, 330.0, 60.0 ]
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
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-8", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-7", 0 ],
									"destination": [ "obj-8", 1 ]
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
									"source": [ "obj-11", 1 ],
									"destination": [ "obj-14", 1 ]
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
									"source": [ "obj-15", 0 ],
									"destination": [ "obj-16", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-9", 0 ],
									"destination": [ "obj-17", 0 ]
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
									"source": [ "obj-17", 0 ],
									"destination": [ "obj-18", 0 ]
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
									"source": [ "obj-5", 0 ],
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
									"source": [ "obj-18", 0 ],
									"destination": [ "obj-22", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-21", 0 ],
									"destination": [ "obj-22", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-22", 0 ],
									"destination": [ "obj-23", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p III_body",
					"id": "obj-22",
					"numinlets": 0,
					"numoutlets": 2,
					"patching_rect": [ 162.0, 378.0, 120.0, 22.0 ],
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
						"rect": [ 60.0, 60.0, 615.0, 470.0 ],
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
									"text": "r #0_ring",
									"id": "obj-1",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 80.0, 73.4, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_onset",
									"id": "obj-2",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 115.0, 80.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f",
									"id": "obj-3",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 55.0, 126.0, 36.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-4",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 26.0, 172.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-5",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 218.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "!-~ 1.",
									"id": "obj-6",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 264.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sqrt~",
									"id": "obj-7",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 310.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-8",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 218.0, 30.0, 30.0 ],
									"comment": "ring"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-9",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 78.0, 356.0, 30.0, 30.0 ],
									"comment": "keep"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "III  BODY — ring: the voice goes through the chroma sieve (ss_sieve), which lets only the chord's pitch classes pass; its own body is withdrawn",
									"id": "obj-10",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "out: ring (send amount, signal) · keep = √(1 − ring²) for the direct voice",
									"id": "obj-11",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 42.0, 700.0, 20.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "the sieve passes only what of her voice lies on the chord's pitch classes, and keeps her formants (it is a mask on her",
									"id": "obj-12",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 245.0, 80.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "own spectrum, not a new instrument). As ring rises the direct voice gives way by equal power, so what is left of her is what",
									"id": "obj-13",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 245.0, 150.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "the harmony lets through. The same chord chose the phrase (kdtree) and now shapes how it sounds.",
									"id": "obj-14",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 245.0, 220.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "keep is exactly 1 at ring 0. The amount jumps at each onset (the voice is silent there): a ramp from the voice's previous",
									"id": "obj-15",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 245.0, 290.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "recall would carry its ring into the new phrase.",
									"id": "obj-16",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 245.0, 360.0, 330.0, 40.0 ]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-3", 1 ]
								}
							},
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
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-5", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-5", 1 ]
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
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-8", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-7", 0 ],
									"destination": [ "obj-9", 0 ]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p IV_voice",
					"id": "obj-23",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [ 20.0, 332.0, 120.0, 22.0 ],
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
						"rect": [ 60.0, 60.0, 989.4, 998.0 ],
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
									"patching_rect": [ 20.0, 80.0, 30.0, 30.0 ],
									"comment": "dry"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "fluid.pitch~ @algorithm 2 @minfreq 80 @maxfreq 1000",
									"id": "obj-2",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 126.0, 350.59999999999997, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "fluid.loudness~",
									"id": "obj-3",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 393.0, 126.0, 113.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack f f",
									"id": "obj-4",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [ 20.0, 172.0, 80.0, 22.0 ],
									"outlettype": [ "float", "float" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack f f",
									"id": "obj-5",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [ 358.0, 172.0, 80.0, 22.0 ],
									"outlettype": [ "float", "float" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "> 0.5",
									"id": "obj-6",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 72.0, 218.0, 47.0, 22.0 ],
									"outlettype": [ "int" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip -90. 6.",
									"id": "obj-7",
									"numinlets": 3,
									"numoutlets": 1,
									"patching_rect": [ 316.0, 218.0, 93.19999999999999, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "> -45.",
									"id": "obj-8",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 294.0, 264.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "int" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*",
									"id": "obj-9",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 170.0, 310.0, 36.0, 22.0 ],
									"outlettype": [ "int" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 0",
									"id": "obj-10",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 67.0, 356.0, 66.8, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip 50. 2000.",
									"id": "obj-11",
									"numinlets": 3,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 402.0, 106.39999999999999, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack 0. 30",
									"id": "obj-12",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 448.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 220.",
									"id": "obj-13",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 20.0, 494.0, 80.0, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "dbtoa",
									"id": "obj-14",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 370.0, 264.0, 47.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "* 0.",
									"id": "obj-15",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 255.0, 356.0, 40.4, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack 0. 40",
									"id": "obj-16",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 220.0, 402.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-17",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 191.0, 448.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "* -0.85",
									"id": "obj-18",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 155.0, 356.0, 60.199999999999996, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1.",
									"id": "obj-19",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 148.0, 402.0, 40.4, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "* 0.",
									"id": "obj-20",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 280.0, 448.0, 40.4, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack 0. 60",
									"id": "obj-21",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 245.0, 494.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-22",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 369.0, 540.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "noise~",
									"id": "obj-23",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 89.0, 586.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "maximum~ 80.",
									"id": "obj-24",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 540.0, 93.19999999999999, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 2.",
									"id": "obj-25",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 586.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "reson~ 1. 400. 6.",
									"id": "obj-26",
									"numinlets": 4,
									"numoutlets": 1,
									"patching_rect": [ 20.0, 632.0, 126.19999999999999, 22.0 ],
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
									"patching_rect": [ 239.0, 678.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.3",
									"id": "obj-28",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 218.0, 724.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "phasor~",
									"id": "obj-29",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 135.0, 540.0, 60.199999999999996, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "cycle~",
									"id": "obj-30",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 217.0, 540.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.5",
									"id": "obj-31",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 169.0, 494.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.1",
									"id": "obj-32",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 293.0, 540.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-33",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 242.0, 586.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-34",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 176.0, 632.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "cycle~ 0.",
									"id": "obj-35",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 144.0, 678.0, 73.4, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-36",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 155.0, 724.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-37",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 173.0, 770.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_onset",
									"id": "obj-38",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 72.0, 80.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_ghost",
									"id": "obj-39",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 174.0, 80.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f",
									"id": "obj-40",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 528.0, 126.0, 36.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0, $1 400",
									"id": "obj-41",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 496.0, 172.0, 73.4, 22.0 ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-42",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 467.0, 218.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.4",
									"id": "obj-43",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 446.0, 264.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "bitsafe~",
									"id": "obj-44",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 145.0, 816.0, 66.8, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-45",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 282.0, 862.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-46",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 521.0, 264.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "!-~ 1.",
									"id": "obj-47",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 499.0, 310.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sqrt~",
									"id": "obj-48",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [ 481.0, 356.0, 47.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-49",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 272.0, 908.0, 30.0, 30.0 ],
									"comment": "tone"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-50",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 471.0, 402.0, 30.0, 30.0 ],
									"comment": "keep"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "IV  VOICE — ghost: a pure tone sings her line. Pitch, loudness and breath come from the recalled phrase (never the live input)",
									"id": "obj-51",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "in: dry (the recording) · out: tone (mono) · keep = √(1 − ghost²) for the voice it replaces",
									"id": "obj-52",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 42.0, 700.0, 20.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "fluid.pitch~ / fluid.loudness~ read the phrase as it plays: the tone follows her contour — scoops, vibrato, phrasing.",
									"id": "obj-53",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 80.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "voiced frames (confidence > 0.5, louder than −45 dB) set the pitch; elsewhere it is held, so the line does not break.",
									"id": "obj-54",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 150.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "loudness is clipped to −90…+6 dB before dbtoa: on silence the analysis reports −inf, which would poison the level ramp.",
									"id": "obj-55",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 220.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "the tone brightens as she gets louder: phase modulation, cycle~ reads phasor + index·cycle~, index = 0.1 + 1.5·level.",
									"id": "obj-56",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 290.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "breath: where she breathes or sounds a consonant (loud but unpitched) the tone gives way to noise through a",
									"id": "obj-57",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 360.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "resonance at its own pitch — the line breathes where she breathed. A little breath stays under the tone.",
									"id": "obj-58",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 430.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "the ghost fades in over 400 ms after the onset. bitsafe~: a tracker glitch can never leave a NaN in the voice (it would",
									"id": "obj-59",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 500.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "survive the × 0 at depth 0 and silence the voice for good).",
									"id": "obj-60",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 619.4, 570.0, 330.0, 40.0 ]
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
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-4", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
									"destination": [ "obj-5", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-4", 1 ],
									"destination": [ "obj-6", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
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
									"destination": [ "obj-9", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-6", 0 ],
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
									"destination": [ "obj-10", 1 ]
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
									"source": [ "obj-7", 0 ],
									"destination": [ "obj-14", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-9", 0 ],
									"destination": [ "obj-15", 1 ]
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
									"destination": [ "obj-19", 0 ]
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
									"source": [ "obj-14", 0 ],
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
									"source": [ "obj-13", 0 ],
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
									"source": [ "obj-23", 0 ],
									"destination": [ "obj-26", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-25", 0 ],
									"destination": [ "obj-26", 2 ]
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
									"source": [ "obj-22", 0 ],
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
									"source": [ "obj-13", 0 ],
									"destination": [ "obj-29", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-13", 0 ],
									"destination": [ "obj-30", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-17", 0 ],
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
									"source": [ "obj-30", 0 ],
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
									"source": [ "obj-29", 0 ],
									"destination": [ "obj-34", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-33", 0 ],
									"destination": [ "obj-34", 1 ]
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
									"source": [ "obj-17", 0 ],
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
									"source": [ "obj-28", 0 ],
									"destination": [ "obj-37", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-39", 0 ],
									"destination": [ "obj-40", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-38", 0 ],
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
									"source": [ "obj-37", 0 ],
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
									"source": [ "obj-43", 0 ],
									"destination": [ "obj-45", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-42", 0 ],
									"destination": [ "obj-46", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-42", 0 ],
									"destination": [ "obj-46", 1 ]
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
									"source": [ "obj-45", 0 ],
									"destination": [ "obj-49", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-48", 0 ],
									"destination": [ "obj-50", 0 ]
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
					"id": "obj-24",
					"numinlets": 7,
					"numoutlets": 5,
					"patching_rect": [ 20.0, 424.0, 420.0, 22.0 ],
					"outlettype": [ "signal", "signal", "signal", "signal", "signal" ],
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
						"rect": [ 60.0, 60.0, 1188.8, 516.0 ],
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
									"patching_rect": [ 97.0, 58.0, 30.0, 30.0 ],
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
									"patching_rect": [ 170.0, 58.0, 30.0, 30.0 ],
									"comment": "R"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-3",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 204.0, 104.0, 30.0, 30.0 ],
									"comment": "double"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-4",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 360.0, 104.0, 30.0, 30.0 ],
									"comment": "tone"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-5",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 362.0, 58.0, 30.0, 30.0 ],
									"comment": "keep IV"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-6",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 412.0, 334.0, 30.0, 30.0 ],
									"comment": "ring"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"id": "obj-7",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [ "" ],
									"patching_rect": [ 472.0, 242.0, 30.0, 30.0 ],
									"comment": "keep III"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_gainL",
									"id": "obj-8",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 149.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-9",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 121.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_gainR",
									"id": "obj-10",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 470.0, 58.0, 80.0, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-11",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 524.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_mgainL",
									"id": "obj-12",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 251.0, 58.0, 86.6, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-13",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 274.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_mgainR",
									"id": "obj-14",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 572.0, 58.0, 86.6, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-15",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 613.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r #0_send",
									"id": "obj-16",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [ 681.0, 58.0, 73.4, 22.0 ],
									"outlettype": [ "" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"id": "obj-17",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [ 702.0, 104.0, 66.8, 22.0 ],
									"outlettype": [ "signal", "bang" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-18",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 216.0, 104.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-19",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 276.0, 150.0, 36.0, 22.0 ],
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
									"patching_rect": [ 185.0, 196.0, 36.0, 22.0 ],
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
									"patching_rect": [ 360.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-22",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 260.0, 242.0, 36.0, 22.0 ],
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
									"patching_rect": [ 414.0, 104.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-24",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 418.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-25",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 458.0, 196.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-26",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 530.0, 150.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-27",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 481.0, 242.0, 36.0, 22.0 ],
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
									"patching_rect": [ 219.0, 288.0, 36.0, 22.0 ],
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
									"patching_rect": [ 468.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-30",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 330.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-31",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 579.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~",
									"id": "obj-32",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 388.0, 288.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.5",
									"id": "obj-33",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 372.0, 334.0, 53.599999999999994, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~",
									"id": "obj-34",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [ 258.0, 380.0, 36.0, 22.0 ],
									"outlettype": [ "signal" ]
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-35",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 222.0, 334.0, 30.0, 30.0 ],
									"comment": "direct L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-36",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 248.0, 334.0, 30.0, 30.0 ],
									"comment": "direct R"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-37",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 320.0, 334.0, 30.0, 30.0 ],
									"comment": "reverb send L"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-38",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 458.0, 334.0, 30.0, 30.0 ],
									"comment": "reverb send R"
								}
							},
							{
								"box": {
									"maxclass": "outlet",
									"id": "obj-39",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 569.0, 426.0, 30.0, 30.0 ],
									"comment": "ring send"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "OUTPUT — the four steps meet: voice × keep(IV) + tone, placed; the double opposite; body × keep(III); sends",
									"id": "obj-40",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 20.0, 20.0, 768.8, 20.0 ],
									"fontface": 1
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "pre = (words × keep_IV + tone) × gainL/R + double × mgainL/R (mgain: the js reflects the pan about the centre).",
									"id": "obj-41",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 818.8, 58.0, 330.0, 60.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "direct = pre × keep_III — exactly pre at depth 0.",
									"id": "obj-42",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 818.8, 128.0, 330.0, 40.0 ]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "outs 1/2 direct · 3/4 reverb send (the room) · 5 ring send (→ ss_sieve, Act 3).",
									"id": "obj-43",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [ 818.8, 178.0, 330.0, 40.0 ]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [ "obj-8", 0 ],
									"destination": [ "obj-9", 0 ]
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
									"source": [ "obj-16", 0 ],
									"destination": [ "obj-17", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-1", 0 ],
									"destination": [ "obj-18", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
									"destination": [ "obj-18", 1 ]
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
									"source": [ "obj-4", 0 ],
									"destination": [ "obj-19", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-19", 0 ],
									"destination": [ "obj-20", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-9", 0 ],
									"destination": [ "obj-20", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
									"destination": [ "obj-21", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-13", 0 ],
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
									"source": [ "obj-21", 0 ],
									"destination": [ "obj-22", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-2", 0 ],
									"destination": [ "obj-23", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-5", 0 ],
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
									"source": [ "obj-11", 0 ],
									"destination": [ "obj-25", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-3", 0 ],
									"destination": [ "obj-26", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-15", 0 ],
									"destination": [ "obj-26", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-25", 0 ],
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
									"source": [ "obj-22", 0 ],
									"destination": [ "obj-28", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-7", 0 ],
									"destination": [ "obj-28", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-22", 0 ],
									"destination": [ "obj-29", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-17", 0 ],
									"destination": [ "obj-29", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-27", 0 ],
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
									"source": [ "obj-27", 0 ],
									"destination": [ "obj-31", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-17", 0 ],
									"destination": [ "obj-31", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-22", 0 ],
									"destination": [ "obj-32", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-27", 0 ],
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
									"source": [ "obj-6", 0 ],
									"destination": [ "obj-34", 1 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-28", 0 ],
									"destination": [ "obj-35", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-30", 0 ],
									"destination": [ "obj-36", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-29", 0 ],
									"destination": [ "obj-37", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-31", 0 ],
									"destination": [ "obj-38", 0 ]
								}
							},
							{
								"patchline": {
									"source": [ "obj-34", 0 ],
									"destination": [ "obj-39", 0 ]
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
					"id": "obj-25",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 470.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 2",
					"id": "obj-26",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 101.0, 470.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 3",
					"id": "obj-27",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 203.0, 470.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 4",
					"id": "obj-28",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 306.0, 470.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 5",
					"id": "obj-29",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 408.0, 470.0, 53.599999999999994, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_voice — one recall voice (poly~ ss_voice 8). 逐层离形: each act takes one thing from the ghost's voice, and it is still hers.",
					"id": "obj-30",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 1162.4, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "I mirror: nothing taken · II words: the consonants · III body: all but the chord's harmonics · IV voice: all but the melody's line",
					"id": "obj-31",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 42.0, 1162.4, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "At fx depth 0 every amount is 0: out = play~ ss_corpus × pan gain, sample for sample.",
					"id": "obj-32",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 64.0, 1162.4, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "control: every setting goes to a voice-local [s #0_…]; onset = each new recall (jump), dur = its length (from ramp).",
					"id": "obj-33",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1212.4, 102.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "each step stays when the next comes (the words do not return); the js crossfades the leads across autonomy.",
					"id": "obj-34",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1212.4, 172.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "outs: 1/2 direct · 3/4 → ss_reverb (the room) · 5 → ss_sieve.",
					"id": "obj-35",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 1212.4, 242.0, 330.0, 40.0 ]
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
					"source": [ "obj-2", 9 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 10 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 11 ],
					"destination": [ "obj-12", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-13", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 1 ],
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 1 ],
					"destination": [ "obj-15", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 1 ],
					"destination": [ "obj-16", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-16", 1 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 0 ],
					"destination": [ "obj-18", 0 ]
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
					"destination": [ "obj-19", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 0 ],
					"destination": [ "obj-20", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 1 ],
					"destination": [ "obj-20", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 2 ],
					"destination": [ "obj-20", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 3 ],
					"destination": [ "obj-20", 3 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 4 ],
					"destination": [ "obj-20", 4 ]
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
					"source": [ "obj-20", 1 ],
					"destination": [ "obj-21", 1 ]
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
					"source": [ "obj-20", 0 ],
					"destination": [ "obj-24", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-20", 1 ],
					"destination": [ "obj-24", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-21", 0 ],
					"destination": [ "obj-24", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 0 ],
					"destination": [ "obj-24", 3 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 1 ],
					"destination": [ "obj-24", 4 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-22", 0 ],
					"destination": [ "obj-24", 5 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-22", 1 ],
					"destination": [ "obj-24", 6 ]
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
					"source": [ "obj-24", 1 ],
					"destination": [ "obj-26", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 2 ],
					"destination": [ "obj-27", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 3 ],
					"destination": [ "obj-28", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 4 ],
					"destination": [ "obj-29", 0 ]
				}
			}
		]
	}
}
