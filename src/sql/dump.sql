--
-- PostgreSQL database dump
--

\restrict C2Zn4FpIyCXUwAajw5w04vLpbTi5NArkCiHgABzBbpbjVs0r0dGEOnnOQwj5mQs

-- Dumped from database version 14.24 (Ubuntu 14.24-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.24 (Ubuntu 14.24-0ubuntu0.22.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: creator; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.creator (
    c_cid integer NOT NULL,
    c_name character varying(100) NOT NULL
);


ALTER TABLE public.creator OWNER TO jbw0107;

--
-- Name: developer; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.developer (
    d_cid integer NOT NULL
);


ALTER TABLE public.developer OWNER TO jbw0107;

--
-- Name: dlc; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.dlc (
    dlc_id integer NOT NULL,
    dlc_name character varying(100) NOT NULL,
    dlc_gid integer NOT NULL
);


ALTER TABLE public.dlc OWNER TO jbw0107;

--
-- Name: game; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.game (
    g_gid integer NOT NULL,
    g_name character varying(100) NOT NULL,
    g_oslist character varying(10)[],
    g_languages character varying(25)[],
    g_lastplayed timestamp without time zone,
    g_hoursplayed real NOT NULL,
    g_reviewscore integer
);


ALTER TABLE public.game OWNER TO jbw0107;

--
-- Name: genre; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.genre (
    gn_id integer NOT NULL,
    gn_name character varying(100) NOT NULL
);


ALTER TABLE public.genre OWNER TO jbw0107;

--
-- Name: genrefor; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.genrefor (
    gf_id integer NOT NULL,
    gf_gid integer NOT NULL
);


ALTER TABLE public.genrefor OWNER TO jbw0107;

--
-- Name: made; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.made (
    m_cid integer NOT NULL,
    m_gid integer NOT NULL
);


ALTER TABLE public.made OWNER TO jbw0107;

--
-- Name: published; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.published (
    pb_cid integer NOT NULL,
    pb_gid integer NOT NULL
);


ALTER TABLE public.published OWNER TO jbw0107;

--
-- Name: publisher; Type: TABLE; Schema: public; Owner: jbw0107
--

CREATE TABLE public.publisher (
    p_cid integer NOT NULL
);


ALTER TABLE public.publisher OWNER TO jbw0107;

--
-- Data for Name: creator; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.creator (c_cid, c_name) FROM stdin;
0	Valve
1	Gearbox Software
3	Tripwire Interactive
4	LucasArts
7	Raven Software
8	Pandemic Studios
9	Klei Entertainment
10	Firaxis Games
11	Aspyr (Mac)
12	Aspyr (Linux)
14	IonFX
16	Hothead Games
17	Paradox Interactive
18	Paradox Development Studio
19	BioWare
20	Krome Studios
21	Petroglyph
22	Aspyr Studios
23	Ascaron Entertainment ltd.
25	Rocksteady Studios
27	TaleWorlds Entertainment
28	Flying Squirrel Entertainment
29	Relic Entertainment
31	Messhof
32	Re-Logic
33	Supergiant Games
34	Bohemia Interactive
35	Little Green Men Games
36	DoubleDutch Games
38	Obsidian Entertainment
39	Aspyr (Mac, Linux, &amp; Windows Update)
41	Data Realms
43	Subatomic Studios LLC
44	Coffee Stain Studios
46	Thekla, Inc.
47	Chucklefish
48	Fishlabs Entertainment GmbH
50	Subset Games
51	Larian Studios
52	Daedalic Entertainment
54	Transhuman Design
55	Squad
57	Gotcha Gotcha Games
58	KADOKAWA
59	Yoji Ojima
61	Abbey Games
62	Dark Vale Games
64	QCF Design
65	Triumph Studios
66	Stardock Entertainment
67	Capcom
68	Shiro Games
69	Gaijin Entertainment
71	Mossmouth
72	Ironhide Game Studio
73	Brace Yourself Games
74	Dekovir Entertainment
75	Sibear Games
77	AMPLITUDE Studios
78	Image &amp; Form Games
79	Colossal Order
80	Croteam
82	Red Hook Studios
83	Vitali Kirpu
84	Defiant Development
85	Feral Interactive (Mac)
86	Feral Interactive (Linux)
87	Brilliant Skies Ltd.
88	Sean Young
90	SCS Software
91	Coldrice Games LLC
92	Siege Games
93	Odd Time Studios
94	Aperture Tag Team
95	Rockhopper Studios
96	Playful Corp.
97	Orange_Juice
98	Fruitbat Factory
99	5 Bits Games
100	Tortuga Team
101	Payload Studios
103	Stridemann
105	Berserk Games
106	4A Games
108	KONAMI
109	Double Damage Games
111	CD PROJEKT RED
112	Powerhoof
113	Ludeon Studios
114	SEGA
115	NGD Studios
117	Mouldy Toof Studios
119	Microids
120	The Artistocrats
122	Gaddy Games
123	Prism Game Studios Ltd.
124	Brytenwalda
125	11 bit studios
126	Copybugpaste
127	Tasharen Entertainment Inc.
128	Bossa Studios
129	Raymond Doerr
131	Anisoptera Games
133	TT Games
134	TravellerTales
136	Zero-K Team
137	Alientrap
138	Spiderling Studios
139	Studio Wildcard
140	Instinct Games
141	Efecto Studios
142	Virtual Basement LLC
144	Weird and Wry
146	Jackbox Games, Inc.
147	Crytivo
148	Monolith Productions
149	Frontier Developments
150	Code Headquarters LLC
151	Plain Concepts Corp
152	CREATIVE ASSEMBLY
153	Blender Foundation
154	Strangely Interactive Ltd
155	Dry Cactus
156	Noio
157	Licorice
159	MommyGames
160	Keen Games GmbH
2	Telltale Games
162	Eleon Game Studios
163	Ishtar Games
164	Permadeath
165	Planetary Annihilation Inc
166	Clever Endeavour Games
167	Butterscotch Shenanigans
168	Capybara Games
169	ROCKFISH Games
170	Madruga Works
171	KING Art
174	Pixel Maniacs
175	Ink Stains Games
177	ConcernedApe
178	ZiMAD, Inc.
179	HeroCraft
181	Too Kind Studio
183	Pilgrim Adventures
184	GrabTheGames Studios
188	Katapult
189	Balcony Softworks
190	Tarsier Studios
192	Monomi Park
193	Anshar Studios
195	VRChat Inc.
196	VirtualHere Pty. Ltd.
197	Boxelware
198	Owlchemy Labs
199	Gone North Games
200	North Star Digital Studios
202	Quite Different Mechanics
203	Stranga Games
204	TommahGames
205	Super Punk Games
206	Proxy Studios
207	Lunarch Studios
208	Polished Games
209	Bedtime Digital Games
210	Mad Fellows
212	Bandai Namco Studios Inc.
214	Scraping Bottom Games
215	Nova-box
216	craigz
218	Landfall
219	Hesketh Studios Ltd
220	Carbon Studio
223	Square Enix
224	PlatinumGames Inc.
225	IronOak Games
227	Monolith Productions, Inc.
228	Runner Duck
229	Black Lab Games
230	FLEB
231	Fatshark
232	Mixed Realms Pte Ltd
233	Swag Soft Holdings Pte Ltd
234	PixelMouse
236	Heaven Brotherhood
237	Total Mayhem Games
238	Pearl Abyss
239	Feral Interactive
240	Lazy Bear Games
241	Second Face Software
242	Digital Sun
243	Ankama Studio
245	Ritual Games
246	Empyrean
249	MOR Museum Inc.
250	Contec Games
251	Keen Games
252	Hopoo Games
254	Stormind Games
255	SteelRaven7
256	Redbeet Interactive
258	Thorium
259	Huw Millward
260	Byzantine Games
261	Pragmatix Ltd
262	Digital Lode Immersive Media
264	Noobz from Poland
265	Landfall West
266	Saber Interactive
268	Proton Studio Inc
269	Crackshell
270	Gameclaw Studio
271	ClockStone
273	Ebb Software
275	Isolated Games
276	GameDevLab
277	Burak Dabak
278	RedRuins Softworks
279	Kinetic Games
280	Tetabester
282	Ehren von Lehe
284	Mobius Digital
286	Mazen Games
287	NipoBox
289	7th Beat Games
291	The Game Kitchen
292	Entertainment Forge
293	Devster, LLC
294	Rafael Burgos
295	Luminous
297	Rigidbody
299	Domesticated Ant Games
301	Wx3 Labs, LLC
302	Piccolo Studio
304	BANDAI NAMCO Studios
305	Lonely Boy Studio Inc.
306	Nolla Games
307	Iron Gate AB
308	Maccima Games LLC
310	Sokpop Collective
311	Think Arcade
312	Team Entropy
314	Frog Paw Studios
315	Chibig
316	Grace Bruxner
317	Thomas Bowker
313	SMU Guildhall
320	ColePowered Games
322	Indoor Astronaut
323	Pauloondra
324	Owned by Gravity
325	Flying Oak Games
326	E-Studio
327	Vertexmacht
328	Timberline Studio
329	Kevin Maxon
330	Michael Bell
331	Isa Hutchinson
332	Taylor Thomas
333	Zoe Vartanian
334	Madison Pathe
336	Galaxy Shark Studios
337	Multiverse
338	NEXT Studios
340	Artefacts Studio
341	Tactical Adventures
342	Toylogic Inc.
343	SMG Studio
344	Juvty Worlds
345	Violet Eris
347	The Powder Toy Team
348	Guerrilla
350	Blackbird Interactive
351	Gamatron AB
352	Tuxedo Labs
353	Heavy Ordnance Works
354	DONTNOD Entertainment
356	SmiteWorks USA, LLC
357	MOTIVE
359	vikingfabian
360	Savage Game Design
361	Cicada Games
364	inkle Ltd
365	Mr. Pink
366	PORTANIS
367	Gamedevs for Bernie
369	Patrick Traynor
370	Emberfish Games
371	Ground Shatter
373	Madcraft Studios
374	Sever
375	Schisma Games
377	Sumo Digital
379	Doctor Shinobi
380	TML Team
381	D-CELL GAMES
382	CSLA Studio
383	ClaudiaTheDev
384	Skinny Frog
386	Pocketpair
388	Community &amp; Bohemia Interactive
389	Hyper Three Studio
391	Gaterooze, Ink
392	Augmented Evolution
394	Live Wire
395	Adglobe
397	Studio Sai
399	BANDAI NAMCO Studios Inc.
400	Michael Hutcheon
402	Eugene Zubko
403	Ironwood Studios
404	Explosive Squat Games
405	Cold Beam Games
406	BlankMediaGames
408	playuntrusted.com
410	Littlefield Studio
411	Tibba Games
412	Turquoise Revival Games
413	Illunsoft
414	Robot Entertainment
415	Shape Shop
417	Unwound Games
419	nodayshalleraseyou
420	Springloaded
422	Bloxhill
423	3o6
424	SITSIER
425	Mateusz Skutnik
426	Jump Over The Age
428	Tomato Fantasy Games
429	Ithappening
432	Ars Goetia
433	Gentleman Rat Studios
434	Sunnyside Games
435	Two Point Studios
436	IO Interactive A/S
437	Hellride Games
439	Frompy Games
441	insertdisc5
443	Rotators Collective
444	ATLUS
445	EM Games
446	Stray Kite Studios
447	Ayetoons
448	Stubby Games
450	EverCats
451	ByteRockersGames
452	Besto Game Team
456	Exploding Apples
458	NomnomNami
459	Xobermon, LLC
460	Joost van Dongen
461	RedCandleGames
462	Deadpan Games
463	Gaziter
464	Fulcrum Games
465	Hydroflame
466	over 250 github contributors
467	Player First Games
469	Undercoders
470	Nukefist
472	ARTDINK
473	Dalen Studios
474	Aggro Crab
475	Sandfall Interactive
476	MetalCat Studio
477	Gabriel Aldridge
478	Friedemann
479	Noio Games
480	Halberd Studios
482	DON
483	ProjectMoon
484	Black Tabby Games
486	SC Jogos
487	deemaso
488	Crater Studios
489	Wētā Workshop
491	Yanako RPGs
492	Meta Fork
493	Evergreen Games
495	Petriheart
497	Cold Brew Entertainment
498	Team Vividstasis
501	ENA Team
503	Engine Software BV
504	Purple Ray Studio
506	Riftweaver Game Studio
507	Team RUN
509	Ivy Sly
510	Jaxon Hill
511	Skyler Esterly
513	Spellgarden Games
515	Steven Steele
517	64 Lightning Games
519	landfall
520	Robotality
521	Summerfall Studios
523	Standable
524	Fluttermind, LLC
525	LocalThunk
526	Sabotage Studio
527	Purple Moss Collectors
528	Team Eonian
529	Nixxes Software
530	KayAnimate
531	TerraDevlog
532	Nihohe Soft
533	Gun Jumpers
534	Juan Carlos Vasquez
535	Packet Loss Studio
536	Boltz Entertainment
537	Travellin Cats
538	aetup
539	Team Asgardeners
540	Hannes Breuer
541	Deepest Inertia Studio
542	CaveLiquid
543	NubCake14
544	drecrash
546	Game Swing
548	Fuzzy
549	gools
550	Time Galleon
551	noOne
339	META Publishing
552	PlayJoy Studios
553	Starmage
554	Pixel Poems
555	El Demso
556	Cheese Cracker Games
558	Tiny Gecko Studios
559	Jan Tichota
560	Aamn Chahrour
562	GrimmGitz
563	MooCow Games
564	PHANTOM PIXEL
565	Heartales
566	PlaySide
567	Rune van der Lei
568	Lara D
569	Michalina Gasienica-Laskowy
570	Amber Pérard
571	Simon Schaep
572	Hugo Colauto
574	Goober Inc.
575	Team Stelth
576	DeadDevsTellNoLies
577	egunan
578	2humanstudiowo
579	nth Circle Studios
580	Sumo Digital Academy
581	Pierre Corbinais
582	The Pixel Hunt
583	exaheva
584	Christophe Galati
586	Unpronounceable Studios
587	Wendigo Games
588	Broken Lyre Entertainment
590	rubickanov
591	Bins
592	artsy_vii
593	Adam Carter
594	Daniel Madalengoitia Barúa
595	ccd729
596	Haobin Zhang
597	Lirong Liang
598	Sam Feng
599	NekoNyaa28
600	Samantha Chen
602	Lucid11 Interactive
604	Happy Hours
605	Studio Casserole
606	Samuel Leigh
607	MoonArtyre
608	Sawyer Porte
609	Sydney Fonderie
610	Linda Li
611	Ian Richardson
612	Brandon Fields
613	Zhihao Wang
614	Andrew Duune
616	Planets Nu
617	ShortCake_Cafe
618	Moai Music
620	David Gallardo
622	TxK Gaming Studios
623	Tundra
624	Juggler Interactive
626	MapPack
627	FatOx Games
628	Infinite Digital Monkeys LLC
629	Zorro
630	Wilnyl
631	Philip
632	thePetHen
633	Skog
635	Slavomír Jurkovský
636	Team SEONGWON
637	Inquiry Games LLC
638	pur3 extreme
639	Barribob
640	Chris Allen
641	DRSS
642	edybtt Studios
643	ratin time studios
644	ThePenSword
645	Silent Owl
648	Goodcat Games
649	FunLine
651	Orcerage
652	Dreamful Projects
653	Joe Williams
654	Shea Kelly
655	Alekzandar Voynikov
657	MATTGRV
658	Team Turnip
659	ElStrawFedora
660	PressGtoGeorge
662	Ultimo Disco
664	David Simoes
665	Sine Coda
666	0range
667	TinyMindz
668	Hosthood Studio
669	Christian Keimel
671	David Lawrence
672	Andrew Dowsett
674	Euphoric Brothers
675	Team Chrono Gear
676	GalaxyTrail
677	Postponed
678	FluffyGameDev
679	BrewByte
680	Tactical Elysium
681	BossyPino
683	BasisVR
685	Colby Bird
686	El Palo Games
687	Velveteen
688	Mountain Toad Entertainment
690	semiwork
691	Script Ocean Games
692	Aquatic Ranger Studio
693	Kristi Jimenez
694	vanripper
695	Andrea Lim
697	infiniteloop
698	Dongle Duck
699	Chris Castillo
701	Axakal Interactive
702	The Flavare
703	Team Hanzan
705	Fiddleling
706	Coolmath Games
707	Jakob Vidal
708	Team Tall Trees
710	FPSG
711	uglycoal
712	Lepioid LLC
714	Error 300
715	Laughing Stock
716	Monkey Tale Games
717	Drunkey Monkey Games
719	Team PEAK
720	Unplay Inc.
721	Tactical Toad LLC
722	CFG Studios
723	Lee-Pic
724	gooteam815
725	François Mauxion
726	chromatophore games
727	Yohann Blanchard
728	Anaïs Garzend
730	Tristan Rouillon-Leperd
731	Rémi Trotereau
732	Victor Birlian
733	Charles Defoy
734	Jeanne Duprez
735	Marie Gouin
736	Raphaël Daubelcour
737	Paul Guehl
738	ProtoPigeon
739	Nuggets Entertainment
740	Two Tri Studios
741	vai5000
742	maji*
743	C3BGames
729	ISART DIGITAL
744	Falling Star Games
745	QualiArts, Inc.
746	Ichigo33
747	ManduPod
748	Maracas Studio
749	XRLeopard
750	Spindlewood Studios
5	Lucasfilm
6	Disney
13	2K
15	Meridian4
24	Kalypso Media Digital
26	WB Games
30	THQ
37	tinyBuild
40	Aspyr (Mac, Linux)
42	Data Realms, LLC
45	Coffee Stain Publishing
49	bitComposer Games
53	Focus Home Interactive
56	Private Division
60	Pieterw Test Publisher
63	Dark Vale Games LLC
70	Gaijin Network Ltd
76	Dekovir Ltd
81	Devolver Digital
89	SmashGames
102	Mythwright
104	SignHead Studio
107	Deep Silver
110	SNEG
116	Wargaming Labs
118	Team17
121	Slitherine Ltd.
130	SixtyGig Games
132	Indie Voyage
135	Warner Bros. Interactive Entertainment
143	Snail Games USA
145	Team17 Digital Ltd
158	Raw Fury
161	505 Games
172	THQ Nordic
173	EuroVideo Medien
176	HypeTrain Digital
180	HeroCraft PC
182	Dear Villagers
185	GrabTheGames
186	WhisperGames
187	TheGamesFortress
191	BANDAI NAMCO Entertainment
194	Anshar Publishing
201	North Star Games
211	Wired Productions
213	Bandai Namco Entertainment
217	Haven Made
221	Klabater
222	Infogrames
226	Curve Games
235	Image & Form Games
244	Ankama Games
247	Frozen District
248	PlayWay S.A.
253	Gearbox Publishing
257	Axolot Games
263	Tripwire Presents
267	Focus Entertainment
272	Headup
274	Kepler Interactive
281	Inca Games
283	von Lehe Creative
285	Annapurna Interactive
288	NipoBox Publishing
290	indienova
296	Iceberg Interactive
298	RZ Entertainment
300	PID Games
303	Untold Tales
309	Squeaky Wheel Studio Inc
318	worm club
319	SUPERHOT PRESENTS
321	Fireshine Games
335	Ice Water Games
346	Morning Person Games
349	PlayStation Publishing LLC
355	Xbox Game Studios
358	Electronic Arts
362	Gamirror Games
363	Xbox Game Studios 
368	Kitsune Games
372	Balor Games
376	101XP
378	Secret Mode
385	Top Hat Studios, Inc.
387	Sega
390	Maple Whispering Limited
393	Klick Ink L.P.
396	Binary Haze Interactive
398	Kepler Ghost
401	miicck
407	Digital Bandidos
409	evolvedlabs
416	Outersloth
418	indie.io
421	No More Robots
427	Fellow Traveller
430	Yogscast Games
431	Gamersky Games
438	Hooded Horse
440	Big Play Games
442	Armor Games Studios
449	Playstack
453	holo Indie
454	IndieArk
455	Riot Forge
457	Breda University of Applied Sciences
468	Warner Bros. Games
471	Phoenixx Inc.
481	Freedom Games
485	Serenity Forge
490	Fictions
494	DigiPen Institute of Technology
496	Behaviour Interactive Inc.
499	Hajimeli
500	SKY HOUR WORKS
502	Joel G
505	CouchPlay Interactive
508	TyGAMES
512	Monkey Love Inc
514	Assemble Entertainment
516	WoozaStudios
518	U-tad
522	Humble Games
545	Snowsphere Studios
547	Ghost Ship Publishing
557	SLIDDES
561	Independent
573	Hogeschool West-Vlaanderen
585	ARTE France
589	OYA Play
601	TEAM LOADING PIXELS
603	GameDev.ist
615	DoD INC
619	Engi_ee
621	HeadArrow
625	Adventales
634	Evil Landfall?
646	Perfect Gen
647	NewGen
650	Ahlman Games
656	WolfWare Studios
661	Broken Paternoster Games
663	Yahaha Games
670	DustbinGames
673	DaveDrewGames
682	Black Lantern Collective
684	Basis Community
689	Rubika Supinfogame
696	USC Games
700	AMICUM
704	Jungle Game Lab
709	DADIU
713	Aether Studios
718	Champlain College
\.


--
-- Data for Name: developer; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.developer (d_cid) FROM stdin;
0
1
3
4
7
8
9
10
11
12
14
16
17
18
19
20
21
22
23
25
27
28
29
31
32
33
34
35
36
38
39
41
43
44
46
47
48
50
51
52
54
55
57
58
59
61
62
64
65
66
67
68
69
71
72
73
74
75
77
78
79
80
82
83
84
85
86
87
88
90
91
92
93
94
95
96
97
98
99
100
101
103
105
106
108
109
111
112
113
114
115
117
119
120
122
123
124
125
126
127
128
129
131
133
134
136
137
138
139
140
141
142
144
146
147
148
149
150
151
152
153
154
155
156
157
159
160
2
162
163
164
165
166
167
168
169
170
171
174
175
177
178
179
181
183
184
188
189
190
192
193
195
196
197
198
199
200
202
203
204
205
206
207
208
209
210
212
214
215
216
218
219
220
223
224
225
227
228
229
230
231
232
233
234
236
237
238
239
240
241
242
243
245
246
249
250
251
252
254
255
256
258
259
260
261
262
264
265
266
268
269
270
271
273
275
276
277
278
279
280
282
284
286
287
289
291
292
293
294
295
297
299
301
302
304
305
306
307
308
310
311
312
314
315
316
317
313
320
322
323
324
325
326
327
328
329
330
331
332
333
334
336
337
338
340
341
342
343
344
345
347
348
350
351
352
353
354
356
357
359
360
361
364
365
366
367
369
370
371
373
374
375
377
379
380
381
382
383
384
386
388
389
391
392
394
395
397
399
400
402
403
404
405
406
408
410
411
412
413
414
415
417
419
420
422
423
424
425
426
428
429
432
433
434
435
436
437
439
441
443
444
445
446
447
448
450
451
452
456
458
459
460
461
462
463
464
465
466
467
469
470
472
473
474
475
476
477
478
479
480
482
483
484
486
487
488
489
491
492
493
495
497
498
501
503
504
506
507
509
510
511
513
515
517
519
520
521
523
524
525
526
527
528
529
530
531
532
533
534
535
536
537
538
539
540
541
542
543
544
546
548
549
550
551
339
552
553
554
555
556
558
559
560
562
563
564
565
566
567
568
569
570
571
572
574
575
576
577
578
579
580
581
582
583
584
586
587
588
590
591
592
593
594
595
596
597
598
599
600
602
604
605
606
607
608
609
610
611
612
613
614
616
617
618
620
622
623
624
626
627
628
629
630
631
632
633
635
636
637
638
639
640
641
642
643
644
645
648
649
651
652
653
654
655
657
658
659
660
662
664
665
666
667
668
669
671
672
674
675
676
677
678
679
680
681
683
685
686
687
688
690
691
692
693
694
695
697
698
699
701
702
703
705
706
707
708
710
711
712
714
715
716
717
719
720
721
722
723
724
725
726
727
728
730
731
732
733
734
735
736
737
738
739
740
741
742
743
729
744
745
746
747
748
749
750
\.


--
-- Data for Name: dlc; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.dlc (dlc_id, dlc_name, dlc_gid) FROM stdin;
254430	Half-Life SDK	70
219	Half-Life 2: Demo	220
243730	Source SDK Base 2013 Singleplayer	220
243750	Source SDK Base 2013 Multiplayer	320
364	HL1:MP Linux client	360
410	Portal: First Slice	400
575	Dota 2 - English Depot	570
313250	Dota 2 Workshop Tools DLC	570
373300	Dota 2 - Reborn Beta	570
401530	Dota 2 - OpenGL support for Windows	570
476580	Dota 2 - Vulkan support	570
238670	Day Of Defeat Content Pack	1840
315420	Portal Content Pack	1840
316000	Blade Symphony Content Pack	1840
319070	Black Mesa Content Pack	1840
320420	Left 4 Dead Content Pack	1840
322050	Dino D-Day Content Pack	1840
323010	The Stanley Parable Content Pack	1840
16860	Civilization V - Cradle of Civilization Map Pack: Mediterranean	8930
16861	Civilization V - Cradle of Civilization Map Pack: Asia	8930
16862	Civilization V - Cradle of Civilization Map Pack: Americas 	8930
16863	Civilization V - Cradle of Civilization Map Pack: Mesopotamia	8930
16864	Civilization V - Digital Deluxe Content	8930
16865	Civilization V - Civ and Scenario Pack: Mongols (Genghis Khan)	8930
16866	Civilization V - Explorer’s Map Pack	8930
16867	Civilization V - Civ and Scenario Double Pack: Spain and Inca 	8930
16868	Civilization V - Babylon (Nebuchadnezzar II)	8930
16870	Sid Meier's Civilization V: Gods and Kings	8930
16871	Sid Meier's Civilization V - XP2	8930
34490	Cradle of Civilization - Mediterranean (Mac)	8930
34491	Cradle of Civilization - Asia (Mac)	8930
34492	Cradle of Civilization - Americas (Mac)	8930
34493	Cradle of Civilization - Mesopotamia (Mac)	8930
34494	Civ V Digital Deluxe Content (Mac)	8930
34495	Civ and Scenario Pack - Mongols, Genghis Khan (Mac)	8930
34496	Civilization V: Explorer’s Map Pack Mac	8930
34497	Double Civ and Scenario Pack - Spain, Isabella and Inca, Pachacuti (Mac)	8930
34498	Civ Pack - Babylon Nebuchadnezzar II (Mac)	8930
99610	Civilization V - Civ and Scenario Pack: Polynesia	8930
99611	Civilization V - Civ and Scenario Pack: Denmark (The Vikings)	8930
99612	Civilization V - Civ and Scenario Pack: Korea	8930
99613	Civilization V - Scenario Pack: Wonders of the Ancient World	8930
99614	Civ V - Wonders of the Ancient World	8930
102000	Civ and Scenario Pack - Polynesia (Mac)	8930
102001	Civ and Scenario Pack - Denmark Mac	8930
102002	CivilizationV-DLC Korea Mac	8930
102003	CivilizationV-DLC Ancient Wonders Mac	8930
210450	Civilization V: Gods & Kings Mac	8930
18010	Penny Arcade Adventures: On the Rain-Slick Precipice of Darkness, Episode One Demo	18000
18030	Penny Arcade Adventures: On the Rain-Slick Precipice of Darkness, Episode Two Demo	18020
22150	Europa Universalis III Demo	25800
32472	STAR WARS™ Empire at War: Forces of Corruption™	32470
48705	Mount & Blade: Warband - Napoleonic Wars	48700
321300	Mount & Blade: Warband - Viking Conquest Reforged Edition	48700
203600	Warhammer 40,000: Dawn of War II - Retribution - Imperial Fists Chapter Pack	56400
304010	Exoplanets Map Pack	65980
353830	Sid Meier's Civilization: Beyond Earth - Rising Tide	65980
1281930	tModLoader	105600
233780	Arma 3 Server	107410
233800	Arma 3 Tools	107410
249861	Arma 3 Maps	107410
249862	Arma 3 Tactical Guide	107410
275700	Arma 3 Zeus	107410
288520	Arma 3 Karts	107410
304380	Arma 3 Helicopters	107410
304400	Arma 3 DLC Bundle 1	107410
332350	Arma 3 Marksmen	107410
390500	Arma 3 Samples	107410
395180	Arma 3 Apex	107410
571710	Arma 3 Laws of War	107410
601670	Arma 3 Jets	107410
612480	Arma 3 DLC Bundle 2	107410
639600	Arma 3 Malden	107410
744950	Arma 3 Tac-Ops Mission Pack	107410
798390	Arma 3 Tanks	107410
1021790	Arma 3 Contact	107410
1042220	Arma 3 Creator DLC: Global Mobilization - Cold War Germany	107410
1175380	Arma 3 Creator DLC: Spearhead 1944	107410
1227700	Arma 3 Creator DLC: S.O.G. Prairie Fire	107410
1294440	Arma 3 Creator DLC: CSLA Iron Curtain	107410
1325500	Arma 3 Art of War	107410
1681170	Arma 3 Creator DLC: Western Sahara	107410
2647760	Arma 3 Creator DLC: Reaction Forces	107410
2647830	Arma 3 Creator DLC: Expeditionary Forces	107410
4198200	Arma 3 Pass	107410
214530	Starpoint Gemini Timebreach	108110
214531	StarpointGeminiTimebreachDLC	108110
210897	Crusader Kings II: African Portraits 	203770
592800	Crusader Kings II: South Indian Portraits 5 Year Anniversary Gift	203770
317480	SpeedRunners - Youtuber Pack 1	207140
317490	SpeedRunners - Youtuber Pack 2	207140
895440	SpeedRunners - Civil Dispute!	207140
533830	Starbound Dedicated Server	211820
221002	FTL: Faster Than Light - Linux Depot	212680
245850	Don't Starve Mod Tools	219740
282470	Don't Starve Reign of Giants	219740
393010	Don't Starve: Shipwrecked	219740
236650	Forge - Ravager and Tinker Classes DLC	223390
275560	Age of Wonders III - Deluxe Edition DLC	226840
275600	Pre-order DLC	226840
299230	Golden Realms Expansion	226840
329530	Eternal Lords Expansion	226840
389930	Galactic Civilizations III - Mega Events DLC	226860
527070	Galactic Civilizations III: Crusade Expansion Pack	226860
322490	Divinity Original Sin - Wolgraff And Bairdotr	230230
345870	Starpoint Gemini 2: Secrets of Aethera	236150
371060	Starpoint Gemini 2: Origins	236150
411420	Starpoint Gemini 2: Titans	236150
1105371	Craft The World - Abandoned Mines	248390
268080	Dungeon of the ENDLESS™ - Bookworm Add-on	249050
268081	Dungeon of the ENDLESS™ - Amplitude Badge	249050
349770	Dungeon of the ENDLESS™ - Deep Freeze Add-on	249050
365940	Dungeon of the ENDLESS™ - Australium Update	249050
366490	VRMonitor	250820
2370570	Standable: Full Body Estimation	250820
322021	The Talos Principle - Bonus Content	257510
322022	The Talos Principle - Prototype	257510
358470	The Talos Principle: Road To Gehenna	257510
360820	The Talos Principle - Serious DLC	257510
1393600	Mount & Blade II: Bannerlord - Modding Kit	261550
1863440	Mount & Blade II: Dedicated Server	261550
445700	Darkest Dungeon®: The Musketeer	262060
580100	Darkest Dungeon®: The Crimson Court	262060
702540	Darkest Dungeon®: The Shieldbreaker	262060
735730	Darkest Dungeon®: The Color of Madness	262060
1117860	Darkest Dungeon©: The Butcher's Circus	262060
285710	Goat Simulator Development Kit	265930
463720	Goat Simulator: Waste of Space	265930
399620	XCOM 2: Resistance Warrior Pack	268500
426320	XCOM 2: Digital Soundtrack	268500
433080	XCOM 2: Anarchy's Children	268500
433090	XCOM 2: Alien Hunters	268500
433091	XCOM 2: Shen's Last Gift	268500
593380	XCOM 2: War of the Chosen	268500
785300	XCOM 2: War of the Chosen - Tactical Legacy Pack	268500
421070	American Truck Simulator - Kenworth T680	270880
421080	American Truck Simulator - Peterbilt 579	270880
421081	American Truck Simulator - Volvo VNL 2014	270880
421090	American Truck Simulator - Nevada	270880
422310	American Truck Simulator - Kenworth W900	270880
450550	American Truck Simulator - Wheel Tuning Pack	270880
463740	American Truck Simulator - Arizona	270880
520550	American Truck Simulator - Steering Creations Pack	270880
541260	American Truck Simulator - Peterbilt 389	270880
620610	American Truck Simulator - Heavy Cargo Pack	270880
684630	American Truck Simulator - New Mexico	270880
1149810	American Truck Simulator - International LoneStar	270880
1236650	American Truck Simulator - Mack Anthem®	270880
1415690	American Truck Simulator - Freightliner Cascadia® (3r/4th Generation)	270880
1415691	American Truck Simulator - Western Star® 49X	270880
1708620	American Truck Simulator - International LT®	270880
1915840	American Truck Simulator - International 9900i	270880
2093200	American Truck Simulator - Western Star® 57X	270880
2239530	American Truck Simulator Dedicated Server	270880
2257950	American Truck Simulator - Western Star® 5700XE	270880
2386480	American Truck Simulator - Volvo VNL 2018	270880
2720080	American Truck Simulator - Kenworth T680 2022	270880
3146090	American Truck Simulator - Mack Pinnacle	270880
3272290	American Truck Simulator - Freightliner Cascadia® (The Fifth Generation)	270880
515710	Creativerse - Pro	280790
1098260	Creativerse Dedicated Server	280790
2245240	Creativerse - The Definitive Edition	280790
554350	Stellaris: Horizon Signal	281990
331930	TerraTech: R&D Labs	285920
406540	METAL GEAR SOLID V: THE PHANTOM PAIN - Fatigues (Naked Snake)	287700
406560	METAL GEAR SOLID V: THE PHANTOM PAIN - Sneaking Suit (Naked Snake)	287700
406580	METAL GEAR SOLID V: THE PHANTOM PAIN - Tuxedo	287700
406590	METAL GEAR SOLID V: THE PHANTOM PAIN - Sneaking Suit (The Boss)	287700
406600	METAL GEAR SOLID V: THE PHANTOM PAIN - Jumpsuit (EVA)	287700
406610	METAL GEAR SOLID V: THE PHANTOM PAIN - Western Tack	287700
406620	METAL GEAR SOLID V: THE PHANTOM PAIN - Parade Tack	287700
436030	METAL GEAR SOLID V: THE PHANTOM PAIN - MGO DLC Pack 1	287700
436040	METAL GEAR SOLID V: THE PHANTOM PAIN - MGO Appeal Action Pack 1	287700
436050	METAL GEAR SOLID V: THE PHANTOM PAIN - MGO Appeal Action Pack 2	287700
437230	METAL GEAR SOLID V: THE PHANTOM PAIN - MGO Appeal Action Pack 3	287700
437231	METAL GEAR SOLID V: THE PHANTOM PAIN - MGO Appeal Action Pack 4	287700
404350	Sid Meier's Civilization VI Development Tools	289070
512030	Sid Meier's Civilization® VI: Aztec Civilization Pack	289070
512031	Sid Meier's Civilization® VI: 25th Anniversary Soundtrack	289070
512032	Sid Meier's Civilization® VI: Vikings Scenario Pack	289070
512033	Sid Meier's Civilization® VI: Poland Civilization & Scenario Pack	289070
512034	Sid Meier's Civilization® VI: Australia Civilization & Scenario Pack	289070
512035	Sid Meier's Civilization® VI: Persia and Macedon Civilization & Scenario Pack	289070
521770	Sid Meier's Civilization® VI: Digital Deluxe Extras	289070
597260	Sid Meier's Civilization VI Development Assets	289070
645400	Sid Meier's Civilization® VI: Nubia Civilization & Scenario Pack	289070
645401	Sid Meier's Civilization® VI: Khmer and Indonesia Civilization & Scenario Pack	289070
297650	ENDLESS Legend™ - Frozen Fangs Add-on	289130
297651	ENDLESS Legend™ - Amplitude Badge	289130
718570	ENDLESS Legend™ - Digital Artbook	289130
370000	The Witcher 3: Wild Hunt - Temerian Armor Set	292030
370001	The Witcher 3: Wild Hunt - Beard and Hairstyle Set	292030
370002	The Witcher 3: Wild Hunt - Alternative Look for Yennefer	292030
370003	The Witcher 3: Wild Hunt - New Quest 'Contract: Missing Miners'	292030
373950	The Witcher 3: Wild Hunt - Nilfgaardian Armor Set	292030
373951	The Witcher 3: Wild Hunt - Elite Crossbow Set	292030
376390	The Witcher 3: Wild Hunt - New Quest 'Fool's Gold'	292030
376391	The Witcher 3: Wild Hunt - 'Ballad Heroes' Neutral Gwent Card Set	292030
378640	The Witcher 3: Wild Hunt - New Quest: 'Scavenger Hunt: Wolf School Gear'	292030
378641	The Witcher 3: Wild Hunt - Alternative Look for Triss	292030
378642	The Witcher 3: Wild Hunt - New Quest 'Contract: Skellige's Most Wanted'	292030
378643	The Witcher 3: Wild Hunt - Skellige Armor Set	292030
378644	The Witcher 3: Wild Hunt - Alternative Look for Ciri	292030
378645	The Witcher 3: Wild Hunt - New Quest 'Where the Cat and Wolf Play...'	292030
378646	The Witcher 3: Wild Hunt - New Finisher Animations	292030
378647	The Witcher 3: Wild Hunt - NEW GAME +	292030
378648	The Witcher 3: Wild Hunt - Blood and Wine	292030
378649	The Witcher 3: Wild Hunt - Hearts of Stone 	292030
1149640	RimWorld - Royalty	294100
314780	Valkyria Chronicles™ Hard EX Mode	294860
314781	Valkyria Chronicles™ Edy's Mission 'Enter the Edy Detachment'	294860
314782	Valkyria Chronicles™ Selveria's Mission 'Behind Her Blue Flame'	294860
314783	Valkyria Chronicles™ Challenge of the Edy Detachment	294860
410170	Renowned Explorers: International Society - Mali Mystery	296970
460390	Renowned Explorers: More To Explore	296970
609970	Renowned Explorers: The Emperor's Challenge	296970
997042	Renowned Explorers: Quest For The Holy Grail	296970
558300	Master of Orion: Trilarian Shoal	298050
558301	Master of Orion: Elerian Fiefdoms	298050
558302	Master of Orion: Gnolam League	298050
710560	Ylands Dedicated Server	298610
1179720	Ylands - Exploration Pack	298610
349310	The Escapists - Fhurst Peak Correctional Facility	298630
349350	The Escapists - Alcatraz	298630
376700	The Escapists - Escape Team	298630
408730	The Escapists - Duct Tapes are Forever	298630
322420	Portal Stories: Mel Soundtrack	317400
512540	ARK: Scorched Earth - Expansion Pack	346110
708770	ARK: Aberration - Expansion Pack	346110
887380	ARK: Extinction - Expansion Pack	346110
533110	The Desolation of Mordor Story Expansion	356190
561630	Slaughter Tribe Nemesis Expansion	356190
561631	Outlaw Tribe Nemesis Expansion	356190
561650	The Blade of Galadriel Story Expansion	356190
716270	Middle-earth™: Shadow of War™ Expansion Pass	356190
784070	Story Expansion Pass	356190
866850	Middle-earth: Shadow of War Definitive Edition Content	356190
1066540	Elite Dangerous: Game Key	359320
404015	Total War: WARHAMMER - Wurrzag	364360
455041	Total War: WARHAMMER - Isabella von Carstein	364360
455042	Total War: WARHAMMER - Krell	364360
506190	Total War: WARHAMMER - Grombrindal The White Dwarf	364360
534330	Total War: WARHAMMER - Bretonnia	364360
551820	Total War: WARHAMMER - Jade Wizard	364360
551821	Total War: WARHAMMER - Grey Wizard	364360
635350	Total War: WARHAMMER - 30th Anniversary Regiments	364360
532330	Starbound Unstable Dedicated Server	367540
617090	Portal Knights - Portal Pioneer Pack	374040
617100	Portal Knights - Gold Throne Pack	374040
618730	Portal Knights - Early Access Flag and Cape	374040
530870	Empyrion - Galactic Survival Dedicated Server	383120
688700	EVERSPACE™ - Soundtrack, Artbook, and Wallpapers	396750
522750	Pankapu - Episode 2	418670
639570	Starpoint Gemini Warlords - Upgrade to Digital Deluxe	419480
649280	Starpoint Gemini Warlords - Deadly Dozen	419480
677900	Starpoint Gemini Warlords: Titans Return	419480
715920	Starpoint Gemini Warlords: Cycle of Warfare	419480
715940	Starpoint Gemini Warlords: Rise of Numibia	419480
899130	Starpoint Gemini Warlords: Endpoint	419480
2360370	The Art of CHKN	420930
982310	Slime Rancher: Galactic Bundle	433340
717550	Divinity Engine 2 Data	435150
880640	Divinity: Original Sin 2 - Companion: Sir Lora the Squirrel	435150
636750	Oxygen Not Included Uploader	457140
1452490	Oxygen Not Included - Spaced Out!	457140
888650	Northgard - Sváfnir, Clan of the Snake	466560
971630	Northgard - Nidhogg, Clan of the Dragon	466560
1036760	Northgard - Svardilfari, Clan of the Horse	466560
2228200	Northgard - Cross of Vidar Expansion Pack	466560
870540	Warhammer 40,000: Gladius - Lord of Skulls	489630
870550	Warhammer 40,000: Gladius - Relics of War - Wallpapers	489630
961840	Warhammer 40,000: Gladius - Reinforcement Pack	489630
995860	Warhammer 40,000: Gladius - Tyranids	489630
1084820	Warhammer 40,000: Gladius - Chaos Space Marines	489630
1170010	Warhammer 40,000: Gladius - Fortification Pack	489630
1239450	Warhammer 40,000: Gladius - T'au	489630
1330480	Warhammer 40,000: Gladius - Assault Pack	489630
1425820	Warhammer 40,000: Gladius - Craftworld Aeldari	489630
1640850	Warhammer 40,000: Gladius - Specialist Pack	489630
1788210	Warhammer 40,000: Gladius - Adeptus Mechanicus	489630
2006870	Warhammer 40,000: Gladius - Escalation Pack	489630
2130960	Warhammer 40,000: Gladius - Adepta Sororitas	489630
2399890	Warhammer 40,000: Gladius - Firepower Pack	489630
2668040	Warhammer 40,000: Gladius - Drukhari	489630
2932380	Warhammer 40,000: Gladius - Demolition Pack	489630
3326080	Warhammer 40,000: Gladius - Ultima Founding	489630
868310	ACE COMBAT™7: SKIES UNKNOWN - ADF-11F Raven Set	502500
868311	ACE COMBAT™7: SKIES UNKNOWN - ADF-01 FALKEN Set	502500
868312	ACE COMBAT™7: SKIES UNKNOWN - ADFX-01 Morgan Set	502500
929100	ACE COMBAT™7: SKIES UNKNOWN - Unexpected Visitor	502500
929101	ACE COMBAT™7: SKIES UNKNOWN - Anchorhead Raid	502500
929102	ACE COMBAT™7: SKIES UNKNOWN - Ten Million Relief Plan	502500
929103	ACE COMBAT™7: SKIES UNKNOWN - F-4E Phantom II + 3 Skins	502500
929104	ACE COMBAT™7: SKIES UNKNOWN - 8 Popular Squadron Emblems	502500
929105	ACE COMBAT™7: SKIES UNKNOWN - Music Player Mode	502500
929106	ACE COMBAT™7: SKIES UNKNOWN - Season Pass	502500
1421540	ACE COMBAT™7: SKIES UNKNOWN – ASF-X Shinden II Set	502500
1421550	ACE COMBAT™7: SKIES UNKNOWN – XFA-27 Set	502500
1421551	ACE COMBAT™7: SKIES UNKNOWN – CFA-44 Nosferatu Set	502500
1421552	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary Skin Set	502500
1421553	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary Emblem Set	502500
1454770	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary DLC - Original Aircraft Series – Set	502500
1561360	ACE COMBAT™7: SKIES UNKNOWN 25th Anniversary DLC - Experimental Aircraft Series Set	502500
1561361	ACE COMBAT™7: SKIES UNKNOWN - F-16XL Set	502500
1561362	 ACE COMBAT™7: SKIES UNKNOWN - F-15 S/MTD Set	502500
1561363	ACE COMBAT™7: SKIES UNKNOWN - FB-22 Strike Raptor Set	502500
1561364	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary Skin Set II	502500
1561365	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary Emblem Set II	502500
1692460	ACE COMBAT™7: SKIES UNKNOWN 25th Anniversary DLC - Cutting-Edge Aircraft Series Set	502500
1692462	ACE COMBAT™7: SKIES UNKNOWN - F/A-18F Super Hornet Block III Set	502500
1692463	ACE COMBAT™7: SKIES UNKNOWN - F-2A -Super Kai- Set	502500
1692464	ACE COMBAT™7: SKIES UNKNOWN - MiG-35D Super Fulcrum Set	502500
1692465	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary Skin Set III	502500
1692466	ACE COMBAT™7: SKIES UNKNOWN - 25th Anniversary Emblem Set III 	502500
1966880	ACE COMBAT™7: SKIES UNKNOWN - TOP GUN: Maverick Aircraft Set -	502500
1270340	Totally Accurate Battle Simulator - BUG DLC	508440
530670	ALICE VR - Soundtrack	513320
530671	ALICE VR - Artbook	513320
544620	ALICE VR - Developer Diaries and Wallpapers	513320
612870	ALICE VR - Roboto Factory	513320
580600	NieR:Automata™ - 3C3C1D119440927	524220
580610	NieR:Automata™ - Grimoire Weiss Pod	524220
583990	NieR:Automata™ - Machine Mask Accessory	524220
583991	NieR:Automata™ - Valve Character Accessory	524220
583992	NieR:Automata™ - Cardboard Pod Skin	524220
583993	NieR:Automata™ - Retro Red Pod Skin	524220
583994	NieR:Automata™ - Retro Grey Pod Skin	524220
1017430	NieR:Automata™ - Game of the YoRHa Edition Wallpaper Set	524220
728930	Bomber Crew Skin Pack	537800
737040	Warhammer: Vermintide 2 - Collector's Edition	552500
866060	Warhammer: Vermintide 2 SDK	552500
1601550	Warhammer: Vermintide 2 - Chaos Wastes	552500
2199500	Warhammer: Vermintide 2 - A Treacherous Adventure	552500
2445960	Warhammer: Vermintide 2 - Karak Azgaraz	552500
3283440	Warhammer: Vermintide 2 - Verminous Dreams	552500
594590	Total War: WARHAMMER II - Chaos Warriors Race Pack	594570
594591	Total War: WARHAMMER II - Blood for the Blood God II	594570
594592	Total War: WARHAMMER II - Call of the Beastmen	594570
594593	Total War: WARHAMMER II - The Grim and the Grave	594570
594594	Total War: WARHAMMER II - The King and the Warlord	594570
594595	Total War: WARHAMMER II - Wurrzag	594570
594596	Total War: WARHAMMER II - Grombrindal The White Dwarf	594570
594597	Total War: WARHAMMER II - Realm of The Wood Elves	594570
594598	Total War: WARHAMMER II - Bretonnia	594570
594599	Total War: WARHAMMER II - Isabella von Carstein	594570
594600	Total War: WARHAMMER II - Jade Wizard	594570
594601	Total War: WARHAMMER II - Grey Wizard	594570
594602	Total War: WARHAMMER II - Krell	594570
617810	Total War: WARHAMMER II - Mortal Empires	594570
617870	Total War: WARHAMMER II - Rise of the Tomb Kings	594570
732960	Total War: WARHAMMER II - 30th Anniversary Regiments	594570
735420	Total War: WARHAMMER II - Tretch Craventail	594570
781190	Total War: WARHAMMER II - Steps of Isha	594570
794110	Total War: WARHAMMER II - Alith Anar	594570
835671	Total War: WARHAMMER II - Lokhir Fellheart	594570
965220	Total War: WARHAMMER II - The Prophet & The Warlock	594570
1003160	Total War: WARHAMMER II - Tiktaq'to	594570
1036390	Total War: WARHAMMER II - Amethyst Wizard	594570
1074321	Total War: WARHAMMER II - Gor-Rok	594570
1083060	Total War: WARHAMMER II - Gotrek & Felix	594570
1158181	Total War: WARHAMMER II - Repanse de Lyonesse	594570
1209121	Total War: WARHAMMER II - Imrik	594570
1244670	Total War: WARHAMMER II - Black Orc Big Boss	594570
1264270	Total War: WARHAMMER II - Catchweb Spidershrine	594570
1315751	Total War: WARHAMMER II - Skaven Chieftain	594570
1423860	Total War: WARHAMMER II – Glade Captain	594570
1517260	Total War: WARHAMMER II - Rakarth	594570
1576390	Total War: WARHAMMER II - Thorek Ironbrow	594570
1576450	Total War: WARHAMMER II - Great Bray Shaman	594570
1576460	Total War: WARHAMMER II - Ogre Mercenaries	594570
2266250	Portal: Revolution Authoring Tools	601360
1061140	Wargroove - DLC1	607050
825570	House Flipper - Apocalypse Flipper DLC	613100
1460920	House Flipper - Cyberpunk DLC	613100
1471280	House Flipper - Workshop Exporter	613100
1056270	King of the World - Definitive Edition	615020
1180760	Risk of Rain 2 Dedicated Server	632360
2932030	Espire 1 - Sydney Sneakabouts Mission Pack	669290
716020	MudRunner - Editor	675010
782230	MudRunner - The Valley DLC	675010
816790	MudRunner - The Ridge DLC	675010
1024110	MudRunner - Old-timers	675010
843800	Regions of Ruin:Sieges	680360
1078810	Age of Wonders: Planetfall Pre-Order Content	718850
1078840	Age of Wonders: Planetfall Deluxe Edition Content Pack	718850
1078850	Age of Wonders: Planetfall Wallpaper	718850
1078851	Age of Wonders: Planetfall OST	718850
1078852	Age of Wonders: Planetfall Collector's Art Book	718850
1124910	Age of Wonders: Planetfall Season Pass	718850
1132200	Age of Wonders: Planetfall Forum Icons	718850
1137800	Age of Wonders: Planetfall - Revelations	718850
1137801	Age of Wonders: Planetfall - Invasions	718850
1137802	Age of Wonders: Planetfall - Star Kings	718850
1622100	Outer Wilds - Echoes of the Eye	753640
759071	Arma 3 Tac-Ops AAR: Stepping Stone	758300
1143850	Blasphemous - Digital Artbook	774361
1143851	Blasphemous - Digital Comic	774361
1143853	Blasphemous - 'Alloy of Sin' Character Skin	774361
1146990	Blasphemous - ‘Golden Burden’ Kickstarter Skin	774361
790830	Valkyria Chronicles 4 - Expert Level Skirmishes	790820
790831	Valkyria Chronicles 4 - The Two Valkyria	790820
790832	Valkyria Chronicles 4 - Advance Ops	790820
792330	Valkyria Chronicles 4 - A United Front with Squad 7 	790820
792331	Valkyria Chronicles 4 - Squad E, to the Beach!	790820
792332	Valkyria Chronicles 4 - A Captainless Squad	790820
952360	Valkyria Chronicles 4 - Decals	790820
2981410	The Talos Principle 2 - Road to Elysium Pack	835960
896660	Valheim Dedicated Server	892970
1127600	Starpoint Gemini 3 - Supporter Pack	977720
3229880	Shadows of Doubt - Digital Artbook	986130
1069590	Pax Autocratica Demo	1067360
2934770	Baldur's Gate 3 Toolkit	1086940
1722280	Solasta: Crown of the Magister - Primal Calling	1096530
1723950	Solasta: Crown of the Magister - Lost Valley	1096530
2100430	Solasta: Crown of the Magister - Inner Strength	1096530
2100431	Solasta: Crown of the Magister - Palace of Ice	1096530
1408390	NieR Replicant 4 YoRHa	1113560
2873460	EVERSPACE™ 2 - Titans	1128920
2873470	EVERSPACE™ 2 - Wrath of the Ancients	1128920
1834024	Total War: WARHAMMER III - Wurrzag	1142710
1834026	Total War: WARHAMMER III - Grombrindal The White Dwarf	1142710
1834030	Total War: WARHAMMER III - Bretonnia	1142710
1834031	Total War: WARHAMMER III - Isabella von Carstein	1142710
1834032	Total War: WARHAMMER III - Krell	1142710
1834034	Total War: WARHAMMER III - 30th Anniversary Regiments	1142710
1834035	Total War: WARHAMMER III - Jade Wizard	1142710
1834036	Total War: WARHAMMER III - Grey Wizard	1142710
1834038	Total War: WARHAMMER III - Tretch Craventail	1142710
1834040	Total War: WARHAMMER III - Steps of Isha	1142710
1834041	Total War: WARHAMMER III - Alith Anar	1142710
1834044	Total War: WARHAMMER III - Lokhir Fellheart	1142710
1834046	Total War: WARHAMMER III - Tiktaq'to	1142710
1834047	Total War: WARHAMMER III - Amethyst Wizard	1142710
1834049	Total War: WARHAMMER III - Gor-Rok	1142710
1834050	Total War: WARHAMMER III - Gotrek & Felix	1142710
1834052	Total War: WARHAMMER III - Repanse de Lyonesse	1142710
1834054	Total War: WARHAMMER III - Imrik	1142710
1834055	Total War: WARHAMMER III - Black Orc Big Boss	1142710
1834056	Total War: WARHAMMER III - Catchweb Spidershrine	1142710
1834058	Total War: WARHAMMER III - Skaven Chieftain	1142710
1834060	Total War: WARHAMMER III – Glade Captain	1142710
1834061	Total War: WARHAMMER III - Rakarth	1142710
1834064	Total War: WARHAMMER III - Thorek Ironbrow	1142710
1834065	Total War: WARHAMMER III - Great Bray Shaman	1142710
1880380	Total War: WARHAMMER III - Assembly Kit BETA	1142710
2657050	Teardown: Time Campers	1167630
2657060	Teardown: Folkrace	1167630
2657070	Teardown: Season Pass	1167630
2657080	Teardown: Quilez R0113R Robot	1167630
2657100	Teardown: The Greenwash Gambit	1167630
1238430	Tell Me Why - Chapter 2	1180660
1266670	Tell Me Why - Chapter 3	1180660
1670340	Craftopia Dedicated Server	1307550
1674390	Craftopia DevKit	1307550
1986350	We Were Here Forever: Fan Edition	1341290
1509410	Press Any Button - Mini Art Book	1448030
3594760	Pacific Drive: Whispers in the Woods	1458140
2136530	The Entropy Centre Demo	1730590
3873750	Clair Obscur: Expedition 33 – Nos Vies En Lumière (Bonus Edition)	1903340
4227900	Clair Obscur: Expedition 33 – Verso's Drafts (Original Soundtrack)	1903340
3064700	Darkest Dungeon® II: Mod Tools	1940340
2438080	Harmony: The Fall of Reverie Soundtrack	1966420
2642210	Slay the Princess - Supporters Pack	1989270
2649360	Halloween DLC	2161050
3801980	Biped 2 - Full Entitlement	2560240
3116710	Intravenous 2 - Supporter Pack	2608270
3130330	Metaphor: ReFantazio - Prologue Demo	2679460
2865280	KILL KNIGHT Demo	2694420
3913830	Party Club - Mini Mayhem DLC	2796010
3475100	Void War Demo	2853590
3462440	Solasta II Demo	2975950
4126520	Sheepherds! - Supporter Pack	3006280
3044640	Chrono Demo	3015650
4911900	Cat Mail Co. Supporter Pack	4380490
\.


--
-- Data for Name: game; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.game (g_gid, g_name, g_oslist, g_languages, g_lastplayed, g_hoursplayed, g_reviewscore) FROM stdin;
7	Steam Client	\N	\N	\N	0	\N
8	winui2	\N	\N	\N	0	\N
20	Team Fortress Classic	{windows,macos,linux}	\N	\N	0	87
50	Half-Life: Opposing Force	{windows,macos,linux}	\N	\N	0	95
70	Half-Life	{windows,macos,linux}	\N	\N	0	96
90	Half-Life Dedicated Server	{""}	\N	\N	0	\N
130	Half-Life: Blue Shift	{windows,macos,linux}	\N	\N	0	92
205	Source Dedicated Server	{windows,macos,linux}	\N	\N	0	\N
211	Source SDK	{windows}	\N	\N	0	\N
215	Source SDK Base 2006	{macos,windows}	\N	\N	0	\N
218	Source SDK Base 2007	\N	\N	\N	0	\N
220	Half-Life 2	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish,ukrainian,vietnamese}	\N	0	97
280	Half-Life: Source	{windows,macos,linux}	\N	\N	0	68
310	Source 2007 Dedicated Server	{windows,linux}	\N	\N	0	\N
320	Half-Life 2: Deathmatch	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish,ukrainian}	\N	0	90
340	Half-Life 2: Lost Coast	{windows,macos,linux}	\N	\N	0	89
360	Half-Life Deathmatch: Source	{windows,macos,linux}	\N	\N	0	75
380	Half-Life 2: Episode One	{windows,macos,linux}	{danish,dutch,english,finnish,french,german,italian,japanese,koreana,norwegian,polish,portuguese,russian,schinese,spanish,swedish,tchinese}	\N	0	95
400	Portal	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish,ukrainian,vietnamese}	2019-06-23 03:29:58	7.9666667	98
420	Half-Life 2: Episode Two	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,hungarian,italian,japanese,koreana,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish}	\N	0	97
440	Team Fortress 2	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish,ukrainian}	\N	0	91
480	Spacewar	{windows,macos,linux}	\N	\N	0	\N
564	Left 4 Dead 2 Add-on Support	\N	\N	\N	0	\N
570	Dota 2	{windows}	\N	\N	0	80
620	Portal 2	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish,ukrainian,vietnamese}	2023-12-03 00:27:31	291.6	98
629	Portal 2 Authoring Tools	\N	\N	\N	0	\N
635	Alien Swarm Dedicated Server	\N	\N	\N	0	\N
644	Portal 2 Publishing Tool	\N	\N	\N	0	\N
760	Steam Screenshots	\N	\N	\N	0	\N
761	Steam Cloud - Videos	\N	\N	\N	0	\N
764	Steam Cloud - User Logs	\N	\N	\N	0	\N
765	Greenlight	\N	\N	\N	0	\N
766	Steam Workshop	\N	\N	\N	0	84
767	Steam Artwork	\N	\N	\N	0	\N
1007	Steamworks SDK Redist	{windows,macos,linux}	\N	\N	0	\N
1200	Red Orchestra: Ostfront 41-45	{windows,macos,linux}	{english}	\N	0	86
1213	Red Orchestra: Ostfront 41-45	\N	\N	\N	0	\N
1250	Killing Floor	{macos,windows,linux}	{english,french,german,hungarian,italian,polish,russian,spanish}	\N	0	94
1273	Killing Floor Beta Dedicated Server	\N	\N	\N	0	\N
1840	Source Filmmaker	{windows}	\N	\N	0	92
2145	Dark Messiah of Might & Magic Dedicated Server	\N	\N	\N	0	\N
2403	The Ship Dedicated Server	\N	\N	\N	0	\N
4270	RACE 07 Demo Dedicated Server	\N	\N	\N	0	\N
6000	STAR WARS™ Republic Commando	{windows}	\N	2020-03-25 03:04:41	26.8	95
6020	STAR WARS™ Jedi Knight: Jedi Academy™	{windows,macos}	\N	2019-12-22 14:44:45	23.283333	95
6030	STAR WARS™ Jedi Knight II: Jedi Outcast™	{windows,macos}	\N	2020-01-03 16:34:42	4.45	91
6060	Star Wars: Battlefront 2 (Classic, 2005)	{windows}	\N	2023-05-27 02:21:07	102.11667	94
6100	Eets	{windows,macos,linux}	\N	\N	0	79
8680	RACE 07 Demo - Crowne Plaza Edition Dedicated Server	\N	\N	\N	0	\N
8710	STCC - The Game Demo Dedicated Server	\N	\N	\N	0	\N
8730	GTR Evolution Demo Dedicated Server	\N	\N	\N	0	\N
8770	RACE On - Demo: Dedicated Server	\N	\N	\N	0	\N
8930	Sid Meier's Civilization V	{windows,macos,linux}	{english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2019-03-24 13:46:41	6.983333	95
11330	Obulis	\N	\N	2022-04-10 16:28:41	6.9166665	81
13180	America's Army 3 Dedicated Server	\N	\N	\N	0	\N
16830	Sid Meier's Civilization V SDK	\N	\N	\N	0	\N
17505	Zombie Panic! Source Dedicated Server	{windows,linux}	\N	\N	0	\N
17515	Age of Chivalry Dedicated Server	\N	\N	\N	0	\N
17525	Synergy Dedicated Server	\N	\N	\N	0	\N
17535	D.I.P.R.I.P. Dedicated Server	\N	\N	\N	0	\N
17555	Eternal Silence Dedicated Server	\N	\N	\N	0	\N
17575	Pirates Vikings & Knights II Dedicated Server	{windows,linux}	\N	\N	0	\N
17585	Dystopia Dedicated Server	{windows,linux}	\N	\N	0	\N
18000	On the Rain-Slick Precipice of Darkness, Episode One	{windows,macos}	\N	\N	0	89
18020	On the Rain-Slick Precipice of Darkness, Episode Two	{windows,macos}	\N	\N	0	85
25800	Europa Universalis III	{macos,windows}	\N	\N	0	83
32350	STAR WARS™ Starfighter™	{windows}	\N	2018-09-28 23:28:55	0.23333333	54
32370	STAR WARS™ Knights of the Old Republic™	{windows,macos}	\N	2018-12-01 16:49:22	16.85	91
32380	STAR WARS™ Jedi Knight: Dark Forces II	{windows}	\N	\N	0	81
32390	STAR WARS™ Jedi Knight: Mysteries of the Sith™	{windows}	\N	2019-03-15 14:14:11	0.083333336	66
32400	STAR WARS™: Dark Forces	{windows,macos}	\N	\N	0	88
32420	STAR WARS™: The Clone Wars - Republic Heroes™	{windows}	\N	2019-01-05 00:05:44	0.26666668	52
32430	STAR WARS™: The Force Unleashed™ Ultimate Sith Edition	{windows,macos}	\N	2020-12-05 19:57:58	39.85	76
32470	STAR WARS™ Empire at War: Gold Pack	{windows}	\N	2018-12-08 00:06:04	16.533333	97
32500	STAR WARS™: The Force Unleashed™ II	{windows}	\N	2020-03-24 23:49:41	1.1	63
33570	Patrician III	{windows}	\N	\N	0	81
34120	Aliens vs Predator Dedicated Server	\N	\N	\N	0	\N
35140	Batman: Arkham Asylum GOTY Edition	{windows,macos}	\N	\N	0	96
41005	Serious Sam HD Dedicated Server	\N	\N	\N	0	\N
41015	Serious Sam HD: The Second Encounter Dedicated Server	\N	\N	\N	0	\N
41040	Serious Sam HD: The Second Encounter Editor	\N	\N	\N	0	\N
41080	Serious Sam 3 Dedicated Server	\N	\N	\N	0	\N
42300	Sixense SDK for the Razer Hydra	{windows,macos}	\N	\N	0	\N
42320	Sixense MIDI Controller	\N	\N	\N	0	\N
42750	Call of Duty: Modern Warfare 3 - Dedicated Server	\N	\N	\N	0	\N
48700	Mount & Blade: Warband	{windows,macos,linux}	{czech,english,hungarian,japanese,polish,turkish}	2026-05-03 23:30:34	309.18332	97
55280	Homefront Dedicated Server	\N	\N	\N	0	\N
56400	Warhammer 40,000: Dawn of War II - Retribution	{windows,macos,linux}	{czech,english,french,german,italian,polish,russian,spanish,tchinese}	\N	0	90
63220	Monday Night Combat Dedicated Server	\N	\N	\N	0	\N
65980	Sid Meier's Civilization: Beyond Earth	{windows,macos,linux}	{english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2020-04-20 18:05:46	72.683334	60
70010	Dino D-Day - Dedicated Server	\N	\N	\N	0	\N
72310	Breach - Dedicated Server	\N	\N	\N	0	\N
72780	Brink Dedicated Server	\N	\N	\N	0	\N
91720	E.Y.E - Dedicated Server	\N	\N	\N	0	\N
94400	Nidhogg	{windows,macos}	\N	\N	0	90
96810	Nexuiz Dedicated Server	\N	\N	\N	0	\N
105600	Terraria	{windows,macos,linux}	\N	2025-02-17 05:01:46	783.98334	97
107100	Bastion	{windows,macos,linux}	{english,french,german,italian,schinese,spanish}	2019-01-20 01:32:10	17.6	95
107410	Arma 3	{windows,macos}	{brazilian,czech,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish}	2026-10-05 04:34:37	912.2167	90
108110	Starpoint Gemini	\N	\N	2015-07-03 14:32:38	5.866667	32
111710	Nuclear Dawn - Dedicated Server	{windows,linux}	\N	\N	0	\N
202351	Beta Access to the New Steam Community	\N	\N	\N	0	96
202352	Steam Trading Card Beta Access	\N	\N	\N	0	\N
202355	Remote Play Client	{windows,macos,linux}	\N	\N	0	\N
203770	Crusader Kings II	{windows,macos,linux}	\N	\N	0	89
207140	SpeedRunners	{windows,macos,linux}	{brazilian,czech,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,norwegian,polish,portuguese,romanian,russian,schinese,spanish,turkish,ukrainian}	\N	0	94
208050	Sniper Elite V2 Dedicated Server	\N	\N	\N	0	\N
208580	STAR WARS™ Knights of the Old Republic™ II: The Sith Lords™	{windows,macos,linux}	{english,french,german,italian,spanish}	2019-03-05 02:28:50	2.6833334	93
209670	Cortex Command	{macos,windows}	\N	2023-06-05 15:28:22	251.31667	71
209690	Fieldrunners	\N	\N	2016-11-06 00:21:30	0.98333335	66
210770	Sanctum 2	{windows,macos,linux}	{english,french,german,italian,japanese,russian,spanish}	2019-10-05 16:50:50	1.4666667	89
210890	Crusader Kings 2 Cont	\N	\N	\N	0	\N
210970	The Witness	{windows,macos}	{arabic,brazilian,english,french,german,hungarian,italian,japanese,koreana,polish,portuguese,russian,schinese,spanish,tchinese}	2026-07-02 00:24:29	22.3	84
211820	Starbound	{windows,macos,linux}	\N	2020-08-25 22:43:36	667.9	91
212010	Galaxy on Fire 2™ Full HD	\N	{english,french,german,italian,polish,russian,spanish}	2018-05-28 18:04:06	22.466667	76
212542	Red Orchestra 2 - Dedicated Server	\N	\N	\N	0	\N
212680	FTL: Faster Than Light	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,polish,russian,schinese,spanish}	2025-06-17 03:42:48	54.633335	95
214170	Divine Divinity	\N	{english,french,german,russian}	\N	0	87
214340	Deponia	{windows,macos,linux}	{arabic,brazilian,bulgarian,czech,english,french,german,greek,italian,koreana,polish,russian,schinese,spanish,tchinese,turkish}	\N	0	86
215350	Killing Floor Dedicated Server - Win32	\N	\N	\N	0	\N
215360	Killing Floor Dedicated Server - Linux	{linux}	\N	\N	0	\N
215710	Fieldrunners 2	{windows}	\N	2018-07-26 20:40:01	0.8333333	85
216280	Serious Sam 3 - Linux DedServer	\N	\N	\N	0	\N
216840	Dungeon Defenders Development Kit	\N	\N	\N	0	\N
218800	Steam Software Beta Access	\N	\N	\N	0	\N
219740	Don't Starve	{windows,macos,linux}	\N	2018-10-20 23:38:59	30.1	96
219760	Beyond Divinity	\N	{english,french,german,polish,russian}	\N	0	48
219780	Divinity II: Developer's Cut	\N	\N	\N	0	84
219830	King Arthur's Gold	{windows,linux}	\N	2020-11-28 18:47:32	28.7	84
220070	Chivalry: Medieval Warfare Dedicated Server	{windows,linux}	\N	\N	0	\N
220200	Kerbal Space Program	{windows,macos,linux}	\N	2020-07-23 01:25:20	19.75	95
220700	RPG Maker VX Ace	{windows}	\N	\N	0	93
221410	Steam for Linux	\N	\N	\N	0	\N
222730	Reus	{windows,macos,linux}	{brazilian,dutch,english,french,german,italian,spanish}	2020-01-12 15:53:44	3.1666667	78
223160	Ravaged Dedicated Server	{windows}	\N	\N	0	\N
223240	Red Orchestra Windows Dedicated Server	\N	\N	\N	0	\N
223250	Red Orchestra Linux Dedicated Server	\N	\N	\N	0	\N
223390	Forge	{windows}	{english}	\N	0	73
223910	Saxxy Awards 2012	\N	\N	\N	0	\N
224620	Primal Carnage Dedicated Server	\N	\N	\N	0	\N
226620	Desktop Dungeons	{windows,macos,linux}	{english}	2023-04-22 04:11:04	1.0166667	83
226840	Age of Wonders III	{windows,macos,linux}	\N	2025-09-03 06:00:31	22.783333	80
226860	Galactic Civilizations III	{windows}	{english,french,german,russian}	2019-11-09 14:50:47	8.583333	76
228980	Steamworks Common Redistributables	{windows,macos,linux}	\N	\N	0	\N
229950	Resident Evil 6 Benchmark Tool	{windows}	\N	\N	0	86
230030	Painkiller Hell & Damnation Dedicated Server	{windows}	\N	\N	0	\N
230230	Divinity: Original Sin (Classic)	{windows,macos}	{czech,english,polish}	\N	0	91
231390	Biohazard 6 Benchmark Tool	{""}	{english}	\N	0	\N
233470	Evoland	{windows,macos,linux}	\N	2019-07-31 22:27:59	22.766666	82
235900	RPG Maker XP	{windows}	\N	\N	0	93
236150	Starpoint Gemini 2	{windows}	\N	2017-06-16 15:20:44	6.8333335	69
236390	War Thunder	{linux}	{czech,english,french,german,hungarian,italian,japanese,koreana,polish,portuguese,russian,schinese,spanish,turkish}	\N	0	64
236600	NVIDIA.SteamLauncher	\N	\N	\N	0	\N
237410	Insurgency Dedicated Server	{windows,macos,linux}	\N	\N	0	\N
237930	Transistor	{windows,macos,linux}	{brazilian,english,french,german,italian,polish,russian,spanish}	2022-10-04 19:28:26	6.5833335	93
238690	Rising Storm Beta Dedicated Server	{windows,linux}	\N	\N	0	\N
239350	Spelunky	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,portuguese,russian,schinese,spanish,tchinese}	2020-01-22 00:19:30	73.21667	92
241100	Steam Input Configs	{windows,macos,linux}	\N	\N	0	\N
244310	Source SDK Base 2013 Dedicated Server	{windows,linux}	\N	\N	0	\N
246420	Kingdom Rush	{windows,macos,linux}	\N	2018-11-20 00:59:17	31.383333	97
247080	Crypt of the NecroDancer	{windows}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,tchinese}	2024-04-06 22:25:08	0.68333334	95
248210	Game Library Sharing Access	\N	\N	\N	0	80
248390	Craft The World	{windows,macos}	{english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish}	2020-01-25 13:43:48	73.05	88
249050	Dungeon of the ENDLESS™	{windows,macos}	{english,french,german}	2021-01-23 16:13:45	0.38333333	85
250820	SteamVR	{windows}	\N	2026-09-19 04:50:06	20.9	86
252410	SteamWorld Dig	{windows,macos,linux}	{brazilian,english,french,german,hungarian,italian,japanese,polish,russian,spanish}	\N	0	93
255470	Half-Life Deathmatch: Source Dedicated Server	{windows,linux}	\N	\N	0	\N
255710	Cities: Skylines	{windows,macos,linux}	{brazilian,english,french,german,koreana,polish,russian,schinese,spanish}	2019-01-19 18:17:25	2.8666666	92
257510	The Talos Principle	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2022-09-19 00:49:45	69.71667	95
257560	The Talos Principle Editor	{windows}	\N	\N	0	\N
258680	Chivalry: Deadliest Warrior dedicated server	\N	\N	\N	0	\N
261020	Takedown: Red Sabre Dedicated Server	\N	\N	\N	0	\N
261310	3rd Annual Saxxy Awards	\N	\N	\N	0	\N
261550	Mount & Blade II: Bannerlord	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,tchinese,turkish}	2025-07-05 23:05:04	219.25	87
262060	Darkest Dungeon®	{windows,macos,linux}	{brazilian,czech,english,french,german,italian,koreana,polish,russian,schinese,spanish}	2026-01-09 21:33:53	3.1666667	91
264140	Pixel Piracy	{windows,macos,linux}	\N	2019-05-25 16:13:47	66.61667	64
265360	Kingdoms Rise Dedicated Server	\N	\N	\N	0	\N
407350	The Hive - Video Player	{windows,macos}	\N	\N	0	\N
407480	Angels Fall First Dedicated Server	{windows}	\N	\N	0	\N
265930	Goat Simulator	{windows,macos,linux}	{arabic,brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish}	2022-09-10 13:17:32	132.76666	90
266510	Hand of Fate	{windows,macos,linux}	{brazilian,english,french,german,hungarian,italian,japanese,koreana,russian,schinese,ukrainian}	2020-01-18 18:07:42	4.0833335	89
266910	Sniper Elite 3 Dedicated Server	\N	\N	\N	0	\N
268500	XCOM 2	{windows}	{english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2026-03-15 17:10:44	6.6833334	84
268650	From The Depths	{windows,macos,linux}	\N	2023-06-17 23:23:25	311.26666	89
268750	Magicite	{windows,macos,linux}	\N	2017-03-19 02:55:35	14.216666	85
270880	American Truck Simulator	{windows,macos,linux}	{brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,turkish,ukrainian}	2024-07-20 23:54:32	46.866665	96
280360	Interstellaria	{windows,macos,linux}	\N	2019-12-22 16:08:25	2.75	55
280520	Crea	{windows,linux}	\N	2021-02-17 20:28:36	0.73333335	75
280740	Aperture Tag: The Paint Gun Testing Initiative	{windows,macos,linux}	{english,hungarian,spanish}	2020-01-02 00:14:51	21.016666	82
280790	Creativerse	{windows}	\N	2018-10-10 15:39:37	40.966667	77
281990	Stellaris	{windows,macos,linux}	{brazilian,english,french,german,japanese,koreana,polish,russian,schinese,spanish}	2020-08-05 21:58:51	24.483334	84
282210	Sid Meier's Starships	{windows,macos}	{english,french,german,italian,japanese,koreana,polish,russian,spanish,tchinese}	2020-04-19 14:36:08	23.15	50
282800	100% Orange Juice	{windows,macos,linux}	{brazilian,english,french,japanese,koreana,latam,russian,schinese,spanish,tchinese}	\N	0	91
284460	DeadCore	{windows,macos,linux}	{english,french,german}	2019-06-23 22:14:52	0.68333334	85
285800	Braveland	{windows,macos,linux}	{english,french,german,polish,portuguese,russian,schinese,spanish}	2019-06-23 00:20:46	1	81
285920	TerraTech	{windows,macos,linux}	{czech,english,french,german,italian,japanese,russian,schinese,spanish,tchinese}	2020-12-22 16:14:28	46.95	91
286080	Thinking with Time Machine	{windows,macos,linux}	\N	\N	0	81
286160	Tabletop Simulator	{windows,macos,linux}	\N	2026-04-24 22:17:56	24.95	94
286690	Metro 2033 Redux	{windows,macos,linux}	{czech,dutch,english,french,german,italian,polish,russian,spanish,ukrainian}	\N	0	92
287700	METAL GEAR SOLID V: THE PHANTOM PAIN	{windows}	{english,french,german,italian,japanese,portuguese,russian,spanish}	2025-07-08 17:40:07	73.88333	91
289070	Sid Meier's Civilization VI	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2021-04-03 20:16:40	103.683334	86
289130	ENDLESS Legend™	{windows,macos}	{english,french,german,italian,polish,russian,schinese,spanish,tchinese}	2020-04-17 19:03:57	4.016667	83
290300	Rebel Galaxy	{windows,macos}	{english,french,german,japanese,russian,spanish,tchinese}	2019-06-16 15:58:09	0.43333334	85
292030	The Witcher 3: Wild Hunt - Complete Edition	{windows}	{arabic,brazilian,czech,english,french,german,hungarian,italian,japanese,koreana,polish,portuguese,russian,schinese,spanish,tchinese}	\N	0	96
293780	Crawl	{windows,macos,linux}	\N	2025-10-21 00:58:01	2.3833334	94
294100	RimWorld	{windows,macos,linux}	\N	2023-01-07 04:47:16	501.76666	97
294860	Valkyria Chronicles™	{windows}	\N	2026-07-03 21:51:12	6.266667	89
296970	Renowned Explorers: International Society	{windows,macos,linux}	\N	2019-10-27 16:43:05	8.466666	91
298050	Master of Orion	{windows,macos,linux}	{brazilian,czech,english,french,german,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish}	2020-07-07 18:33:49	9.8	77
298610	Ylands	{windows}	{english}	2018-07-19 15:10:13	0.48333332	63
298630	The Escapists	{windows,macos,linux}	{english,french,german,italian,polish,russian,spanish}	2020-03-21 20:03:35	34.2	90
299990	XCOM 2 Development Tools	{windows}	\N	\N	0	\N
302190	Amerzone: The Explorer’s Legacy (1999)	{windows}	\N	\N	0	73
302530	Assetto Corsa SDK	{windows}	\N	\N	0	\N
302550	Assetto Corsa Dedicated Server	{windows}	\N	\N	0	\N
307400	The Divinity Engine	{windows}	\N	\N	0	\N
312450	Order of Battle: World War II	{windows,macos}	\N	2019-02-24 17:45:15	0.46666667	78
312800	Sid Meier's Civilization: Beyond Earth SDK	{windows}	\N	\N	0	\N
315460	Dig or Die	{windows}	{english,french,koreana,polish,russian}	2021-05-30 23:23:16	6.616667	90
317400	Portal Stories: Mel	{windows,macos,linux}	{english,french,ukrainian}	\N	0	95
321770	4th Annual Saxxy Awards	\N	\N	\N	0	\N
322330	Don't Starve Together	{windows,macos,linux}	\N	2019-07-16 18:02:01	56.883335	94
407530	ARK: Survival Of The Fittest	{windows,macos,linux}	\N	\N	0	66
323190	Frostpunk	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,turkish}	\N	0	92
325420	Homebrew - Patent Unknown	{windows}	\N	2018-07-05 17:42:17	0.7	72
326410	Windward	{windows,macos,linux}	\N	2020-05-02 16:43:23	13.283334	79
327890	I Am Bread	{windows,macos}	{brazilian,english,french,german,italian,polish,russian,spanish}	2020-01-02 23:51:41	21.216667	77
328080	Rise to Ruins	{windows,macos,linux}	\N	2021-12-13 00:47:43	1.5	87
329130	Reassembly	{windows,macos,linux}	{brazilian,english,french,german,japanese,polish,russian,schinese,spanish}	2020-11-28 20:38:01	102.2	94
332310	LEGO® Worlds	{windows}	{arabic,brazilian,czech,danish,dutch,english,french,german,hungarian,italian,japanese,koreana,norwegian,polish,portuguese,russian,schinese,spanish,swedish,tchinese,turkish}	2018-11-11 23:07:43	20.25	78
332850	BlazeRush Dedicated Server	{windows,linux}	\N	\N	0	\N
333880	Braveland Wizard	{windows,macos,linux}	{english,polish,russian,schinese}	2018-06-26 21:49:12	6.383333	79
334920	Zero-K	{windows,linux}	\N	2020-11-28 16:06:37	9.1	93
343050	Don't Starve Together Dedicated Server	{windows,macos,linux}	\N	\N	0	\N
344740	CRYPTARK	{windows,macos,linux}	\N	\N	0	82
346010	Besiege	{windows,macos,linux}	\N	2020-12-05 16:58:51	15.716666	95
346110	ARK: Survival Evolved	{windows,macos}	{brazilian,czech,english,finnish,french,german,hungarian,italian,koreana,polish,russian,spanish,turkish,ukrainian}	2024-08-24 14:36:03	690.0833	83
346420	The Spatials	{windows,macos,linux}	\N	2018-07-29 22:17:51	0.7	68
351510	Quiplash	{windows,macos,linux}	\N	2026-01-11 04:12:35	0.23333333	89
352720	The Universim	{windows,macos,linux}	\N	2022-04-14 01:55:44	13.25	79
356190	Middle-earth™: Shadow of War™	{windows}	{arabic,brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	\N	0	88
359310	Evoland 2	{windows,macos}	\N	2022-09-03 15:31:40	3.0166667	86
359320	Elite Dangerous	{windows}	\N	2020-10-25 21:39:28	176.5	77
360940	The Mean Greens - Plastic Warfare	{windows}	{english}	2019-01-29 03:07:04	0.6333333	81
362350	Boss Monster	{windows}	\N	2020-01-03 21:51:42	5.9166665	62
364360	Total War: WARHAMMER	{windows,macos,linux}	{brazilian,czech,english,french,german,italian,koreana,polish,russian,schinese,spanish,tchinese,turkish}	\N	0	78
364420	Roguelands	{windows,macos,linux}	\N	2019-10-06 14:57:48	7.2833333	80
365670	Blender	{windows,macos,linux}	\N	\N	0	95
367270	Angels Fall First	{windows}	\N	2026-06-28 16:47:55	1.5166667	81
367450	Poly Bridge	{windows,macos,linux}	\N	2020-07-06 22:19:02	2.4333334	90
367540	Starbound - Unstable	{windows,macos,linux}	\N	2018-02-10 20:07:57	39.95	\N
368230	Kingdom: Classic	{windows,macos,linux}	\N	2022-11-25 14:09:09	0.35	90
373420	Divinity: Original Sin Enhanced Edition	{windows,macos,linux}	{brazilian,english,schinese}	\N	0	89
373600	Weapon of Choice	{windows}	\N	\N	0	77
374040	Portal Knights	{windows}	{brazilian,czech,english,finnish,french,german,italian,japanese,koreana,norwegian,polish,russian,schinese,spanish,swedish,thai,turkish}	2019-09-25 02:17:13	36.033333	83
374980	Zombie Grinder Dedicated Server	{windows,macos,linux}	\N	\N	0	\N
376030	ARK: Survival Evolved Dedicated Server	{windows,linux}	\N	\N	0	\N
376870	Minecraft: Story Mode - A Telltale Games Series	{windows,macos}	\N	2020-02-22 23:20:14	42.133335	77
381690	Reign Of Kings Dedicated Server	{windows}	\N	\N	0	\N
382030	Yargis - Space Melee - Dedicated Server	{windows}	\N	\N	0	\N
383120	Empyrion - Galactic Survival	{windows}	\N	2022-12-04 18:33:52	137	78
384310	Dead In Bermuda	{windows,macos}	{english,french,german,russian,spanish}	\N	0	71
385380	Planet Centauri	{windows,macos,linux}	\N	2020-03-14 14:52:44	29.566668	76
386070	Planetary Annihilation: TITANS	{windows,macos,linux}	{english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2021-01-10 22:49:40	1.3666667	84
386940	Ultimate Chicken Horse	{windows,macos,linux}	{brazilian,czech,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,swedish,tchinese,turkish}	2020-04-20 22:28:54	9.45	95
391490	Braveland Pirate	{windows,macos,linux}	{english,polish,russian,schinese}	2019-11-03 23:53:44	1.6666666	85
391730	Crashlands	{windows}	{english}	2019-09-08 14:30:43	12.2	89
396750	EVERSPACE™	{windows,macos,linux}	{brazilian,english,french,german,italian,polish,russian,schinese,spanish}	2019-08-04 14:08:12	0.9	78
397460	The Jackbox Party Pack 2	{windows,macos,linux}	\N	2021-08-07 22:28:33	3.9666667	95
403190	Planetbase	{windows,macos}	{english,french,german,spanish}	2016-06-01 22:44:09	0.26666668	79
403970	The Dwarves	{windows,macos,linux}	\N	2022-10-05 15:26:30	5.2833333	73
405270	5th Annual Saxxy Awards	\N	\N	\N	0	\N
408650	ChromaGun	{windows,macos,linux}	\N	2026-02-14 21:28:16	2.8333333	83
410110	12 is Better Than 6	{windows,macos,linux}	{english,french,german,russian,schinese,spanish}	\N	0	83
413080	Steam Controller Configs - Desktop	{windows,macos,linux}	\N	\N	0	\N
413090	Steam Controller Configs - Big Picture	{windows,macos,linux}	\N	\N	0	\N
413100	Steam Controller Configs - Video Player	{windows,macos,linux}	\N	\N	0	\N
413150	Stardew Valley	{windows,macos,linux}	{brazilian,english,french,german,hungarian,italian,japanese,russian,schinese,spanish,turkish}	2024-10-01 19:50:55	13.6	98
414570	Crea Dedicated Server	{windows,linux}	\N	\N	0	\N
415270	Star Crusade CCG	{windows,linux}	{english}	2019-09-22 18:53:41	2.0833333	79
418180	Tempest	{windows,macos}	{english,french,german,japanese,russian,schinese,spanish}	2020-05-20 22:14:03	11.55	69
418670	Pankapu	{windows,macos,linux}	{english}	\N	0	64
419480	Starpoint Gemini Warlords	{windows}	{english}	2020-05-31 16:06:38	14.533334	73
420740	The Deed	{windows}	\N	\N	0	89
420930	CHKN	{windows,macos,linux}	\N	2020-01-04 01:26:58	19.35	79
421800	SCS Workshop Uploader	{windows}	\N	\N	0	89
424250	Balrum	{windows,macos,linux}	\N	2020-01-24 22:36:20	23.966667	79
424690	Steam Controller Configs - Streaming Client	{windows,macos,linux}	\N	\N	0	\N
424840	Little Nightmares	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,spanish,swedish,tchinese}	\N	0	94
428790	The Divinity Engine Enhanced Edition	{windows}	\N	\N	0	\N
433340	Slime Rancher	{windows}	\N	2022-04-08 03:53:17	70.98333	98
434170	The Jackbox Party Pack 3	{windows,macos,linux}	\N	2026-10-04 00:48:35	17.816668	96
435150	Divinity: Original Sin 2	{windows,macos}	{brazilian,english,french,german,italian,polish,russian,schinese}	\N	0	95
436230	Detached	{windows}	{english,french,german,italian,polish,russian,schinese,spanish}	\N	0	55
438100	VRChat	{windows,android}	\N	2026-09-19 04:49:42	21.95	75
440520	VirtualHere for Steam Link	{windows}	\N	\N	0	47
442070	Drawful 2	{windows,macos,linux}	{english,french,german,italian,spanish}	\N	0	74
443030	Conan Exiles Dedicated Server	{windows,linux}	\N	\N	0	\N
443510	Guide Button Chord	{windows,macos,linux}	\N	\N	0	\N
445220	Avorion	{windows,macos,linux}	{brazilian,english,french,german,japanese,latam,russian,schinese,spanish}	2023-01-18 22:50:37	28.633333	90
448280	Job Simulator	{windows,android}	\N	\N	0	91
450700	The Spatials: Galactology	{windows,macos,linux}	{english,french,german,koreana,russian,spanish,turkish}	2018-11-23 13:57:22	2.2166667	68
457140	Oxygen Not Included	{windows,macos,linux}	\N	\N	0	96
458710	Kingdom Rush Frontiers	{windows,macos,linux}	{english}	2020-03-24 20:33:25	4.016667	96
460960	The Deed: Dynasty	{windows}	\N	\N	0	81
462770	Pyre	{windows,macos,linux}	\N	2023-05-09 23:02:03	49.783333	90
462960	Caveman World: Mountains of Unga Boonga	{windows,macos,linux}	\N	\N	0	73
463690	Total War™: WARHAMMER® - Assembly Kit BETA	{windows}	\N	\N	0	\N
466560	Northgard: Definitive Edition	{windows,macos,linux}	\N	2019-10-20 14:32:50	18.1	85
469800	Evolution	{windows,macos}	\N	2019-09-25 01:53:28	2.2666667	83
474890	Uncrewed	{windows}	\N	2018-12-22 16:03:49	1.4333333	69
481870	Mini Thief	{windows}	\N	\N	0	60
489460	The Last Leviathan	{windows,macos,linux}	\N	2018-11-18 13:55:12	6.9166665	63
489630	Warhammer 40,000: Gladius - Relics of War	{windows,linux}	{english,french,german,russian,schinese,spanish}	2025-05-29 20:04:17	19.316668	81
490220	Prismata	{windows,macos}	\N	2020-11-28 20:07:31	15.633333	81
490280	Realms of Magic	{windows}	\N	2023-01-08 17:08:33	1.1666666	80
493540	Figment	{windows,macos,linux}	\N	\N	0	87
499890	Aaero	{windows}	{english,french,german,italian,japanese,koreana,russian,schinese,spanish}	\N	0	82
502500	ACE COMBAT™7: SKIES UNKNOWN	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	2024-12-24 17:38:08	12.116667	87
503620	Fictorum	{windows}	\N	2022-08-21 19:07:50	33.15	78
504390	Along the Edge	{windows,macos,linux}	{english,french,schinese}	\N	0	81
505060	Warcube	{windows,macos}	\N	2020-03-24 22:39:47	50.25	81
508440	Totally Accurate Battle Simulator	{windows,macos}	\N	2022-11-04 23:55:47	130.56667	97
510500	Executive Assault 2	{windows,macos}	\N	\N	0	82
513320	ALICE VR	{windows,linux}	{english,french,german,polish,russian,spanish}	\N	0	37
518920	Surgeon Simulator: Experience Reality	{windows}	{danish,dutch,english,finnish,french,german,italian,norwegian,polish,portuguese,russian,spanish,swedish}	\N	0	57
698670	Scorn	{windows}	\N	\N	0	76
524220	NieR:Automata™	{windows}	{english,french,german,italian,japanese,spanish}	2024-12-30 16:36:44	91.95	87
527230	For The King	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2020-05-10 19:08:32	2.9	87
537800	Bomber Crew	{windows,macos,linux}	{english,french,german,japanese,koreana,polish,russian,schinese,spanish}	2020-01-24 23:11:34	5.233333	87
544610	Battlestar Galactica Deadlock	{windows}	\N	\N	0	82
547050	RYB	{windows,macos}	\N	\N	0	90
551410	6th Annual Saxxy Awards	\N	\N	\N	0	\N
552500	Warhammer: Vermintide 2	{windows}	\N	2025-07-28 23:49:39	18.616667	85
555880	Sairento VR	{windows}	\N	\N	0	84
561770	Just Ignore Them	{windows}	{english}	\N	0	73
569610	Distant Space	{windows}	\N	\N	0	81
571310	SteamWorld Dig 2	{windows,macos,linux}	{english,french,german,italian,russian,spanish}	\N	0	95
577740	Winexy	{windows}	{english,koreana,russian,ukrainian}	\N	0	48
582500	We Were Here	{windows,macos}	\N	2023-05-06 21:44:24	2.4666667	89
582660	Black Desert	{windows}	\N	\N	0	73
585690	Minimalism	{windows}	\N	\N	0	67
588460	Steam Controller Configs - Test	{windows,macos,linux}	\N	\N	0	\N
593110	Steam News	\N	\N	\N	0	\N
594570	Total War: WARHAMMER II	{windows,macos,linux}	{brazilian,czech,english,french,german,italian,koreana,polish,russian,schinese,spanish,tchinese,turkish}	2025-07-17 23:37:07	188.23334	92
599140	Graveyard Keeper	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish}	\N	0	85
601360	Portal: Revolution	{windows,linux}	{brazilian,english,french,japanese,latam,spanish}	\N	0	96
601510	Yu-Gi-Oh! Duel Links	{windows}	{brazilian,english,french,german,italian,japanese,koreana,schinese,spanish,tchinese}	2019-10-28 01:57:50	61.35	82
606150	Moonlighter	{windows,macos,linux}	{brazilian,english,french,german,japanese,koreana,polish,russian,schinese,spanish,turkish}	\N	0	81
607050	Wargroove	{windows}	{brazilian,english,french,german,italian,japanese,russian,schinese,spanish,tchinese}	2026-08-01 17:59:51	60.516666	82
609940	KROSMAGA	{windows,macos}	{brazilian,english,french,russian,spanish}	2021-05-31 16:10:48	39.316666	75
610570	Paradox Soul	{windows}	\N	\N	0	43
613100	House Flipper	{windows,macos}	{brazilian,czech,dutch,english,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,romanian,russian,schinese,spanish,tchinese,turkish,ukrainian}	\N	0	93
613220	Steam 360 Video Player	{windows}	\N	\N	0	56
613900	Museum of Other Realities	{windows}	\N	\N	0	90
615020	King of the World	{windows}	\N	2018-12-29 02:05:42	0.9	83
632360	Risk of Rain 2	{windows}	\N	2026-08-01 21:41:40	85.98333	93
633360	Remothered: Tormented Fathers	{windows}	{english}	\N	0	72
635640	Half-Life Ownership	\N	\N	\N	0	\N
636480	Ravenfield	{windows,macos,linux}	\N	2023-09-02 21:47:23	121.566666	96
640700	Narvas	{windows}	\N	\N	0	43
648800	Raft	{windows}	\N	2022-06-24 00:12:28	28.066668	92
651460	Total War™: WARHAMMER II - Assembly Kit BETA	\N	\N	\N	0	\N
656350	UnderMine	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish}	2022-01-11 23:59:21	20	90
659540	Warsim: The Realm of Aslona	{windows}	\N	2024-04-02 02:42:15	17.833334	95
660160	Field of Glory II	{windows}	{english,french,german,spanish}	\N	0	82
662830	Bombix	{windows}	\N	2019-12-22 15:39:36	2.8166666	70
664400	The Divinity Engine 2	{windows}	\N	\N	0	\N
669290	Espire 1: VR Operative	{windows}	{english,french,german,japanese,koreana,spanish}	2023-11-11 23:16:50	0.016666668	54
674500	Total Tank Simulator	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2023-06-08 02:40:41	63.666668	79
674940	Stick Fight: The Game	{windows,macos}	\N	2020-10-31 21:48:59	8.183333	93
675010	MudRunner	{windows}	{brazilian,english,french,german,italian,polish,russian,schinese,spanish,tchinese}	2020-11-11 18:59:12	32.4	91
676500	Time Warpers	{windows,macos}	\N	2019-10-06 00:30:40	2.8833334	82
677120	Heroes of Hammerwatch	{windows,linux}	\N	2024-12-29 17:12:52	3.5166667	87
677160	We Were Here Too	{windows,macos}	{dutch,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	2024-03-18 18:22:47	4.4	78
680360	Regions Of Ruin	{windows,macos,linux}	\N	2020-04-26 23:40:58	4.05	86
684410	Bridge Constructor Portal	{windows,macos,linux}	{brazilian,czech,dutch,english,french,german,italian,japanese,koreana,russian,schinese,spanish,tchinese,turkish,ukrainian}	2019-09-25 00:27:04	40.016666	91
686260	Forged Battalion	{windows}	\N	2019-03-15 02:53:36	0.38333333	57
718850	Age of Wonders: Planetfall	{windows,macos}	{english,french,german,japanese,polish,russian,schinese,spanish}	2025-09-08 06:00:15	171.06667	79
727130	Between the Stars	{windows}	{english,latam,russian,schinese,spanish}	\N	0	74
729460	Distant Space 2	{windows}	\N	\N	0	80
729720	Zomborg	{windows}	\N	\N	0	51
732240	Spacebourne	{windows}	\N	\N	0	76
733580	SteamVR Media Player	\N	\N	\N	0	\N
736120	Steam Controller Configs - Launchers	{windows,macos,linux}	\N	\N	0	\N
738520	Breathedge	{windows}	{english,french,german,russian,schinese}	\N	0	80
739630	Phasmophobia	{windows}	\N	2021-11-04 02:41:47	2.1833334	94
740240	Snake Eyes Dungeon	{windows}	\N	\N	0	55
740690	Plangman	{windows,macos,linux}	\N	\N	0	95
744350	Steam Chat Images	\N	\N	\N	0	\N
753640	Outer Wilds	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,turkish}	2026-07-30 18:07:21	26.866667	95
753660	AtmaSphere	{windows}	\N	\N	0	79
757910	Away	{windows}	{english}	\N	0	49
758300	Arma 3 Tac-Ops AAR	{windows,macos,linux}	\N	\N	0	86
774181	Rhythm Doctor	{windows,macos,linux}	{brazilian,english,japanese,koreana,latam,polish,portuguese,schinese,tchinese}	2023-07-12 22:27:58	3.3	98
774361	Blasphemous	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish}	2026-02-02 03:44:00	0.8	89
790820	Valkyria Chronicles 4 Complete Edition	{windows}	{english,french,german,italian,japanese,koreana,schinese,spanish,tchinese}	\N	0	86
807210	7th Annual Saxxy Awards	\N	\N	\N	0	\N
813540	Scheming Through The Zombie Apocalypse: The Beginning	{windows,macos}	\N	\N	0	81
833090	Swords of Gurrah	{windows}	\N	\N	0	73
833360	Star Valor	{windows}	{brazilian,english,russian}	2020-10-10 20:12:42	3.05	88
834740	Circle Empires	{windows,macos,linux}	\N	2026-05-01 17:01:17	9.05	89
835960	The Talos Principle 2	{windows}	{brazilian,english,french,german,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish}	2024-03-12 17:19:35	44.116665	94
842780	NavalArt	{windows}	{english}	2021-02-15 21:11:34	0.2	90
858280	Proton 3.7	{macos,linux}	\N	\N	0	\N
858710	Gravity Circuit	{windows,macos,linux}	{dutch,english,french,german,japanese,schinese,spanish,tchinese}	\N	0	91
862740	OneShift	{windows}	{english,french,german,italian,polish,portuguese,russian,schinese,spanish}	\N	0	75
863590	Starcom: Nexus	{windows,linux}	\N	\N	0	90
865360	We Were Here Together	{windows,macos}	{arabic,brazilian,czech,danish,dutch,english,finnish,french,german,italian,japanese,koreana,norwegian,polish,portuguese,russian,schinese,spanish,swedish,tchinese,thai,turkish}	2024-03-21 23:35:01	8.133333	81
866140	Arise: A Simple Story	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,portuguese,russian,schinese,spanish,turkish}	\N	0	91
875860	Dota 2 - Short Film 2018	{""}	\N	\N	0	\N
877910	Time Drifter	{windows}	\N	2019-05-23 02:12:37	0.33333334	86
881100	Noita	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish}	2026-06-15 22:25:15	62.633335	95
891390	SteamPlay 2.0 Manifests	{linux}	\N	\N	0	\N
892970	Valheim	{windows,macos,linux}	\N	2022-03-20 01:57:14	2.7666667	93
897630	Death Fungeon	{windows}	\N	\N	0	74
909320	Ruinarch	{windows}	{english,french,german,indonesian,italian,japanese,latam,polish,russian,schinese,spanish,tchinese,thai,turkish,ukrainian,vietnamese}	2022-09-20 01:57:18	31.933332	62
910830	Rebel Galaxy Outlaw	{windows}	\N	\N	0	63
917150	Godhood	{windows,macos,linux}	\N	2021-01-06 00:15:59	1.8833333	71
932850	Simmiland	{windows,macos}	\N	2020-04-19 15:43:51	0.7	86
934840	FrostRunner	{windows}	\N	\N	0	94
934850	Cyberdrome	{windows}	{english,latam,schinese}	\N	0	87
934860	La Rana	{windows}	\N	\N	0	94
961940	Proton 3.16	{linux}	\N	\N	0	\N
962580	Summer in Mara	{windows}	\N	\N	0	74
963000	Frog Detective 1: The Haunted Island	{windows,macos}	{brazilian,english,french,german,italian,japanese,latam}	\N	0	91
969220	Up in the Air	{windows}	\N	\N	0	78
977720	Starpoint Gemini 3	{windows}	{brazilian,english,french,german,italian,japanese,russian,schinese,spanish,turkish}	\N	0	49
986130	Shadows of Doubt	{windows}	{brazilian,english,french,german,japanese,russian,schinese,spanish,tchinese}	2024-12-28 00:28:30	12.65	82
991260	Borderlands 2 VR	{windows}	{english,french,german,italian,japanese,spanish}	\N	0	52
1016370	Steam Forum Images	\N	\N	\N	0	\N
1973530	Limbus Company	{windows}	\N	\N	0	88
1016920	Unrailed!	{windows,macos,linux}	{english,french,german,italian,japanese,koreana,latam,polish,portuguese,russian,schinese,spanish,tchinese,turkish}	2021-01-20 23:41:08	1.8833333	93
1018130	Castle Break	{windows}	\N	\N	0	84
1020470	Evoland Legendary Edition	{windows,macos,linux}	\N	2020-03-29 14:54:59	63.533333	80
1025440	Fantasy General II	{windows}	{english,french,german,russian,schinese,spanish}	\N	0	80
1037020	ScourgeBringer	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	\N	0	86
1053710	The Red Lantern	{windows}	\N	\N	0	80
1054830	Proton 4.2	{linux}	\N	\N	0	\N
1058020	STAR WARS™ Battlefront (Classic, 2004)	{windows}	\N	2020-10-09 22:47:43	5.9166665	96
1061610	Tenderfoot Tactics	{windows,macos,linux}	{brazilian,english,french,german,latam,russian,schinese}	2022-01-10 23:55:37	6.766667	81
1062070	Tex-Mechs	{windows}	{english,latam,tchinese}	\N	0	90
1067310	Gravitas	{windows}	\N	2019-10-03 02:02:39	6.1833334	97
1067360	Pax Autocratica	{windows}	\N	\N	0	91
1070560	Steam Linux Runtime 1.0 (scout)	{linux}	\N	\N	0	\N
1070910	Are You Ready for Valve Index?	{windows}	\N	\N	0	89
1071870	Biped	{windows}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,tchinese}	2026-07-09 02:57:11	7.5	85
1085510	Garfield Kart - Furious Racing	{windows,macos}	{english,french,german,italian,spanish}	\N	0	87
1086940	Baldur's Gate 3	{windows,macos}	{brazilian,english,french,german,italian,koreana,latam,polish,russian,schinese,spanish,tchinese,turkish,ukrainian}	2024-03-25 16:23:37	88.166664	96
1096530	Solasta: Crown of the Magister	{windows,macos}	{brazilian,english,french,german,russian,schinese}	\N	0	86
1113280	Proton 4.11	{linux}	\N	\N	0	\N
1113560	NieR Replicant ver.1.22474487139...	{windows}	{english,french,german,italian,japanese,koreana,schinese,spanish,tchinese}	2025-01-10 17:43:06	67.933334	88
1128810	RISK: Global Domination	{windows,macos}	\N	2022-12-20 22:00:17	1.1333333	79
1128920	EVERSPACE™ 2	{windows}	{brazilian,czech,english,french,german,italian,japanese,koreana,latam,polish,portuguese,russian,schinese,spanish,tchinese}	\N	0	85
1134700	Wild Terra 2: New Lands	{windows}	{english}	\N	0	52
1142710	Total War: WARHAMMER III	{windows,macos,linux}	{brazilian,czech,english,french,german,italian,koreana,polish,russian,schinese,spanish,tchinese,turkish}	\N	0	71
1144110	Open World Game: the Open World Game	{windows}	\N	\N	0	92
1145350	Hades II	{windows,macos}	{brazilian,english,french,german,greek,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese,turkish,ukrainian}	2026-01-02 17:51:20	5.1833334	95
1145360	Hades	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish}	2025-11-25 01:29:41	94.433334	98
1148350	The Powder Toy	{windows,macos,linux}	\N	\N	0	98
1151640	Horizon Zero Dawn™ Complete Edition	{windows}	{arabic,brazilian,danish,dutch,english,finnish,french,german,italian,japanese,koreana,latam,norwegian,polish,portuguese,russian,schinese,spanish,swedish,tchinese}	2022-10-10 17:06:52	78.48333	87
1161040	Proton BattlEye Runtime	{linux}	\N	\N	0	\N
1161580	Hardspace: Shipbreaker	{windows}	{brazilian,english,french,german,italian,russian,schinese,spanish,tchinese}	2022-01-29 19:29:06	4.266667	89
1162750	Songs of Syx	{windows,macos,linux}	\N	2026-01-08 23:56:26	15	94
1167630	Teardown	{windows}	\N	2026-05-17 00:09:31	117.4	95
1176710	Space Crew: Legendary Edition	{windows,macos,linux}	{brazilian,english,french,german,japanese,koreana,polish,russian,schinese,spanish,tchinese}	\N	0	74
1180660	Tell Me Why	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam}	\N	0	81
1182480	EALink	\N	{english}	\N	0	\N
1196310	Fantasy Grounds VTT	{windows,macos,linux}	\N	\N	0	81
1222730	STAR WARS™: Squadrons	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	2022-09-04 13:35:47	7.85	64
1223150	DSS war party	{windows}	{english,japanese,latam,russian,schinese}	\N	0	93
1233070	Isles of Sea and Sky	{windows}	\N	2026-05-01 23:19:46	17.833334	92
1235260	Steam Controller Configs - Secure Desktop	{windows,macos,linux}	\N	\N	0	\N
1240050	Pendragon	{windows,macos}	\N	2023-06-19 03:29:37	1.9166666	65
1245040	Proton 5.0	{linux}	\N	\N	0	\N
1245430	Golden Light	{windows}	{brazilian}	\N	0	85
1255980	Portal Reloaded	{windows,macos,linux}	\N	2022-10-30 19:45:26	1.9	95
1258040	Super Bernie World	{windows,macos,linux}	\N	\N	0	79
1260520	Patrick's Parabox	{windows,macos,linux}	\N	2024-12-13 18:08:56	13.666667	99
1260590	Hadean Tactics	{windows,macos,linux}	{brazilian,english,french,german,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish}	\N	0	89
1265820	Fights in Tight Spaces	{windows}	{english}	\N	0	89
1269500	Crowalt: Traces of the Lost Colony	{windows}	{brazilian,english,german,latam,russian,schinese,turkish}	\N	0	71
1272160	The Life and Suffering of Sir Brante	{windows}	{english,japanese,russian,schinese}	\N	0	87
1273560	DeathSprint 66	{windows}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,tchinese}	\N	0	82
1275670	Outcore	{windows}	\N	2023-10-12 01:12:48	0.016666668	97
1286480	Fantasy General II: Prologue	{windows}	{english,french,german,russian,schinese,spanish}	2020-07-07 23:28:03	2.3166666	70
1290490	UNBEATABLE {white label}	{windows}	\N	\N	0	96
1299170	Ova Magica	{windows}	{english,french,german,japanese,schinese,spanish}	\N	0	92
1307550	Craftopia	{windows}	{english,japanese,schinese,tchinese}	2020-09-13 17:50:59	5.65	74
1341290	We Were Here Forever	{windows}	\N	2025-05-16 21:43:33	18.516666	90
1354910	Tiny Lands	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,portuguese,russian,schinese,spanish,tchinese}	\N	0	91
1356040	Ampersat	{windows,linux}	\N	\N	0	82
1367980	Battle Jacked	{windows}	\N	2021-12-30 00:59:42	1.7666667	100
1368870	Field of Glory II: Medieval	{windows}	{english,french,german,spanish}	\N	0	76
1369630	ENDER LILIES: Quietus of the Knights	{windows}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,tchinese}	2026-07-17 02:51:38	19.883333	93
1391110	Steam Linux Runtime 2.0 (soldier)	{linux}	\N	\N	0	\N
1402110	Eternights	{windows}	{brazilian,english,french,german,italian,japanese,koreana,schinese,spanish,tchinese}	\N	0	85
1410830	Curse That Magic Cat!	{windows}	{english,french,schinese,tchinese}	\N	0	93
1410840	Crystal Call	{windows}	\N	2023-05-31 22:34:04	0.21666667	92
1410870	Trikaya	{windows}	\N	\N	0	84
1420170	Proton 5.13	{linux}	\N	\N	0	\N
1442360	Don't get lost	{windows,linux}	\N	2023-05-02 23:50:41	0.06666667	78
1448030	Press Any Button	{windows}	\N	2024-09-28 05:05:45	0.6166667	89
1458140	Pacific Drive	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish,ukrainian}	2026-08-10 17:05:04	3.0166667	83
1486630	Intravenous	{windows}	{english,german,koreana,russian,spanish,turkish}	2024-10-19 03:57:53	40.183334	89
1493520	Beat Hazard 3	{windows}	\N	2024-03-21 01:22:04	1.65	82
1493710	Proton Experimental	{linux}	\N	\N	0	\N
1497640	Traitors in Salem	{windows,macos}	\N	\N	0	60
1502660	Untrusted	{windows,linux}	\N	\N	0	82
1507190	Machinika Museum	{windows,macos}	\N	\N	0	92
1507530	Stellar Mess: The Princess Conundrum (Chapter 1)	{windows}	\N	\N	0	71
1510580	Toy Tinker Simulator	{windows}	\N	\N	0	44
1511950	Magellania	{windows}	\N	\N	0	83
1522820	Orcs Must Die! 3	{windows}	{arabic,brazilian,czech,danish,english,finnish,french,german,italian,japanese,koreana,norwegian,polish,portuguese,russian,schinese,spanish,swedish,turkish}	\N	0	85
1532200	Mars First Logistics	{windows}	{brazilian,dutch,english,french,german,italian,japanese,koreana,latam,russian,schinese,spanish}	\N	0	94
1536090	Echoes of the Plum Grove	{windows,macos}	{brazilian,english,french,german,japanese,koreana,schinese,spanish}	\N	0	87
1545990	Deadeye Deepfake Simulacrum	{windows,macos,linux}	\N	2025-12-31 22:13:40	1.6666666	98
1547890	Let's Build a Zoo	{windows}	\N	\N	0	89
1562780	Broilers	{windows}	{english,french,german,italian,russian,spanish}	\N	0	54
1564790	Submachine: Legacy	{windows}	\N	\N	0	97
1578650	Citizen Sleeper	{windows,macos}	{english,french,japanese,schinese}	\N	0	92
1580130	Proton 6.3	{linux}	\N	\N	0	\N
1596730	Dynopunk	{windows}	{english,russian,schinese}	\N	0	92
1599600	PlateUp!	{windows}	{brazilian,english,french,german,japanese,koreana,polish,russian,schinese,spanish,tchinese,turkish}	2022-10-02 17:17:31	4.383333	94
1599660	Sackboy™: A Big Adventure	{windows}	{arabic,brazilian,bulgarian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,romanian,russian,schinese,spanish,swedish,tchinese,thai,turkish,ukrainian,vietnamese}	\N	0	83
1608450	Hellslave	{windows}	{english,french,german,polish,schinese,tchinese}	\N	0	84
1623700	Deiland: Pocket Planet Edition	{windows}	\N	\N	0	69
1628350	Steam Linux Runtime 3.0 (sniper)	{linux}	\N	\N	0	\N
1631470	Critter Cove	{windows}	\N	\N	0	94
1634080	Nocturnal	{windows}	{brazilian,english,french,german,japanese,schinese,spanish,tchinese}	\N	0	94
1635560	Dota 2 - Short Film 2021	\N	\N	\N	0	\N
1646850	SpaceBourne 2	{windows}	\N	\N	0	75
1647770	Ankora: Lost Days	{windows}	\N	\N	0	74
1649080	Two Point Campus	{windows,macos,linux}	{brazilian,english,french,german,italian,koreana,polish,schinese,spanish,tchinese,turkish}	\N	0	87
1659040	HITMAN World of Assassination	{windows,macos}	{brazilian,english,french,german,italian,japanese,polish,russian,schinese,spanish,tchinese}	\N	0	87
1672140	Bot Wars	{windows}	\N	2022-10-30 22:19:35	3.25	86
1676840	For The King II	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese,ukrainian}	\N	0	70
1677310	In Stars And Time	{windows}	{english}	2025-03-31 04:07:33	9.1	96
1687950	Persona 5 Royal	{windows}	{english,french,german,italian,japanese,koreana,schinese,spanish,tchinese}	\N	0	96
1702970	Kibbi Keeper	{windows}	\N	\N	0	83
1702980	AGRYOS: Recovering Eden	{windows}	\N	\N	0	90
1702990	Legend of the Outlaw Mage	{windows}	\N	\N	0	95
1703140	Isle of Jura	{windows,linux}	\N	\N	0	62
1712840	Tiny Tina's Assault on Dragon Keep: A Wonderlands One-shot Adventure	{windows}	{english,french,german,italian,japanese,koreana,spanish,tchinese}	2023-04-28 03:24:06	3.6333334	64
1716750	Ubisoft Connect PC Client	\N	\N	\N	0	\N
1727490	Lost Inside Act 1	{windows}	\N	\N	0	86
1730590	The Entropy Centre	{windows}	{brazilian,english,french,german,italian,japanese,latam,polish,portuguese,russian,schinese,spanish,tchinese}	2024-02-26 02:35:49	10.666667	88
1733060	Ever Seen A Cat?	{windows}	\N	\N	0	97
1741160	Catch Me!	{windows}	\N	\N	0	53
1742020	Idol Showdown	{windows}	\N	\N	0	93
1755300	Smart Factory Tycoon	{windows}	{english}	\N	0	60
1759380	Bandle Tale: A League of Legends Story	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	\N	0	78
1761260	Child of Lothian	{windows}	\N	\N	0	78
1764390	BAD END THEATER	{windows,macos,linux}	{arabic,brazilian,czech,dutch,english,french,german,greek,hungarian,italian,japanese,koreana,latam,polish,romanian,russian,schinese,spanish,swedish,thai,turkish,ukrainian,vietnamese}	2024-07-11 03:38:13	1.8166667	97
1769420	Noble Fates	{windows}	\N	2022-01-08 23:34:41	0.36666667	82
1808490	Robo Maestro	{windows}	\N	2024-08-14 22:36:35	2.2166667	97
1809540	Nine Sols	{windows,macos}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese,ukrainian}	2026-07-29 21:23:41	44.966667	94
1811990	Wildfrost	{windows}	{english,japanese,koreana,schinese,tchinese}	2024-12-30 16:13:12	12.316667	82
1812820	Bitburner	{windows,macos,linux}	\N	\N	0	94
1818750	MultiVersus	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	\N	0	76
1819450	Koa and the Five Pirates of Mara	{windows}	{english,french,german,japanese,koreana,latam,schinese,spanish,tchinese}	\N	0	91
1819460	Mika and The Witch's Mountain	{windows}	\N	\N	0	87
1826330	Proton EasyAntiCheat Runtime	{linux}	\N	\N	0	\N
1850360	Goonect	{windows}	\N	2022-07-08 17:34:40	1.0333333	95
1850510	TRIANGLE STRATEGY	{windows}	{english,french,german,italian,japanese,koreana,schinese,spanish,tchinese}	2023-01-03 17:16:27	33.816666	79
1870300	SOVL	{windows,macos}	\N	\N	0	87
1877380	Steam Cloud - Crash Dumps	\N	\N	\N	0	\N
1887720	Proton 7.0	{linux}	\N	\N	0	\N
1887840	Another Crab's Treasure	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,russian,schinese,tchinese}	\N	0	92
1899670	RGL/SC	\N	\N	\N	0	\N
1902490	Aperture Desk Job	{windows,linux}	\N	2022-09-02 23:20:11	0.56666666	94
1903340	Clair Obscur: Expedition 33	{windows}	{arabic,brazilian,czech,english,french,german,indonesian,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese,thai,turkish,ukrainian,vietnamese}	\N	0	95
1911390	Knightfall: A Daring Journey	{windows}	\N	2022-04-02 13:16:07	0.18333334	89
1922290	Steam Deck Advertising	\N	\N	\N	0	\N
1937700	Gabriel's Auditory Playground	{windows}	\N	\N	0	80
1940340	Darkest Dungeon® II	{windows,macos}	{brazilian,czech,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,ukrainian}	\N	0	74
1951230	Pizza Possum	{windows}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,ukrainian}	\N	0	93
1966420	Harmony: The Fall of Reverie	{windows}	{english,french,german,spanish}	2026-02-01 02:47:14	7.55	72
1972710	Ever Seen A Cat? 2	{windows}	\N	\N	0	96
1977700	BNET Key	\N	\N	\N	0	\N
1989270	Slay the Princess — The Pristine Cut	{windows,macos,linux}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	2024-10-13 04:46:07	7.35	96
1990740	Barro GT	{windows}	\N	\N	0	70
1996500	The Purge Dilemma	{windows}	\N	\N	0	85
2015240	Dwarven Realms	{windows}	{brazilian,english,french,german,koreana,russian,schinese,spanish}	\N	0	81
2016460	Tales of the Shire: A The Lord of The Rings™ Game	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,schinese,spanish,tchinese,turkish}	\N	0	81
2019300	Dokimon	{windows}	\N	\N	0	74
2021910	FPS Chess	{windows,linux}	\N	\N	0	84
2053530	DualSense Firmware Manifest	\N	\N	\N	0	\N
2068520	Banana Hell: Mountain of Madness	{windows}	\N	\N	0	66
2071500	Islands of Insight	{windows}	\N	2024-07-26 17:10:43	0.38333333	71
2083160	Disfigure	{windows}	\N	\N	0	97
2084930	Ever Seen A Cat? 3	{windows}	\N	\N	0	96
2093940	vivid/stasis	{windows}	\N	2024-06-14 15:35:40	0.31666666	93
2134320	ENA: Dream BBQ	{windows,macos,linux}	\N	\N	0	98
2142680	Kiki	{windows}	\N	\N	0	37
2142840	Light of Alariya	{windows}	{english}	\N	0	71
2142850	Conjury Revell	{windows}	\N	2023-05-31 22:15:45	0.33333334	91
2149010	Little Nightmares Enhanced Edition	{windows}	{arabic,brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,swedish,tchinese}	\N	0	93
2161050	Boti: Byteland Overclocked	{windows}	{brazilian,english,german,latam,polish,schinese,tchinese}	\N	0	68
2176900	Fablecraft	{windows,macos}	\N	\N	0	75
2180100	Proton Hotfix	{linux}	\N	\N	0	\N
2184770	Broken Lens	{windows,macos,linux}	{english}	\N	0	89
2212330	Your Only Move Is HUSTLE	{windows,linux}	\N	2023-11-22 01:44:11	11.533334	96
2230260	Proton Next	{linux}	\N	\N	0	\N
2272850	Love Birds	{windows}	\N	\N	0	82
2296990	We Were Here Expeditions: The FriendShip	{windows}	{arabic,brazilian,czech,danish,dutch,english,finnish,french,german,italian,japanese,koreana,norwegian,polish,portuguese,russian,schinese,spanish,swedish,tchinese,thai,turkish}	2023-11-24 04:14:21	4.0333333	90
2303350	Sticky Business	{windows,macos}	{brazilian,english,french,german,japanese,koreana,schinese,spanish,tchinese}	\N	0	93
2304130	Grounded Sim: Steam Edition	{windows}	\N	\N	0	83
2339580	Knightmares	{windows}	\N	\N	0	85
2348590	Proton 8.0	{linux}	\N	\N	0	\N
2353760	Landfall Archives	{windows}	\N	\N	0	94
2371090	Steam Game Notes	\N	\N	\N	0	\N
2373630	Moonring	{windows,macos}	\N	\N	0	95
2379780	Balatro	{windows,macos}	{brazilian,dutch,english,french,german,indonesian,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese}	2025-02-21 20:53:17	0.38333333	97
2400510	Dungeons & Degenerate Gamblers	{windows,macos,linux}	\N	2024-12-22 04:46:50	6.0666666	81
2413160	Symphony of Souls	{windows}	\N	\N	0	93
2420110	Horizon Forbidden West™ Complete Edition	{windows}	{arabic,brazilian,czech,danish,dutch,english,finnish,french,german,greek,hungarian,italian,japanese,koreana,latam,norwegian,polish,portuguese,russian,schinese,spanish,swedish,tchinese,thai,turkish}	2026-05-21 17:56:44	27.883333	88
2420510	HoloCure - Save the Fans!	{windows}	{english}	2024-11-25 04:20:20	2.7666667	98
2433950	Fall of the stick knights	{windows}	\N	\N	0	83
2455920	Mimic Logic	{windows}	\N	2026-04-13 21:39:54	2.1	97
2457890	DRACOMATON	{windows,macos}	\N	\N	0	90
2459280	Ecstasy / Light / Inertia	{windows}	\N	\N	0	72
2459610	The Argument Solver	{windows}	\N	\N	0	83
2477650	Write Warz	{windows,macos}	\N	\N	0	79
2485180	Travellin Cats in Georgia	{windows}	\N	\N	0	92
2495130	Pixelpusher	{windows}	\N	\N	0	88
2497390	Viking Hiking	{windows}	\N	\N	0	85
2498570	Canvas of Kings	{windows,macos,linux}	\N	2025-04-12 20:16:07	8.133333	93
2507640	Pyroworks	{windows}	{dutch,english,german,polish,schinese}	\N	0	92
2512920	Garlic Builder	{windows}	{english,japanese,schinese}	\N	0	93
2528820	A Step From Insanity	{windows,linux}	\N	\N	0	86
2543510	GUNTOUCHABLES	{windows}	{english,french,german,japanese,russian,schinese,spanish}	\N	0	84
2547140	Undercroft Warriors	{windows}	\N	\N	0	77
2555760	Century of Anticipation	{windows,macos,linux}	{brazilian,english,schinese}	\N	0	94
2560120	Roles & Dice	{windows}	\N	2024-02-11 22:09:21	0.16666667	82
2560240	Biped 2	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,portuguese,russian,schinese,spanish,tchinese}	\N	0	64
2561090	Stellar Bewitching (Remastered)	{windows}	\N	\N	0	95
2570630	20 Small Mazes	{windows,macos}	\N	2024-03-03 02:40:40	0.85	98
2571170	Tiny Balls	{windows}	\N	\N	0	87
2598490	ColorCoordination	{windows,linux}	{english,latam,spanish}	\N	0	97
2608270	Intravenous 2	{windows}	{brazilian,english,french,german,japanese,koreana,polish,portuguese,russian,schinese,spanish,tchinese,turkish}	2025-01-10 22:48:10	1.4	94
2642330	Party PooperZ	{windows}	\N	\N	0	90
2653240	Knight's Path: The Tournament	{windows}	{english}	\N	0	77
2672290	Free Chess	{windows}	\N	\N	0	77
2676230	FiveM	{windows}	\N	\N	0	92
2679460	Metaphor: ReFantazio	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,russian,schinese,spanish,tchinese}	\N	0	89
2679690	Age of Advent	{windows}	\N	\N	0	95
2684130	Gravity Lab	{windows}	\N	\N	0	62
2689460	Strange Pong	{windows,linux}	\N	\N	0	97
2694420	KILL KNIGHT	{windows}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese}	\N	0	93
2704280	Fractured Horizon	{windows}	\N	\N	0	96
2707360	Atan	{windows}	\N	\N	0	92
2707390	Sicaria	{windows}	\N	\N	0	80
2709570	Supermarket Together	{windows}	\N	\N	0	94
2719150	Holo X Break	{windows}	{brazilian,english,german,indonesian,japanese,koreana,latam,russian,schinese,tchinese}	\N	0	86
2730270	Sputnika Game	{windows,linux}	{english}	\N	0	89
2734920	Finding Cinderella	{windows}	\N	\N	0	89
2739630	of the Devil	{windows,macos}	\N	\N	0	99
2740090	Oil Strike '75	{windows}	\N	\N	0	95
2747770	Wednesdays	{windows,macos}	\N	\N	0	96
2748400	Elemental Engagements	{windows}	\N	\N	0	85
2752710	WHAT THE PAK?!	{windows}	\N	\N	0	59
2752930	Beyond the Breach	{windows}	\N	\N	0	80
2792960	METAL BEANS	{windows}	\N	\N	0	92
2796010	Party Club	{windows,macos}	{arabic,brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,tchinese,thai,turkish}	\N	0	71
2805210	Space Hat	{windows}	\N	\N	0	91
2805730	Proton 9.0	{linux}	\N	\N	0	\N
2807290	Cardboard Chronicles	{windows}	\N	\N	0	95
2810090	Conversation With A Rock	{windows}	\N	\N	0	87
2815770	Evostrike	{windows}	\N	\N	0	96
2816580	Deck of Delirium	{windows}	\N	\N	0	86
2828500	The Jackbox Megapicker	{windows,macos,linux}	\N	\N	0	79
2828890	VGA Planets Nu	{windows}	\N	\N	0	83
2831340	Rabbit Hole	{windows}	\N	2024-06-14 15:53:47	1.2833333	90
2835590	8AM	{windows}	\N	\N	0	56
2839600	Dungeon Full Dive: Player Edition	{windows}	\N	\N	0	50
2853590	Void War	{windows}	\N	\N	0	94
2861560	Lemonade Apocalypse: First Squeeze	{windows}	\N	\N	0	95
2862670	Playback Loop	{windows}	\N	\N	0	94
2866410	OxRox	{windows,macos,linux}	\N	\N	0	91
2876980	Syke	{windows}	\N	\N	0	84
2881650	Content Warning	{windows}	{brazilian,english,french,german,italian,japanese,koreana,russian,schinese,spanish,swedish,tchinese,ukrainian}	2024-10-15 23:50:25	4.766667	93
2891770	Tarlis World	{windows}	\N	\N	0	84
2899450	HOLOSAGA: Invasion of the HoloX	{windows}	{english,japanese,koreana}	\N	0	89
2901040	Ivorfall	{windows}	\N	\N	0	96
2901550	Arcanists	{windows,macos,linux}	\N	\N	0	84
2905170	Magic Archery	{windows}	\N	\N	0	98
2905180	Shade Silver	{windows}	\N	\N	0	53
2921380	Caribbean Crashers	{windows}	\N	\N	0	72
2937280	ChronoClone	{windows}	\N	\N	0	72
2942750	FINDit	{windows,macos,linux}	\N	\N	0	58
2952470	Rat Quest	{windows}	\N	\N	0	86
2952590	Siren's Call: Escape Velocity - Prologue	{windows}	\N	\N	0	94
2955840	Kitchen Wars	{windows}	\N	\N	0	72
2968900	SDIES	{windows,macos}	\N	\N	0	90
2969320	Thunder Age	{windows}	\N	\N	0	60
2972870	Red Ruins: VR vs. PC	{windows}	\N	\N	0	47
2973240	Above	{windows}	\N	\N	0	87
2973950	DeafBlind	{windows}	\N	\N	0	86
2974290	Memento Mori	{windows}	\N	\N	0	81
2975950	Solasta II	{windows}	\N	\N	0	75
2979950	Limits of intelligence	{windows}	\N	\N	0	86
2989390	Puzzle Garden	{windows}	\N	\N	0	87
2999540	Pixelitos - Spritle Royale	{windows}	\N	\N	0	68
3005180	Rotosaurus Adventure	{windows}	\N	\N	0	97
3006280	Sheepherds!	{windows}	{brazilian,english,french,german,japanese,koreana,russian,schinese,spanish,tchinese}	\N	0	98
3015650	Chrono	{windows,linux}	\N	\N	0	100
4690330	Legacy Steam Runtime	{linux}	\N	\N	0	\N
3017580	Paragnosia	{windows,linux}	{english,french,german,japanese,koreana,russian,schinese}	\N	0	90
3024410	astragali	{windows,linux}	\N	\N	0	97
3028500	Cakey's Twisted Bakery	{windows}	\N	\N	0	68
3029110	Lepton	{linux}	\N	\N	0	\N
3032020	Cast & Spell	{windows}	\N	\N	0	65
3035300	MarbleGP	{windows}	\N	\N	0	85
3043620	Steam Frame ARM64 Compat List	\N	\N	\N	0	\N
3056640	I Have More Hours Than You	{windows}	\N	\N	0	81
3062930	Unplagued	{windows}	\N	\N	0	31
3081840	Chrono Gear: Warden of Time	{windows,linux}	\N	2026-01-09 17:39:29	4.6666665	98
3086180	Proton Voice Files	{linux}	\N	\N	0	\N
3096730	REM: The Prologue	{windows}	\N	\N	0	75
3103420	Attrax	{windows}	\N	2026-07-03 02:06:41	1.75	84
3105100	SCP: CARDTAINMENT BREACH	{windows}	\N	\N	0	92
3127680	FEX	{linux}	\N	\N	0	\N
3143970	Protostar Twilight	{windows}	\N	\N	0	100
3145370	Muffles' Life Sentence	{windows}	\N	\N	0	96
3157090	Basis Labs	{windows}	\N	\N	0	94
3164390	Sarpedon	{windows}	\N	\N	0	93
3174280	Dusty	{windows}	\N	\N	0	77
3185140	Submerged Mystery: Takodachi	{windows}	\N	\N	0	93
3239640	A Dual Ascent	{windows}	\N	\N	0	94
3241660	R.E.P.O.	{windows}	\N	2026-07-31 19:56:49	39.616665	96
3249100	Virtual Interactive Fireplace	{windows}	\N	2026-01-25 20:14:28	4.45	92
3249180	Traveller's Hymn	{windows}	\N	\N	0	93
3249540	Fling with a Tiefling	{windows,macos,linux}	\N	\N	0	92
3274300	Awaria	{windows}	\N	\N	0	96
3290090	Absolution	{windows}	\N	\N	0	70
3301060	Desktop Mate	{windows,macos}	\N	\N	0	67
3304030	Ika's Odyssey	{windows}	\N	\N	0	86
3304830	OUTSIDE	{windows}	\N	\N	0	95
3312020	Lost in Anomaly	{windows}	\N	\N	0	63
3328410	Slumbering Feline	{windows,linux}	\N	\N	0	73
3340990	EA APP Installer	{windows}	\N	\N	0	\N
3349850	Balantica	{windows}	{english,japanese,koreana,schinese}	\N	0	92
3359690	1-Bit Explorer	{windows}	\N	\N	0	93
3363840	Hangman	{windows}	\N	\N	0	80
3417820	Kill the Twister	{windows}	\N	\N	0	90
3426490	End Transmission?	{windows}	\N	\N	0	84
3433050	Fireplace Simulator	{windows}	\N	\N	0	82
3450750	A Whole Wolfrush	{windows}	\N	\N	0	95
3463050	Dreams of Aether	{windows}	{english}	\N	0	96
3469820	Cipheur	{windows,macos,linux}	\N	\N	0	82
3476180	Chlorofell	{windows}	\N	\N	0	85
3500660	Shifter	{windows,macos}	\N	\N	0	91
3508060	shutterbuds	{windows}	\N	\N	0	38
3527290	PEAK	{windows}	{brazilian,english,french,german,italian,japanese,koreana,latam,polish,russian,schinese,spanish,tchinese,turkish,ukrainian}	2025-12-15 03:19:16	16.95	94
3568810	LiveTale	{windows,macos}	\N	\N	0	\N
3572440	Just the Boss Fights	{windows}	\N	\N	0	92
3584190	Three Sisters	{windows}	\N	\N	0	68
3585630	this game will end in 205 clicks.	{windows,macos,linux}	\N	\N	0	96
3637180	guraQuest	{windows}	\N	\N	0	94
3643910	GOO-B3-R	{windows}	\N	\N	0	74
3658110	Proton 10.0	{linux}	\N	\N	0	\N
3823680	Maze	{windows}	\N	\N	0	100
3831350	Kaelaverse: Pemascape	{windows}	\N	\N	0	98
3832630	Wheelchair Wizards	{windows,macos}	\N	\N	0	97
3874440	Wires And Whiskers	{windows}	\N	\N	0	94
3875840	Pigeon Coo-lette	{windows,macos}	\N	\N	0	95
3893180	EA Javelin Anticheat Installer	{windows}	\N	\N	0	\N
3949040	RV There Yet?	{windows}	\N	2026-05-18 05:45:30	16.3	90
3997670	{Don't} Let Go	{windows}	\N	\N	0	66
4033120	emerald	{windows,macos,linux}	\N	\N	0	96
4051150	Chronigma	{windows,macos}	\N	\N	0	99
4183110	Steam Linux Runtime 4.0	{linux}	\N	\N	0	\N
4185400	Steam Linux Runtime 4.0 - Arm64	{linux}	\N	\N	0	\N
4196120	The Name I Wear 	{windows}	{english}	\N	0	96
4254360	Cellchemist	{windows}	\N	\N	0	88
4282500	hololive Dreams	{windows}	\N	2026-07-23 03:19:11	1.0833334	63
4304270	Lightsaver	{windows,macos}	\N	\N	0	92
4314560	Cartapli : Fold Quest	{windows}	{english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese,thai,turkish}	\N	0	98
4333400	RedM	{windows}	\N	\N	0	\N
4380490	Cat Mail Co.	{windows,macos}	{brazilian,english,french,german,italian,japanese,koreana,polish,russian,schinese,spanish,tchinese,ukrainian}	\N	0	92
4427310	Proton Experimental (ARM64)	{linux}	\N	\N	0	\N
4539570	OVR Space Dragger	{windows}	\N	2026-07-16 04:46:13	6.8	80
4628710	Proton 11.0	{linux}	\N	\N	0	\N
4628740	Proton 11.0 (ARM64)	{linux}	\N	\N	0	\N
4759400	Atelier's Key	{windows}	\N	\N	0	77
4862110	Proton Contrib	{linux}	\N	\N	0	\N
\.


--
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.genre (gn_id, gn_name) FROM stdin;
9	Strategy
19	Action
21	Adventure
84	Design & Illustration
87	Utilities
113	Free to Play
122	RPG
128	Massively Multiplayer
492	Indie
493	Early Access
597	Casual
599	Simulation
699	Racing
701	Sports
784	Video Production
809	Photo Editing
872	Animation & Modeling
1027	Audio Production
1036	Education
1038	Web Publishing
1445	Software Training
1616	Trains
1621	Music
1625	Platformer
1628	Metroidvania
1638	Dog
1643	Building
1644	Driving
1645	Tower Defense
1646	Hack and Slash
1647	Western
1649	GameMaker
1651	Satire
1654	Relaxing
1659	Zombies
1662	Survival
1663	FPS
1664	Puzzle
1665	Match 3
1666	Card Game
1667	Horror
1669	Moddable
1670	4X
1671	Superhero
1673	Aliens
1674	Typing
1676	RTS
1677	Turn-Based
1678	War
1680	Heist
1681	Pirates
1684	Fantasy
1685	Co-op
1687	Stealth
1688	Ninja
1693	Classic
1695	Open World
1697	Third Person
1698	Point & Click
1702	Crafting
1708	Tactical
1710	Surreal
1714	Psychedelic
1716	Roguelike
1717	Hex Grid
1718	MOBA
1719	Comedy
1720	Dungeon Crawler
1721	Psychological Horror
1723	Action RTS
1730	Sokoban
1732	Voxel
1733	Unforgiving
1734	Fast-Paced
1736	LEGO
1738	Hidden Object
1741	Turn-Based Strategy
1742	Story Rich
1743	Fighting
1746	Basketball
1751	Comic Book
1752	Rhythm
1753	Skateboarding
1754	MMORPG
1755	Space
1756	Great Soundtrack
1759	Perma Death
1770	Board Game
1773	Arcade
1774	Shooter
1775	PvP
1777	Steampunk
3796	Based On A Novel
3798	Side Scroller
3799	Visual Novel
3810	Sandbox
3813	Real Time Tactics
3814	Third-Person Shooter
3834	Exploration
3835	Post-apocalyptic
3839	First-Person
3841	Local Co-Op
3843	Online Co-Op
3854	Lore-Rich
3859	Multiplayer
3871	2D
3877	Precision Platformer
3878	Competitive
3916	Old School
3920	Cooking
3934	Immersive
3942	Sci-fi
3952	Gothic
3954	Rail Shooter
3955	Character Action Game
3959	Roguelite
3964	Pixel Graphics
3965	Epic
3968	Physics
3978	Survival Horror
3987	Historical
3993	Combat
4004	Retro
4018	Vampire
4026	Difficult
4036	Parkour
4046	Dragons
4057	Magic
4064	Thriller
4085	Anime
4094	Minimalist
4102	Combat Racing
4106	Action-Adventure
4115	Cyberpunk
4136	Funny
4137	Transhumanism
4145	Cinematic
4150	World War II
4155	Class-Based
4158	Beat 'em up
4161	Real-Time
4162	Kids
4166	Atmospheric
4168	Military
4172	Medieval
4175	Realistic
4182	Singleplayer
4184	Chess
4190	Addictive
4191	3D
4195	Cartoony
4202	Trading
4231	Action RPG
4234	Short
4236	Loot
4242	Episodic
4252	Stylized
4255	Shoot 'Em Up
4291	Spaceships
4295	Futuristic
4305	Colorful
4325	Turn-Based Combat
4328	City Builder
4342	Dark
4345	Gore
4364	Grand Strategy
4376	Assassin
4400	Abstract
4434	JRPG
4474	CRPG
4486	Choose Your Own Adventure
4508	Co-op Campaign
4520	Farming
4559	Quick-Time Events
4562	Cartoon
4598	Alternate History
4604	Dark Fantasy
4608	Swordplay
4637	Top-Down Shooter
4667	Violent
4684	Wargame
4695	Economy
4700	Movie
4711	Replay Value
4726	Cute
4736	2D Fighter
4747	Character Customization
4754	Politics
4758	Twin Stick Shooter
4777	Spectacle fighter
4791	Top-Down
4821	Mechs
4835	6DOF
4840	4 Player Local
4845	Capitalism
4853	Political
4878	Parody 
4885	Bullet Hell
4947	Romance
4975	2.5D
4994	Naval Combat
5030	Dystopian 
5055	eSports
5094	Narration
5125	Procedural Generation
5153	Kickstarter
5154	Score Attack
5160	Dinosaurs
5179	Cold War
5186	Psychological
5228	Blood
5230	Sequel
5300	God Game
5310	Games Workshop
5348	Mod
5350	Family Friendly
5363	Destruction
5372	Conspiracy
5379	2D Platformer
5382	World War I
5390	Time Attack
5395	3D Platformer
5407	Benchmark
5411	Beautiful
5432	Programming
5502	Hacking
5537	Puzzle Platformer
5547	Arena Shooter
5577	RPGMaker
5608	Emotional
5611	Mature
5613	Detective
5652	Collectathon
5673	Modern
5708	Remake
5711	Team-Based
5716	Mystery
5727	Baseball
5752	Robots
5765	Gun Customization
5794	Science
5796	Bullet Time
5851	Isometric
5900	Walking Simulator
5914	Tennis
5923	Dark Humor
5941	Reboot
5981	Mining
5984	Drama
6041	Horses
6052	Noir
6129	Logic
6214	Birds
6276	Inventory Management
6310	Diplomacy
6378	Crime
6426	Choices Matter
6506	3D Fighter
6621	Pinball
6625	Time Manipulation
6650	Nudity
6691	1990's
6702	Mars
6730	PvE
6815	Hand-drawn
6869	Nonlinear
6910	Naval
6915	Martial Arts
6948	Rome
6971	Multiple Endings
7038	Golf
7107	Real-Time with Pause
7108	Party
7113	Crowdfunded
7178	Party Game
7208	Female Protagonist
7250	Linear
7309	Skiing
7328	Bowling
7332	Base Building
7368	Local Multiplayer
7423	Sniper
7432	Lovecraftian
7478	Illuminati
7481	Controller
7556	Dice
7569	Grid-Based Movement
7622	Offroad
7702	Narrative
7743	1980s
7782	Cult Classic
7918	Dwarf
7926	Artificial Intelligence
7948	Soundtrack
8013	Software
8075	TrackIR
8093	Minigames
8122	Level Editor
8253	Music-Based Procedural Generation
8369	Investigation
8461	Well-Written
8666	Runner
8945	Resource Management
9130	Hentai
9157	Underwater
9204	Immersive Sim
9271	Trading Card Game
9541	Demons
9551	Dating Sim
9564	Hunting
9592	Dynamic Narration
9803	Snow
9994	Experience
10235	Life Sim
10383	Transportation
10397	Memes
10437	Trivia
10679	Time Travel
10695	Party-Based RPG
10808	Supernatural
10816	Split Screen
11014	Interactive Fiction
11095	Boss Rush
11104	Vehicular Combat
11123	Mouse only
11333	Villain Protagonist
11634	Vikings
12057	Tutorial
12095	Sexual Content
12190	Boxing
12286	Warhammer 40K
12472	Management
13070	Solitaire
13190	America
13276	Tanks
13382	Archery
13577	Sailing
13782	Experimental
13906	Game Development
14139	Turn-Based Tactics
14153	Dungeons & Dragons
14720	Nostalgia
14906	Intentionally Awkward Controls
15045	Flight
15172	Conversation
15277	Philosophical
15339	Documentary
15564	Fishing
15868	Motocross
15954	Silent Protagonist
16094	Mythology
16250	Gambling
16598	Space Sim
16689	Time Management
17015	Werewolves
17305	Strategy RPG
17337	Lemmings
17389	Tabletop
17770	Asynchronous Multiplayer
17894	Cats
17927	Pool
18594	FMV
19568	Cycling
19780	Submarine
19995	Dark Comedy
21006	Underground
21725	Tactical RPG
21978	VR
22602	Agriculture
22955	Mini Golf
24003	Word Game
24904	NSFW
25085	Touch-Friendly
26921	Political Sim
27758	Voice Control
28444	Snowboarding
29363	3D Vision
29482	Souls-like
29855	Ambient
30358	Nature
30927	Fox
31275	Text-Based
31579	Otome
32322	Deckbuilding
33572	Mahjong
35079	Job Simulator
37799	Combat Flight Simulator
40500	Sexual Themes
42089	Jump Scare
42329	Coding
42804	Action Roguelike
44868	LGBTQ+
47827	Wrestling
49213	Rugby
51306	Foreign
56690	On-Rails Shooter
61357	Electronic Music
71389	Spelling
87918	Farming Sim
91114	Shop Keeper
92092	Jet
96359	Skating
97376	Cozy
102530	Elf
117648	8-bit Music
123332	Bikes
129761	ATV
143739	Electronic
150626	Gaming
158638	Cricket
176733	Tile-Matching
176981	Battle Royale
180368	Faith
189941	Instrumental Music
198631	Mystery Dungeon
198913	Motorbike
220585	Colony Sim
233824	Feature Film
252854	BMX
255534	Automation
323922	Musou
324176	Hockey
337964	Rock Music
348922	Steam Machine
353880	Looter Shooter
363767	Snooker
379975	Clicker
454187	Traditional Roguelike
552282	Wholesome
603297	Hardware
615955	Idler
620519	Hero Shooter
745697	Social Deduction
769306	Escape Room
776177	360 Video
791774	Card Battler
847164	Volleyball
856791	Asymmetric VR
916648	Creature Collector
922563	Roguevania
1023537	Boomer Shooter
1084988	Auto Battler
1091588	Roguelike Deckbuilder
1100686	Outbreak Sim
1100687	Automobile Sim
1100688	Medical Sim
1100689	Open World Survival Craft
1199779	Extraction Shooter
1220528	Hobby Sim
1254546	Football (Soccer)
1254552	Football (American)
1637	Dogs
1776	Espionage
4535	Dwarves
4852	Billiards
6054	Elves
6835	Poker
9626	Animals
10617	Samurai
12686	Vampires
20486	Wolves
21635	Language Learning
23491	Cleaning
25959	Wuxia
37376	Falling Blocks
42152	Dialogue Heavy
46348	Zoo
52406	Cult
97070	Assassins
507423	Foxes
560542	Incremental
723991	Bullet Heaven
760247	Xianxia
889937	Decorating
1239876	Organizing
1320952	Desktop Companion
1352486	Capybaras
\.


--
-- Data for Name: genrefor; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.genrefor (gf_id, gf_gid) FROM stdin;
19	20
1663	20
3916	20
1685	20
3878	20
1734	20
4004	20
3843	20
4667	20
4136	20
5348	20
5708	20
3859	20
1693	20
1774	20
620519	20
5711	20
4155	20
3839	20
1663	50
19	50
4168	50
4166	50
1742	50
15954	50
1756	50
4345	50
1664	50
4004	50
1669	50
1685	50
1693	50
3942	50
4182	50
1774	50
3839	50
1673	50
6691	50
1663	70
1693	70
15954	70
1742	70
4166	70
4345	70
4004	70
1669	70
21	70
4106	70
4026	70
1775	70
6691	70
3942	70
3859	70
4182	70
1774	70
19	70
3839	70
1663	130
19	130
6691	130
4234	130
4166	130
15954	130
1742	130
1664	130
4004	130
1669	130
1756	130
4667	130
3942	130
4182	130
1774	130
1673	130
1693	130
3839	130
1659	130
1663	220
19	220
4166	220
15954	220
1659	220
3968	220
1756	220
1673	220
1667	220
3859	220
1664	220
1669	220
3942	220
1693	220
4182	220
1742	220
1774	220
3839	220
21	220
1663	280
19	280
1742	280
21	280
5708	280
4166	280
15954	280
3859	280
1667	280
1756	280
1669	280
4345	280
1693	280
3942	280
4182	280
3839	280
1774	280
1673	280
6691	280
19	320
1663	320
3916	320
1775	320
5547	320
1669	320
4166	320
21	320
1756	320
4182	320
4667	320
5348	320
3859	320
1774	320
3839	320
3942	320
3968	320
3878	320
4136	320
19	360
1663	360
1734	360
3878	360
4166	360
4182	360
1667	360
4345	360
4004	360
5547	360
3859	360
1774	360
3942	360
3839	360
1693	360
5708	360
4667	360
1664	400
5537	400
19	400
1693	400
1742	400
1625	400
5794	400
4166	400
5923	400
4234	400
1663	400
21	400
3839	400
5395	400
4182	400
3942	400
1719	400
7208	400
3968	400
113	440
620519	440
3843	440
3878	440
4195	440
4202	440
1685	440
1719	440
5752	440
1708	440
4562	440
1702	440
3859	440
1663	440
1774	440
19	440
4155	440
4136	440
5711	440
113	570
1718	570
4026	570
1685	570
1676	570
122	570
1645	570
1684	570
4747	570
4711	570
4231	570
599	570
3859	570
9	570
5055	570
5711	570
3878	570
19	570
3843	570
4182	620
1625	620
4106	620
1685	620
19	620
1663	620
3968	620
3942	620
8122	620
5794	620
1719	620
4166	620
1664	620
3839	620
5923	620
1742	620
5537	620
4136	620
7208	620
4150	1200
19	1200
599	1200
3987	1200
5711	1200
1693	1200
4166	1200
9	1200
4667	1200
3839	1200
13276	1200
1662	1200
1663	1200
4175	1200
3859	1200
4182	1200
1774	1200
1678	1200
1708	1200
1663	1250
1659	1250
1774	1250
5711	1250
3839	1250
3978	1250
1669	1250
4182	1250
5796	1250
4155	1250
4191	1250
19995	1250
1685	1250
1662	1250
1667	1250
19	1250
3859	1250
3843	1250
4667	1250
872	1840
784	1840
4747	1840
10397	1840
3978	1840
4191	1840
4085	1840
1756	1840
5350	1840
29482	1840
9130	1840
4345	1840
113	1840
8013	1840
4026	1840
3810	1840
4136	1840
1719	1840
4182	1840
1663	6000
19	6000
1755	6000
4166	6000
3965	6000
5711	6000
21	6000
1678	6000
1685	6000
9	6000
4342	6000
4295	6000
1708	6000
3942	6000
4182	6000
1774	6000
3839	6000
1693	6000
3859	6000
19	6020
3942	6020
21	6020
1774	6020
3839	6020
122	6020
3814	6020
1756	6020
1646	6020
1743	6020
7208	6020
1742	6020
1697	6020
3859	6020
1693	6020
4182	6020
4608	6020
4747	6020
1669	6020
19	6030
1693	6030
3814	6030
3839	6030
1756	6030
4608	6030
1755	6030
4166	6030
1669	6030
1646	6030
122	6030
3942	6030
1663	6030
3859	6030
1697	6030
4182	6030
1774	6030
1742	6030
19	6060
3859	6060
1669	6060
1697	6060
4168	6060
1685	6060
1708	6060
1756	6060
9	6060
21	6060
4190	6060
3965	6060
1774	6060
1693	6060
3814	6060
3942	6060
1755	6060
1663	6060
3839	6060
492	6100
597	6100
9	6100
113	6100
1664	6100
4182	6100
1741	8930
9	8930
4711	8930
1685	8930
4695	8930
1708	8930
6310	8930
1669	8930
599	8930
1693	8930
1756	8930
25085	8930
1677	8930
3859	8930
3987	8930
1670	8930
4190	8930
4182	8930
1717	8930
1664	11330
597	11330
492	11330
3968	11330
4182	11330
9	11330
4166	11330
122	18000
21	18000
1719	18000
4136	18000
4182	18000
122	18020
21	18020
1719	18020
4182	18020
4136	18020
4364	25800
9	25800
1676	25800
1678	25800
1685	25800
4598	25800
4172	25800
1670	25800
6129	25800
1756	25800
1669	25800
3987	25800
26921	25800
7107	25800
3810	25800
599	25800
4182	25800
3859	25800
19	32350
599	32350
1755	32350
3942	32350
4182	32350
15045	32350
122	32370
1742	32370
19	32370
1755	32370
3834	32370
1684	32370
4166	32370
1677	32370
1756	32370
1669	32370
7208	32370
1695	32370
3942	32370
4182	32370
1693	32370
21	32370
10695	32370
7107	32370
6426	32370
19	32380
1663	32380
21	32380
1756	32380
18594	32380
4004	32380
6691	32380
1023537	32380
3942	32380
1693	32380
1697	32380
4182	32380
3839	32380
1774	32380
3859	32380
19	32390
1663	32390
3859	32390
4004	32390
6691	32390
1756	32390
1023537	32390
3942	32390
4182	32390
1774	32390
1697	32390
1693	32390
3839	32390
7208	32390
1663	32400
19	32400
21	32400
3964	32400
1023537	32400
1755	32400
1756	32400
14720	32400
4975	32400
4166	32400
1693	32400
3942	32400
1774	32400
4004	32400
3839	32400
4182	32400
3916	32400
19	32420
4182	32420
3942	32420
1685	32420
3859	32420
3841	32420
5395	32420
1755	32420
1625	32420
19	32430
1646	32430
4158	32430
1755	32430
1625	32430
6971	32430
1693	32430
122	32430
4026	32430
3859	32430
3968	32430
11333	32430
4182	32430
1697	32430
3942	32430
21	32430
1742	32430
7481	32430
4559	32430
9	32470
1676	32470
19	32470
1693	32470
4364	32470
1756	32470
599	32470
1670	32470
1685	32470
21	32470
4166	32470
3965	32470
1755	32470
3942	32470
3859	32470
4182	32470
1669	32470
5348	32470
1708	32470
19	32500
1646	32500
122	32500
4026	32500
4166	32500
3968	32500
4182	32500
1697	32500
3942	32500
21	32500
7481	32500
1742	32500
1684	32500
9	33570
599	33570
1693	33570
4172	33570
4328	33570
4202	33570
4695	33570
12472	33570
3987	33570
122	33570
3859	33570
6910	33570
19	35140
1687	35140
4166	35140
1742	35140
4106	35140
1743	35140
7481	35140
1628	35140
1664	35140
1667	35140
4342	35140
1693	35140
1697	35140
1671	35140
21	35140
4182	35140
1695	35140
4158	35140
5613	35140
4172	48700
122	48700
6041	48700
4182	48700
4175	48700
3839	48700
3987	48700
1697	48700
599	48700
1646	48700
1684	48700
492	48700
1695	48700
9	48700
3810	48700
3859	48700
19	48700
1669	48700
4168	48700
1676	56400
9	56400
4345	56400
122	56400
19	56400
1684	56400
1756	56400
4166	56400
21	56400
4508	56400
7332	56400
1678	56400
1708	56400
3859	56400
3942	56400
3843	56400
1685	56400
4182	56400
4161	56400
9	65980
1741	65980
1717	65980
1708	65980
4364	65980
4711	65980
3834	65980
4166	65980
21	65980
1669	65980
599	65980
19	65980
3942	65980
1755	65980
1670	65980
1677	65980
3859	65980
4295	65980
4182	65980
7368	94400
492	94400
7178	94400
1734	94400
701	94400
3878	94400
4136	94400
7481	94400
3841	94400
1625	94400
1756	94400
1685	94400
4608	94400
1743	94400
19	94400
3859	94400
3964	94400
4736	94400
1775	94400
1100689	105600
3810	105600
1685	105600
1695	105600
492	105600
3843	105600
19	105600
122	105600
4182	105600
4711	105600
1625	105600
4166	105600
1662	105600
3871	105600
3859	105600
3964	105600
21	105600
1702	105600
1643	105600
1756	107100
492	107100
4231	107100
1684	107100
4166	107100
4305	107100
3835	107100
3871	107100
1621	107100
4758	107100
7481	107100
5411	107100
19	107100
4182	107100
122	107100
1646	107100
1742	107100
9592	107100
5851	107100
4168	107410
19	107410
1678	107410
1685	107410
3810	107410
9	107410
4182	107410
1669	107410
3993	107410
3843	107410
5711	107410
3814	107410
3859	107410
1774	107410
599	107410
4175	107410
3839	107410
1695	107410
1708	107410
122	108110
599	108110
1755	108110
3942	108110
16598	108110
4364	203770
9	203770
4182	203770
4711	203770
7107	203770
1669	203770
113	203770
4747	203770
1676	203770
1756	203770
1036	203770
1685	203770
4172	203770
3987	203770
26921	203770
599	203770
122	203770
3810	203770
3859	203770
3859	207140
699	207140
4136	207140
4036	207140
701	207140
7481	207140
3841	207140
1685	207140
8122	207140
4182	207140
1773	207140
1671	207140
7368	207140
492	207140
3878	207140
1734	207140
1625	207140
19	207140
3871	207140
122	208580
1742	208580
1669	208580
1697	208580
6971	208580
1755	208580
4166	208580
7208	208580
19	208580
4325	208580
1677	208580
1756	208580
3942	208580
4182	208580
1693	208580
6426	208580
7107	208580
21	208580
10695	208580
9	209670
492	209670
4182	209670
7368	209670
4026	209670
4345	209670
1625	209670
3859	209670
10816	209670
1676	209670
4667	209670
4711	209670
19	209670
3871	209670
3968	209670
3810	209670
3964	209670
1669	209670
3841	209670
1645	209690
9	209690
492	209690
597	209690
1645	210770
1663	210770
1774	210770
4182	210770
1662	210770
1673	210770
4295	210770
7208	210770
3993	210770
4136	210770
1756	210770
122	210770
1685	210770
9	210770
19	210770
3942	210770
3843	210770
492	210770
3859	210770
1664	210970
3834	210970
21	210970
5716	210970
6869	210970
15277	210970
1654	210970
1710	210970
597	210970
1756	210970
5411	210970
1742	210970
3839	210970
1695	210970
4182	210970
4305	210970
492	210970
4166	210970
4026	210970
1100689	211820
3810	211820
3834	211820
1654	211820
492	211820
3871	211820
19	211820
1643	211820
1685	211820
122	211820
4166	211820
3942	211820
1662	211820
1755	211820
21	211820
1702	211820
3964	211820
3843	211820
3859	211820
1755	212010
3814	212010
15045	212010
3987	212010
1697	212010
19	212010
3942	212010
599	212010
21	212010
4166	212010
4182	212010
4145	212010
3834	212010
16598	212010
1774	212010
6506	212010
1773	212010
4106	212010
4191	212010
1716	212680
1755	212680
5125	212680
1708	212680
4791	212680
16598	212680
3959	212680
3871	212680
1662	212680
4486	212680
21	212680
599	212680
9	212680
3942	212680
492	212680
4182	212680
1759	212680
4026	212680
4711	212680
122	214170
1684	214170
3834	214170
21	214170
3871	214170
19	214170
4166	214170
1742	214170
1756	214170
4136	214170
7208	214170
492	214170
5851	214170
1693	214170
4231	214170
4182	214170
1695	214170
7107	214170
1646	214170
1698	214340
21	214340
1756	214340
6815	214340
769306	214340
1777	214340
1693	214340
4004	214340
3942	214340
5030	214340
12095	214340
1738	214340
1719	214340
1664	214340
4182	214340
4136	214340
492	214340
1742	214340
3871	214340
1645	215710
9	215710
597	215710
19	215710
25085	215710
492	215710
1662	219740
1100689	219740
3834	219740
1716	219740
4711	219740
1669	219740
4026	219740
599	219740
3871	219740
4791	219740
3978	219740
1667	219740
1702	219740
21	219740
492	219740
3810	219740
4182	219740
1759	219740
3859	219740
122	219760
4182	219760
4474	219760
1756	219760
5851	219760
1684	219760
1693	219760
4231	219760
1646	219760
21	219760
4166	219760
122	219780
1684	219780
4747	219780
4172	219780
4166	219780
1719	219780
1756	219780
7208	219780
1742	219780
4136	219780
4026	219780
4474	219780
1695	219780
1697	219780
4046	219780
4231	219780
4182	219780
21	219780
19	219780
3859	219830
3871	219830
3878	219830
1685	219830
113	219830
9	219830
3798	219830
1734	219830
4182	219830
4136	219830
1659	219830
5379	219830
19	219830
3964	219830
1643	219830
492	219830
4172	219830
3810	219830
5711	219830
1755	220200
599	220200
4182	220200
1695	220200
3834	220200
4136	220200
3942	220200
4026	220200
21	220200
9	220200
4711	220200
1719	220200
3810	220200
3968	220200
5794	220200
16598	220200
1643	220200
1669	220200
1036	220200
13906	220700
122	220700
5432	220700
3964	220700
1036	220700
4182	220700
19	220700
4190	220700
492	220700
12095	220700
8013	220700
84	220700
4085	220700
21	220700
1684	220700
3871	220700
4434	220700
5300	222730
9	222730
4711	222730
1684	222730
30358	222730
1654	222730
4190	222730
5350	222730
12472	222730
1756	222730
4136	222730
3859	222730
492	222730
599	222730
4182	222730
3810	222730
597	222730
3871	222730
1664	222730
113	223390
19	223390
122	223390
492	223390
3859	223390
1718	223390
1775	223390
21	223390
128	223390
1716	226620
1677	226620
3959	226620
3871	226620
1719	226620
1720	226620
5125	226620
4190	226620
4791	226620
454187	226620
4535	226620
4711	226620
1664	226620
122	226620
4182	226620
1684	226620
8945	226620
4026	226620
597	226620
9	226840
1741	226840
1717	226840
1685	226840
21	226840
4364	226840
1756	226840
4166	226840
1693	226840
1669	226840
7208	226840
19	226840
1684	226840
122	226840
1670	226840
1677	226840
3859	226840
4182	226840
1708	226840
1673	226860
3942	226860
9	226860
1775	226860
5125	226860
1677	226860
1755	226860
1697	226860
3854	226860
1678	226860
4295	226860
3859	226860
1670	226860
1741	226860
3810	226860
4191	226860
4364	226860
1669	226860
1717	226860
122	230230
1677	230230
4182	230230
492	230230
3859	230230
1741	230230
4057	230230
3843	230230
4166	230230
7208	230230
14720	230230
1756	230230
1685	230230
1684	230230
21	230230
9	230230
1695	230230
5851	230230
4474	230230
122	233470
21	233470
3964	233470
1664	233470
3871	233470
19	233470
597	233470
1719	233470
4191	233470
7481	233470
4231	233470
1756	233470
492	233470
4004	233470
4182	233470
4234	233470
4878	233470
1684	233470
4136	233470
13906	235900
122	235900
84	235900
8013	235900
4085	235900
4434	235900
1036	235900
1755	236150
599	236150
492	236150
4202	236150
4295	236150
15045	236150
21725	236150
4191	236150
1697	236150
4166	236150
5363	236150
5794	236150
122	236150
1695	236150
3942	236150
16598	236150
4182	236150
19	236150
4291	236150
113	236390
11104	236390
13276	236390
3859	236390
4994	236390
128	236390
5673	236390
1774	236390
5179	236390
4175	236390
1697	236390
3814	236390
19	236390
599	236390
3993	236390
15045	236390
4150	236390
21978	236390
1678	236390
1756	237930
7208	237930
5851	237930
4166	237930
19	237930
9	237930
1708	237930
21	237930
1677	237930
4234	237930
1646	237930
7948	237930
492	237930
4115	237930
1742	237930
3942	237930
4231	237930
4182	237930
122	237930
1625	239350
1716	239350
4190	239350
19	239350
1759	239350
4182	239350
21	239350
1685	239350
7368	239350
1756	239350
7481	239350
3798	239350
42804	239350
492	239350
4026	239350
3871	239350
3841	239350
4711	239350
5125	239350
1645	246420
9	246420
4172	246420
4562	246420
4195	246420
4106	246420
492	246420
4026	246420
25085	246420
1719	246420
4305	246420
122	246420
4182	246420
3871	246420
1708	246420
1684	246420
597	246420
19	246420
4136	246420
1752	247080
1716	247080
122	247080
3871	247080
19	247080
3959	247080
5125	247080
4182	247080
1684	247080
1685	247080
21	247080
4004	247080
1756	247080
3964	247080
1720	247080
492	247080
4026	247080
7208	247080
1621	247080
4535	248390
220585	248390
4328	248390
3859	248390
122	248390
3871	248390
4182	248390
8945	248390
1684	248390
21	248390
5300	248390
1645	248390
1702	248390
3810	248390
1643	248390
1662	248390
1695	248390
9	248390
492	248390
1716	249050
9	249050
5125	249050
1685	249050
4026	249050
8945	249050
1662	249050
3959	249050
4711	249050
1756	249050
4182	249050
3871	249050
1645	249050
3964	249050
492	249050
122	249050
1720	249050
3942	249050
21	249050
1625	252410
5981	252410
4182	252410
3834	252410
597	252410
4234	252410
3942	252410
3798	252410
7481	252410
1756	252410
122	252410
3810	252410
1628	252410
1777	252410
492	252410
21	252410
1647	252410
3871	252410
5752	252410
4328	255710
599	255710
5348	255710
4175	255710
4711	255710
597	255710
5673	255710
7107	255710
5350	255710
1756	255710
4136	255710
19	255710
1643	255710
12472	255710
9	255710
3810	255710
4182	255710
4695	255710
1669	255710
1664	257510
15277	257510
21	257510
492	257510
6971	257510
4026	257510
5716	257510
3835	257510
19	257510
599	257510
5794	257510
7926	257510
3839	257510
3942	257510
1742	257510
4166	257510
4182	257510
1756	257510
5752	257510
4172	261550
9	261550
599	261550
1669	261550
21	261550
6041	261550
4175	261550
1697	261550
3987	261550
3839	261550
1756	261550
493	261550
1695	261550
122	261550
1678	261550
3859	261550
3810	261550
4182	261550
19	261550
4325	262060
1720	262060
9	262060
4166	262060
4342	262060
492	262060
3871	262060
3959	262060
1667	262060
3952	262060
1684	262060
1756	262060
4604	262060
1716	262060
122	262060
7432	262060
4026	262060
1677	262060
4182	262060
42804	264140
3810	264140
122	264140
13577	264140
3964	264140
1720	264140
4236	264140
4486	264140
6910	264140
4994	264140
19	264140
3993	264140
3798	264140
1681	264140
1716	264140
5125	264140
4231	264140
3959	264140
1695	264140
599	265930
4136	265930
10397	265930
4182	265930
1697	265930
1685	265930
7368	265930
4191	265930
5923	265930
4726	265930
3834	265930
1773	265930
1719	265930
1695	265930
3810	265930
3968	265930
5363	265930
597	265930
492	265930
1091588	266510
1716	266510
4486	266510
21	266510
3959	266510
1697	266510
4231	266510
1770	266510
4166	266510
1646	266510
4026	266510
17389	266510
32322	266510
1666	266510
42804	266510
122	266510
4182	266510
19	266510
1684	266510
9	268500
4325	268500
6730	268500
5851	268500
1759	268500
3835	268500
1741	268500
1677	268500
4598	268500
7569	268500
4791	268500
6129	268500
1708	268500
4747	268500
122	268500
4182	268500
14139	268500
3942	268500
1678	268500
1643	268650
3810	268650
1732	268650
1678	268650
1662	268650
4508	268650
4168	268650
12057	268650
599	268650
6910	268650
7926	268650
1755	268650
4994	268650
3968	268650
11104	268650
1676	268650
1702	268650
5765	268650
9	268650
492	268750
122	268750
1685	268750
1759	268750
19	268750
1662	268750
4026	268750
3843	268750
3959	268750
4182	268750
3810	268750
3798	268750
1716	268750
3859	268750
3964	268750
3871	268750
42804	268750
21	268750
1625	268750
1100687	270880
1644	270880
12472	270880
4166	270880
9204	270880
3859	270880
4182	270880
21	270880
597	270880
5350	270880
8122	270880
3839	270880
1695	270880
599	270880
10383	270880
4175	270880
1669	270880
1654	270880
3834	270880
1755	280360
3964	280360
1698	280360
9	280360
3871	280360
11014	280360
4136	280360
42152	280360
1708	280360
4305	280360
492	280360
21	280360
3834	280360
6310	280360
3942	280360
7948	280360
1676	280360
12472	280360
4202	280360
1100689	280520
3810	280520
3964	280520
1643	280520
1695	280520
1685	280520
3798	280520
1669	280520
1625	280520
4182	280520
10397	280520
1756	280520
1702	280520
3871	280520
122	280520
21	280520
1662	280520
3859	280520
492	280520
492	280740
1664	280740
1685	280740
4036	280740
5794	280740
1663	280740
4136	280740
1719	280740
8122	280740
4166	280740
9	280740
7208	280740
21	280740
19	280740
5348	280740
597	280740
3839	280740
4182	280740
1756	280740
3834	280790
3810	280790
3859	280790
492	280790
5350	280790
4182	280790
3843	280790
122	280790
4106	280790
1695	280790
1697	280790
1685	280790
1732	280790
1643	280790
1702	280790
1662	280790
21	280790
1100689	280790
3839	280790
1755	281990
9	281990
4182	281990
1669	281990
12472	281990
6310	281990
4168	281990
4295	281990
4711	281990
1756	281990
5125	281990
4166	281990
4364	281990
3942	281990
1670	281990
3834	281990
3810	281990
599	281990
3859	281990
9	282210
1755	282210
1741	282210
3942	282210
4182	282210
1708	282210
597	282210
1670	282210
4085	282800
1770	282800
1756	282800
1685	282800
7208	282800
4182	282800
4026	282800
3871	282800
10397	282800
5350	282800
1719	282800
3978	282800
4726	282800
3859	282800
9	282800
1666	282800
1677	282800
492	282800
597	282800
1625	284460
19	284460
1756	284460
1734	284460
4182	284460
1774	284460
4166	284460
4115	284460
5537	284460
8666	284460
492	284460
1663	284460
4036	284460
4026	284460
3839	284460
3942	284460
5395	284460
1741	285800
597	285800
4166	285800
25085	285800
3871	285800
1708	285800
14139	285800
17305	285800
4195	285800
4305	285800
4726	285800
5350	285800
9	285800
1677	285800
1684	285800
4325	285800
1717	285800
4182	285800
6815	285800
1643	285920
3810	285920
3834	285920
4182	285920
9	285920
493	285920
492	285920
11104	285920
3968	285920
3843	285920
1697	285920
1775	285920
1695	285920
1100689	285920
3859	285920
5752	285920
1702	285920
19	285920
1662	285920
113	286080
5348	286080
1663	286080
7208	286080
3942	286080
4136	286080
3965	286080
4026	286080
9	286080
1685	286080
1742	286080
1719	286080
1664	286080
21	286080
10679	286080
19	286080
492	286080
4182	286080
3839	286080
17389	286160
1770	286160
3843	286160
9	286160
4191	286160
597	286160
1685	286160
4684	286160
122	286160
4136	286160
3839	286160
492	286160
599	286160
3859	286160
3810	286160
1666	286160
21978	286160
1669	286160
9271	286160
3835	286690
1663	286690
3978	286690
3796	286690
1662	286690
21	286690
5708	286690
4345	286690
1693	286690
1695	286690
1721	286690
1756	286690
4166	286690
1742	286690
1667	286690
19	286690
4182	286690
3839	286690
1774	286690
1687	287700
1695	287700
21	287700
6041	287700
3814	287700
3859	287700
1774	287700
4711	287700
3810	287700
4342	287700
3942	287700
1680	287700
19	287700
1742	287700
1708	287700
4145	287700
1697	287700
1756	287700
4182	287700
9	289070
1741	289070
599	289070
1708	289070
12472	289070
1643	289070
3843	289070
1669	289070
1756	289070
1685	289070
1717	289070
4166	289070
3859	289070
3987	289070
4364	289070
4182	289070
1677	289070
1670	289070
4328	289070
9	289130
1670	289130
3942	289130
492	289130
1708	289130
4364	289130
21	289130
4172	289130
4166	289130
3834	289130
1695	289130
3810	289130
1677	289130
1741	289130
1684	289130
1717	289130
3859	289130
122	289130
4182	289130
1755	290300
1695	290300
492	290300
3810	290300
4166	290300
3834	290300
4202	290300
1697	290300
9	290300
1774	290300
1773	290300
3871	290300
3942	290300
122	290300
1756	290300
21	290300
4182	290300
16598	290300
19	290300
1695	292030
122	292030
1697	292030
4172	292030
19	292030
6971	292030
4231	292030
4604	292030
4057	292030
4342	292030
3810	292030
12095	292030
1742	292030
4166	292030
1684	292030
21	292030
4182	292030
6650	292030
6426	292030
3964	293780
1720	293780
122	293780
7432	293780
3871	293780
1756	293780
1685	293780
1684	293780
4345	293780
4182	293780
1667	293780
1773	293780
7368	293780
4840	293780
42804	293780
492	293780
3841	293780
19	293780
3859	293780
220585	294100
7332	294100
1742	294100
4711	294100
3871	294100
1695	294100
5125	294100
492	294100
4328	294100
1643	294100
21725	294100
4166	294100
1662	294100
9	294100
12472	294100
3810	294100
4182	294100
1669	294100
599	294100
4085	294860
9	294860
1756	294860
1678	294860
13276	294860
1697	294860
1741	294860
19	294860
4150	294860
4947	294860
1693	294860
7208	294860
1677	294860
1742	294860
4434	294860
122	294860
1708	294860
4182	294860
21725	294860
9	296970
21	296970
21725	296970
4695	296970
3959	296970
3871	296970
6310	296970
4136	296970
4325	296970
14139	296970
1719	296970
597	296970
1677	296970
122	296970
492	296970
1741	296970
1716	296970
4182	296970
3834	296970
9	298050
1670	298050
493	298050
1741	298050
19	298050
4166	298050
1685	298050
1676	298050
1669	298050
1755	298050
1677	298050
3942	298050
3859	298050
4182	298050
1693	298050
4364	298050
113	298610
3859	298610
3839	298610
1695	298610
1697	298610
30358	298610
4486	298610
1643	298610
4305	298610
3843	298610
1685	298610
4182	298610
21	298610
1100689	298610
3834	298610
1702	298610
7332	298610
13577	298610
8945	298610
3964	298630
9	298630
21	298630
1664	298630
122	298630
4791	298630
3859	298630
3810	298630
4136	298630
1719	298630
1685	298630
1716	298630
1702	298630
4182	298630
3871	298630
599	298630
492	298630
19	298630
4026	298630
21	302190
1698	302190
597	302190
3839	302190
1664	302190
4182	302190
4166	302190
9	312450
113	312450
4182	312450
14139	312450
3987	312450
1708	312450
4711	312450
4325	312450
1669	312450
8122	312450
17770	312450
1685	312450
4150	312450
599	312450
4684	312450
1677	312450
1741	312450
3859	312450
1717	312450
1662	315460
1100689	315460
3859	315460
1643	315460
7332	315460
1685	315460
3968	315460
3964	315460
122	315460
4182	315460
21	315460
493	315460
3810	315460
1702	315460
3871	315460
1695	315460
492	315460
9	315460
1645	315460
113	317400
1664	317400
1756	317400
1742	317400
5794	317400
4166	317400
492	317400
4136	317400
3859	317400
1663	317400
9	317400
5537	317400
21	317400
5348	317400
19	317400
4182	317400
3839	317400
7208	317400
4026	317400
1662	322330
1100689	322330
492	322330
3871	322330
4166	322330
3978	322330
4136	322330
9	322330
1667	322330
4182	322330
19	322330
1716	322330
3859	322330
1685	322330
1695	322330
21	322330
1702	322330
3843	322330
3810	322330
4328	323190
1662	323190
12472	323190
599	323190
6426	323190
4166	323190
4695	323190
4026	323190
4342	323190
1676	323190
1756	323190
7107	323190
8945	323190
9	323190
3835	323190
1777	323190
220585	323190
1643	323190
7332	323190
1100687	325420
1644	325420
1643	325420
3968	325420
1036	325420
599	325420
84	325420
1702	325420
1755	325420
5794	325420
5752	325420
3834	325420
699	325420
10383	325420
5432	325420
13906	325420
1775	325420
87	325420
3810	325420
1681	326410
4994	326410
19	326410
4182	326410
9	326410
1685	326410
5125	326410
13577	326410
3834	326410
4695	326410
4486	326410
1754	326410
6910	326410
3810	326410
21	326410
492	326410
3859	326410
122	326410
4202	326410
599	327890
4136	327890
7481	327890
5350	327890
4726	327890
1697	327890
597	327890
492	327890
3965	327890
493	327890
5411	327890
3814	327890
3968	327890
4026	327890
21	327890
5395	327890
4182	327890
1719	327890
19	327890
1645	328080
220585	328080
3810	328080
4182	328080
3871	328080
8945	328080
4004	328080
493	328080
1716	328080
1756	328080
8122	328080
7948	328080
4328	328080
9	328080
1662	328080
3964	328080
7332	328080
5300	328080
599	328080
1643	329130
1755	329130
3834	329130
3942	329130
1774	329130
1756	329130
3968	329130
4885	329130
21	329130
599	329130
1773	329130
5125	329130
3810	329130
9	329130
3871	329130
19	329130
492	329130
4182	329130
4791	329130
1695	332310
1643	332310
493	332310
5363	332310
1685	332310
19	332310
1719	332310
599	332310
597	332310
5900	332310
1732	332310
1662	332310
3810	332310
3859	332310
21	332310
3834	332310
5350	332310
4182	332310
1697	332310
9	333880
597	333880
21725	333880
4182	333880
4057	333880
1742	333880
1708	333880
3871	333880
17305	333880
4305	333880
5350	333880
122	333880
7208	333880
6815	333880
1677	333880
1741	333880
1684	333880
4166	333880
1717	333880
9	334920
113	334920
5752	334920
3942	334920
7332	334920
1676	334920
492	334920
3859	334920
599	334920
4161	334920
4182	334920
1685	334920
42804	344740
19	344740
3871	344740
1716	344740
4885	344740
5125	344740
1756	344740
1774	344740
4026	344740
3841	344740
4182	344740
1685	344740
492	344740
9	344740
21	344740
3959	344740
4758	344740
1755	344740
4821	344740
599	346010
3810	346010
1664	346010
11104	346010
4711	346010
8122	346010
15045	346010
4191	346010
4994	346010
9	346010
5923	346010
4684	346010
3968	346010
5363	346010
4172	346010
1643	346010
1669	346010
3859	346010
6730	346010
1100689	346110
1662	346110
19	346110
3810	346110
3839	346110
128	346110
4182	346110
493	346110
4046	346110
122	346110
3942	346110
492	346110
3859	346110
1695	346110
5160	346110
1702	346110
1643	346110
21	346110
7332	346110
599	346420
492	346420
5851	346420
1662	346420
21	346420
3810	346420
4726	346420
8945	346420
4161	346420
19	346420
16598	346420
220585	346420
122	346420
12472	346420
1755	346420
4182	346420
7332	346420
3942	346420
9	346420
597	351510
3859	351510
4136	351510
1770	351510
10437	351510
1719	351510
492	351510
9	351510
1685	351510
7368	351510
7178	351510
5350	351510
4328	352720
220585	352720
5125	352720
4305	352720
3942	352720
8945	352720
4182	352720
1673	352720
1695	352720
7107	352720
3834	352720
5794	352720
5300	352720
3810	352720
1643	352720
1662	352720
12472	352720
1755	352720
9	352720
1695	356190
19	356190
1678	356190
1742	356190
1646	356190
4231	356190
4172	356190
4604	356190
4057	356190
4166	356190
9	356190
3859	356190
122	356190
4182	356190
1684	356190
21	356190
1697	356190
4667	356190
4345	356190
122	359310
21	359310
10679	359310
1664	359310
4434	359310
1756	359310
4878	359310
1625	359310
4136	359310
4231	359310
4166	359310
1719	359310
492	359310
4004	359310
19	359310
3964	359310
4182	359310
1742	359310
3871	359310
16598	359320
1755	359320
19	359320
21	359320
3810	359320
3843	359320
4182	359320
4202	359320
122	359320
4026	359320
9	359320
8075	359320
1695	359320
3834	359320
3942	359320
599	359320
128	359320
3859	359320
21978	359320
19	360940
3859	360940
1663	360940
3843	360940
3839	360940
4182	360940
597	360940
4168	360940
4195	360940
5350	360940
4150	360940
4166	360940
3814	360940
1774	360940
4136	360940
492	360940
1756	360940
4305	360940
1685	360940
9	362350
492	362350
597	362350
1666	362350
1770	362350
122	364360
9	364360
4535	364360
4684	364360
4191	364360
4604	364360
9541	364360
1684	364360
4057	364360
3854	364360
10808	364360
1708	364360
599	364360
1670	364360
4364	364360
17305	364360
1676	364360
1741	364360
3813	364360
42804	364420
1716	364420
3959	364420
1625	364420
4026	364420
1662	364420
3798	364420
1759	364420
1702	364420
4004	364420
4182	364420
1756	364420
3859	364420
122	364420
3964	364420
3871	364420
21	364420
19	364420
1685	364420
872	365670
8013	365670
3968	365670
4182	365670
3810	365670
3871	365670
1669	365670
1643	365670
9130	365670
1742	365670
12095	365670
19	365670
84	365670
113	365670
13906	365670
4191	365670
784	365670
4026	365670
3978	365670
19	367270
1663	367270
4667	367270
1774	367270
1685	367270
4295	367270
1678	367270
1775	367270
4168	367270
16598	367270
4835	367270
3993	367270
492	367270
3859	367270
3942	367270
1755	367270
599	367270
3839	367270
4182	367270
1643	367450
3968	367450
8122	367450
1036	367450
1756	367450
1702	367450
4562	367450
4305	367450
4726	367450
4252	367450
9	367450
6426	367450
599	367450
1664	367450
4182	367450
3810	367450
4026	367450
492	367450
4136	367450
113	368230
9	368230
1684	368230
122	368230
1662	368230
597	368230
21	368230
4328	368230
492	368230
220585	368230
1645	368230
4166	368230
4182	368230
599	368230
7332	368230
3871	368230
1643	368230
3964	368230
8945	368230
122	373420
1677	373420
4747	373420
1695	373420
3841	373420
4182	373420
5851	373420
3859	373420
1741	373420
492	373420
1756	373420
10816	373420
1685	373420
1684	373420
21	373420
10695	373420
9	373420
4325	373420
1742	373420
19	373600
4255	373600
492	373600
3942	373600
4182	373600
7481	373600
1774	373600
5379	373600
4252	373600
7432	373600
7208	373600
7948	373600
3798	373600
4004	373600
1625	373600
6815	373600
1673	373600
6971	373600
3871	373600
21	374040
3859	374040
4182	374040
1684	374040
1732	374040
597	374040
1720	374040
4726	374040
1697	374040
493	374040
3841	374040
1756	374040
3810	374040
122	374040
1643	374040
1702	374040
1662	374040
1685	374040
19	374040
10397	376870
21	376870
5350	376870
1719	376870
597	376870
1643	376870
1659	376870
1697	376870
4136	376870
4559	376870
1684	376870
4166	376870
4182	376870
1742	376870
3964	376870
4242	376870
6426	376870
4486	376870
1702	376870
599	383120
1685	383120
1732	383120
3968	383120
3859	383120
4182	383120
3942	383120
6730	383120
1702	383120
1775	383120
9	383120
1663	383120
1755	383120
1100689	383120
1662	383120
1643	383120
1695	383120
3834	383120
16598	383120
1662	384310
599	384310
597	384310
1677	384310
3834	384310
3859	384310
9	384310
492	384310
122	384310
21	384310
12472	384310
1702	384310
4182	384310
3810	385380
3834	385380
3859	385380
122	385380
21	385380
4236	385380
1643	385380
3798	385380
4182	385380
4057	385380
1625	385380
1685	385380
3871	385380
3964	385380
916648	385380
1695	385380
4305	385380
5981	385380
492	385380
1676	386070
9	386070
1685	386070
5752	386070
1775	386070
1755	386070
4364	386070
4821	386070
5363	386070
492	386070
4295	386070
599	386070
3813	386070
7332	386070
3859	386070
4182	386070
1678	386070
3942	386070
1643	386070
3859	386940
7108	386940
3877	386940
3843	386940
3878	386940
597	386940
5350	386940
4036	386940
3871	386940
4726	386940
19	386940
5379	386940
3841	386940
4136	386940
1625	386940
7178	386940
1775	386940
7368	386940
8122	386940
21725	391490
14139	391490
4136	391490
1684	391490
597	391490
1741	391490
1717	391490
4726	391490
5350	391490
4325	391490
122	391490
21	391490
1681	391490
3871	391490
4182	391490
17305	391490
4305	391490
9	391490
6815	391490
1100689	391730
1695	391730
3871	391730
492	391730
1643	391730
3942	391730
4791	391730
1719	391730
1742	391730
3859	391730
4136	391730
7208	391730
122	391730
1662	391730
3834	391730
4182	391730
1702	391730
3810	391730
21	391730
1755	396750
42804	396750
21978	396750
1716	396750
4835	396750
3834	396750
1662	396750
4026	396750
1773	396750
1756	396750
599	396750
3839	396750
19	396750
492	396750
3942	396750
16598	396750
3959	396750
4182	396750
15045	396750
10437	397460
7368	397460
3841	397460
1770	397460
1685	397460
5350	397460
4840	397460
597	397460
1719	397460
492	397460
9	397460
7108	397460
3859	397460
4136	397460
220585	403190
4328	403190
1643	403190
12472	403190
492	403190
3810	403190
1695	403190
16598	403190
1702	403190
1676	403190
21	403190
4166	403190
7332	403190
1755	403190
9	403190
1662	403190
599	403190
8945	403190
3942	403190
4535	403970
122	403970
19	403970
1756	403970
4231	403970
4166	403970
1646	403970
1684	403970
7107	403970
21725	403970
21	403970
4182	403970
4345	403970
1695	403970
113	407530
1662	407530
1702	407530
493	407530
122	407530
3839	407530
4182	407530
9	407530
3834	407530
1663	407530
3810	407530
492	407530
5160	407530
3859	407530
1695	407530
19	407530
21	407530
128	407530
1775	407530
1664	408650
5537	408650
6129	408650
9	408650
8122	408650
19	408650
4136	408650
21	408650
7250	408650
1625	408650
4191	408650
492	408650
5395	408650
3839	408650
4182	408650
4305	408650
3942	408650
1719	408650
5794	408650
19	410110
1774	410110
4166	410110
21	410110
4026	410110
1756	410110
4791	410110
1773	410110
4252	410110
5923	410110
4136	410110
1685	410110
1647	410110
4637	410110
4182	410110
492	410110
6815	410110
4345	410110
3871	410110
87918	413150
3964	413150
492	413150
1643	413150
597	413150
1695	413150
4182	413150
3871	413150
9551	413150
4726	413150
1756	413150
15564	413150
3859	413150
10235	413150
122	413150
1654	413150
599	413150
22602	413150
1702	413150
791774	415270
113	415270
3942	415270
32322	415270
1666	415270
9271	415270
9	415270
493	415270
597	415270
128	415270
1681	418180
19	418180
1697	418180
13577	418180
3987	418180
4166	418180
4026	418180
4106	418180
3810	418180
4711	418180
1759	418180
4474	418180
6910	418180
122	418180
1695	418180
4231	418180
3859	418180
492	418180
4182	418180
19	418670
492	418670
3859	418670
3798	418670
5379	418670
4182	418670
4026	418670
21	418670
1625	418670
3871	418670
4726	418670
1742	418670
1628	418670
4166	418670
1755	419480
122	419480
7332	419480
4291	419480
1669	419480
492	419480
17305	419480
15045	419480
7481	419480
4364	419480
1697	419480
21725	419480
1695	419480
9	419480
599	419480
3942	419480
16598	419480
1670	419480
4182	419480
21	420740
6378	420740
5716	420740
3964	420740
3871	420740
1698	420740
4342	420740
1719	420740
4486	420740
6426	420740
599	420740
1667	420740
122	420740
3799	420740
4166	420740
5613	420740
4182	420740
492	420740
1742	420740
3810	420930
21	420930
4136	420930
597	420930
492	420930
10235	420930
4182	420930
1667	420930
3843	420930
493	420930
1721	420930
3839	420930
1695	420930
1662	420930
3859	420930
1643	420930
599	420930
916648	420930
1100689	420930
122	424250
1702	424250
4474	424250
4325	424250
1643	424250
4182	424250
3871	424250
3916	424250
1677	424250
4004	424250
3834	424250
4520	424250
21	424250
9	424250
5851	424250
492	424250
1695	424250
1684	424250
3810	424250
1667	424840
4166	424840
1721	424840
1625	424840
1756	424840
4975	424840
1697	424840
3978	424840
3859	424840
7208	424840
4234	424840
19	424840
21	424840
4182	424840
5537	424840
4342	424840
1664	424840
492	424840
1742	424840
4726	433340
3834	433340
597	433340
12472	433340
1684	433340
5350	433340
492	433340
1756	433340
7208	433340
19	433340
1663	433340
493	433340
21	433340
4182	433340
1695	433340
3839	433340
4305	433340
4136	433340
3810	433340
7368	434170
10437	434170
5350	434170
9	434170
1685	434170
10397	434170
3841	434170
4840	434170
3859	434170
4136	434170
597	434170
1770	434170
7178	434170
7108	434170
1719	434170
122	435150
21725	435150
1775	435150
7208	435150
4508	435150
3841	435150
6426	435150
4947	435150
5851	435150
9	435150
1669	435150
4136	435150
1741	435150
1742	435150
1684	435150
4747	435150
4474	435150
3834	435150
10695	435150
3834	436230
15045	436230
9	436230
3839	436230
21978	436230
1695	436230
599	436230
4175	436230
3942	436230
4166	436230
21	436230
4295	436230
1646	436230
1663	436230
9204	436230
1662	436230
1755	436230
1775	436230
3968	436230
21978	438100
113	438100
599	438100
597	438100
21	438100
3810	438100
1719	438100
1754	438100
9551	438100
3978	438100
19	438100
4166	438100
3859	438100
4085	438100
10397	438100
4136	438100
128	438100
3839	438100
1695	438100
87	440520
8013	440520
7368	442070
7108	442070
6815	442070
1770	442070
1685	442070
3871	442070
10437	442070
4840	442070
1775	442070
4726	442070
9	442070
12095	442070
7178	442070
3859	442070
597	442070
3841	442070
5350	442070
492	442070
4136	442070
3810	445220
3834	445220
1697	445220
3942	445220
599	445220
4695	445220
4291	445220
1732	445220
12472	445220
4202	445220
11104	445220
4231	445220
16598	445220
1643	445220
1755	445220
1695	445220
15045	445220
4486	445220
6730	445220
21978	448280
599	448280
35079	448280
5350	448280
10397	448280
597	448280
3810	448280
3942	448280
492	448280
19	448280
4166	448280
4175	448280
1667	448280
1721	448280
4136	448280
3839	448280
4182	448280
5752	448280
1719	448280
4328	450700
220585	450700
122	450700
4975	450700
3871	450700
4726	450700
5851	450700
599	450700
4182	450700
4291	450700
3942	450700
493	450700
7332	450700
12472	450700
3810	450700
3834	450700
1643	450700
1755	450700
16598	450700
220585	457140
7332	457140
9	457140
1755	457140
492	457140
3942	457140
4026	457140
3834	457140
1695	457140
3859	457140
21	457140
16598	457140
1662	457140
8945	457140
1643	457140
4182	457140
12472	457140
3871	457140
3810	457140
1645	458710
9	458710
21	458710
1643	458710
4562	458710
492	458710
25085	458710
19	458710
4305	458710
3964	458710
1676	458710
1756	458710
3871	458710
4182	458710
4026	458710
1684	458710
6426	458710
4136	458710
597	458710
21	460960
6378	460960
4486	460960
3799	460960
5716	460960
5350	460960
12095	460960
3987	460960
3871	460960
599	460960
1710	460960
4026	460960
492	460960
1742	460960
4166	460960
6426	460960
122	460960
4182	460960
5613	460960
492	462770
122	462770
4182	462770
4305	462770
21	462770
10695	462770
7368	462770
3854	462770
6971	462770
11014	462770
4252	462770
1621	462770
1756	462770
1742	462770
19	462770
3799	462770
4166	462770
1684	462770
6815	462770
597	462960
492	462960
1684	462960
1721	462960
4026	462960
5350	462960
1719	462960
1734	462960
4166	462960
3964	462960
12095	462960
3859	462960
21	462960
1625	462960
4182	462960
1773	462960
4136	462960
11333	462960
3968	462960
9	466560
4328	466560
1678	466560
12472	466560
1670	466560
1685	466560
1775	466560
4182	466560
11634	466560
6730	466560
1669	466560
8945	466560
1676	466560
599	466560
7332	466560
3859	466560
220585	466560
1643	466560
4695	466560
1770	469800
17389	469800
599	469800
4840	469800
5160	469800
3859	469800
1662	469800
916648	469800
597	469800
14139	469800
6815	469800
1775	469800
1666	469800
1741	469800
17770	469800
7368	469800
32322	469800
9	469800
5794	469800
9	474890
19	474890
1702	474890
3968	474890
8945	474890
599	474890
1676	474890
3810	474890
1643	474890
7332	474890
3859	474890
4182	474890
492	481870
597	481870
5350	481870
599	481870
4166	481870
4711	481870
5900	481870
3959	481870
1719	481870
493	481870
1775	481870
10235	481870
1687	481870
3859	481870
3964	481870
6378	481870
1685	481870
3810	481870
4136	481870
599	489460
3810	489460
4994	489460
1681	489460
13577	489460
4182	489460
3859	489460
5363	489460
1643	489460
6910	489460
9	489460
21	489460
19	489460
493	489460
492	489460
9	489630
1741	489630
1678	489630
4182	489630
4325	489630
1708	489630
4364	489630
4711	489630
1756	489630
4168	489630
7926	489630
1676	489630
1670	489630
3859	489630
1677	489630
1717	489630
3942	489630
14139	489630
4684	489630
493	490220
9	490220
3859	490220
3878	490220
4182	490220
1664	490220
5752	490220
14139	490220
1741	490220
4711	490220
25085	490220
4184	490220
492	490220
113	490220
791774	490220
1666	490220
32322	490220
599	490220
1677	490220
122	490280
1100689	490280
1625	490280
1702	490280
4182	490280
4057	490280
1684	490280
4747	490280
493	490280
21	490280
492	490280
1695	490280
3871	490280
3810	490280
19	490280
3964	490280
21	493540
492	493540
4305	493540
4136	493540
4726	493540
7481	493540
1621	493540
1742	493540
597	493540
3834	493540
4106	493540
3859	493540
19	493540
1664	493540
6815	493540
4182	493540
1756	493540
5851	493540
1710	493540
492	499890
19	499890
1621	499890
1752	499890
7481	499890
1756	499890
56690	499890
15045	502500
4168	502500
599	502500
1742	502500
3839	502500
1697	502500
1756	502500
4182	502500
15954	502500
3942	502500
4175	502500
21978	502500
1678	502500
1773	502500
1774	502500
4145	502500
4191	502500
3859	502500
1775	502500
42804	503620
4057	503620
4191	503620
4136	503620
5125	503620
19	503620
4305	503620
1684	503620
3993	503620
4182	503620
3968	503620
492	503620
5363	503620
3814	503620
4486	503620
3959	503620
4231	503620
1716	503620
122	503620
1742	504390
4182	504390
5608	504390
5716	504390
6815	504390
4947	504390
6971	504390
4057	504390
4486	504390
25085	504390
11123	504390
1684	504390
21	504390
492	504390
3871	504390
3799	504390
6426	504390
7208	504390
11014	504390
19	505060
21	505060
4608	505060
4726	505060
4305	505060
3859	505060
493	505060
492	505060
122	505060
4172	505060
3810	505060
4106	505060
4094	505060
3810	508440
599	508440
4305	508440
1684	508440
4191	508440
1719	508440
19	508440
3987	508440
5350	508440
4684	508440
4726	508440
10397	508440
4136	508440
1678	508440
9	508440
3968	508440
4182	508440
4175	508440
492	508440
1676	510500
1643	510500
3859	510500
3839	510500
3942	510500
1678	510500
1774	510500
1685	510500
1723	510500
5752	510500
493	510500
3813	510500
16598	510500
9	510500
7332	510500
1755	510500
4161	510500
1663	510500
19	510500
21	513320
492	513320
21978	513320
3834	513320
21978	518920
599	518920
1100688	518920
492	518920
19	518920
3859	518920
10397	518920
4345	518920
1646	524220
122	524220
3835	524220
4182	524220
5752	524220
4166	524220
3942	524220
6650	524220
21	524220
4885	524220
3955	524220
4667	524220
1756	524220
1742	524220
7208	524220
19	524220
4777	524220
1695	524220
4434	524220
122	527230
3843	527230
21	527230
3959	527230
1741	527230
10695	527230
3841	527230
1770	527230
492	527230
1684	527230
1717	527230
17305	527230
1677	527230
1716	527230
9	527230
1695	527230
3859	527230
1685	527230
4325	527230
4150	537800
599	537800
19	537800
4168	537800
597	537800
1716	537800
4195	537800
1759	537800
4191	537800
3959	537800
4726	537800
4166	537800
12472	537800
9	537800
15045	537800
4182	537800
1678	537800
492	537800
4026	537800
9	544610
1755	544610
4325	544610
1708	544610
4711	544610
1670	544610
4166	544610
1756	544610
1685	544610
19	544610
7481	544610
21	544610
3942	544610
1677	544610
1741	544610
4182	544610
14139	544610
1678	544610
3859	544610
492	547050
1664	547050
113	547050
4094	547050
1685	552500
4604	552500
122	552500
6054	552500
3959	552500
3993	552500
4231	552500
19	552500
4166	552500
1663	552500
4182	552500
21	552500
1646	552500
3859	552500
3843	552500
4535	552500
4345	552500
6730	552500
3839	552500
19	555880
122	555880
5796	555880
3839	555880
1773	555880
1663	555880
5752	555880
4295	555880
4106	555880
1667	555880
1659	555880
1671	555880
492	555880
9	555880
21978	555880
7208	555880
4115	555880
1688	555880
4345	555880
3964	561770
1667	561770
4667	561770
3871	561770
4004	561770
6426	561770
4182	561770
6971	561770
3834	561770
12095	561770
4791	561770
1756	561770
21	561770
492	561770
4345	561770
1742	561770
1721	561770
4342	561770
1698	561770
4255	569610
492	569610
4004	569610
4026	569610
1774	569610
4885	569610
4094	569610
4182	569610
6730	569610
3942	569610
7481	569610
1773	569610
1755	569610
3964	569610
597	569610
19	569610
3871	569610
21	569610
21	571310
1628	571310
3834	571310
1756	571310
5752	571310
7481	571310
597	571310
1647	571310
4305	571310
5350	571310
5379	571310
122	571310
492	571310
19	571310
1625	571310
5981	571310
1777	571310
3871	571310
7208	571310
597	577740
492	577740
4182	577740
1684	577740
1710	577740
5350	577740
3859	577740
4166	577740
5395	577740
5900	577740
4234	577740
21	577740
1664	577740
599	577740
4400	577740
4026	577740
4711	577740
1773	577740
1697	577740
113	582500
1685	582500
3843	582500
3834	582500
3839	582500
4166	582500
8369	582500
6971	582500
492	582500
597	582500
4342	582500
4106	582500
1664	582500
769306	582500
1667	582500
3859	582500
4508	582500
5716	582500
21	582500
3810	582660
4231	582660
4747	582660
1695	582660
122	582660
9	582660
4191	582660
1684	582660
3920	582660
19	582660
4057	582660
4145	582660
3834	582660
1754	582660
1678	582660
4172	582660
1702	582660
1775	582660
3839	582660
492	585690
597	585690
19	585690
4026	585690
1625	585690
21	585690
4094	585690
3871	585690
9	594570
1684	594570
1677	594570
1708	594570
3813	594570
1685	594570
4535	594570
122	594570
599	594570
4684	594570
1670	594570
21725	594570
1741	594570
1676	594570
4364	594570
1678	594570
3859	594570
4182	594570
19	594570
3964	599140
1702	599140
21	599140
5923	599140
22602	599140
3871	599140
1684	599140
1742	599140
4342	599140
4345	599140
5716	599140
4667	599140
122	599140
599	599140
12472	599140
3810	599140
4182	599140
492	599140
4172	599140
1664	601360
4182	601360
3968	601360
1742	601360
3834	601360
1669	601360
4191	601360
4106	601360
4136	601360
5794	601360
7481	601360
7250	601360
5348	601360
3839	601360
21	601360
19	601360
597	601360
3942	601360
1719	601360
113	601510
1666	601510
122	601510
10397	601510
1756	601510
3843	601510
19	601510
21	601510
599	601510
128	601510
1721	601510
32322	601510
4085	601510
9	601510
3859	601510
9271	601510
4182	601510
1677	601510
3878	601510
1646	606150
3964	606150
5125	606150
3955	606150
7481	606150
4182	606150
3834	606150
4791	606150
19	606150
1684	606150
599	606150
3871	606150
3959	606150
1720	606150
1716	606150
42804	606150
12472	606150
122	606150
4231	606150
9	607050
14139	607050
4182	607050
3841	607050
3843	607050
7368	607050
4840	607050
4508	607050
1775	607050
5350	607050
7481	607050
1685	607050
3964	607050
1741	607050
21725	607050
492	607050
17305	607050
1677	607050
1708	607050
113	609940
9	609940
4085	609940
9271	609940
5350	609940
492	609940
1666	609940
1741	609940
3859	609940
14139	609940
4325	609940
128	609940
1708	609940
21	610570
19	610570
4342	610570
3871	610570
4026	610570
5752	610570
5379	610570
5716	610570
7481	610570
7208	610570
3834	610570
1774	610570
492	610570
3835	610570
3964	610570
1628	610570
4182	610570
1625	610570
3942	610570
23491	613100
599	613100
9204	613100
1036	613100
3839	613100
1239876	613100
12472	613100
4695	613100
4191	613100
5350	613100
7332	613100
4175	613100
84	613100
4182	613100
3859	613100
1643	613100
1654	613100
3810	613100
597	613100
599	613900
597	613900
21978	613900
3859	613900
9	615020
492	615020
113	615020
3859	615020
1676	615020
3814	632360
42804	632360
1774	632360
1756	632360
4026	632360
492	632360
1697	632360
1662	632360
4182	632360
7948	632360
493	632360
4885	632360
3859	632360
1685	632360
1716	632360
3959	632360
19	632360
353880	632360
4236	632360
1667	633360
19	633360
1687	633360
6650	633360
4166	633360
1742	633360
4182	633360
12095	633360
1685	633360
1697	633360
4342	633360
21	633360
3859	633360
1721	633360
3978	633360
7208	633360
4667	633360
492	633360
1663	636480
1678	636480
1669	636480
5711	636480
1708	636480
9	636480
599	636480
492	636480
3968	636480
4175	636480
4166	636480
21	636480
4182	636480
1774	636480
4168	636480
3810	636480
19	636480
3839	636480
493	636480
19	640700
492	640700
3964	640700
3942	640700
7481	640700
1685	640700
3841	640700
3859	640700
7368	640700
4182	640700
5390	640700
21	640700
1628	640700
3798	640700
1625	640700
4026	640700
5379	640700
3871	640700
1662	648800
3859	648800
3810	648800
3839	648800
4182	648800
9157	648800
599	648800
493	648800
19	648800
492	648800
9	648800
128	648800
1100689	648800
1685	648800
1702	648800
1695	648800
1643	648800
7332	648800
3843	648800
42804	656350
3959	656350
3871	656350
5125	656350
1684	656350
5981	656350
6426	656350
4136	656350
1716	656350
4004	656350
1742	656350
3859	656350
3964	656350
1720	656350
122	656350
492	656350
19	656350
21	656350
4182	656350
31275	659540
599	659540
1695	659540
4172	659540
13782	659540
4004	659540
4136	659540
3834	659540
6426	659540
12472	659540
1670	659540
4106	659540
122	659540
9	659540
5125	659540
492	659540
4182	659540
1684	659540
3810	659540
9	660160
599	660160
1677	660160
1678	660160
3859	660160
4325	660160
17770	660160
4711	660160
8122	660160
1741	660160
3987	660160
4684	660160
17389	660160
14139	660160
4182	660160
6948	660160
9	662830
19	662830
3843	662830
3968	662830
1775	662830
7368	662830
1625	662830
3878	662830
4136	662830
4182	662830
4026	662830
4155	662830
122	662830
113	662830
3859	662830
1685	662830
4325	662830
1677	662830
1741	662830
5395	669290
21978	669290
3942	669290
3810	669290
3839	669290
1663	669290
4115	669290
21	669290
4168	669290
8666	669290
6869	669290
27758	669290
1708	669290
1687	669290
5796	669290
19	669290
1742	669290
1774	669290
4166	669290
9	674500
599	674500
4175	674500
1663	674500
3839	674500
4136	674500
3859	674500
597	674500
1697	674500
4026	674500
1719	674500
21	674500
19	674500
3810	674500
4150	674500
492	674500
1678	674500
13276	674500
4182	674500
3859	674940
4136	674940
597	674940
3843	674940
3841	674940
492	674940
1774	674940
7481	674940
1685	674940
10816	674940
1756	674940
9	674940
1743	674940
7368	674940
19	674940
4736	674940
4840	674940
1775	674940
3871	674940
7622	675010
599	675010
1669	675010
5348	675010
4182	675010
3810	675010
3834	675010
21	675010
4166	675010
699	675010
3839	675010
1697	675010
3859	675010
1100687	675010
1644	675010
4175	675010
1695	675010
3968	675010
1685	675010
560542	676500
19	676500
1685	676500
3843	676500
1732	676500
3839	676500
4182	676500
1645	676500
5765	676500
4166	676500
10679	676500
4231	676500
1663	676500
597	676500
21	676500
122	676500
9	676500
599	676500
3859	676500
3959	677120
42804	677120
21	677120
3871	677120
1646	677120
5125	677120
4791	677120
1716	677120
4885	677120
4231	677120
1684	677120
4182	677120
1685	677120
3964	677120
3859	677120
1720	677120
122	677120
3843	677120
492	677120
3843	677160
1664	677160
21	677160
6971	677160
4508	677160
5716	677160
1721	677160
7250	677160
597	677160
4342	677160
3934	677160
492	677160
769306	677160
1685	677160
1667	677160
3859	677160
8369	677160
4106	677160
3839	677160
122	680360
21	680360
5923	680360
8945	680360
492	680360
7332	680360
1643	680360
5379	680360
3834	680360
4166	680360
4182	680360
1625	680360
1646	680360
3964	680360
3871	680360
4535	680360
3798	680360
4231	680360
1684	680360
1664	684410
599	684410
3942	684410
3810	684410
597	684410
4975	684410
4136	684410
492	684410
5350	684410
1036	684410
1685	684410
25085	684410
9	684410
3968	684410
1643	684410
4182	684410
3871	684410
8122	684410
1719	684410
9	686260
1676	686260
599	686260
492	686260
3859	686260
4182	686260
4345	698670
1667	698670
21	698670
4667	698670
4182	698670
5900	698670
1710	698670
3942	698670
492	698670
3978	698670
19	698670
1663	698670
4166	698670
12095	698670
1664	698670
3839	698670
4342	698670
6650	698670
1721	698670
9	718850
1741	718850
4295	718850
4328	718850
1755	718850
1717	718850
4182	718850
1775	718850
3859	718850
1759	718850
1673	718850
1678	718850
1670	718850
3942	718850
4747	718850
1677	718850
4695	718850
12472	718850
5160	718850
1755	727130
122	727130
3810	727130
1695	727130
3959	727130
4191	727130
21725	727130
493	727130
1662	727130
3834	727130
15045	727130
4231	727130
19	727130
599	727130
492	727130
9	727130
21	727130
16598	727130
4182	727130
19	729460
492	729460
4158	729460
3834	729460
3871	729460
4094	729460
3964	729460
1673	729460
1755	729460
3942	729460
4136	729460
1719	729460
21	729460
597	729460
1773	729460
4255	729460
4885	729460
4004	729460
701	729460
19	729720
3835	729720
1697	729720
4026	729720
4255	729720
4342	729720
3942	729720
3978	729720
4166	729720
5752	729720
1756	729720
4182	729720
1659	729720
492	729720
4637	729720
21	729720
9	729720
1774	729720
3859	729720
599	732240
122	732240
1755	732240
492	732240
16598	732240
3834	732240
3942	732240
1695	732240
1100689	738520
1755	738520
21	738520
1702	738520
1695	738520
3834	738520
19	738520
3859	738520
1673	738520
599	738520
493	738520
1685	738520
4182	738520
1662	738520
3810	738520
492	738520
7332	738520
3942	738520
3839	738520
1667	739630
3843	739630
5613	739630
9541	739630
5716	739630
4064	739630
4191	739630
493	739630
492	739630
19	739630
1708	739630
4182	739630
3859	739630
1721	739630
1685	739630
21978	739630
10808	739630
3839	739630
8369	739630
9	740240
597	740240
14139	740240
454187	740240
1684	740240
4182	740240
4172	740240
4236	740240
17015	740240
1720	740240
17389	740240
7569	740240
1716	740240
3964	740240
492	740240
122	740240
1770	740240
1666	740240
791774	740240
71389	740690
5537	740690
1742	740690
4726	740690
4136	740690
4947	740690
19	740690
1697	740690
4094	740690
3964	740690
5350	740690
6129	740690
24003	740690
3798	740690
5379	740690
1036	740690
1664	740690
1625	740690
4975	740690
3834	753640
1755	753640
492	753640
3942	753640
1667	753640
3839	753640
5411	753640
1721	753640
3965	753640
4191	753640
599	753640
19	753640
5716	753640
1742	753640
21	753640
1756	753640
4166	753640
1664	753640
1695	753640
597	753660
492	753660
4172	753660
1756	753660
4166	753660
5350	753660
1654	753660
4342	753660
1773	753660
4234	753660
4136	753660
4726	753660
19	753660
21	753660
5395	753660
4182	753660
1625	753660
3968	753660
4026	753660
597	757910
21	757910
5900	757910
4166	757910
3839	757910
492	757910
4182	757910
5186	757910
4234	757910
4342	757910
4400	757910
7250	757910
4242	758300
1752	774181
1621	774181
4136	774181
1719	774181
7368	774181
1773	774181
1685	774181
4726	774181
4085	774181
5673	774181
4305	774181
3942	774181
3964	774181
1742	774181
8122	774181
492	774181
4182	774181
19	774181
3841	774181
1628	774361
29482	774361
1625	774361
4182	774361
21	774361
3952	774361
1667	774361
3854	774361
1756	774361
3798	774361
6650	774361
1646	774361
3964	774361
4604	774361
4345	774361
3871	774361
4667	774361
492	774361
4026	774361
9	790820
4085	790820
19	790820
1742	790820
1697	790820
21725	790820
1741	790820
13276	790820
4667	790820
1756	790820
7208	790820
4150	790820
1677	790820
122	790820
1678	790820
17305	790820
4182	790820
14139	790820
1708	790820
1698	813540
6426	813540
4236	813540
4202	813540
21	813540
4195	813540
4136	813540
4182	813540
1651	813540
4305	813540
5923	813540
3854	813540
1742	813540
11014	813540
19995	813540
3799	813540
1719	813540
1659	813540
3835	813540
19	833090
493	833090
1685	833090
3878	833090
5055	833090
4295	833090
1688	833090
6426	833090
3968	833090
3843	833090
4182	833090
7208	833090
21978	833090
3859	833090
3993	833090
4608	833090
3942	833090
1743	833090
1775	833090
1755	833360
3810	833360
5125	833360
1654	833360
4791	833360
4182	833360
4975	833360
4291	833360
4231	833360
1702	833360
3993	833360
16598	833360
19	833360
122	833360
4236	833360
3834	833360
1695	833360
5981	833360
4637	833360
9	834740
492	834740
597	834740
1676	834740
1684	834740
4161	834740
3859	834740
4182	834740
1664	835960
1742	835960
3835	835960
1697	835960
4191	835960
6129	835960
4106	835960
4175	835960
7250	835960
5794	835960
5716	835960
19	835960
15277	835960
3839	835960
3942	835960
5537	835960
3834	835960
5900	835960
5395	835960
3810	842780
4994	842780
9	842780
4150	842780
13276	842780
19780	842780
6910	842780
1678	842780
599	842780
5765	842780
13577	842780
4191	842780
1643	842780
1732	842780
1702	842780
4684	842780
1644	842780
1774	842780
5382	842780
19	858710
1625	858710
4004	858710
3798	858710
1756	858710
4158	858710
1671	858710
3942	858710
7948	858710
4026	858710
3859	858710
3964	858710
492	858710
3871	858710
4182	858710
5379	858710
5752	858710
1734	858710
597	862740
492	862740
5350	862740
1756	862740
599	862740
4182	862740
5851	862740
4026	862740
1654	862740
4711	862740
1684	862740
1755	862740
19	862740
1664	862740
21	862740
5537	862740
3942	862740
4252	862740
4166	862740
1755	863590
3942	863590
1643	863590
1742	863590
4231	863590
5411	863590
3871	863590
4182	863590
122	863590
3834	863590
19	863590
21	863590
492	863590
1695	863590
16598	863590
1664	865360
3843	865360
4106	865360
1667	865360
8369	865360
5716	865360
3839	865360
4166	865360
1721	865360
4342	865360
597	865360
492	865360
4508	865360
769306	865360
1742	865360
1685	865360
3834	865360
3859	865360
21	865360
5395	866140
5608	866140
1710	866140
30358	866140
4305	866140
21	866140
4182	866140
5350	866140
1697	866140
492	866140
4252	866140
1664	866140
6625	866140
3834	866140
4726	866140
1654	866140
5537	866140
3841	866140
1742	866140
113	877910
19	877910
492	877910
597	877910
3968	881100
1716	881100
42804	881100
19	881100
5765	881100
3959	881100
5379	881100
122	881100
5923	881100
16094	881100
1702	881100
4106	881100
3964	881100
4026	881100
1720	881100
492	881100
3810	881100
1695	881100
3871	881100
1100689	892970
1662	892970
21	892970
4026	892970
16094	892970
3810	892970
6730	892970
1697	892970
19	892970
4182	892970
493	892970
492	892970
3843	892970
1695	892970
3859	892970
1643	892970
1702	892970
7332	892970
3834	892970
492	897630
21	897630
1773	897630
4166	897630
4252	897630
4711	897630
1625	897630
1687	897630
3834	897630
7481	897630
4726	897630
4036	897630
3964	897630
4026	897630
5537	897630
3871	897630
4004	897630
1664	897630
4182	897630
5300	909320
11333	909320
7926	909320
1678	909320
5923	909320
1695	909320
4172	909320
4182	909320
9	909320
1662	909320
19	909320
5363	909320
7332	909320
220585	909320
599	909320
4328	909320
1643	909320
3810	909320
12472	909320
16598	910830
1695	910830
3839	910830
4295	910830
1697	910830
1755	910830
5752	910830
3993	910830
15045	910830
6869	910830
4182	910830
7208	910830
4106	910830
3942	910830
21	910830
3916	910830
19	910830
122	910830
599	910830
9	917150
599	917150
493	917150
492	917150
3810	917150
5300	917150
122	917150
4182	917150
1677	917150
1084988	917150
1741	917150
4975	917150
599	932850
492	932850
3810	932850
5300	932850
3964	932850
1666	932850
597	932850
9	932850
1664	932850
3871	932850
113	934840
4036	934840
19	934840
492	934840
5395	934840
4182	934840
3839	934840
1625	934840
1734	934840
113	934850
19	934850
492	934850
21	934850
113	934860
492	934860
21	934860
597	934860
1664	934860
10235	962580
1654	962580
1702	962580
3799	962580
22602	962580
30358	962580
3810	962580
7208	962580
597	962580
21	962580
1684	962580
4305	962580
87918	962580
97376	962580
3834	962580
552282	962580
5608	962580
4726	962580
1710	962580
1719	963000
4234	963000
8369	963000
5900	963000
1698	963000
21	963000
11014	963000
4182	963000
7948	963000
492	963000
1756	963000
1742	963000
597	963000
4136	963000
4726	963000
5613	963000
5716	963000
1654	963000
4305	963000
597	969220
492	969220
113	969220
4136	969220
4305	969220
1755	977720
599	977720
4231	977720
4166	977720
4291	977720
353880	977720
1100689	977720
3839	977720
493	977720
1697	977720
1719	977720
5923	977720
122	977720
16598	977720
3834	977720
19	977720
1702	977720
3942	977720
4182	977720
5613	986130
9204	986130
1664	986130
4115	986130
21	986130
122	986130
492	986130
19	986130
3964	986130
4231	986130
4166	986130
5502	986130
3810	986130
6052	986130
1732	986130
5125	986130
1687	986130
1695	986130
3839	986130
122	991260
19	991260
21978	991260
4345	991260
4667	991260
12095	991260
1663	991260
4182	991260
4236	991260
3859	1016920
1685	1016920
4840	1016920
1732	1016920
5350	1016920
4136	1016920
1662	1016920
5851	1016920
7481	1016920
4726	1016920
3878	1016920
3964	1016920
3843	1016920
3841	1016920
597	1016920
1616	1016920
7368	1016920
19	1016920
5125	1016920
19	1018130
1773	1018130
11123	1018130
597	1018130
5125	1018130
6691	1018130
3916	1018130
4791	1018130
1774	1018130
6730	1018130
5154	1018130
492	1018130
7743	1018130
3871	1018130
3968	1018130
4004	1018130
4637	1018130
4182	1018130
5752	1018130
122	1020470
21	1020470
4231	1020470
3834	1020470
1684	1020470
1756	1020470
1625	1020470
4191	1020470
4434	1020470
492	1020470
19	1020470
597	1020470
4182	1020470
4004	1020470
3964	1020470
4106	1020470
9	1025440
1741	1025440
4604	1025440
4364	1025440
1670	1025440
1678	1025440
3859	1025440
4168	1025440
4711	1025440
8945	1025440
1756	1025440
12472	1025440
1684	1025440
1677	1025440
4182	1025440
4325	1025440
14139	1025440
1708	1025440
4684	1025440
492	1037020
19	1037020
4182	1037020
4026	1037020
4885	1037020
5125	1037020
1756	1037020
4711	1037020
7208	1037020
1759	1037020
1734	1037020
5379	1037020
21	1037020
3959	1037020
3964	1037020
42804	1037020
1716	1037020
1625	1037020
3871	1037020
1637	1053710
3834	1053710
4305	1053710
4191	1053710
122	1053710
9564	1053710
6426	1053710
597	1053710
1742	1053710
5900	1053710
21	1053710
3859	1053710
4486	1053710
11014	1053710
7208	1053710
5608	1053710
9803	1053710
3959	1053710
1654	1053710
19	1058020
3859	1058020
1756	1058020
1697	1058020
1685	1058020
7481	1058020
1669	1058020
1678	1058020
4004	1058020
1693	1058020
1663	1058020
3814	1058020
3942	1058020
4182	1058020
1774	1058020
1755	1058020
21725	1061610
3834	1061610
4325	1061610
7481	1061610
4305	1061610
6869	1061610
1684	1061610
4057	1061610
4166	1061610
4155	1061610
30358	1061610
122	1061610
14139	1061610
10695	1061610
17305	1061610
1741	1061610
4747	1061610
1695	1061610
9	1061610
113	1062070
19	1062070
492	1062070
1774	1062070
4821	1062070
4234	1062070
113	1067310
1664	1067310
1719	1067310
1755	1067310
4036	1067310
4234	1067310
5923	1067310
1625	1067310
4191	1067310
3968	1067310
5537	1067310
4182	1067310
492	1067310
3839	1067310
21	1067310
4136	1067310
3942	1067310
7332	1067360
42804	1067360
12472	1067360
3959	1067360
6730	1067360
1643	1067360
4106	1067360
4231	1067360
9	1067360
4191	1067360
353880	1067360
1673	1067360
220585	1067360
1702	1067360
11104	1067360
255534	1067360
4821	1067360
1662	1067360
4168	1067360
4026	1071870
1685	1071870
5395	1071870
3843	1071870
1625	1071870
19	1071870
3841	1071870
1695	1071870
5350	1071870
492	1071870
597	1071870
4747	1071870
4136	1071870
1664	1071870
21	1071870
3859	1071870
3968	1071870
3810	1071870
5537	1071870
699	1085510
1775	1085510
4195	1085510
5350	1085510
17894	1085510
1719	1085510
1685	1085510
3859	1085510
4182	1085510
7368	1085510
1756	1085510
1693	1085510
701	1085510
3878	1085510
1773	1085510
1697	1085510
4726	1085510
10816	1085510
4136	1085510
122	1086940
4747	1086940
3843	1086940
3859	1086940
6650	1086940
9	1086940
4182	1086940
4508	1086940
4155	1086940
4604	1086940
3993	1086940
44868	1086940
6426	1086940
4325	1086940
1742	1086940
12095	1086940
4474	1086940
1684	1086940
21	1086940
1684	1096530
122	1096530
10695	1096530
1741	1096530
4182	1096530
4155	1096530
4474	1096530
3843	1096530
3859	1096530
3993	1096530
8122	1096530
5711	1096530
4747	1096530
1742	1096530
4325	1096530
21	1096530
6426	1096530
4791	1096530
17305	1096530
1756	1113560
1742	1113560
4085	1113560
4604	1113560
4885	1113560
6650	1113560
4231	1113560
4667	1113560
4057	1113560
3955	1113560
5923	1113560
7208	1113560
19	1113560
122	1113560
4434	1113560
21	1113560
1646	1113560
4182	1113560
3835	1113560
113	1128810
3859	1128810
14139	1128810
3841	1128810
597	1128810
1693	1128810
3843	1128810
4364	1128810
492	1128810
7368	1128810
128	1128810
1721	1128810
1770	1128810
9	1128810
1741	1128810
1678	1128810
1677	1128810
1708	1128810
4182	1128810
1774	1128920
1755	1128920
6730	1128920
19	1128920
3993	1128920
15045	1128920
4182	1128920
599	1128920
122	1128920
3814	1128920
3942	1128920
1697	1128920
4236	1128920
3834	1128920
1695	1128920
353880	1128920
4231	1128920
4106	1128920
1742	1128920
128	1134700
1100689	1134700
492	1134700
1695	1134700
1662	1134700
21	1134700
3859	1134700
1684	1134700
4236	1134700
7332	1134700
5851	1134700
1685	1134700
3810	1134700
122	1134700
1702	1134700
1643	1134700
1775	1134700
1754	1134700
4172	1134700
9	1142710
1741	1142710
1708	1142710
3859	1142710
4166	1142710
1685	1142710
4305	1142710
1775	1142710
4182	1142710
3843	1142710
1742	1142710
1645	1142710
4364	1142710
1676	1142710
1684	1142710
3813	1142710
1678	1142710
4604	1142710
4535	1142710
1695	1144110
113	1144110
1651	1144110
122	1144110
21	1144110
492	1144110
599	1144110
1721	1144110
10397	1144110
19	1145350
1716	1145350
1742	1145350
4182	1145350
5851	1145350
492	1145350
6815	1145350
4166	1145350
4026	1145350
29482	1145350
44868	1145350
1759	1145350
3959	1145350
1646	1145350
16094	1145350
42804	1145350
7208	1145350
122	1145350
1720	1145350
42804	1145360
3959	1145360
1720	1145360
122	1145360
4711	1145360
5851	1145360
4026	1145360
6815	1145360
4231	1145360
4166	1145360
44868	1145360
1759	1145360
1646	1145360
492	1145360
16094	1145360
19	1145360
1716	1145360
4182	1145360
1756	1145360
599	1148350
3810	1148350
1036	1148350
113	1148350
4175	1148350
1693	1148350
3871	1148350
3964	1148350
3968	1148350
4182	1148350
5363	1148350
1669	1148350
5794	1148350
1695	1151640
21	1151640
1697	1151640
3834	1151640
5411	1151640
4166	1151640
4231	1151640
13382	1151640
9564	1151640
1756	1151640
1687	1151640
5160	1151640
7208	1151640
4182	1151640
1742	1151640
122	1151640
19	1151640
3835	1151640
3942	1151640
1755	1161580
3942	1161580
9	1161580
4295	1161580
5030	1161580
1643	1161580
5125	1161580
1654	1161580
493	1161580
1695	1161580
19	1161580
1756	1161580
599	1161580
3968	1161580
4182	1161580
5363	1161580
3810	1161580
1664	1161580
3839	1161580
4328	1162750
220585	1162750
599	1162750
3993	1162750
1669	1162750
1662	1162750
1684	1162750
1695	1162750
3964	1162750
4172	1162750
4695	1162750
12472	1162750
9	1162750
3810	1162750
4364	1162750
1670	1162750
7332	1162750
1643	1162750
4182	1162750
5363	1167630
3968	1167630
1685	1167630
4508	1167630
5348	1167630
4191	1167630
599	1167630
19	1167630
1644	1167630
4175	1167630
1664	1167630
3843	1167630
3810	1167630
1732	1167630
3859	1167630
1680	1167630
4182	1167630
492	1167630
3839	1167630
19	1176710
3942	1176710
4182	1176710
3959	1176710
4195	1176710
4191	1176710
1719	1176710
1759	1176710
4026	1176710
4711	1176710
1716	1176710
1678	1176710
21	1176710
9	1176710
4684	1176710
12472	1176710
1755	1176710
492	1176710
599	1176710
6426	1180660
1742	1180660
3834	1180660
1697	1180660
6971	1180660
4166	1180660
5716	1180660
4106	1180660
5411	1180660
42152	1180660
9592	1180660
3859	1180660
44868	1180660
4242	1180660
21	1180660
5608	1180660
4486	1180660
4145	1180660
5900	1180660
4046	1196310
8013	1196310
1684	1196310
21	1196310
4325	1196310
4508	1196310
1741	1196310
1685	1196310
17305	1196310
4057	1196310
1742	1196310
4474	1196310
10695	1196310
122	1196310
87	1196310
9	1196310
1677	1196310
3843	1196310
492	1196310
15045	1222730
1755	1222730
4291	1222730
3843	1222730
1685	1222730
7481	1222730
1774	1222730
16598	1222730
21	1222730
1663	1222730
7208	1222730
9	1222730
21978	1222730
3859	1222730
4182	1222730
3942	1222730
19	1222730
599	1222730
3839	1222730
9	1223150
599	1223150
4695	1223150
5125	1223150
7107	1223150
1685	1223150
1732	1223150
4711	1223150
5300	1223150
8945	1223150
3841	1223150
7368	1223150
113	1223150
4172	1223150
4364	1223150
7332	1223150
1684	1223150
1695	1223150
4328	1223150
21	1233070
1664	1233070
3916	1233070
16094	1233070
4252	1233070
4182	1233070
6869	1233070
6971	1233070
3854	1233070
597	1233070
1654	1233070
9	1233070
5652	1233070
1628	1233070
1695	1233070
1730	1233070
3964	1233070
4166	1233070
3834	1233070
7702	1240050
9	1240050
4182	1240050
21	1240050
4057	1240050
3987	1240050
492	1240050
1677	1240050
4252	1240050
4172	1240050
1770	1240050
6971	1240050
14139	1240050
6426	1240050
4711	1240050
1742	1240050
16094	1240050
1684	1240050
11014	1240050
4191	1245430
19	1245430
3839	1245430
1714	1245430
1710	1245430
1716	1245430
4252	1245430
4004	1245430
492	1245430
1775	1245430
1721	1245430
3959	1245430
4182	1245430
1687	1245430
21	1245430
5125	1245430
3916	1245430
1667	1245430
1774	1245430
113	1255980
19	1255980
5395	1255980
4026	1255980
3942	1255980
1685	1255980
21	1255980
5794	1255980
4166	1255980
1756	1255980
1663	1255980
4136	1255980
1664	1255980
5348	1255980
3859	1255980
3839	1255980
10679	1255980
4182	1255980
5537	1255980
113	1258040
492	1258040
4182	1258040
3798	1258040
3916	1258040
3871	1258040
12095	1258040
1773	1258040
4195	1258040
597	1258040
4234	1258040
7481	1258040
19	1258040
21	1258040
5379	1258040
3964	1258040
1625	1258040
1721	1258040
4004	1258040
1664	1260520
1730	1260520
9	1260520
1721	1260520
6129	1260520
4094	1260520
4400	1260520
4182	1260520
3871	1260520
492	1260520
4026	1260520
1091588	1260590
1084988	1260590
9	1260590
6426	1260590
5125	1260590
4325	1260590
4252	1260590
4604	1260590
1684	1260590
4182	1260590
492	1260590
3813	1260590
791774	1260590
1716	1260590
1666	1260590
32322	1260590
1720	1260590
3959	1260590
1741	1260590
9	1265820
19	1265820
1741	1265820
492	1265820
4711	1265820
1708	1265820
4667	1265820
5851	1265820
3959	1265820
4182	1265820
4158	1265820
1756	1265820
14139	1265820
32322	1265820
4325	1265820
6915	1265820
1091588	1265820
1677	1265820
1666	1265820
3798	1269500
5716	1269500
1738	1269500
4252	1269500
3964	1269500
4136	1269500
1681	1269500
6426	1269500
3871	1269500
4182	1269500
492	1269500
4726	1269500
21	1269500
1742	1269500
1698	1269500
8369	1269500
4004	1269500
1664	1269500
5613	1269500
6426	1272160
1742	1272160
21	1272160
4166	1272160
599	1272160
4711	1272160
4604	1272160
9	1272160
4667	1272160
12472	1272160
3871	1272160
17389	1272160
122	1272160
11014	1272160
4486	1272160
3799	1272160
31275	1272160
4172	1272160
492	1272160
699	1273560
4345	1273560
4026	1273560
19	1273560
5923	1273560
4102	1273560
1773	1273560
4191	1273560
4295	1273560
1775	1273560
3942	1273560
3835	1273560
1697	1273560
4667	1273560
701	1273560
4115	1273560
8666	1273560
1734	1273560
4182	1273560
1320952	1275670
1721	1275670
4182	1275670
3964	1275670
4305	1275670
4136	1275670
492	1275670
5608	1275670
1625	1275670
3871	1275670
122	1275670
599	1275670
1742	1275670
21	1275670
1719	1275670
113	1275670
3834	1275670
1664	1275670
4726	1275670
9	1286480
4182	1286480
1678	1286480
1684	1286480
1708	1286480
3916	1286480
4004	1286480
4057	1286480
4172	1286480
4342	1286480
4604	1286480
16094	1286480
122	1286480
1741	1286480
17305	1286480
17389	1286480
4684	1286480
4191	1286480
4305	1286480
1752	1290490
4085	1290490
3871	1290490
5395	1290490
6426	1290490
5608	1290490
4191	1290490
7481	1290490
1710	1290490
19	1290490
42152	1290490
5154	1290490
7208	1290490
4106	1290490
1742	1290490
1773	1290490
4305	1290490
6815	1290490
21	1290490
87918	1299170
4434	1299170
4325	1299170
4085	1299170
3916	1299170
552282	1299170
4305	1299170
97376	1299170
4726	1299170
1654	1299170
4182	1299170
597	1299170
10235	1299170
916648	1299170
1742	1299170
3834	1299170
4947	1299170
1702	1299170
122	1299170
1695	1307550
1702	1307550
19	1307550
493	1307550
1685	1307550
4085	1307550
4747	1307550
492	1307550
255534	1307550
1646	1307550
4182	1307550
1697	1307550
1662	1307550
3859	1307550
1100689	1307550
3810	1307550
122	1307550
1643	1307550
3843	1307550
1664	1341290
3843	1341290
21	1341290
1721	1341290
5613	1341290
1742	1341290
4166	1341290
4342	1341290
4106	1341290
597	1341290
1667	1341290
3839	1341290
769306	1341290
1685	1341290
3859	1341290
4508	1341290
4191	1341290
1684	1341290
5716	1341290
597	1354910
1738	1354910
4182	1354910
4191	1354910
4726	1354910
4136	1354910
21	1354910
1698	1354910
5395	1354910
6869	1354910
1664	1354910
1654	1354910
5851	1354910
4094	1354910
4166	1354910
30358	1354910
5350	1354910
4231	1356040
4474	1356040
3964	1356040
4236	1356040
21	1356040
1695	1356040
4182	1356040
3916	1356040
1684	1356040
3993	1356040
4004	1356040
150626	1356040
5125	1356040
3959	1356040
1720	1356040
1646	1356040
1732	1356040
19	1356040
122	1356040
4182	1367980
3993	1367980
1719	1367980
1708	1367980
1684	1367980
1659	1367980
4191	1367980
4684	1367980
1697	1367980
3814	1367980
21	1367980
42804	1367980
3942	1367980
3810	1367980
599	1367980
9	1367980
492	1367980
19	1367980
5502	1367980
9	1368870
599	1368870
1708	1368870
1678	1368870
1775	1368870
3993	1368870
7569	1368870
17389	1368870
4325	1368870
3859	1368870
4182	1368870
3987	1368870
14139	1368870
4684	1368870
17305	1368870
4172	1368870
4191	1368870
4305	1368870
4168	1368870
1628	1369630
7208	1369630
4342	1369630
6971	1369630
3835	1369630
4172	1369630
4231	1369630
19	1369630
4085	1369630
6815	1369630
4046	1369630
1659	1369630
4604	1369630
29482	1369630
1756	1369630
4182	1369630
4166	1369630
3871	1369630
4026	1369630
4085	1402110
9551	1402110
6971	1402110
4252	1402110
3942	1402110
19	1402110
4166	1402110
4295	1402110
5716	1402110
3993	1402110
44868	1402110
597	1402110
4947	1402110
1646	1402110
4434	1402110
1742	1402110
4231	1402110
3955	1402110
5608	1402110
597	1410830
17894	1410830
599	1410830
1654	1410830
4195	1410830
1625	1410830
1687	1410830
5363	1410830
1719	1410830
4305	1410830
4057	1410830
4747	1410830
4726	1410830
4136	1410830
4182	1410830
5350	1410830
5395	1410830
1773	1410830
4191	1410830
19	1410840
4106	1410840
3839	1410840
4252	1410840
1684	1410840
4036	1410840
4057	1410840
5796	1410840
3993	1410840
4182	1410840
113	1410840
492	1410840
1773	1410840
1625	1410840
1774	1410840
5395	1410840
1663	1410840
8666	1410840
3877	1410840
597	1410870
1664	1410870
4057	1410870
4166	1410870
4182	1410870
4145	1410870
4234	1410870
21	1410870
3834	1410870
3839	1410870
4191	1410870
113	1410870
492	1410870
1654	1410870
220585	1442360
3859	1442360
1702	1442360
599	1442360
7332	1442360
8945	1442360
3839	1442360
30358	1442360
4094	1442360
6730	1442360
1775	1442360
4182	1442360
5125	1442360
1695	1442360
3810	1442360
1645	1442360
4328	1442360
4191	1442360
4252	1442360
5608	1448030
1742	1448030
6426	1448030
4947	1448030
4726	1448030
8369	1448030
4562	1448030
4094	1448030
4342	1448030
492	1448030
4182	1448030
1773	1448030
11014	1448030
13782	1448030
3871	1448030
13906	1448030
15277	1448030
3964	1448030
5716	1448030
1644	1458140
1662	1458140
3835	1458140
19	1458140
7332	1458140
10383	1458140
4191	1458140
3810	1458140
599	1458140
1667	1458140
1643	1458140
3859	1458140
3834	1458140
1742	1458140
3978	1458140
1702	1458140
4166	1458140
3942	1458140
21	1458140
1687	1486630
1708	1486630
599	1486630
492	1486630
4182	1486630
1774	1486630
4166	1486630
3993	1486630
4667	1486630
6378	1486630
9	1486630
6052	1486630
4026	1486630
97070	1486630
4637	1486630
4791	1486630
3964	1486630
19	1486630
9204	1486630
1752	1493520
8253	1493520
1775	1493520
3959	1493520
1774	1493520
4191	1493520
4791	1493520
1695	1493520
597	1493520
4305	1493520
1708	1493520
1755	1493520
1621	1493520
4885	1493520
1716	1493520
4758	1493520
492	1493520
19	1493520
3834	1493520
745697	1497640
1775	1497640
4191	1497640
8369	1497640
17015	1497640
4195	1497640
4305	1497640
4252	1497640
1684	1497640
12686	1497640
1687	1497640
4057	1497640
597	1497640
3859	1497640
9	1497640
5613	1497640
5716	1497640
17305	1497640
122	1497640
3859	1502660
745697	1502660
1664	1502660
5716	1502660
1775	1502660
4094	1502660
3871	1502660
6426	1502660
12057	1502660
14139	1502660
1674	1502660
6378	1502660
5502	1502660
3843	1502660
31275	1502660
4115	1502660
8369	1502660
10695	1502660
17389	1502660
1664	1507190
5716	1507190
6129	1507190
4295	1507190
1673	1507190
5794	1507190
1742	1507190
4182	1507190
4191	1507190
4234	1507190
3968	1507190
3834	1507190
1698	1507190
3942	1507190
4166	1507190
492	1507190
1738	1507190
3839	1507190
21	1507190
21	1507530
1698	1507530
6691	1507530
560542	1507530
3834	1507530
1738	1507530
1755	1507530
8369	1507530
5716	1507530
1742	1507530
42152	1507530
3871	1507530
3964	1507530
492	1507530
3942	1507530
1719	1507530
4004	1507530
7743	1507530
599	1510580
1643	1510580
492	1510580
4191	1510580
4136	1510580
4726	1510580
84	1510580
1663	1510580
8945	1510580
9204	1510580
3987	1510580
597	1510580
4175	1510580
3839	1510580
4202	1510580
4182	1510580
3810	1510580
1654	1510580
5350	1510580
9	1511950
122	1511950
4305	1511950
4155	1511950
3964	1511950
21	1511950
4325	1511950
4106	1511950
4085	1511950
4182	1511950
4195	1511950
1708	1511950
4231	1511950
10695	1511950
17305	1511950
1741	1511950
4434	1511950
21725	1511950
14139	1511950
1645	1522820
1685	1522820
4136	1522820
1684	1522820
4508	1522820
21	1522820
3993	1522820
3968	1522820
4182	1522820
4252	1522820
1719	1522820
4195	1522820
9	1522820
3814	1522820
6730	1522820
19	1522820
3859	1522820
1697	1522820
3843	1522820
4252	1532200
6702	1532200
5794	1532200
3834	1532200
4136	1532200
16598	1532200
1695	1532200
5125	1532200
599	1532200
6129	1532200
4182	1532200
3859	1532200
1685	1532200
4191	1532200
1643	1532200
3810	1532200
3968	1532200
1664	1532200
10383	1532200
97376	1536090
87918	1536090
5350	1536090
6815	1536090
3920	1536090
4195	1536090
1742	1536090
4726	1536090
4305	1536090
220585	1536090
3871	1536090
4182	1536090
597	1536090
1695	1536090
599	1536090
3834	1536090
10235	1536090
12472	1536090
1702	1536090
4637	1545990
5502	1545990
6971	1545990
1687	1545990
6625	1545990
5030	1545990
4166	1545990
4004	1545990
1667	1545990
4085	1545990
21725	1545990
4400	1545990
122	1545990
1742	1545990
5796	1545990
4115	1545990
19	1545990
599	1545990
4137	1545990
599	1547890
3964	1547890
4695	1547890
4305	1547890
4182	1547890
1654	1547890
1695	1547890
46348	1547890
9626	1547890
492	1547890
5160	1547890
12472	1547890
4328	1547890
3810	1547890
9	1547890
916648	1547890
1643	1547890
4726	1547890
14139	1562780
1775	1562780
6815	1562780
12472	1562780
1708	1562780
4155	1562780
7569	1562780
3859	1562780
8945	1562780
492	1562780
597	1562780
4182	1562780
1666	1562780
17389	1562780
9	1562780
1770	1562780
1741	1562780
3871	1562780
4791	1562780
1664	1564790
1698	1564790
15277	1564790
4295	1564790
5716	1564790
6129	1564790
4182	1564790
1742	1564790
3916	1564790
1777	1564790
4252	1564790
61357	1564790
21	1564790
6815	1564790
3834	1564790
3871	1564790
492	1564790
4166	1564790
4305	1564790
122	1578650
1742	1578650
492	1578650
6815	1578650
1755	1578650
6971	1578650
4295	1578650
4166	1578650
3834	1578650
21	1578650
1698	1578650
42152	1578650
7556	1578650
4115	1578650
3942	1578650
7702	1578650
17389	1578650
11014	1578650
5030	1578650
1702	1596730
3799	1596730
6426	1596730
6971	1596730
1742	1596730
597	1596730
3964	1596730
599	1596730
3942	1596730
4166	1596730
1719	1596730
21	1596730
12472	1596730
5160	1596730
10235	1596730
1698	1596730
4115	1596730
3871	1596730
4136	1596730
1685	1599600
12472	1599600
5125	1599600
4840	1599600
7332	1599600
597	1599600
7481	1599600
9	1599600
42804	1599600
4791	1599600
4182	1599600
19	1599600
3920	1599600
3841	1599600
3959	1599600
1643	1599600
1716	1599600
4726	1599600
3843	1599600
21	1599660
3859	1599660
10816	1599660
7368	1599660
4726	1599660
19	1599660
597	1599660
4840	1599660
1756	1599660
4747	1599660
4305	1599660
4166	1599660
3841	1599660
1625	1599660
1685	1599660
5350	1599660
3843	1599660
4191	1599660
5395	1599660
122	1608450
1720	1608450
4345	1608450
4747	1608450
3871	1608450
4236	1608450
1667	1608450
3839	1608450
1741	1608450
4231	1608450
19	1608450
1698	1608450
4604	1608450
4325	1608450
6815	1608450
9541	1608450
4182	1608450
4342	1608450
492	1608450
97376	1623700
552282	1623700
30358	1623700
4726	1623700
1654	1623700
1742	1623700
597	1623700
599	1623700
4085	1623700
1684	1623700
5350	1623700
4182	1623700
87918	1623700
22602	1623700
5652	1623700
3810	1623700
3799	1623700
1643	1623700
1702	1623700
4252	1631470
4328	1631470
4726	1631470
599	1631470
1654	1631470
9157	1631470
13577	1631470
3920	1631470
7481	1631470
4305	1631470
17894	1631470
5350	1631470
3834	1631470
3810	1631470
1695	1631470
15564	1631470
87918	1631470
10235	1631470
4747	1631470
3798	1634080
4106	1634080
3993	1634080
3871	1634080
4342	1634080
4182	1634080
7948	1634080
21	1634080
9541	1634080
5537	1634080
1664	1634080
4736	1634080
3834	1634080
7250	1634080
19	1634080
5379	1634080
1625	1634080
6815	1634080
5716	1634080
122	1646850
16598	1646850
5794	1646850
4695	1646850
12472	1646850
1643	1646850
5981	1646850
1678	1646850
9	1646850
7926	1646850
1702	1646850
6971	1646850
15045	1646850
7332	1646850
4191	1646850
1695	1646850
3839	1646850
1697	1646850
3854	1646850
7208	1647770
4305	1647770
22602	1647770
21	1647770
3810	1647770
1662	1647770
1684	1647770
4106	1647770
1702	1647770
597	1647770
122	1647770
4182	1647770
30358	1647770
4726	1647770
3799	1647770
3834	1647770
87918	1647770
1654	1647770
1742	1647770
12472	1649080
599	1649080
5851	1649080
4182	1649080
5350	1649080
492	1649080
4695	1649080
4711	1649080
1036	1649080
4726	1649080
1708	1649080
4004	1649080
1643	1649080
9	1649080
4328	1649080
597	1649080
3810	1649080
4136	1649080
4195	1649080
1687	1659040
97070	1659040
3814	1659040
1695	1659040
4175	1659040
1664	1659040
21	1659040
4145	1659040
4345	1659040
9204	1659040
4136	1659040
4845	1659040
4182	1659040
21978	1659040
19	1659040
3810	1659040
3859	1659040
4667	1659040
1774	1659040
19	1672140
9	1672140
4684	1672140
4305	1672140
1697	1672140
4845	1672140
3942	1672140
4295	1672140
1719	1672140
5030	1672140
4878	1672140
7332	1672140
597	1672140
1774	1672140
7743	1672140
3810	1672140
1663	1672140
3813	1672140
3814	1672140
21	1676840
122	1676840
17389	1676840
1685	1676840
3959	1676840
3841	1676840
1684	1676840
1717	1676840
7368	1676840
1695	1676840
4182	1676840
1775	1676840
9	1676840
10695	1676840
1741	1676840
1770	1676840
1716	1676840
3843	1676840
3859	1676840
1742	1677310
122	1677310
10679	1677310
1684	1677310
3964	1677310
4252	1677310
6815	1677310
4166	1677310
492	1677310
6426	1677310
4562	1677310
4085	1677310
44868	1677310
5608	1677310
1721	1677310
10695	1677310
4325	1677310
3871	1677310
3854	1677310
4434	1687950
1742	1687950
4305	1687950
21	1687950
1756	1687950
1680	1687950
7948	1687950
1687	1687950
5613	1687950
6378	1687950
4667	1687950
9551	1687950
4325	1687950
4085	1687950
4182	1687950
122	1687950
6971	1687950
10695	1687950
1741	1687950
597	1702970
916648	1702970
1664	1702970
4085	1702970
3839	1702970
4166	1702970
1654	1702970
1676	1702970
1695	1702970
5537	1702970
30358	1702970
17894	1702970
4726	1702970
4252	1702970
3834	1702970
4305	1702970
492	1702970
5350	1702970
21	1702970
5547	1702980
4885	1702980
4191	1702980
5350	1702980
7926	1702980
4166	1702980
5752	1702980
4295	1702980
3993	1702980
4182	1702980
1743	1702980
113	1702980
3814	1702980
3942	1702980
7208	1702980
4255	1702980
6730	1702980
1774	1702980
19	1702980
19	1702990
492	1702990
1647	1702990
4057	1702990
5796	1702990
3993	1702990
7481	1702990
7250	1702990
113	1702990
4182	1702990
6730	1702990
42804	1702990
3959	1702990
7208	1702990
4252	1702990
4975	1702990
4234	1702990
5350	1702990
3834	1703140
5652	1703140
597	1703140
599	1703140
4252	1703140
4195	1703140
4305	1703140
5350	1703140
4182	1703140
21	1703140
4166	1703140
492	1703140
15564	1703140
30358	1703140
7208	1703140
5900	1703140
4191	1703140
1697	1703140
4726	1703140
21	1712840
1684	1712840
4252	1712840
122	1712840
1719	1712840
4136	1712840
1663	1712840
4236	1712840
7481	1712840
4182	1712840
1774	1712840
19	1712840
4231	1712840
4508	1712840
3843	1712840
6730	1712840
3859	1712840
1685	1712840
353880	1712840
19	1727490
21	1727490
4106	1727490
11014	1727490
4726	1727490
3964	1727490
4342	1727490
4604	1727490
1684	1727490
4136	1727490
3993	1727490
7481	1727490
122	1727490
3834	1727490
3871	1727490
4166	1727490
6915	1727490
31275	1727490
4182	1727490
1664	1730590
3839	1730590
4182	1730590
4166	1730590
3834	1730590
1755	1730590
3968	1730590
5537	1730590
4026	1730590
1663	1730590
7926	1730590
1625	1730590
3942	1730590
1742	1730590
4295	1730590
4136	1730590
7208	1730590
6625	1730590
21	1730590
17894	1733060
1738	1733060
552282	1733060
4182	1733060
560542	1733060
4195	1733060
4305	1733060
3871	1733060
4094	1733060
4726	1733060
4136	1733060
3834	1733060
97376	1733060
1654	1733060
6815	1733060
4252	1733060
597	1733060
1698	1733060
5350	1733060
7178	1741160
3859	1741160
4195	1741160
1773	1741160
1751	1741160
7481	1741160
1775	1741160
552282	1741160
3878	1741160
1719	1741160
3993	1741160
5055	1741160
3843	1741160
5350	1741160
5711	1741160
597	1741160
8666	1741160
701	1741160
5379	1741160
4736	1742020
1775	1742020
3993	1742020
492	1742020
1684	1742020
3916	1742020
6691	1742020
4182	1742020
7208	1742020
7368	1742020
4726	1742020
1721	1742020
4085	1742020
19	1742020
1773	1742020
1743	1742020
113	1742020
3871	1742020
3964	1742020
599	1755300
9	1755300
597	1755300
4711	1755300
9204	1755300
16689	1755300
5752	1755300
5851	1755300
4695	1755300
255534	1755300
492	1755300
4252	1755300
8945	1755300
12472	1755300
7332	1755300
4182	1755300
3810	1755300
4328	1755300
1643	1755300
1702	1759380
122	1759380
97376	1759380
4057	1759380
30358	1759380
5350	1759380
5851	1759380
4136	1759380
5411	1759380
4182	1759380
3964	1759380
599	1759380
87918	1759380
4305	1759380
4726	1759380
3834	1759380
3834	1761260
9204	1761260
4166	1761260
5608	1761260
4342	1761260
4182	1761260
492	1761260
21	1761260
5125	1761260
4252	1761260
3987	1761260
1742	1761260
7208	1761260
4191	1761260
1697	1761260
7481	1761260
7250	1761260
597	1761260
6869	1761260
6971	1764390
3799	1764390
9541	1764390
1684	1764390
4085	1764390
4252	1764390
4182	1764390
4305	1764390
3871	1764390
4345	1764390
4667	1764390
7208	1764390
44868	1764390
1742	1764390
6426	1764390
3964	1764390
4486	1764390
4726	1764390
4947	1764390
220585	1769420
4328	1769420
1643	1769420
1684	1769420
5125	1769420
1697	1769420
599	1769420
1669	1769420
1662	1769420
6869	1769420
4182	1769420
122	1769420
3810	1769420
4747	1769420
7332	1769420
9	1769420
4191	1769420
4791	1769420
12472	1769420
1621	1808490
5125	1808490
255534	1808490
1643	1808490
1669	1808490
13782	1808490
189941	1808490
1752	1808490
87	1808490
3810	1808490
4166	1808490
5752	1808490
1654	1808490
492	1808490
1027	1808490
597	1808490
7926	1808490
8253	1808490
599	1808490
1628	1809540
29482	1809540
17894	1809540
21	1809540
4345	1809540
4604	1809540
3942	1809540
16094	1809540
4182	1809540
6915	1809540
4106	1809540
1751	1809540
4026	1809540
3871	1809540
1625	1809540
19	1809540
6815	1809540
1742	1809540
492	1809540
791774	1811990
1091588	1811990
1759	1811990
1741	1811990
4711	1811990
9	1811990
5125	1811990
4305	1811990
1684	1811990
7481	1811990
7332	1811990
3871	1811990
1666	1811990
4026	1811990
14139	1811990
3959	1811990
32322	1811990
1716	1811990
4182	1811990
5432	1812820
615955	1812820
1664	1812820
122	1812820
9	1812820
1036	1812820
3810	1812820
560542	1812820
17305	1812820
4747	1812820
492	1812820
1721	1812820
5502	1812820
255534	1812820
113	1812820
31275	1812820
4115	1812820
599	1812820
4182	1812820
3859	1818750
4736	1818750
3871	1818750
4305	1818750
1671	1818750
10397	1818750
1751	1818750
4136	1818750
6815	1818750
7743	1818750
6691	1818750
4747	1818750
1685	1818750
113	1818750
19	1818750
3878	1818750
4158	1818750
4562	1818750
1684	1818750
5395	1819450
4726	1819450
1654	1819450
5350	1819450
7250	1819450
1681	1819450
1719	1819450
6815	1819450
21	1819450
4085	1819450
4182	1819450
597	1819450
4106	1819450
3834	1819450
1625	1819450
4136	1819450
7208	1819450
19	1819450
1742	1819450
4057	1819460
97376	1819460
1695	1819460
1684	1819460
4726	1819460
15564	1819460
4136	1819460
1742	1819460
5652	1819460
4182	1819460
122	1819460
3799	1819460
7208	1819460
3834	1819460
1654	1819460
552282	1819460
4305	1819460
21	1819460
597	1819460
19	1850360
597	1850360
4136	1850360
1697	1850360
4166	1850360
4085	1850360
113	1850360
1685	1850360
3843	1850360
3859	1850360
5395	1850360
1625	1850360
4726	1850360
5154	1850360
14139	1850510
17305	1850510
599	1850510
1708	1850510
4325	1850510
21725	1850510
6426	1850510
17389	1850510
4182	1850510
17894	1850510
4975	1850510
1756	1850510
122	1850510
4434	1850510
9	1850510
3964	1850510
1678	1850510
3871	1850510
7569	1850510
17389	1870300
14139	1870300
5125	1870300
4325	1870300
1684	1870300
1708	1870300
1678	1870300
4535	1870300
3916	1870300
3993	1870300
3859	1870300
16250	1870300
1770	1870300
4684	1870300
3959	1870300
1775	1870300
1741	1870300
1716	1870300
9	1870300
29482	1887840
5395	1887840
122	1887840
1695	1887840
4726	1887840
4191	1887840
4604	1887840
9157	1887840
3854	1887840
1742	1887840
19	1887840
4158	1887840
4136	1887840
4231	1887840
4195	1887840
4106	1887840
1697	1887840
4166	1887840
6869	1887840
113	1902490
4182	1902490
4145	1902490
1774	1902490
1742	1902490
7926	1902490
5350	1902490
4234	1902490
56690	1902490
3839	1902490
21	1902490
21978	1902490
4136	1902490
597	1902490
19	1902490
1719	1902490
5752	1902490
7481	1902490
4191	1902490
4325	1903340
1742	1903340
10695	1903340
4604	1903340
4231	1903340
4191	1903340
29482	1903340
4747	1903340
3835	1903340
19	1903340
492	1903340
7926	1903340
1684	1903340
1756	1903340
122	1903340
4182	1903340
4434	1903340
3834	1903340
3854	1903340
492	1911390
3843	1911390
1775	1911390
5711	1911390
21	1911390
1685	1911390
3839	1911390
3859	1911390
3993	1911390
9551	1911390
4182	1911390
4191	1911390
176981	1911390
699	1911390
6041	1911390
4172	1911390
4136	1911390
1774	1911390
4947	1911390
19	1937700
9204	1937700
492	1937700
4064	1937700
1659	1937700
4166	1937700
4182	1937700
113	1937700
599	1937700
4255	1937700
1662	1937700
6730	1937700
1774	1937700
1773	1937700
4400	1937700
14139	1940340
3959	1940340
10695	1940340
1742	1940340
3952	1940340
4474	1940340
3871	1940340
122	1940340
6815	1940340
1741	1940340
5125	1940340
4252	1940340
4604	1940340
1720	1940340
7432	1940340
4182	1940340
1716	1940340
1759	1940340
1677	1940340
21	1951230
3834	1951230
492	1951230
3959	1951230
4726	1951230
597	1951230
1687	1951230
1716	1951230
4136	1951230
3920	1951230
7481	1951230
11333	1951230
9	1951230
4305	1951230
4191	1951230
4791	1951230
3964	1951230
3841	1951230
1685	1951230
3799	1966420
4486	1966420
4305	1966420
492	1966420
44868	1966420
6971	1966420
7948	1966420
4252	1966420
8945	1966420
1684	1966420
42152	1966420
597	1966420
6426	1966420
7208	1966420
4166	1966420
21	1966420
11014	1966420
1742	1966420
4182	1966420
17894	1972710
1738	1972710
4726	1972710
560542	1972710
6815	1972710
4252	1972710
5350	1972710
4182	1972710
11123	1972710
4234	1972710
97376	1972710
597	1972710
552282	1972710
1654	1972710
1698	1972710
3871	1972710
4195	1972710
1742	1973530
3854	1973530
1741	1973530
17305	1973530
4085	1973530
4604	1973530
3871	1973530
6730	1973530
19	1973530
3942	1973530
3959	1973530
4305	1973530
113	1973530
4325	1973530
3799	1973530
14139	1973530
1756	1973530
4182	1973530
9	1973530
3799	1989270
6426	1989270
11014	1989270
4182	1989270
3839	1989270
9551	1989270
599	1989270
4474	1989270
5923	1989270
21	1989270
1751	1989270
122	1989270
1721	1989270
1742	1989270
1667	1989270
4486	1989270
4947	1989270
6815	1989270
3854	1989270
492	1990740
699	1990740
5390	1990740
7368	1990740
4182	1990740
10816	1990740
597	1990740
4840	1990740
5230	1990740
3841	1990740
5708	1990740
4136	1990740
701	1990740
3859	1990740
1775	1990740
1773	1990740
1644	1990740
1100687	1990740
599	1990740
113	1996500
3859	1996500
1662	1996500
3843	1996500
9271	1996500
4191	1996500
1775	1996500
1685	1996500
5372	1996500
1651	1996500
19995	1996500
1741	1996500
745697	1996500
9	1996500
5186	1996500
42152	1996500
4136	1996500
4252	1996500
3839	1996500
4231	2015240
1646	2015240
1716	2015240
4106	2015240
4191	2015240
1697	2015240
122	2015240
7481	2015240
6426	2015240
4604	2015240
1684	2015240
17770	2015240
4535	2015240
42804	2015240
6730	2015240
21725	2015240
1720	2015240
3959	2015240
29482	2015240
10235	2016460
97376	2016460
1697	2016460
599	2016460
44868	2016460
1742	2016460
1684	2016460
4305	2016460
4182	2016460
122	2016460
1702	2016460
12472	2016460
4747	2016460
87918	2016460
597	2016460
492	2016460
30358	2016460
3920	2016460
4726	2016460
916648	2019300
3834	2019300
4726	2019300
4136	2019300
1695	2019300
1742	2019300
5711	2019300
4325	2019300
1654	2019300
597	2019300
3964	2019300
4305	2019300
1741	2019300
4434	2019300
10695	2019300
122	2019300
7208	2019300
4747	2019300
9	2019300
1663	2021910
1775	2021910
1721	2021910
4136	2021910
4184	2021910
701	2021910
3839	2021910
19	2021910
597	2021910
7368	2021910
5350	2021910
4252	2021910
113	2021910
3859	2021910
1774	2021910
1770	2021910
9	2021910
17389	2021910
1741	2021910
3877	2068520
4136	2068520
6815	2068520
4252	2068520
4166	2068520
5608	2068520
5030	2068520
4604	2068520
7432	2068520
1714	2068520
5186	2068520
4342	2068520
1625	2068520
5379	2068520
597	2068520
3871	2068520
9	2068520
1710	2068520
3798	2068520
5537	2071500
6869	2071500
3839	2071500
6129	2071500
5716	2071500
97376	2071500
1697	2071500
4191	2071500
1684	2071500
4747	2071500
597	2071500
122	2071500
1664	2071500
1695	2071500
3834	2071500
4182	2071500
21	2071500
4166	2071500
1654	2071500
42804	2083160
4885	2083160
4026	2083160
5154	2083160
4791	2083160
1773	2083160
7432	2083160
1774	2083160
1667	2083160
4004	2083160
19	2083160
7250	2083160
3871	2083160
4637	2083160
4758	2083160
1716	2083160
5547	2083160
4094	2083160
3964	2083160
17894	2084930
1738	2084930
560542	2084930
1751	2084930
5350	2084930
1684	2084930
4136	2084930
4182	2084930
1654	2084930
11123	2084930
6815	2084930
9626	2084930
97376	2084930
597	2084930
552282	2084930
1698	2084930
3871	2084930
4195	2084930
4305	2084930
1752	2093940
3799	2093940
4305	2093940
3964	2093940
6815	2093940
1742	2093940
4486	2093940
597	2093940
1721	2093940
492	2093940
4182	2093940
1664	2093940
44868	2093940
1710	2093940
5154	2093940
4726	2093940
7208	2093940
4085	2093940
21	2093940
1710	2134320
21	2134320
4166	2134320
5900	2134320
5395	2134320
1742	2134320
42152	2134320
1625	2134320
1719	2134320
5923	2134320
6971	2134320
7250	2134320
4182	2134320
3834	2134320
4252	2134320
3839	2134320
4004	2134320
1714	2134320
4136	2134320
3834	2142680
5395	2142680
19	2142680
7481	2142680
4252	2142680
4305	2142680
4094	2142680
21	2142680
4166	2142680
4182	2142680
7948	2142680
492	2142680
5537	2142680
1625	2142680
1664	2142680
1773	2142680
597	2142680
4191	2142680
3839	2142680
3834	2142840
5537	2142840
1710	2142840
1695	2142840
7481	2142840
7250	2142840
21	2142840
1742	2142840
4166	2142840
3968	2142840
4182	2142840
1621	2142840
1664	2142840
122	2142840
13577	2142840
1625	2142840
7208	2142840
4191	2142840
1697	2142840
5547	2142850
1663	2142850
113	2142850
5030	2142850
4166	2142850
3993	2142850
4182	2142850
3859	2142850
19	2142850
6730	2142850
1774	2142850
4191	2142850
3839	2142850
6052	2142850
1777	2142850
21	2149010
1664	2149010
4182	2149010
1687	2149010
1742	2149010
3978	2149010
7208	2149010
4234	2149010
1625	2149010
5537	2149010
4975	2149010
1667	2149010
4166	2149010
4342	2149010
1697	2149010
3843	2161050
4182	2161050
21	2161050
3834	2161050
1625	2161050
3942	2161050
4305	2161050
7368	2161050
3859	2161050
3841	2161050
4508	2161050
5350	2161050
1685	2161050
5395	2161050
4106	2161050
19	2161050
5752	2161050
597	2161050
4726	2161050
17389	2176900
122	2176900
1741	2176900
4474	2176900
1742	2176900
4325	2176900
14139	2176900
1684	2176900
4604	2176900
1666	2176900
4486	2176900
4747	2176900
1770	2176900
6426	2176900
1685	2176900
9	2176900
599	2176900
10695	2176900
3859	2176900
597	2184770
3834	2184770
1654	2184770
5752	2184770
3942	2184770
21	2184770
30358	2184770
7250	2184770
1664	2184770
5652	2184770
3854	2184770
4195	2184770
1698	2184770
1738	2184770
4182	2184770
3871	2184770
4486	2184770
4305	2184770
6815	2184770
4736	2212330
1741	2212330
3798	2212330
4145	2212330
4085	2212330
4195	2212330
4562	2212330
4094	2212330
4305	2212330
13070	2212330
6815	2212330
4726	2212330
19	2212330
9	2212330
4777	2212330
3964	2212330
3871	2212330
14139	2212330
3810	2212330
1695	2272850
19	2272850
17894	2272850
1646	2272850
6815	2272850
6730	2272850
3843	2272850
597	2272850
3871	2272850
4191	2272850
7332	2272850
4182	2272850
1702	2272850
3859	2272850
8945	2272850
4236	2272850
3834	2272850
3810	2272850
1643	2272850
1685	2296990
1664	2296990
4726	2296990
5711	2296990
5716	2296990
1742	2296990
7481	2296990
6971	2296990
7250	2296990
17770	2296990
492	2296990
1667	2296990
3843	2296990
3859	2296990
21	2296990
597	2296990
5608	2296990
4166	2296990
3839	2296990
597	2303350
1654	2303350
1664	2303350
5350	2303350
4182	2303350
97376	2303350
10235	2303350
3871	2303350
3810	2303350
4695	2303350
1698	2303350
4166	2303350
599	2303350
4726	2303350
492	2303350
552282	2303350
44868	2303350
889937	2303350
3964	2303350
599	2304130
9	2304130
4195	2304130
3839	2304130
1697	2304130
4342	2304130
19995	2304130
4136	2304130
1667	2304130
3854	2304130
10397	2304130
5716	2304130
1625	2304130
5900	2304130
5395	2304130
1663	2304130
8666	2304130
3871	2304130
4191	2304130
21	2339580
597	2339580
3834	2339580
3959	2339580
3871	2339580
4562	2339580
4195	2339580
4305	2339580
6815	2339580
1751	2339580
19	2339580
4604	2339580
9	2339580
4106	2339580
1666	2339580
1716	2339580
1741	2339580
42804	2339580
791774	2339580
3968	2353760
1719	2353760
4175	2353760
5350	2353760
1684	2353760
3987	2353760
1678	2353760
1775	2353760
4191	2353760
3810	2353760
4172	2353760
19	2353760
4182	2353760
597	2353760
599	2353760
492	2353760
9	2353760
4684	2353760
4305	2353760
122	2373630
4004	2373630
7569	2373630
4166	2373630
4182	2373630
7743	2373630
4325	2373630
5125	2373630
6971	2373630
3964	2373630
3871	2373630
4474	2373630
4604	2373630
4172	2373630
3916	2373630
1695	2373630
7432	2373630
1716	2373630
113	2373630
1666	2379780
1716	2379780
1677	2379780
597	2379780
791774	2379780
4026	2379780
3871	2379780
6426	2379780
1654	2379780
1741	2379780
1773	2379780
5125	2379780
1091588	2379780
32322	2379780
4182	2379780
9	2379780
3964	2379780
4711	2379780
3959	2379780
1091588	2400510
1716	2400510
3871	2400510
597	2400510
5125	2400510
1684	2400510
16250	2400510
3964	2400510
1677	2400510
4845	2400510
11123	2400510
4026	2400510
9	2400510
1666	2400510
32322	2400510
791774	2400510
3959	2400510
4182	2400510
122	2400510
4106	2413160
1625	2413160
4191	2413160
1684	2413160
6948	2413160
7250	2413160
1663	2413160
3968	2413160
7926	2413160
12057	2413160
113	2413160
7481	2413160
1752	2413160
4252	2413160
19	2413160
8666	2413160
21	2413160
4036	2413160
5395	2413160
1695	2420110
4182	2420110
5752	2420110
21	2420110
4231	2420110
4166	2420110
4106	2420110
44868	2420110
1756	2420110
7481	2420110
1687	2420110
3859	2420110
7208	2420110
19	2420110
1742	2420110
3834	2420110
3835	2420110
122	2420110
1697	2420110
3964	2420510
723991	2420510
4637	2420510
597	2420510
7208	2420510
1773	2420510
4305	2420510
113	2420510
15564	2420510
4520	2420510
5154	2420510
1684	2420510
4085	2420510
42804	2420510
4885	2420510
4726	2420510
3959	2420510
3871	2420510
4182	2420510
4840	2433950
3964	2433950
597	2433950
5154	2433950
4036	2433950
4777	2433950
5379	2433950
8666	2433950
1625	2433950
4736	2433950
1774	2433950
4747	2433950
1775	2433950
4172	2433950
1773	2433950
3871	2433950
3968	2433950
5363	2433950
19	2433950
1664	2455920
1716	2455920
5125	2455920
1684	2455920
4004	2455920
4182	2455920
492	2455920
3871	2455920
3964	2455920
1716	2457890
4791	2457890
4046	2457890
1684	2457890
3835	2457890
5752	2457890
1755	2457890
1777	2457890
3993	2457890
7481	2457890
492	2457890
12057	2457890
4885	2457890
1774	2457890
19	2457890
4182	2457890
42804	2457890
3871	2457890
4562	2457890
21	2459280
5900	2459280
15277	2459280
4137	2459280
6426	2459280
7208	2459280
7250	2459280
6971	2459280
1742	2459280
4182	2459280
1621	2459280
8253	2459280
5395	2459280
3834	2459280
4191	2459280
4175	2459280
1697	2459280
4166	2459280
5608	2459280
19	2459610
1775	2459610
1697	2459610
3993	2459610
4136	2459610
1773	2459610
5851	2459610
3859	2459610
4637	2459610
5547	2459610
492	2459610
7178	2477650
597	2477650
9	2477650
4305	2477650
24003	2477650
5350	2477650
4486	2477650
3859	2477650
6426	2477650
7108	2477650
19	2477650
21	2477650
4136	2477650
1719	2477650
1674	2477650
3871	2477650
4726	2477650
4195	2477650
1770	2477650
1738	2485180
17894	2485180
21	2485180
1698	2485180
4182	2485180
5350	2485180
3871	2485180
7481	2485180
4195	2485180
4094	2485180
3834	2485180
5652	2485180
552282	2485180
97376	2485180
597	2485180
9626	2485180
1654	2485180
1664	2485180
4726	2485180
4758	2495130
1775	2495130
3859	2495130
4182	2495130
492	2495130
1773	2495130
3871	2495130
4791	2495130
19	2495130
4094	2495130
4004	2495130
3993	2495130
113	2497390
21	2497390
4252	2497390
597	2497390
5350	2497390
4234	2497390
4305	2497390
4182	2497390
7481	2497390
4191	2497390
1684	2497390
552282	2497390
5395	2497390
3834	2497390
5652	2497390
4726	2497390
4136	2497390
492	2497390
1695	2497390
1643	2498570
3810	2498570
97376	2498570
4094	2498570
6815	2498570
5350	2498570
4166	2498570
4252	2498570
599	2498570
4182	2498570
13782	2498570
30358	2498570
84	2498570
4172	2498570
1654	2498570
8122	2498570
5125	2498570
4726	2498570
8013	2498570
3810	2507640
3859	2507640
4175	2507640
1669	2507640
492	2507640
597	2507640
4166	2507640
5363	2507640
4182	2507640
599	2507640
4486	2507640
4191	2507640
12057	2507640
3839	2507640
113	2507640
1695	2507640
1654	2512920
4726	2512920
7332	2512920
9204	2512920
3810	2512920
16689	2512920
4845	2512920
1625	2512920
10235	2512920
3871	2512920
1742	2512920
5379	2512920
3964	2512920
1643	2512920
597	2512920
4562	2512920
122	2512920
1702	2512920
42152	2512920
5186	2528820
492	2528820
4182	2528820
1625	2528820
19	2528820
12057	2528820
21	2528820
4342	2528820
3993	2528820
3798	2528820
3871	2528820
4667	2528820
3854	2528820
5379	2528820
1774	2528820
3964	2528820
4166	2528820
7250	2528820
6276	2528820
42804	2543510
3859	2543510
5547	2543510
4885	2543510
492	2543510
4182	2543510
3978	2543510
4345	2543510
19	2543510
1719	2543510
1662	2543510
4342	2543510
3959	2543510
3835	2543510
3843	2543510
1659	2543510
1685	2543510
4711	2543510
4026	2543510
4255	2547140
4637	2547140
19	2547140
3964	2547140
4252	2547140
5154	2547140
3916	2547140
4004	2547140
3993	2547140
492	2547140
4182	2547140
1734	2547140
4758	2547140
4885	2547140
4026	2547140
1774	2547140
1773	2547140
3871	2547140
4791	2547140
21	2555760
4166	2555760
4094	2555760
3854	2555760
5186	2555760
1710	2555760
42152	2555760
6971	2555760
4182	2555760
113	2555760
492	2555760
3799	2555760
6815	2555760
1698	2555760
1654	2555760
11014	2555760
1714	2555760
3834	2555760
3871	2555760
597	2560120
122	2560120
7569	2560120
8122	2560120
17389	2560120
4325	2560120
1685	2560120
113	2560120
3859	2560120
3843	2560120
492	2560120
9	2560120
1770	2560120
4474	2560120
21725	2560120
4191	2560120
4791	2560120
14139	2560120
5652	2560240
1685	2560240
1664	2560240
3859	2560240
3841	2560240
4840	2560240
3968	2560240
492	2560240
19	2560240
5230	2560240
4026	2560240
1695	2560240
5395	2560240
21	2560240
10816	2560240
5537	2560240
3843	2560240
597	2560240
4136	2560240
1741	2561090
4325	2561090
1755	2561090
4562	2561090
6691	2561090
3993	2561090
4182	2561090
492	2561090
14139	2561090
10679	2561090
3799	2561090
113	2561090
3942	2561090
4085	2561090
122	2561090
1684	2561090
10695	2561090
3871	2561090
1710	2561090
1664	2570630
3871	2570630
4182	2570630
492	2570630
113	2570630
597	2570630
1654	2570630
4305	2570630
6129	2570630
4400	2570630
4094	2570630
5350	2570630
597	2571170
3878	2571170
1775	2571170
5350	2571170
4094	2571170
4791	2571170
4747	2571170
1685	2571170
7481	2571170
3843	2571170
3968	2571170
4102	2571170
7108	2571170
3859	2571170
699	2571170
7178	2571170
19	2571170
1773	2571170
599	2571170
1730	2598490
1664	2598490
15277	2598490
7926	2598490
4182	2598490
7208	2598490
42152	2598490
597	2598490
3964	2598490
4085	2598490
4305	2598490
3942	2598490
1708	2608270
1774	2608270
6378	2608270
3871	2608270
4345	2608270
4791	2608270
4026	2608270
4106	2608270
9204	2608270
3964	2608270
1742	2608270
599	2608270
1687	2608270
4175	2608270
4182	2608270
19	2608270
5765	2608270
4637	2608270
4667	2608270
4136	2642330
4840	2642330
4305	2642330
7178	2642330
7481	2642330
4158	2642330
5652	2642330
113	2642330
3859	2642330
7368	2642330
597	2642330
7108	2642330
1719	2642330
1775	2642330
4191	2642330
19	2642330
122	2653240
4172	2653240
1684	2653240
3987	2653240
19	2653240
4175	2653240
4231	2653240
21725	2653240
492	2653240
4667	2653240
29482	2653240
113	2653240
4777	2653240
4182	2653240
1697	2653240
3834	2653240
4486	2653240
21	2653240
1742	2653240
599	2672290
4184	2672290
1697	2672290
3987	2672290
4172	2672290
9	2672290
1775	2672290
113	2672290
1741	2672290
5350	2672290
3968	2672290
597	2672290
3859	2672290
4175	2672290
17389	2672290
1770	2672290
3843	2672290
122	2679460
4325	2679460
4604	2679460
10695	2679460
4231	2679460
1697	2679460
4305	2679460
17305	2679460
9	2679460
4486	2679460
14139	2679460
4191	2679460
4434	2679460
4085	2679460
1742	2679460
21	2679460
4182	2679460
16689	2679460
1741	2679460
597	2679690
19	2679690
4191	2679690
4085	2679690
4562	2679690
4195	2679690
4726	2679690
3839	2679690
3964	2679690
4791	2679690
6691	2679690
4166	2679690
1773	2679690
4305	2679690
1664	2679690
1665	2679690
8666	2679690
3798	2679690
4975	2679690
21	2684130
1664	2684130
113	2684130
122	2684130
1742	2684130
3968	2684130
7250	2684130
4182	2684130
1663	2684130
4191	2684130
4175	2684130
3839	2684130
1684	2684130
5716	2684130
4166	2684130
597	2689460
1773	2689460
4791	2689460
492	2689460
4094	2689460
7250	2689460
1775	2689460
3798	2689460
6730	2689460
3859	2689460
7368	2689460
3964	2689460
3871	2689460
3916	2689460
4004	2689460
1685	2689460
3841	2689460
4182	2689460
4252	2694420
4885	2694420
19	2694420
5796	2694420
7481	2694420
4182	2694420
597	2694420
3952	2694420
4345	2694420
9541	2694420
5851	2694420
4604	2694420
4637	2694420
1773	2694420
1646	2694420
4026	2694420
5154	2694420
4758	2694420
492	2694420
21	2704280
597	2704280
4166	2704280
5350	2704280
1684	2704280
4295	2704280
5716	2704280
699	2704280
3942	2704280
7250	2704280
4182	2704280
3968	2704280
4106	2704280
5395	2704280
1625	2704280
8666	2704280
4191	2704280
3839	2704280
4305	2704280
113	2707360
19	2707360
4145	2707360
4726	2707360
1625	2707360
5395	2707360
1684	2707360
1697	2707360
4191	2707360
4305	2707360
7250	2707360
4182	2707360
4106	2707360
4166	2707360
4036	2707360
1664	2707360
21	2707360
7948	2707360
3834	2707360
19	2707390
113	2707390
4182	2707390
97070	2707390
21	2707390
4166	2707390
5372	2707390
7481	2707390
7948	2707390
1742	2707390
1708	2707390
4036	2707390
1687	2707390
4106	2707390
3834	2707390
1697	2707390
3987	2707390
4172	2707390
1678	2707390
599	2709570
3843	2709570
3839	2709570
1643	2709570
4845	2709570
3810	2709570
8945	2709570
4191	2709570
597	2709570
4175	2709570
6276	2709570
492	2709570
3859	2709570
113	2709570
12472	2709570
4695	2709570
4182	2709570
10235	2709570
4202	2709570
19	2719150
4158	2719150
3871	2719150
1684	2719150
3993	2719150
7250	2719150
6730	2719150
4840	2719150
1685	2719150
3841	2719150
7368	2719150
3859	2719150
3964	2719150
7208	2719150
597	2719150
3798	2719150
4085	2719150
4231	2719150
4305	2719150
597	2730270
9	2730270
6129	2730270
1755	2730270
3942	2730270
1708	2730270
3968	2730270
6426	2730270
4182	2730270
1664	2730270
16598	2730270
3871	2730270
113	2730270
4726	2730270
492	2730270
4094	2730270
3799	2734920
9551	2734920
42152	2734920
1742	2734920
6971	2734920
97070	2734920
597	2734920
3871	2734920
6815	2734920
4726	2734920
1664	2734920
21	2734920
4085	2734920
11014	2734920
1698	2734920
4947	2734920
1719	2734920
5716	2734920
19995	2734920
3799	2739630
7208	2739630
42152	2739630
1742	2739630
7250	2739630
4085	2739630
5030	2739630
4305	2739630
6129	2739630
3942	2739630
4064	2739630
4166	2739630
4115	2739630
6052	2739630
5613	2739630
1751	2739630
5923	2739630
3854	2739630
4137	2739630
3798	2740090
599	2740090
560542	2740090
4845	2740090
492	2740090
19	2740090
1036	2740090
1664	2740090
3871	2740090
4342	2740090
5379	2740090
31275	2740090
4182	2740090
12472	2740090
3964	2740090
1625	2740090
113	2740090
3799	2747770
11014	2747770
42152	2747770
4182	2747770
4486	2747770
3964	2747770
4252	2747770
6426	2747770
3871	2747770
6869	2747770
492	2747770
12095	2747770
1751	2747770
6815	2747770
5186	2747770
5608	2747770
1742	2747770
31275	2747770
597	2747770
10816	2748400
1676	2748400
4195	2748400
4252	2748400
4057	2748400
1708	2748400
3993	2748400
1678	2748400
16094	2748400
5300	2748400
1775	2748400
113	2748400
3813	2748400
7368	2748400
3859	2748400
9	2748400
4975	2748400
493	2752710
597	2752710
7178	2752710
8093	2752710
7108	2752710
4726	2752710
1775	2752710
1625	2752710
4191	2752710
1719	2752710
7481	2752710
3968	2752710
1685	2752710
3859	2752710
3843	2752710
19	2752710
5350	2752710
3993	2752710
4136	2752710
122	2752930
1664	2752930
492	2752930
1742	2752930
7250	2752930
4182	2752930
3834	2752930
4191	2752930
3839	2752930
4295	2752930
5752	2752930
4559	2752930
21	2752930
19	2792960
597	2792960
113	2792960
492	2792960
4975	2792960
3993	2792960
1662	2792960
4182	2792960
1773	2792960
3959	2792960
5752	2792960
42804	2792960
3964	2792960
4004	2792960
1716	2792960
3841	2796010
4840	2796010
4136	2796010
5350	2796010
597	2796010
4747	2796010
1685	2796010
7368	2796010
16689	2796010
4106	2796010
7481	2796010
599	2796010
4726	2796010
19	2796010
492	2796010
7108	2796010
3920	2796010
3859	2796010
4182	2796010
3877	2805210
1663	2805210
3839	2805210
4191	2805210
3942	2805210
4115	2805210
5796	2805210
19	2805210
7250	2805210
21	2805210
1755	2805210
113	2805210
1023537	2805210
5395	2805210
4102	2805210
6730	2805210
4026	2805210
4036	2805210
1625	2805210
3834	2807290
5537	2807290
1742	2807290
4195	2807290
4305	2807290
6815	2807290
4252	2807290
1684	2807290
21	2807290
1719	2807290
113	2807290
3993	2807290
5350	2807290
6730	2807290
1664	2807290
3871	2807290
4191	2807290
1751	2807290
597	2807290
11014	2810090
3799	2810090
492	2810090
4182	2810090
113	2810090
597	2810090
599	2810090
42152	2810090
4726	2810090
4305	2810090
1674	2810090
3871	2810090
1719	2810090
4136	2810090
15277	2810090
122	2810090
1710	2810090
4137	2810090
9	2815770
3813	2815770
3942	2815770
1708	2815770
1673	2815770
4295	2815770
3993	2815770
113	2815770
8945	2815770
4182	2815770
12472	2815770
3871	2815770
1723	2815770
6730	2815770
1676	2815770
1716	2815770
4791	2815770
9	2816580
1666	2816580
19995	2816580
5923	2816580
9541	2816580
1681	2816580
5186	2816580
3993	2816580
32322	2816580
6730	2816580
4325	2816580
597	2816580
1716	2816580
42804	2816580
791774	2816580
3871	2816580
4195	2816580
4305	2816580
4726	2816580
113	2828500
87	2828500
7108	2828500
3859	2828500
7368	2828500
7178	2828500
9	2828890
1741	2828890
17770	2828890
3859	2828890
4182	2828890
3843	2828890
1685	2828890
1678	2828890
4168	2828890
113	2828890
3871	2828890
4791	2828890
14139	2828890
1775	2828890
3942	2828890
1755	2828890
1673	2828890
3993	2828890
4695	2828890
19	2831340
21	2831340
4255	2831340
4726	2831340
3964	2831340
4252	2831340
5608	2831340
4136	2831340
16250	2831340
3854	2831340
5716	2831340
5186	2831340
42804	2831340
1625	2831340
1716	2831340
1774	2831340
5379	2831340
4885	2831340
1720	2831340
1721	2835590
1667	2835590
1664	2835590
19	2835590
6378	2835590
97070	2835590
597	2835590
3859	2835590
1685	2835590
1738	2835590
5716	2835590
6129	2835590
4182	2835590
3839	2835590
4667	2835590
4345	2835590
113	2839600
21	2839600
14139	2839600
4191	2839600
3839	2839600
4791	2839600
21978	2839600
1684	2839600
4057	2839600
4172	2839600
4747	2839600
8122	2839600
122	2839600
9	2839600
1770	2839600
10695	2839600
3810	2839600
17389	2839600
1741	2839600
1755	2853590
3959	2853590
5125	2853590
3942	2853590
21	2853590
3952	2853590
599	2853590
1708	2853590
3871	2853590
3964	2853590
4604	2853590
4182	2853590
1759	2853590
6426	2853590
9	2853590
4026	2853590
4711	2853590
1716	2853590
8945	2853590
560542	2861560
4845	2861560
12472	2861560
1773	2861560
597	2861560
26921	2861560
4726	2861560
3871	2861560
4305	2861560
1719	2861560
1742	2861560
4136	2861560
599	2861560
1651	2861560
4695	2861560
1654	2861560
9204	2861560
5030	2861560
615955	2861560
113	2862670
5537	2862670
597	2862670
5794	2862670
3942	2862670
4182	2862670
5395	2862670
1625	2862670
4191	2862670
7250	2862670
3993	2862670
4026	2862670
6625	2862670
492	2862670
3839	2862670
1663	2862670
3968	2862670
1664	2862670
1664	2866410
1625	2866410
4342	2866410
4004	2866410
3968	2866410
7481	2866410
12057	2866410
4182	2866410
5981	2866410
1685	2866410
3841	2866410
3859	2866410
5537	2866410
6129	2866410
3871	2866410
113	2866410
492	2866410
597	2866410
8122	2866410
3834	2876980
1664	2876980
4182	2876980
5537	2876980
4195	2876980
4305	2876980
4252	2876980
1684	2876980
5716	2876980
1714	2876980
5186	2876980
6869	2876980
492	2876980
5900	2876980
4191	2876980
3839	2876980
1742	2876980
21	2876980
4166	2876980
3843	2881650
1667	2881650
3839	2881650
1721	2881650
3978	2881650
4166	2881650
21	2881650
3835	2881650
4191	2881650
16689	2881650
8369	2881650
5716	2881650
5125	2881650
3834	2881650
42804	2881650
3859	2881650
1719	2881650
3968	2881650
1685	2881650
122	2891770
4231	2891770
4345	2891770
1663	2891770
4191	2891770
5716	2891770
3993	2891770
19	2891770
21	2891770
113	2891770
122	2899450
1645	2899450
113	2899450
492	2899450
597	2899450
9	2899450
4085	2899450
7208	2899450
4182	2899450
19	2901040
4182	2901040
4191	2901040
4305	2901040
4252	2901040
4758	2901040
42804	2901040
1777	2901040
1774	2901040
3993	2901040
5765	2901040
492	2901040
113	2901550
9	2901550
5673	2901550
4057	2901550
19	2901550
1773	2901550
3871	2901550
4195	2901550
5125	2901550
4325	2901550
3916	2901550
12057	2901550
597	2901550
3859	2901550
1775	2901550
1741	2901550
5055	2901550
1685	2901550
4747	2901550
560542	2905170
615955	2905170
3964	2905170
4057	2905170
4182	2905170
599	2905170
492	2905170
12472	2905170
113	2905170
13382	2905170
1773	2905170
13782	2905170
8945	2905170
1684	2905170
4695	2905170
122	2905170
3871	2905170
4305	2905170
4726	2905170
5379	2905180
620519	2905180
3871	2905180
4106	2905180
9	2905180
19	2905180
7250	2905180
4305	2905180
3964	2905180
4057	2905180
12472	2905180
1708	2905180
4885	2905180
5537	2905180
4255	2905180
1720	2905180
1664	2905180
12057	2905180
1625	2905180
492	2921380
597	2921380
4736	2921380
19	2921380
4562	2921380
21	2921380
3871	2921380
9	2921380
599	2921380
4182	2921380
3964	2921380
1681	2921380
21	2937280
1664	2937280
113	2937280
492	2937280
7250	2937280
3968	2937280
6625	2937280
4182	2937280
5395	2937280
5537	2937280
4191	2937280
3839	2937280
4295	2937280
3835	2937280
5752	2937280
597	2942750
1773	2942750
492	2942750
5350	2942750
30358	2942750
1654	2942750
4182	2942750
1698	2942750
560542	2942750
3834	2942750
1738	2942750
4191	2942750
4305	2942750
4726	2942750
19	2952470
1721	2952470
492	2952470
3964	2952470
5379	2952470
1625	2952470
3871	2952470
4182	2952470
7250	2952470
1667	2952470
29482	2952470
3799	2952590
4342	2952590
4085	2952590
15277	2952590
6426	2952590
4726	2952590
597	2952590
16689	2952590
1721	2952590
1667	2952590
4182	2952590
4136	2952590
5716	2952590
1742	2952590
5186	2952590
21	2952590
1710	2952590
5608	2952590
745697	2952590
3843	2955840
3841	2955840
3968	2955840
4726	2955840
4791	2955840
19	2955840
1680	2955840
3993	2955840
4637	2955840
7368	2955840
1743	2955840
492	2955840
3920	2955840
5350	2955840
12472	2955840
7178	2955840
3859	2955840
4136	2955840
1773	2955840
597	2968900
1698	2968900
21	2968900
4182	2968900
3871	2968900
1654	2968900
1710	2968900
4400	2968900
4094	2968900
113	2968900
492	2968900
9	2969320
1645	2969320
1708	2969320
1676	2969320
7332	2969320
6426	2969320
6730	2969320
113	2969320
8945	2969320
4182	2969320
1717	2969320
4094	2969320
1664	2969320
3813	2969320
4191	2969320
4342	2969320
3835	2969320
856791	2972870
19	2972870
492	2972870
4057	2972870
3993	2972870
3814	2972870
4191	2972870
21978	2972870
122	2972870
3859	2972870
4840	2972870
1775	2972870
4231	2972870
1684	2972870
4106	2973240
4182	2973240
1752	2973240
4166	2973240
1654	2973240
19	2973240
21	2973240
4046	2973240
4191	2973240
4562	2973240
7250	2973240
12057	2973240
5395	2973240
3877	2973240
1697	2973240
3834	2973240
4145	2973240
4195	2973240
4252	2973240
599	2973950
9204	2973950
4604	2973950
6426	2973950
1695	2973950
6971	2973950
4175	2973950
4182	2973950
4486	2973950
3834	2973950
113	2973950
1654	2973950
1714	2973950
5900	2974290
1710	2974290
4166	2974290
5608	2974290
3839	2974290
4182	2974290
4191	2974290
4234	2974290
113	2974290
7250	2974290
597	2974290
492	2974290
4094	2974290
4400	2974290
4474	2975950
4182	2975950
1742	2975950
4747	2975950
4791	2975950
4508	2975950
7481	2975950
3993	2975950
17305	2975950
5711	2975950
4046	2975950
4057	2975950
21	2975950
10695	2975950
6426	2975950
4155	2975950
1684	2975950
122	2975950
9	2975950
599	2979950
3810	2979950
6815	2979950
5350	2979950
4182	2979950
1702	2979950
3968	2979950
1664	2979950
1643	2979950
5537	2979950
3871	2979950
113	2979950
9	2989390
1664	2989390
5350	2989390
4182	2989390
4520	2989390
4234	2989390
597	2989390
599	2989390
87918	2989390
3871	2989390
4726	2989390
1654	2989390
4195	2989390
19	2999540
9	2999540
5350	2999540
4295	2999540
30358	2999540
3942	2999540
1775	2999540
4747	2999540
8945	2999540
5711	2999540
14139	2999540
3859	2999540
1084988	2999540
1741	2999540
17305	2999540
916648	2999540
4975	2999540
4305	2999540
4726	2999540
492	3005180
597	3005180
4726	3005180
1664	3005180
7569	3005180
6129	3005180
113	3005180
4182	3005180
3964	3005180
3871	3005180
3859	3006280
597	3006280
4747	3006280
4508	3006280
3841	3006280
7368	3006280
30358	3006280
4191	3006280
7481	3006280
22602	3006280
4791	3006280
19	3006280
1685	3006280
4136	3006280
4726	3006280
1637	3006280
122	3006280
1654	3006280
5350	3006280
5537	3015650
597	3015650
4295	3015650
3942	3015650
10679	3015650
6129	3015650
6625	3015650
4182	3015650
1664	3015650
1625	3015650
4191	3015650
3839	3015650
1721	3017580
1738	3017580
9541	3017580
1698	3017580
599	3017580
5186	3017580
6129	3017580
21	3017580
4342	3017580
4182	3017580
5716	3017580
5673	3017580
1667	3017580
4166	3017580
1687	3017580
1664	3017580
3839	3017580
4191	3017580
6625	3017580
1770	3024410
32322	3024410
9	3024410
791774	3024410
1698	3024410
9271	3024410
4094	3024410
6052	3024410
4342	3024410
16094	3024410
16250	3024410
17389	3024410
3968	3024410
1716	3024410
3959	3024410
4191	3024410
6426	3024410
4252	3024410
4604	3024410
19	3028500
21	3028500
3839	3028500
4305	3028500
4252	3028500
4166	3028500
4342	3028500
3920	3028500
1684	3028500
5716	3028500
3916	3028500
1667	3028500
4106	3028500
1773	3028500
11014	3028500
1664	3028500
1663	3028500
4191	3028500
4562	3028500
19	3032020
21	3032020
4747	3032020
1697	3032020
3964	3032020
3993	3032020
6730	3032020
3859	3032020
4182	3032020
1685	3032020
3843	3032020
128	3032020
4057	3032020
1775	3032020
1774	3032020
4172	3032020
1684	3032020
3814	3032020
5765	3032020
699	3035300
701	3035300
113	3035300
492	3035300
597	3035300
1697	3035300
3916	3035300
1654	3035300
7481	3035300
4747	3035300
10816	3035300
4840	3035300
1773	3035300
7368	3035300
4182	3035300
3859	3035300
4191	3035300
597	3056640
4182	3056640
5350	3056640
1698	3056640
3871	3056640
7250	3056640
16689	3056640
615955	3056640
113	3056640
492	3056640
1667	3062930
3843	3062930
4166	3062930
1720	3062930
21	3062930
4191	3062930
19	3062930
4106	3062930
493	3062930
4172	3062930
597	3062930
4182	3062930
3859	3062930
3839	3062930
3834	3062930
1721	3062930
4136	3062930
5125	3062930
1685	3062930
5379	3081840
19	3081840
3798	3081840
4182	3081840
1684	3081840
4106	3081840
4305	3081840
4145	3081840
1628	3081840
7208	3081840
6625	3081840
4085	3081840
3964	3081840
10679	3081840
1625	3081840
3871	3081840
3955	3096730
19	3096730
4255	3096730
4182	3096730
4295	3096730
1710	3096730
7250	3096730
4145	3096730
4791	3096730
16094	3096730
1659	3096730
3993	3096730
492	3096730
4667	3096730
4637	3096730
5851	3096730
1774	3096730
5030	3096730
1742	3096730
1664	3103420
5537	3103420
7250	3103420
19	3103420
6129	3103420
4166	3103420
4295	3103420
3839	3103420
1625	3103420
21	3103420
4182	3103420
5395	3103420
3968	3103420
3942	3103420
597	3105100
9	3105100
492	3105100
4667	3105100
32322	3105100
17389	3105100
31275	3105100
4182	3105100
1666	3105100
791774	3105100
3871	3105100
5372	3105100
4342	3105100
1684	3105100
7432	3105100
21725	3143970
14139	3143970
4325	3143970
6815	3143970
3964	3143970
1684	3143970
1708	3143970
113	3143970
4182	3143970
3993	3143970
122	3143970
6730	3143970
17305	3143970
9	3143970
1741	3143970
3871	3143970
4791	3143970
122	3145370
5923	3145370
19995	3145370
5186	3145370
4182	3145370
4325	3145370
4252	3145370
21	3145370
6378	3145370
1719	3145370
4166	3145370
9	3145370
492	3145370
1742	3145370
791774	3145370
32322	3145370
3964	3145370
4136	3145370
4434	3145370
8013	3157090
84	3157090
4166	3157090
4747	3157090
1669	3157090
1685	3157090
3841	3157090
3859	3157090
3843	3157090
4182	3157090
113	3157090
492	3157090
3810	3157090
87	3157090
4191	3157090
3839	3157090
4175	3157090
4252	3157090
21978	3157090
3834	3164390
11014	3164390
6426	3164390
3964	3164390
4400	3164390
15277	3164390
4166	3164390
21	3164390
4182	3164390
113	3164390
5900	3164390
16094	3164390
4191	3164390
3839	3164390
1710	3164390
6971	3164390
1695	3164390
21	3174280
492	3174280
1697	3174280
4191	3174280
7250	3174280
597	3174280
1664	3174280
4166	3174280
3834	3174280
4182	3174280
4305	3174280
113	3174280
198631	3185140
122	3185140
29482	3185140
4155	3185140
4791	3185140
3871	3185140
7208	3185140
4004	3185140
6691	3185140
1684	3185140
1662	3185140
9157	3185140
1720	3185140
1716	3185140
4434	3185140
1759	3185140
4085	3185140
3964	3185140
3959	3185140
21	3239640
597	3239640
4106	3239640
30358	3239640
4191	3239640
1697	3239640
113	3239640
4182	3239640
5608	3239640
19	3239640
492	3239640
4166	3239640
7481	3239640
1664	3239640
1742	3239640
1654	3239640
7250	3239640
4175	3239640
1684	3239640
1667	3241660
3843	3241660
5752	3241660
4136	3241660
3834	3241660
19	3241660
5125	3241660
42804	3241660
3835	3241660
3942	3241660
1759	3241660
493	3241660
3859	3241660
1719	3241660
1685	3241660
3968	3241660
3839	3241660
4191	3241660
1687	3241660
97376	3249100
1654	3249100
1773	3249100
4191	3249100
4182	3249100
4252	3249100
12472	3249100
255534	3249100
1721	3249100
599	3249100
4004	3249100
597	3249100
615955	3249100
113	3249100
492	3249100
9204	3249100
122	3249180
4604	3249180
3920	3249180
1084988	3249180
7569	3249180
1662	3249180
3871	3249180
4325	3249180
113	3249180
4182	3249180
3854	3249180
5900	3249180
3834	3249180
4172	3249180
21	3249180
4166	3249180
4004	3249180
1695	3249180
3916	3249180
3799	3249540
44868	3249540
6971	3249540
1742	3249540
599	3249540
4085	3249540
492	3249540
4182	3249540
4234	3249540
113	3249540
21	3249540
3871	3249540
4486	3249540
1684	3249540
31579	3249540
5608	3249540
4947	3249540
4747	3249540
11014	3249540
4726	3274300
4885	3274300
4026	3274300
4947	3274300
16689	3274300
1719	3274300
4136	3274300
1773	3274300
4085	3274300
12095	3274300
1721	3274300
1667	3274300
113	3274300
44868	3274300
19	3274300
3871	3274300
7208	3274300
492	3274300
4791	3274300
5186	3290090
21	3290090
4252	3290090
6426	3290090
9592	3290090
7250	3290090
1742	3290090
4182	3290090
1667	3290090
42089	3290090
1721	3290090
599	3290090
1698	3290090
1741	3290090
3799	3290090
19	3290090
4064	3290090
9204	3290090
4191	3290090
113	3301060
4085	3301060
4305	3301060
7208	3301060
6650	3301060
4182	3301060
1654	3301060
4726	3301060
87	3301060
872	3301060
1721	3301060
1320952	3301060
12095	3301060
8013	3301060
5537	3304030
3798	3304030
3964	3304030
30358	3304030
3877	3304030
4726	3304030
7250	3304030
597	3304030
1742	3304030
21	3304030
4195	3304030
3835	3304030
5379	3304030
1664	3304030
113	3304030
1625	3304030
3871	3304030
4182	3304030
1702	3304030
4486	3304830
1695	3304830
5900	3304830
4747	3304830
113	3304830
492	3304830
4305	3304830
7743	3304830
4004	3304830
4182	3304830
3916	3304830
597	3304830
5652	3304830
21	3304830
4136	3304830
3964	3304830
3834	3304830
1667	3312020
1721	3312020
1710	3312020
7481	3312020
4175	3312020
7250	3312020
599	3312020
4166	3312020
5186	3312020
5716	3312020
21	3312020
492	3312020
4182	3312020
5900	3312020
3834	3312020
1664	3312020
3839	3312020
4191	3312020
9204	3312020
21	3328410
1628	3328410
4004	3328410
7481	3328410
4166	3328410
113	3328410
4057	3328410
492	3328410
597	3328410
5379	3328410
7250	3328410
29482	3328410
3964	3328410
4106	3328410
3871	3328410
1625	3328410
3834	3328410
1684	3328410
3798	3328410
492	3349850
9	3349850
113	3349850
4166	3349850
6815	3349850
4252	3349850
4342	3349850
3871	3349850
1666	3349850
1091588	3349850
13070	3349850
32322	3349850
1716	3349850
5125	3349850
4182	3349850
21	3359690
19	3359690
4166	3359690
1684	3359690
5716	3359690
1742	3359690
3993	3359690
4325	3359690
6730	3359690
113	3359690
6971	3359690
4182	3359690
122	3359690
4106	3359690
1664	3359690
5652	3359690
3834	3359690
3871	3359690
3964	3359690
597	3363840
24003	3363840
6129	3363840
4182	3363840
1664	3363840
5350	3363840
1674	3363840
1036	3363840
3871	3363840
4195	3363840
113	3363840
597	3417820
1663	3417820
7250	3417820
113	3417820
492	3417820
5395	3417820
6691	3417820
3993	3417820
4182	3417820
1774	3417820
19	3417820
1625	3417820
3839	3417820
4166	3417820
4094	3417820
4191	3417820
1742	3426490
4166	3426490
8369	3426490
4191	3426490
3839	3426490
597	3426490
7250	3426490
113	3426490
4182	3426490
492	3426490
1027	3426490
16689	3426490
4305	3426490
7208	3426490
3834	3426490
5608	3426490
11014	3426490
3834	3433050
9204	3433050
4191	3433050
3839	3433050
1654	3433050
7250	3433050
255534	3433050
12472	3433050
30358	3433050
1662	3433050
1702	3433050
3968	3433050
615955	3433050
87	3433050
11014	3433050
3810	3433050
10235	3433050
5900	3433050
7332	3433050
11095	3450750
19	3450750
4195	3450750
492	3450750
4821	3450750
97376	3450750
1755	3450750
3964	3450750
6971	3450750
1742	3450750
44868	3450750
9626	3450750
1773	3450750
4255	3450750
3871	3450750
4885	3450750
3942	3450750
4182	3450750
3993	3450750
8093	3463050
4559	3463050
597	3463050
4400	3463050
4305	3463050
3964	3463050
4252	3463050
5154	3463050
4182	3463050
4562	3463050
492	3463050
1773	3463050
3871	3463050
4136	3463050
7208	3463050
1710	3463050
19	3463050
7481	3463050
597	3469820
1770	3469820
1036	3469820
1664	3469820
3810	3469820
24003	3469820
4094	3469820
113	3469820
4182	3469820
5547	3476180
19	3476180
3942	3476180
30358	3476180
3993	3476180
4182	3476180
4234	3476180
4637	3476180
1774	3476180
3871	3476180
5851	3476180
4791	3476180
7250	3476180
5350	3476180
1730	3500660
1664	3500660
6129	3500660
4166	3500660
4295	3500660
7569	3500660
4182	3500660
113	3500660
492	3500660
7926	3500660
7481	3500660
9	3500660
3871	3500660
4791	3500660
1654	3500660
597	3500660
4094	3500660
4400	3500660
916648	3508060
3834	3508060
3843	3508060
4747	3508060
3839	3508060
4305	3508060
1719	3508060
4191	3508060
1685	3508060
3859	3508060
3968	3508060
4182	3508060
21	3508060
4136	3508060
597	3508060
3810	3508060
5900	3508060
1695	3508060
30358	3508060
3859	3527290
3843	3527290
4166	3527290
42804	3527290
4747	3527290
19	3527290
16689	3527290
1625	3527290
1667	3527290
5716	3527290
3978	3527290
8369	3527290
1685	3527290
3968	3527290
21	3527290
3834	3527290
3839	3527290
1719	3527290
4191	3527290
3859	3568810
4508	3568810
1684	3568810
122	3568810
1666	3568810
3799	3568810
4191	3568810
1697	3568810
3839	3568810
4252	3568810
1643	3568810
9204	3568810
10695	3568810
13906	3568810
3810	3568810
6426	3568810
4747	3568810
7926	3568810
21	3568810
4231	3572440
4004	3572440
3871	3572440
19	3572440
1742	3572440
7250	3572440
4878	3572440
4057	3572440
1719	3572440
6691	3572440
3916	3572440
3993	3572440
5379	3572440
3964	3572440
4136	3572440
1625	3572440
122	3572440
4106	3572440
3854	3572440
122	3584190
7208	3584190
4791	3584190
4598	3584190
4166	3584190
17894	3584190
5923	3584190
4342	3584190
4136	3584190
16250	3584190
3854	3584190
6971	3584190
1710	3584190
1759	3584190
10695	3584190
5900	3584190
3834	3584190
3871	3584190
3964	3584190
3799	3585630
44868	3585630
4085	3585630
597	3585630
4182	3585630
4234	3585630
1742	3585630
11014	3585630
7250	3585630
492	3585630
3964	3585630
113	3585630
19	3637180
4106	3637180
21	3637180
9157	3637180
4166	3637180
7208	3637180
7481	3637180
5154	3637180
4182	3637180
5379	3637180
3798	3637180
3871	3637180
4726	3637180
3964	3637180
1684	3637180
113	3637180
3839	3643910
5537	3643910
1663	3643910
4726	3643910
6691	3643910
4166	3643910
1719	3643910
5350	3643910
4036	3643910
1651	3643910
6869	3643910
5652	3643910
1625	3643910
1774	3643910
4191	3643910
5395	3643910
4295	3643910
21	3643910
3942	3643910
4026	3823680
4036	3823680
4726	3823680
7481	3823680
7250	3823680
4195	3823680
4305	3823680
4559	3823680
6815	3823680
1662	3823680
4094	3823680
4295	3823680
1664	3823680
1773	3823680
3834	3823680
4885	3823680
699	3823680
3871	3823680
4791	3823680
597	3831350
4106	3831350
4195	3831350
113	3831350
3964	3831350
4305	3831350
4726	3831350
21006	3831350
492	3831350
4166	3831350
1684	3831350
1702	3831350
5537	3831350
1625	3831350
1664	3831350
3798	3831350
21	3831350
3871	3831350
4562	3831350
1775	3832630
4057	3832630
113	3832630
5379	3832630
5547	3832630
597	3832630
4195	3832630
492	3832630
4604	3832630
3859	3832630
1773	3832630
1625	3832630
4136	3832630
3871	3832630
1716	3832630
19	3832630
3964	3832630
1684	3832630
42804	3832630
1685	3874440
5379	3874440
597	3874440
1625	3874440
1773	3874440
4106	3874440
3871	3874440
4191	3874440
4791	3874440
7481	3874440
3835	3874440
4166	3874440
5395	3874440
5537	3874440
1664	3874440
4637	3874440
21	3874440
4158	3874440
19	3874440
1752	3875840
10397	3875840
4562	3875840
4094	3875840
4400	3875840
4726	3875840
492	3875840
1662	3875840
1664	3875840
19	3875840
4182	3875840
4598	3875840
4559	3875840
597	3875840
560542	3875840
1773	3875840
6815	3875840
3871	3875840
4305	3875840
3859	3949040
1685	3949040
4191	3949040
4166	3949040
7622	3949040
597	3949040
4182	3949040
1721	3949040
7481	3949040
19	3949040
4747	3949040
4252	3949040
4136	3949040
3843	3949040
21	3949040
1644	3949040
3968	3949040
3839	3949040
3834	3949040
5608	3997670
19	3997670
5395	3997670
113	3997670
492	3997670
1697	3997670
4106	3997670
3993	3997670
5537	3997670
7481	3997670
4182	3997670
21	3997670
4166	3997670
4094	3997670
1664	3997670
7250	3997670
1742	3997670
1684	3997670
21	4033120
597	4033120
6815	4033120
4094	4033120
3964	4033120
4791	4033120
113	4033120
492	4033120
4182	4033120
4342	4033120
15277	4033120
5186	4033120
122	4033120
11014	4033120
4434	4033120
3799	4033120
5900	4033120
3834	4033120
3871	4033120
6625	4051150
1730	4051150
4791	4051150
4182	4051150
4026	4051150
113	4051150
1664	4051150
6129	4051150
3942	4051150
10679	4051150
1742	4051150
3964	4051150
492	4051150
1664	4196120
21	4196120
113	4196120
4064	4196120
4150	4196120
4166	4196120
1738	4196120
7208	4196120
5608	4196120
4182	4196120
492	4196120
6129	4196120
3834	4196120
3839	4196120
4252	4196120
5716	4196120
3934	4196120
1664	4254360
599	4254360
4234	4254360
3810	4254360
3968	4254360
3871	4254360
7250	4254360
3964	4254360
5350	4254360
113	4254360
1752	4282500
122	4282500
7178	4282500
1621	4282500
1664	4282500
3871	4282500
5154	4282500
1775	4282500
113	4282500
4747	4282500
7208	4282500
1685	4282500
4726	4282500
19	4282500
21	4282500
4191	4282500
8093	4282500
1666	4282500
4085	4282500
597	4304270
599	4304270
1664	4304270
3968	4304270
3871	4304270
4094	4304270
1684	4304270
113	4304270
492	4304270
14139	4314560
3959	4314560
3871	4314560
4726	4314560
5851	4314560
4791	4314560
4325	4314560
19	4314560
6815	4314560
1684	4314560
5350	4314560
113	4314560
122	4314560
6730	4314560
9	4314560
17305	4314560
1741	4314560
17389	4314560
1716	4314560
1654	4380490
599	4380490
1685	4380490
4252	4380490
4305	4380490
3839	4380490
4182	4380490
4057	4380490
3968	4380490
4191	4380490
1702	4380490
1664	4380490
12472	4380490
97376	4380490
17894	4380490
3859	4380490
4726	4380490
3843	4380490
10235	4380490
87	4539570
113	4539570
492	4539570
493	4539570
8013	4539570
19	4759400
21	4759400
3993	4759400
7481	4759400
7250	4759400
6730	4759400
4182	4759400
1774	4759400
1663	4759400
4191	4759400
4305	4759400
3839	4759400
5030	4759400
1777	4759400
\.


--
-- Data for Name: made; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.made (m_cid, m_gid) FROM stdin;
0	20
1	50
0	70
1	130
0	215
0	220
0	280
0	320
0	340
0	360
0	380
0	400
0	420
0	440
0	570
0	620
3	1200
3	1250
0	1840
4	6000
7	6020
7	6030
8	6060
9	6100
10	8930
11	8930
12	8930
14	11330
16	18000
16	18020
18	25800
4	32350
19	32370
11	32370
4	32380
4	32390
4	32400
20	32420
4	32430
21	32470
22	32500
23	33570
25	35140
27	48700
29	56400
10	65980
11	65980
12	65980
31	94400
32	105600
33	107100
34	107410
35	108110
18	203770
36	207140
38	208580
39	208580
41	209670
43	209690
44	210770
46	210970
47	211820
48	212010
50	212680
51	214170
52	214340
43	215710
9	219740
51	219760
51	219780
54	219830
55	220200
57	220700
58	220700
59	220700
61	222730
62	223390
64	226620
65	226840
66	226860
67	229950
51	230230
67	231390
68	233470
57	235900
58	235900
59	235900
35	236150
69	236390
33	237930
71	239350
72	246420
73	247080
74	248390
75	248390
77	249050
0	250820
78	252410
79	255710
80	257510
27	261550
82	262060
83	264140
44	265930
84	266510
10	268500
85	268500
86	268500
87	268650
88	268750
90	270880
91	280360
92	280520
93	280740
94	280740
95	280740
96	280790
18	281990
10	282210
97	282800
98	282800
99	284460
100	285800
101	285920
103	286080
105	286160
106	286690
108	287700
10	289070
11	289070
12	289070
77	289130
109	290300
111	292030
112	293780
113	294100
114	294860
61	296970
115	298050
34	298610
117	298630
119	302190
120	312450
122	315460
123	317400
9	322330
125	323190
126	325420
127	326410
128	327890
129	328080
131	329130
133	332310
134	332310
100	333880
136	334920
137	344740
138	346010
139	346110
140	346110
141	346110
142	346110
144	346420
146	351510
147	352720
148	356190
68	359310
149	359320
142	360940
150	360940
151	362350
152	364360
86	364360
85	364360
88	364420
153	365670
154	367270
155	367450
156	368230
157	368230
51	373420
159	373600
160	374040
2	376870
162	383120
163	384310
164	385380
165	386070
166	386940
100	391490
167	391730
169	396750
146	397460
170	403190
171	403970
139	407530
140	407530
141	407530
142	407530
174	408650
175	410110
177	413150
178	415270
179	418180
181	418670
35	419480
183	420740
184	420740
188	420930
189	424250
190	424840
192	433340
146	434170
51	435150
193	436230
195	438100
196	440520
146	442070
197	445220
198	448280
144	450700
9	457140
72	458710
183	460960
33	462770
184	462960
68	466560
200	469800
202	474890
203	481870
204	481870
205	489460
206	489630
207	490220
208	490280
209	493540
210	499890
212	502500
214	503620
215	504390
216	505060
218	508440
219	510500
220	513320
128	518920
223	524220
224	524220
225	527230
228	537800
229	544610
230	547050
231	552500
232	555880
233	555880
203	561770
234	569610
78	571310
236	577740
237	582500
238	582660
234	585690
152	594570
85	594570
86	594570
240	599140
241	601360
108	601510
242	606150
47	607050
243	609940
245	610570
246	613100
0	613220
249	613900
250	615020
252	632360
254	633360
255	636480
203	640700
204	640700
256	648800
258	656350
259	659540
260	660160
261	662830
262	669290
264	674500
265	674940
266	675010
268	676500
269	677120
237	677160
270	680360
271	684410
21	686260
273	698670
65	718850
275	727130
234	729460
276	729720
277	732240
278	738520
279	739630
280	740240
282	740690
284	753640
286	753660
287	757910
34	758300
289	774181
291	774361
114	790820
292	813540
293	833090
294	833360
295	834740
80	835960
297	842780
299	858710
286	862740
301	863590
237	865360
302	866140
305	877910
306	881100
307	892970
245	897630
308	909320
109	910830
61	917150
310	932850
311	934840
312	934850
314	934860
315	962580
316	963000
317	963000
313	969220
35	977720
320	986130
1	991260
322	1016920
323	1018130
68	1020470
324	1025440
325	1037020
326	1037020
328	1053710
8	1058020
329	1061610
330	1061610
331	1061610
332	1061610
333	1061610
334	1061610
313	1062070
336	1067310
337	1067360
0	1070910
338	1071870
340	1085510
51	1086940
341	1096530
223	1113560
342	1113560
343	1128810
169	1128920
344	1134700
152	1142710
239	1142710
345	1144110
33	1145350
33	1145360
347	1148350
348	1151640
350	1161580
351	1162750
352	1167630
228	1176710
354	1180660
356	1196310
357	1222730
359	1223150
361	1233070
364	1240050
365	1245430
366	1255980
367	1258040
369	1260520
370	1260590
371	1265820
373	1269500
374	1272160
375	1272160
377	1273560
379	1275670
324	1286480
381	1290490
383	1299170
384	1299170
386	1307550
237	1341290
389	1354910
391	1356040
392	1367980
260	1368870
394	1369630
395	1369630
397	1402110
313	1410830
313	1410840
313	1410870
400	1442360
402	1448030
403	1458140
404	1486630
405	1493520
406	1497640
408	1502660
410	1507190
411	1507530
412	1510580
413	1511950
414	1522820
415	1532200
417	1536090
419	1545990
420	1547890
422	1562780
423	1562780
424	1562780
425	1564790
426	1578650
428	1596730
429	1599600
377	1599660
432	1608450
315	1623700
433	1631470
434	1634080
277	1646850
315	1647770
435	1649080
436	1659040
439	1672140
225	1676840
441	1677310
444	1687950
313	1702970
313	1702980
313	1702990
445	1703140
1	1712840
446	1712840
447	1727490
448	1730590
450	1733060
451	1741160
452	1742020
412	1755300
240	1759380
456	1761260
458	1764390
459	1769420
460	1808490
461	1809540
462	1811990
463	1811990
464	1812820
465	1812820
466	1812820
467	1818750
315	1819450
469	1819450
315	1819460
470	1819460
212	1850360
223	1850510
472	1850510
473	1870300
474	1887840
0	1902490
475	1903340
218	1911390
477	1937700
82	1940340
478	1951230
479	1951230
482	1966420
450	1972710
483	1973530
484	1989270
486	1990740
487	1996500
488	2015240
489	2016460
491	2019300
492	2021910
493	2021910
495	2068520
207	2071500
497	2083160
450	2084930
498	2093940
501	2134320
287	2142680
313	2142840
313	2142850
503	2149010
504	2161050
506	2176900
507	2184770
509	2212330
510	2272850
511	2272850
237	2296990
513	2303350
515	2304130
517	2339580
519	2353760
524	2373630
525	2379780
527	2400510
528	2413160
348	2420110
529	2420110
530	2420510
531	2433950
532	2455920
533	2457890
534	2459280
535	2459610
536	2477650
537	2485180
538	2495130
539	2497390
540	2498570
541	2507640
542	2512920
543	2528820
544	2528820
546	2543510
548	2547140
549	2555760
550	2555760
551	2560120
339	2560240
338	2560240
552	2560240
553	2561090
230	2570630
554	2571170
555	2598490
404	2608270
556	2642330
559	2653240
560	2653240
562	2672290
444	2679460
563	2679690
564	2684130
565	2689460
566	2694420
567	2704280
568	2704280
569	2704280
570	2704280
571	2704280
572	2704280
574	2707360
575	2707390
576	2709570
530	2719150
577	2730270
578	2734920
579	2739630
580	2740090
581	2747770
582	2747770
583	2747770
584	2747770
586	2748400
587	2752710
588	2752710
590	2752930
591	2752930
592	2792960
593	2792960
594	2792960
595	2792960
596	2792960
597	2792960
598	2792960
599	2792960
600	2792960
602	2796010
604	2805210
605	2807290
606	2810090
607	2815770
608	2816580
609	2816580
610	2816580
611	2816580
612	2816580
613	2816580
614	2816580
146	2828500
616	2828890
617	2831340
618	2831340
620	2835590
622	2839600
623	2853590
624	2861560
626	2862670
627	2866410
628	2876980
629	2881650
630	2881650
631	2881650
632	2881650
633	2881650
635	2891770
636	2899450
637	2901040
638	2901550
639	2905170
640	2905180
422	2921380
641	2937280
642	2942750
643	2952470
644	2952590
645	2955840
648	2968900
649	2969320
651	2972870
652	2973240
653	2973950
654	2974290
655	2974290
341	2975950
657	2979950
658	2989390
659	2999540
660	3005180
662	3006280
664	3015650
665	3017580
666	3024410
667	3028500
668	3032020
669	3035300
671	3056640
672	3056640
674	3062930
675	3081840
676	3081840
677	3096730
678	3103420
679	3105100
680	3143970
681	3145370
683	3157090
685	3164390
686	3174280
687	3185140
688	3239640
690	3241660
691	3249100
692	3249180
693	3249540
694	3274300
695	3290090
697	3301060
698	3304030
699	3304830
701	3312020
702	3328410
703	3349850
705	3359690
706	3363840
707	3417820
708	3426490
710	3433050
711	3450750
712	3463050
714	3469820
715	3476180
716	3500660
717	3508060
719	3527290
720	3568810
721	3572440
722	3584190
441	3585630
723	3637180
724	3643910
725	3823680
530	3831350
726	3832630
727	3874440
728	3874440
730	3874440
731	3874440
732	3874440
733	3874440
734	3874440
735	3874440
736	3874440
737	3874440
738	3875840
739	3949040
740	3997670
741	4033120
742	4033120
743	4051150
729	4196120
744	4254360
745	4282500
746	4304270
747	4314560
748	4380490
749	4539570
750	4759400
\.


--
-- Data for Name: published; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.published (pb_cid, pb_gid) FROM stdin;
0	20
0	50
0	70
0	130
0	215
0	220
0	280
0	320
0	340
0	360
0	380
0	400
0	420
0	440
2	480
0	570
0	620
3	1200
3	1250
0	1840
4	6000
5	6000
6	6000
4	6020
5	6020
6	6020
4	6030
5	6030
6	6030
5	6060
4	6060
6	6060
9	6100
13	8930
11	8930
12	8930
15	11330
16	18000
16	18020
17	25800
4	32350
5	32350
6	32350
4	32370
11	32370
6	32370
5	32370
4	32380
5	32380
6	32380
4	32390
5	32390
6	32390
4	32400
5	32400
6	32400
4	32420
5	32420
6	32420
4	32430
5	32430
6	32430
4	32470
5	32470
6	32470
4	32500
5	32500
6	32500
24	33570
26	35140
27	48700
30	56400
13	65980
11	65980
12	65980
31	94400
32	105600
33	107100
34	107410
35	108110
0	202351
0	202352
17	203770
37	207140
4	208580
5	208580
40	208580
42	209670
43	209690
45	210770
46	210970
47	211820
49	212010
50	212680
51	214170
52	214340
43	215710
9	219740
51	219760
51	219780
53	219780
54	219830
56	220200
57	220700
60	221410
61	222730
63	223390
64	226620
17	226840
66	226860
67	229950
51	230230
67	231390
68	233470
57	235900
35	236150
70	236390
33	237930
71	239350
72	246420
73	247080
9	247080
76	248390
77	249050
78	252410
17	255710
81	257510
80	257510
27	261550
82	262060
83	264140
45	265930
84	266510
13	268500
85	268500
86	268500
87	268650
89	268750
90	270880
92	280520
93	280740
94	280740
95	280740
96	280790
17	281990
13	282210
98	282800
99	284460
100	285800
102	285920
104	286080
105	286160
107	286690
108	287700
13	289070
11	289070
12	289070
77	289130
109	290300
110	290300
111	292030
112	293780
113	294100
114	294860
61	296970
116	298050
34	298610
118	298630
119	302190
121	312450
122	315460
123	317400
9	322330
125	323190
126	325420
127	326410
37	327890
130	328080
132	329130
135	332310
100	333880
136	334920
137	344740
138	346010
139	346110
143	346110
144	346420
146	351510
147	352720
26	356190
68	359310
149	359320
142	360940
151	362350
114	364360
86	364360
85	364360
89	364420
153	365670
154	367270
155	367450
158	368230
51	373420
159	373600
161	374040
2	376870
162	383120
163	384310
164	385380
165	386070
166	386940
100	391490
167	391730
169	396750
146	397460
170	403190
172	403970
173	403970
139	407530
174	408650
176	410110
177	413150
178	415270
180	418180
182	418670
35	419480
185	420740
186	420740
187	420740
188	420930
189	424250
191	424840
192	433340
146	434170
51	435150
194	436230
195	438100
196	440520
146	442070
197	445220
198	448280
144	450700
9	457140
72	458710
185	460960
186	460960
33	462770
185	462960
68	466560
201	469800
202	474890
185	481870
205	489460
121	489630
207	490220
208	490280
209	493540
211	499890
213	502500
214	503620
215	504390
217	505060
218	508440
219	510500
221	513320
128	518920
222	518920
223	524220
226	527230
226	537800
121	544610
230	547050
231	552500
232	555880
185	561770
234	569610
235	571310
185	577740
237	582500
238	582660
234	585690
114	594570
85	594570
86	594570
37	599140
241	601360
108	601510
125	606150
47	607050
244	609940
185	610570
247	613100
248	613100
249	613900
250	615020
253	632360
13	632360
254	633360
255	636480
185	640700
257	648800
258	656350
259	659540
121	660160
261	662830
263	669290
161	674500
218	674940
267	675010
268	676500
118	677120
237	677160
158	680360
272	684410
21	686260
274	698670
17	718850
275	727130
234	729460
185	729720
277	732240
176	738520
278	738520
279	739630
185	740240
280	740240
281	740240
283	740690
285	753640
185	753660
288	757910
34	758300
289	774181
290	774181
118	774361
114	790820
185	813540
293	833090
294	833360
296	834740
81	835960
298	842780
300	858710
182	858710
185	862740
286	862740
301	863590
237	865360
303	866140
305	877910
306	881100
45	892970
185	897630
309	909320
109	910830
110	910830
61	917150
310	932850
313	934850
313	934860
315	962580
318	963000
319	963000
313	969220
35	977720
321	986130
13	991260
52	1016920
323	1018130
68	1020470
121	1025440
182	1037020
274	1053710
5	1058020
4	1058020
6	1058020
335	1061610
313	1062070
336	1067310
337	1067360
338	1071870
339	1071870
119	1085510
51	1086940
341	1096530
223	1113560
343	1128810
169	1128920
344	1134700
114	1142710
239	1142710
346	1144110
33	1145350
33	1145360
347	1148350
349	1151640
350	1161580
351	1162750
352	1167630
226	1176710
355	1180660
356	1196310
358	1222730
359	1223150
361	1233070
362	1233070
364	1240050
365	1245430
366	1255980
368	1258040
369	1260520
370	1260590
372	1265820
185	1269500
376	1272160
378	1273560
379	1275670
121	1286480
381	1290490
385	1299170
386	1307550
237	1341290
390	1354910
391	1356040
185	1356040
393	1367980
121	1368870
396	1369630
397	1402110
398	1402110
313	1410830
313	1410840
313	1410870
401	1442360
402	1448030
274	1458140
176	1486630
405	1493520
407	1497640
409	1502660
182	1507190
411	1507530
185	1510580
186	1510580
413	1511950
414	1522820
415	1532200
416	1532200
418	1536090
419	1545990
421	1547890
422	1562780
425	1564790
427	1578650
376	1596730
430	1599600
431	1599600
349	1599660
182	1608450
431	1608450
315	1623700
433	1631470
182	1634080
277	1646850
315	1647770
114	1649080
436	1659040
440	1672140
226	1676840
442	1677310
114	1687950
313	1702970
313	1702980
313	1702990
445	1703140
185	1703140
13	1712840
447	1727490
449	1730590
450	1733060
451	1741160
453	1742020
185	1755300
454	1755300
455	1759380
457	1761260
458	1764390
459	1769420
460	1808490
461	1809540
47	1811990
464	1812820
468	1818750
315	1819450
315	1819460
471	1850360
223	1850510
473	1870300
474	1887840
0	1902490
274	1903340
218	1911390
477	1937700
82	1940340
158	1951230
482	1966420
450	1972710
483	1973530
484	1989270
485	1989270
486	1990740
487	1996500
488	2015240
490	2016460
491	2019300
494	2021910
493	2021910
495	2068520
496	2071500
497	2083160
450	2084930
499	2093940
500	2093940
502	2134320
288	2142680
313	2142840
313	2142850
213	2149010
303	2161050
505	2161050
506	2176900
507	2184770
508	2184770
509	2212330
512	2272850
237	2296990
514	2303350
516	2304130
517	2339580
518	2339580
519	2353760
524	2373630
449	2379780
430	2400510
528	2413160
349	2420110
530	2420510
531	2433950
532	2455920
533	2457890
534	2459280
535	2459610
536	2477650
537	2485180
538	2495130
457	2497390
540	2498570
541	2507640
431	2512920
545	2528820
547	2543510
548	2547140
550	2555760
551	2560120
339	2560240
553	2561090
230	2570630
554	2571170
555	2598490
176	2608270
557	2642330
561	2653240
562	2672290
114	2679460
453	2679690
564	2684130
565	2689460
566	2694420
573	2704280
457	2707360
457	2707390
576	2709570
453	2719150
577	2730270
578	2734920
579	2739630
378	2740090
585	2747770
586	2748400
589	2752710
590	2752930
591	2752930
601	2792960
603	2796010
431	2796010
602	2796010
604	2805210
605	2807290
606	2810090
607	2815770
615	2816580
146	2828500
616	2828890
619	2831340
621	2835590
622	2839600
623	2853590
624	2861560
625	2861560
626	2862670
627	2866410
628	2876980
634	2881650
635	2891770
453	2899450
637	2901040
638	2901550
639	2905170
640	2905180
422	2921380
641	2937280
642	2942750
643	2952470
644	2952590
646	2955840
185	2955840
647	2955840
648	2968900
650	2969320
651	2972870
652	2973240
653	2973950
656	2974290
341	2975950
274	2975950
657	2979950
494	2989390
659	2999540
661	3005180
663	3006280
664	3015650
665	3017580
666	3024410
667	3028500
668	3032020
670	3035300
673	3056640
674	3062930
453	3081840
677	3096730
678	3103420
679	3105100
453	3143970
682	3145370
684	3157090
685	3164390
518	3174280
686	3174280
687	3185140
689	3239640
690	3241660
691	3249100
692	3249180
693	3249540
694	3274300
696	3290090
697	3301060
698	3304030
700	3304830
701	3312020
702	3328410
704	3349850
705	3359690
706	3363840
707	3417820
708	3426490
709	3426490
710	3433050
711	3450750
713	3463050
714	3469820
431	3469820
494	3476180
716	3500660
718	3508060
474	3527290
634	3527290
720	3568810
721	3572440
722	3584190
441	3585630
453	3637180
724	3643910
725	3823680
453	3831350
726	3832630
729	3874440
738	3875840
739	3949040
740	3997670
741	4033120
743	4051150
729	4196120
494	4254360
745	4282500
746	4304270
704	4314560
748	4380490
431	4380490
749	4539570
750	4759400
\.


--
-- Data for Name: publisher; Type: TABLE DATA; Schema: public; Owner: jbw0107
--

COPY public.publisher (p_cid) FROM stdin;
0
2
3
4
5
6
9
13
11
12
15
16
17
24
26
27
30
31
32
33
34
35
37
40
42
43
45
46
47
49
50
51
52
53
54
56
57
60
61
63
64
66
67
68
70
71
72
73
76
77
78
81
80
82
83
84
85
86
87
89
90
92
93
94
95
96
98
99
100
102
104
105
107
108
109
110
111
112
113
114
116
118
65
119
121
122
123
125
126
127
130
132
135
136
137
138
139
143
144
145
146
147
149
142
151
153
154
155
158
159
161
162
163
164
165
166
167
169
170
172
173
174
176
177
178
180
182
185
186
187
188
189
191
192
194
195
196
197
198
201
202
205
207
208
209
211
213
214
215
217
218
219
221
128
222
223
226
230
231
232
234
235
237
238
239
241
244
247
248
249
250
253
254
255
257
258
259
261
263
267
268
272
21
274
275
277
278
279
280
281
283
285
288
289
290
293
294
296
298
300
286
301
303
305
306
309
310
313
315
318
319
321
323
335
336
337
338
339
341
343
344
346
347
349
350
351
352
355
356
358
359
361
362
363
364
365
366
368
369
370
372
376
378
379
380
381
385
386
387
390
391
393
396
397
398
401
402
405
407
409
411
413
414
415
416
418
419
421
422
425
427
430
431
433
436
438
440
442
445
447
449
450
451
453
454
455
457
458
459
460
461
464
468
471
473
474
476
477
481
482
483
484
485
486
487
488
490
491
494
493
495
496
497
499
500
502
505
506
507
508
509
512
514
516
517
518
519
522
523
524
526
528
530
531
532
533
534
535
536
537
538
540
541
545
547
548
550
551
553
554
555
557
561
266
562
564
565
566
573
576
577
578
579
585
586
589
590
591
601
603
602
604
605
606
607
615
616
619
621
622
623
624
625
626
627
628
634
635
637
638
639
640
641
642
643
644
646
647
648
650
651
652
653
656
657
659
661
663
664
665
666
667
668
670
673
674
677
678
679
682
684
685
686
687
689
690
691
692
693
694
696
697
698
700
701
702
704
705
706
707
708
709
710
711
713
714
716
718
720
721
722
441
724
725
726
475
729
738
739
740
741
743
662
745
746
748
749
750
\.


--
-- Name: creator creator_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.creator
    ADD CONSTRAINT creator_pkey PRIMARY KEY (c_cid);


--
-- Name: developer developer_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.developer
    ADD CONSTRAINT developer_pkey PRIMARY KEY (d_cid);


--
-- Name: dlc dlc_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.dlc
    ADD CONSTRAINT dlc_pkey PRIMARY KEY (dlc_id);


--
-- Name: game game_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_pkey PRIMARY KEY (g_gid);


--
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (gn_id);


--
-- Name: genrefor genrefor_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.genrefor
    ADD CONSTRAINT genrefor_pkey PRIMARY KEY (gf_id, gf_gid);


--
-- Name: made made_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.made
    ADD CONSTRAINT made_pkey PRIMARY KEY (m_cid, m_gid);


--
-- Name: published published_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.published
    ADD CONSTRAINT published_pkey PRIMARY KEY (pb_cid, pb_gid);


--
-- Name: publisher publisher_pkey; Type: CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.publisher
    ADD CONSTRAINT publisher_pkey PRIMARY KEY (p_cid);


--
-- Name: developer developer_d_cid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.developer
    ADD CONSTRAINT developer_d_cid_fkey FOREIGN KEY (d_cid) REFERENCES public.creator(c_cid);


--
-- Name: dlc dlc_dlc_gid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.dlc
    ADD CONSTRAINT dlc_dlc_gid_fkey FOREIGN KEY (dlc_gid) REFERENCES public.game(g_gid);


--
-- Name: genrefor genrefor_gf_gid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.genrefor
    ADD CONSTRAINT genrefor_gf_gid_fkey FOREIGN KEY (gf_gid) REFERENCES public.game(g_gid);


--
-- Name: genrefor genrefor_gf_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.genrefor
    ADD CONSTRAINT genrefor_gf_id_fkey FOREIGN KEY (gf_id) REFERENCES public.genre(gn_id);


--
-- Name: made made_m_cid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.made
    ADD CONSTRAINT made_m_cid_fkey FOREIGN KEY (m_cid) REFERENCES public.developer(d_cid);


--
-- Name: made made_m_gid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.made
    ADD CONSTRAINT made_m_gid_fkey FOREIGN KEY (m_gid) REFERENCES public.game(g_gid);


--
-- Name: published published_pb_cid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.published
    ADD CONSTRAINT published_pb_cid_fkey FOREIGN KEY (pb_cid) REFERENCES public.publisher(p_cid);


--
-- Name: published published_pb_gid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.published
    ADD CONSTRAINT published_pb_gid_fkey FOREIGN KEY (pb_gid) REFERENCES public.game(g_gid);


--
-- Name: publisher publisher_p_cid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: jbw0107
--

ALTER TABLE ONLY public.publisher
    ADD CONSTRAINT publisher_p_cid_fkey FOREIGN KEY (p_cid) REFERENCES public.creator(c_cid);


--
-- PostgreSQL database dump complete
--

\unrestrict C2Zn4FpIyCXUwAajw5w04vLpbTi5NArkCiHgABzBbpbjVs0r0dGEOnnOQwj5mQs

