//Maya ASCII 2023 scene
//Name: eye.ma
//Last modified: Tue, Jul 28, 2026 03:44:14 PM
//Codeset: 932
requires maya "2023";
requires -nodeType "math_Subtract" "mayaMathNodes" "1.6.0";
requires "stereoCamera" "10.0";
requires -nodeType "eulerToQuat" "quatNodes" "1.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "D4593EA2-43DF-B71E-8220-859DC4422930";
createNode transform -s -n "persp";
	rename -uid "1EB80BA5-4A9D-2398-5E9B-C5BE445E098D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -0.0020565599407795787 20.462855067291475 38.698515846928288 ;
	setAttr ".r" -type "double3" -11.738352729693737 -17.400000000000045 2.0831719395108238e-16 ;
	setAttr ".rp" -type "double3" -2.2204460492503131e-16 0 0 ;
	setAttr ".rpt" -type "double3" 1.6550868139743011e-18 -7.7037197775489434e-34 -2.7060430208873576e-17 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "67CFD53C-4D12-C2C4-5CDE-14B42B49A576";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999979;
	setAttr ".coi" 39.907925942873227;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 0 -3.9443045261050599e-31 4.4408920985006262e-15 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "B08C30CF-4511-E4C3-C107-78A086774AA9";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1014513057548 0.89146504562509143 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "FE0F6B16-4098-83C8-49FA-BBA210D11419";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 986.40776577413862;
	setAttr ".ow" 28.540255897923522;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".tp" -type "double3" 0 13.693685531616211 0.89146504562509143 ;
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
createNode transform -s -n "front";
	rename -uid "FE366361-426C-DA7D-9A3D-EFA3A9B855A7";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 13.693685531616211 1000.5025969148943 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "49878942-48B9-54B2-F6C3-2BA1F924924C";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 999.61113186926923;
	setAttr ".ow" 28.828811645507816;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".tp" -type "double3" 0 13.693685531616211 0.89146504562509143 ;
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "8ACCBC14-4262-C93E-4342-7198C5BB9414";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.3326396484067 13.693685531616211 0.89146504562509143 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "8B2AB7C3-444D-8D5F-450F-418969550492";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.3326396484067;
	setAttr ".ow" 28.828811645507812;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 0 13.693685531616211 0.89146504562509143 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode transform -n "eye";
	rename -uid "DEA41649-4295-4EC3-99E8-BC8474452A63";
createNode joint -n "root" -p "eye";
	rename -uid "25DA6E62-4C20-BCE4-8026-72A08DA5A56F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
createNode joint -n "eyeball_l" -p "root";
	rename -uid "4D7FE61B-4F03-8675-1481-1EA905BCE3A6";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 5.3385186195373535 18.011922836303711 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 5.3385186195373535 18.011922836303711 0 1;
createNode joint -n "eyelid_up_01_l" -p "root";
	rename -uid "143C92C6-4395-2991-455B-27803FE48878";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	addAttr -ci true -k true -sn "blendDecomposeMatrix46" -ln "blendDecomposeMatrix46" 
		-dv 1 -smn 0 -smx 1 -at "double";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.7212145328521729 20.99317306374164 0 1;
	setAttr ".radi" 0.59574572298557094;
	setAttr ".liw" yes;
	setAttr -k on ".blendDecomposeMatrix46" 0;
createNode joint -n "eyelid_up_02_l" -p "root";
	rename -uid "2AABC077-452A-286B-2E03-418512C1053E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 5.5353140830993652 21.450910509572939 0 1;
	setAttr ".radi" 0.60136695103717974;
	setAttr ".liw" yes;
createNode joint -n "eyelid_up_03_l" -p "root";
	rename -uid "E327C0AC-4685-BA03-328C-E7ABD232A40C";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 8.657109260559082 19.135684967041016 0 1;
	setAttr ".radi" 0.60136695103717974;
	setAttr ".liw" yes;
createNode joint -n "eyelid_lw_01_l" -p "root";
	rename -uid "0FD2CC61-48C1-F3ED-D0E0-DE842C48AC50";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 5.4875741004943848 14.858467102050781 0 1;
	setAttr ".liw" yes;
createNode joint -n "eyelid_lw_02_l" -p "root";
	rename -uid "C1A547A9-4CD1-97BC-F2A4-409A49013A27";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 8.190037727355957 15.306610107421875 0 1;
	setAttr ".liw" yes;
createNode joint -n "eyelid_lw_03_l" -p "root";
	rename -uid "22E6B98B-450C-9870-DE3D-A7BE81FB371D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 9.1893625259399414 15.875866889953613 0 1;
	setAttr ".liw" yes;
createNode transform -n "eye_geo" -p "eye";
	rename -uid "E1C5736E-46AC-375D-9BB5-A8B1C5466B67";
	setAttr -l on ".tx";
	setAttr -l on ".ty";
	setAttr -l on ".tz";
	setAttr -l on ".rx";
	setAttr -l on ".ry";
	setAttr -l on ".rz";
	setAttr -l on ".sx";
	setAttr -l on ".sy";
	setAttr -l on ".sz";
createNode mesh -n "eye_geoShape" -p "eye_geo";
	rename -uid "C02A3A62-4209-5097-A30E-A7929C51302D";
	setAttr -k off ".v";
	setAttr -s 6 ".iog[0].og";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.5 0.5 ;
	setAttr -s 4 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 17 ".pt[44:60]" -type "float3"  0 5.9604645e-08 0 0 5.9604645e-08 
		0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 
		0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 
		0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 0 0 5.9604645e-08 
		0;
	setAttr ".vcs" 2;
createNode mesh -n "eye_geoShapeOrig" -p "eye_geo";
	rename -uid "25657874-4B2C-D98D-BAF9-E9B784DCE4F0";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 10 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 20 "e[21:30]" "e[33]" "e[37]" "e[40]" "e[43]" "e[46]" "e[49]" "e[52]" "e[55]" "e[58]" "e[61]" "e[141:147]" "e[150]" "e[154]" "e[157]" "e[160]" "e[163]" "e[166]" "e[169]" "e[173]";
	setAttr ".gtag[1].gtagnm" -type "string" "cylSides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "vtx[44:59]" "vtx[61:76]";
	setAttr ".gtag[2].gtagnm" -type "string" "cylTopCap";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "vtx[44:77]";
	setAttr ".gtag[3].gtagnm" -type "string" "cylTopRing";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 2 "vtx[44:59]" "vtx[61:76]";
	setAttr ".gtag[4].gtagnm" -type "string" "front";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 35 "e[0]" "e[2]" "e[4]" "e[6]" "e[8]" "e[10]" "e[12]" "e[14]" "e[16]" "e[18]" "e[31]" "e[35]" "e[38]" "e[41]" "e[44]" "e[47]" "e[50]" "e[53]" "e[56]" "e[59]" "e[126]" "e[128]" "e[130]" "e[132]" "e[134]" "e[136]" "e[138]" "e[148]" "e[152]" "e[155]" "e[158]" "e[161]" "e[164]" "e[167]" "e[170]";
	setAttr ".gtag[5].gtagnm" -type "string" "left";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 5 "e[1]" "e[34]" "e[127]" "e[151]" "e[171]";
	setAttr ".gtag[6].gtagnm" -type "string" "right";
	setAttr ".gtag[6].gtagcmp" -type "componentList" 5 "e[20]" "e[60]" "e[140]" "e[168]" "e[172]";
	setAttr ".gtag[7].gtagnm" -type "string" "rim";
	setAttr ".gtag[7].gtagcmp" -type "componentList" 32 "e[0:2]" "e[4]" "e[6]" "e[8]" "e[10]" "e[12]" "e[14]" "e[16]" "e[18]" "e[20:31]" "e[33:35]" "e[37:38]" "e[40:41]" "e[43:44]" "e[46:47]" "e[49:50]" "e[52:53]" "e[55:56]" "e[58:61]" "e[126:128]" "e[130]" "e[132]" "e[134]" "e[136]" "e[138]" "e[140:148]" "e[150:152]" "e[154:155]" "e[157:158]" "e[160:161]" "e[163:164]" "e[166:173]";
	setAttr ".gtag[8].gtagnm" -type "string" "top";
	setAttr ".gtag[8].gtagcmp" -type "componentList" 1 "f[20:51]";
	setAttr ".gtag[9].gtagnm" -type "string" "topRing";
	setAttr ".gtag[9].gtagcmp" -type "componentList" 17 "e[62:77]" "e[94]" "e[97]" "e[99]" "e[101]" "e[103]" "e[105]" "e[107]" "e[109]" "e[111]" "e[113]" "e[115]" "e[117]" "e[119]" "e[121]" "e[123]" "e[125]";
	setAttr -s 4 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 44 ".uvst[0].uvsp[0:43]" -type "float2" 0 0 0.1 0 0.2 0 0.30000001
		 0 0.40000001 0 0.5 0 0.60000002 0 0.69999999 0 0.80000001 0 0.90000004 0 1 0 0 1
		 0.1 1 0.2 1 0.30000001 1 0.40000001 1 0.5 1 0.60000002 1 0.69999999 1 0.80000001
		 1 0.90000004 1 1 1 0 0 0.1 0 0.1 1 0 1 0.2 0 0.2 1 0.30000001 0 0.30000001 1 0.40000001
		 0 0.40000001 1 0.5 0 0.5 1 0.60000002 0 0.60000002 1 0.69999999 0 0.69999999 1 0.80000001
		 0 0.80000001 1 0.90000004 0 0.90000004 1 1 0 1 1;
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr -s 34 ".uvst[1].uvsp[0:33]" -type "float2" 0.64435619 0.90354431
		 0.61048543 0.95423543 0.5 0.84375 0.55979425 0.98810619 0.49999997 1 0.44020569 0.98810613
		 0.38951454 0.95423543 0.35564381 0.90354425 0.34375 0.84374994 0.35564384 0.78395569
		 0.38951463 0.73326451 0.44020578 0.69939381 0.50000006 0.6875 0.55979437 0.69939387
		 0.61048549 0.73326463 0.64435619 0.78395581 0.65625 0.84375 0.64435619 0.90354431
		 0.5 0.84375 0.61048543 0.95423543 0.55979425 0.98810619 0.49999997 1 0.44020569 0.98810613
		 0.38951454 0.95423543 0.35564381 0.90354425 0.34375 0.84374994 0.35564384 0.78395569
		 0.38951463 0.73326451 0.44020578 0.69939381 0.50000006 0.6875 0.55979437 0.69939387
		 0.61048549 0.73326463 0.64435619 0.78395581 0.65625 0.84375;
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr -s 32 ".uvst[2].uvsp[0:31]" -type "float2" 0 0 0.14285715 0
		 0.14285715 1 0 1 0.2857143 0 0.2857143 1 0.42857146 0 0.42857146 1 0.5714286 0 0.5714286
		 1 0.71428573 0 0.71428573 1 0.85714293 0 0.85714293 1 1 0 1 1 0 0 0 1 0.14285715
		 1 0.14285715 0 0.2857143 1 0.2857143 0 0.42857146 1 0.42857146 0 0.5714286 1 0.5714286
		 0 0.71428573 1 0.71428573 0 0.85714293 1 0.85714293 0 1 1 1 0;
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr -s 4 ".uvst[3].uvsp[0:3]" -type "float2" 0 0 1 0 1 1 0 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 114 ".vt[0:113]"  2.72121453 20.9931736 0 3.61670113 21.35390472 0
		 4.5696559 21.50849915 0 5.53531408 21.45091057 0 6.48845482 21.19167328 0 7.37771225 20.71730042 0
		 8.12736225 20.022109985 0 8.65710926 19.13568497 0 8.92233086 18.10276794 0 9.066720963 16.97105408 0
		 9.18936253 15.87586689 0 2.24705839 21.87361526 0 3.34815311 22.3171711 0 4.51991034 22.50726128 0
		 5.70475864 22.43454742 0 6.85120058 22.1039772 0 7.9386301 21.51956367 0 8.88415241 20.6591568 5.9604645e-08
		 9.57408142 19.53354645 0 9.90658379 18.2795372 -2.3841858e-07 10.05661869 17.11283684 0
		 10.1809988 16.0049304962 0 -2.72121453 20.9931736 0 -3.61670113 21.35390472 0 -4.5696559 21.50849915 0
		 -5.53531361 21.45091057 0 -6.48845482 21.19167328 0 -7.37771225 20.71730042 1.6543612e-23
		 -8.12736225 20.022109985 2.3231816e-23 -8.65710831 19.13568497 -9.330332e-24 -8.92233086 18.10276794 -2.8287328e-23
		 -9.066720963 16.97105408 -6.6174449e-24 -9.18936348 15.87586594 0 -2.24705839 21.87361526 0
		 -3.34815311 22.3171711 0 -4.51991034 22.50726128 0 -5.70475864 22.43454742 0 -6.85120153 22.1039772 0
		 -7.9386301 21.51956367 1.6543612e-23 -8.88415241 20.6591568 5.9604645e-08 -9.57408142 19.53354645 -1.7458129e-23
		 -9.90658379 18.2795372 -2.3841858e-07 -10.056617737 17.11283684 -6.6174449e-24 -10.1809988 16.0049304962 0
		 6.92936611 18.83003807 -2.3841858e-07 6.5561018 19.52360344 -2.3841858e-07 5.99746943 19.98703003 -2.3841858e-07
		 5.3385191 20.14976311 -2.3841858e-07 4.67956924 19.98703003 -2.3841858e-07 4.12093735 19.52360535 -2.3841858e-07
		 3.74767017 18.83003998 -2.3841858e-07 3.6165967 18.011924744 -2.3841858e-07 3.74766994 17.19380951 -2.3841858e-07
		 4.12093639 16.50024223 -2.3841858e-07 4.67956924 16.036817551 -2.3841858e-07 5.33851814 15.87408352 -2.3841858e-07
		 5.99746799 16.036817551 -2.3841858e-07 6.5561018 16.50024223 -2.3841858e-07 6.92936468 17.19380951 -2.3841858e-07
		 7.06043911 18.011922836 -2.3841858e-07 5.33851862 18.011922836 -2.3841858e-07 -6.92936611 18.83003807 -2.3841858e-07
		 -6.5561018 19.52360344 -2.3841858e-07 -5.9974699 19.98703003 -2.3841858e-07 -5.3385191 20.14976311 -2.3841858e-07
		 -4.67956924 19.98703003 -2.3841858e-07 -4.1209383 19.52360535 -2.3841858e-07 -3.74767017 18.83003998 -2.3841858e-07
		 -3.6165967 18.011924744 -2.3841858e-07 -3.74766994 17.19380951 -2.3841858e-07 -4.12093639 16.50024223 -2.3841858e-07
		 -4.67956924 16.036817551 -2.3841858e-07 -5.33851814 15.87408352 -2.3841858e-07 -5.99746799 16.036817551 -2.3841858e-07
		 -6.5561018 16.50024223 -2.3841858e-07 -6.92936373 17.19380951 -2.3841858e-07 -7.06043911 18.011922836 -2.3841858e-07
		 -5.3385191 18.011922836 -2.3841858e-07 4.24405956 14.57963371 0 4.93024921 14.58299732 0
		 5.48761368 14.60280609 0 5.97344065 14.64138794 0 6.44930983 14.69792557 0 6.96929312 14.77518082 0
		 7.56785822 14.89645004 -1.4901161e-08 8.22960472 15.056783676 2.9802322e-08 4.24517822 14.83531475 0
		 4.93095779 14.83867931 0 5.4875741 14.8584671 0 5.97220993 14.89700985 0 6.44631958 14.95349598 0
		 6.95884323 15.029791832 0 7.54257727 15.14891434 0 8.19003773 15.30661011 0 -4.24406004 14.57963371 0
		 -4.93024921 14.58299732 0 -5.4876132 14.60280609 0 -5.9734416 14.64138794 0 -6.44930983 14.69792557 0
		 -6.96929312 14.77518082 2.3000257e-24 -7.56785917 14.89645004 -1.4901161e-08 -8.22960472 15.056783676 2.9802322e-08
		 -4.24517822 14.83531475 0 -4.93095779 14.83867931 0 -5.48757505 14.8584671 0 -5.97220898 14.89700985 0
		 -6.44631863 14.95349598 0 -6.95884228 15.029791832 1.8788071e-24 -7.54257727 15.14891434 -8.2444311e-24
		 -8.19003773 15.30661011 -1.9852335e-23 -13.55662155 0.27412796 -0.56234914 13.55662155 0.27412796 -0.56234914
		 -13.55662155 27.38737106 -0.56234914 13.55662155 27.38737106 -0.56234914;
	setAttr -s 174 ".ed";
	setAttr ".ed[0:165]"  0 1 0 0 11 0 1 2 0 1 12 1 2 3 0 2 13 1 3 4 0 3 14 1
		 4 5 0 4 15 1 5 6 0 5 16 1 6 7 0 6 17 1 7 8 0 7 18 1 8 9 0 8 19 1 9 10 0 9 20 1 10 21 0
		 11 12 0 12 13 0 13 14 0 14 15 0 15 16 0 16 17 0 17 18 0 18 19 0 19 20 0 20 21 0 22 23 0
		 23 34 1 33 34 0 22 33 0 23 24 0 24 35 1 34 35 0 24 25 0 25 36 1 35 36 0 25 26 0 26 37 1
		 36 37 0 26 27 0 27 38 1 37 38 0 27 28 0 28 39 1 38 39 0 28 29 0 29 40 1 39 40 0 29 30 0
		 30 41 1 40 41 0 30 31 0 31 42 1 41 42 0 31 32 0 32 43 0 42 43 0 44 45 0 45 46 0 46 47 0
		 47 48 0 48 49 0 49 50 0 50 51 0 51 52 0 52 53 0 53 54 0 54 55 0 55 56 0 56 57 0 57 58 0
		 58 59 0 59 44 0 44 60 1 45 60 1 46 60 1 47 60 1 48 60 1 49 60 1 50 60 1 51 60 1 52 60 1
		 53 60 1 54 60 1 55 60 1 56 60 1 57 60 1 58 60 1 59 60 1 61 62 0 62 77 1 61 77 1 62 63 0
		 63 77 1 63 64 0 64 77 1 64 65 0 65 77 1 65 66 0 66 77 1 66 67 0 67 77 1 67 68 0 68 77 1
		 68 69 0 69 77 1 69 70 0 70 77 1 70 71 0 71 77 1 71 72 0 72 77 1 72 73 0 73 77 1 73 74 0
		 74 77 1 74 75 0 75 77 1 75 76 0 76 77 1 76 61 0 78 79 0 78 86 0 79 80 0 79 87 1 80 81 0
		 80 88 1 81 82 0 81 89 1 82 83 0 82 90 1 83 84 0 83 91 1 84 85 0 84 92 1 85 93 0 86 87 0
		 87 88 0 88 89 0 89 90 0 90 91 0 91 92 0 92 93 0 94 95 0 95 103 1 102 103 0 94 102 0
		 95 96 0 96 104 1 103 104 0 96 97 0 97 105 1 104 105 0 97 98 0 98 106 1 105 106 0
		 98 99 0 99 107 1 106 107 0 99 100 0 100 108 1;
	setAttr ".ed[166:173]" 107 108 0 100 101 0 101 109 0 108 109 0 110 111 0 110 112 0
		 111 113 0 112 113 0;
	setAttr -s 67 -ch 236 ".fc[0:66]" -type "polyFaces" 
		f 4 0 3 -22 -2
		mu 0 4 0 1 12 11
		f 4 2 5 -23 -4
		mu 0 4 1 2 13 12
		f 4 4 7 -24 -6
		mu 0 4 2 3 14 13
		f 4 6 9 -25 -8
		mu 0 4 3 4 15 14
		f 4 8 11 -26 -10
		mu 0 4 4 5 16 15
		f 4 10 13 -27 -12
		mu 0 4 5 6 17 16
		f 4 12 15 -28 -14
		mu 0 4 6 7 18 17
		f 4 14 17 -29 -16
		mu 0 4 7 8 19 18
		f 4 16 19 -30 -18
		mu 0 4 8 9 20 19
		f 4 18 20 -31 -20
		mu 0 4 9 10 21 20
		f 4 34 33 -33 -32
		mu 0 4 22 25 24 23
		f 4 32 37 -37 -36
		mu 0 4 23 24 27 26
		f 4 36 40 -40 -39
		mu 0 4 26 27 29 28
		f 4 39 43 -43 -42
		mu 0 4 28 29 31 30
		f 4 42 46 -46 -45
		mu 0 4 30 31 33 32
		f 4 45 49 -49 -48
		mu 0 4 32 33 35 34
		f 4 48 52 -52 -51
		mu 0 4 34 35 37 36
		f 4 51 55 -55 -54
		mu 0 4 36 37 39 38
		f 4 54 58 -58 -57
		mu 0 4 38 39 41 40
		f 4 57 61 -61 -60
		mu 0 4 40 41 43 42
		f 3 62 79 -79
		mu 1 3 0 1 2
		f 3 63 80 -80
		mu 1 3 1 3 2
		f 3 64 81 -81
		mu 1 3 3 4 2
		f 3 65 82 -82
		mu 1 3 4 5 2
		f 3 66 83 -83
		mu 1 3 5 6 2
		f 3 67 84 -84
		mu 1 3 6 7 2
		f 3 68 85 -85
		mu 1 3 7 8 2
		f 3 69 86 -86
		mu 1 3 8 9 2
		f 3 70 87 -87
		mu 1 3 9 10 2
		f 3 71 88 -88
		mu 1 3 10 11 2
		f 3 72 89 -89
		mu 1 3 11 12 2
		f 3 73 90 -90
		mu 1 3 12 13 2
		f 3 74 91 -91
		mu 1 3 13 14 2
		f 3 75 92 -92
		mu 1 3 14 15 2
		f 3 76 93 -93
		mu 1 3 15 16 2
		f 3 77 78 -94
		mu 1 3 16 0 2
		f 3 96 -96 -95
		mu 1 3 17 18 19
		f 3 95 -99 -98
		mu 1 3 19 18 20
		f 3 98 -101 -100
		mu 1 3 20 18 21
		f 3 100 -103 -102
		mu 1 3 21 18 22
		f 3 102 -105 -104
		mu 1 3 22 18 23
		f 3 104 -107 -106
		mu 1 3 23 18 24
		f 3 106 -109 -108
		mu 1 3 24 18 25
		f 3 108 -111 -110
		mu 1 3 25 18 26
		f 3 110 -113 -112
		mu 1 3 26 18 27
		f 3 112 -115 -114
		mu 1 3 27 18 28
		f 3 114 -117 -116
		mu 1 3 28 18 29
		f 3 116 -119 -118
		mu 1 3 29 18 30
		f 3 118 -121 -120
		mu 1 3 30 18 31
		f 3 120 -123 -122
		mu 1 3 31 18 32
		f 3 122 -125 -124
		mu 1 3 32 18 33
		f 3 124 -97 -126
		mu 1 3 33 18 17
		f 4 126 129 -142 -128
		mu 2 4 0 1 2 3
		f 4 128 131 -143 -130
		mu 2 4 1 4 5 2
		f 4 130 133 -144 -132
		mu 2 4 4 6 7 5
		f 4 132 135 -145 -134
		mu 2 4 6 8 9 7
		f 4 134 137 -146 -136
		mu 2 4 8 10 11 9
		f 4 136 139 -147 -138
		mu 2 4 10 12 13 11
		f 4 138 140 -148 -140
		mu 2 4 12 14 15 13
		f 4 151 150 -150 -149
		mu 2 4 16 17 18 19
		f 4 149 154 -154 -153
		mu 2 4 19 18 20 21
		f 4 153 157 -157 -156
		mu 2 4 21 20 22 23
		f 4 156 160 -160 -159
		mu 2 4 23 22 24 25
		f 4 159 163 -163 -162
		mu 2 4 25 24 26 27
		f 4 162 166 -166 -165
		mu 2 4 27 26 28 29
		f 4 165 169 -169 -168
		mu 2 4 29 28 30 31
		f 4 170 172 -174 -172
		mu 3 4 0 1 2 3;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 4 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "eyelid_geo" -p "eye";
	rename -uid "6CA1EA41-4D1B-4C7B-972A-73A7F8E268D3";
	setAttr ".t" -type "double3" 9.2327041904828775 19.252464180237652 0.087849415754222893 ;
	setAttr ".r" -type "double3" 90 0 -47.977582999329393 ;
createNode mesh -n "eyelid_geoShape" -p "eyelid_geo";
	rename -uid "80BD0328-4B31-48B9-8FDA-7BA36CDC7E90";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 1 1 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 2 ".pt";
	setAttr ".pt[1]" -type "float3" 0 0 -0.47815996 ;
	setAttr ".pt[4]" -type "float3" -0.19444302 0 -0.8040415 ;
createNode transform -n "eye_control_rig" -p "eye";
	rename -uid "35C2E256-439D-C762-D656-06A240A821E3";
createNode transform -n "eye_control" -p "eye_control_rig";
	rename -uid "B222BC12-4C47-DDD8-6D8E-5F9D5871D0B8";
createNode transform -n "root_ctrl" -p "eye_control";
	rename -uid "4089F2B1-45D6-D770-62C3-9C97B6E0DEAC";
createNode nurbsCurve -n "root_ctrlShape" -p "root_ctrl";
	rename -uid "78A9562F-4372-C494-207A-EB8B32E2F718";
	setAttr -k off ".v";
	setAttr ".tw" yes;
createNode joint -n "eyelid_main_l_offset" -p "root_ctrl";
	rename -uid "BC0C7392-4F40-05F7-C7BE-369E2041B16F";
	setAttr ".t" -type "double3" 5.3385186195373535 18.011922836303711 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_main_l_dst" -p "eyelid_main_l_offset";
	rename -uid "FBB4CD80-438D-EDBF-DE18-D0B33A07C68D";
	setAttr ".ds" 2;
createNode transform -n "eyelid_main_l" -p "eyelid_main_l_dst";
	rename -uid "79164A57-46C1-B113-E402-E4856DF839BE";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_main_lShape" -p "eyelid_main_l";
	rename -uid "A3293226-464C-5C4D-884C-7D8A86766FCE";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 5.9506974886772488 4.4408920985006262e-16
		-4.2077785470334419 4.2077785470334419 3.1401849173675503e-16
		-5.9506974886772488 3.6437513161013932e-16 2.7192621468937821e-32
		-4.2077785470334419 -4.207778547033441 -3.1401849173675498e-16
		-7.2875026322027863e-16 -5.9506974886772488 -4.4408920985006262e-16
		4.207778547033441 -4.2077785470334419 -3.1401849173675508e-16
		5.9506974886772488 -1.0931253948304179e-15 -8.1577864406813458e-32
		4.2077785470334419 4.2077785470334401 3.1401849173675493e-16
		0 5.9506974886772488 4.4408920985006262e-16
		;
createNode joint -n "eyelid_up_01_l_ctrl_offset" -p "eyelid_main_l";
	rename -uid "7EAC0853-4DF1-CA71-9DED-E6B1F9A8125C";
	setAttr ".t" -type "double3" -2.6173040866851807 2.9812502274379291 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_up_01_l_ctrl_dst" -p "eyelid_up_01_l_ctrl_offset";
	rename -uid "F26190CF-4EA0-A8CD-B538-428D555694E2";
	setAttr ".ds" 2;
createNode transform -n "eyelid_up_01_l_ctrl" -p "eyelid_up_01_l_ctrl_dst";
	rename -uid "72B944BB-421E-4E81-CC7A-F4942E4E70D5";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_up_01_l_ctrlShape" -p "eyelid_up_01_l_ctrl";
	rename -uid "DD288282-42B3-8400-C5EF-1A8797433185";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_up_02_l_ctrl_offset" -p "eyelid_main_l";
	rename -uid "79BB52EB-4E3B-3BA4-A3BE-2D80D6FB8F94";
	setAttr ".t" -type "double3" 0.19679546356201172 3.4389876732692279 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_up_02_l_ctrl_dst" -p "eyelid_up_02_l_ctrl_offset";
	rename -uid "FAA794B5-462C-8BE8-2D72-1CAF2F0E7803";
	setAttr ".ds" 2;
createNode transform -n "eyelid_up_02_l_ctrl" -p "eyelid_up_02_l_ctrl_dst";
	rename -uid "10BBA4AF-41DD-A117-10CA-06B1EBAD3B55";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_up_02_l_ctrlShape" -p "eyelid_up_02_l_ctrl";
	rename -uid "4A118EE2-4812-23B9-FC61-03BDD2E3ECC5";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_up_03_l_ctrl_offset" -p "eyelid_main_l";
	rename -uid "650368A3-46DA-9695-0387-BF939D6A6574";
	setAttr ".t" -type "double3" 3.3185906410217285 1.1237621307373047 -7.8886090522101181e-31 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_up_03_l_ctrl_dst" -p "eyelid_up_03_l_ctrl_offset";
	rename -uid "9EE12666-47BC-4F8A-CF15-389C46E7E3A8";
	setAttr ".ds" 2;
createNode transform -n "eyelid_up_03_l_ctrl" -p "eyelid_up_03_l_ctrl_dst";
	rename -uid "60D1738A-4E5F-2A7E-E185-C5B328E758D9";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_up_03_l_ctrlShape" -p "eyelid_up_03_l_ctrl";
	rename -uid "397245BE-4617-E09F-4587-B7AE4FDE2CBF";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_lw_01_l_ctrl_offset" -p "eyelid_main_l";
	rename -uid "D0D54B9F-4415-B0DC-B177-55B61D9FC0CB";
	setAttr ".t" -type "double3" 0.14905548095703125 -3.1534557342529297 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_lw_01_l_ctrl_dst" -p "eyelid_lw_01_l_ctrl_offset";
	rename -uid "84F7EC51-4317-A668-2A99-DF94811AED0E";
	setAttr ".ds" 2;
createNode transform -n "eyelid_lw_01_l_ctrl" -p "eyelid_lw_01_l_ctrl_dst";
	rename -uid "2BC0A6C5-4129-F47D-8C88-849E2EAD2C37";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_lw_01_l_ctrlShape" -p "eyelid_lw_01_l_ctrl";
	rename -uid "D143BCCE-4469-C3BD-5080-9CA9D240D283";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_lw_02_l_ctrl_offset" -p "eyelid_main_l";
	rename -uid "A15D1480-4E64-60F6-D102-EC81E6C23E83";
	setAttr ".t" -type "double3" 2.8515191078186035 -2.7053127288818359 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_lw_02_l_ctrl_dst" -p "eyelid_lw_02_l_ctrl_offset";
	rename -uid "F23CC9B1-4585-E7B9-C4C7-6992FDA3AA0A";
	setAttr ".ds" 2;
createNode transform -n "eyelid_lw_02_l_ctrl" -p "eyelid_lw_02_l_ctrl_dst";
	rename -uid "7D1F979E-4103-8C89-217F-83BF67E89032";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_lw_02_l_ctrlShape" -p "eyelid_lw_02_l_ctrl";
	rename -uid "FF9DDA18-4B78-8842-66A5-C8B670FCD585";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_lw_03_l_ctrl_offset" -p "eyelid_main_l";
	rename -uid "C45C4273-4DB9-B135-ABEB-EF9585483215";
	setAttr ".t" -type "double3" 3.8508439064025879 -2.1360559463500977 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_lw_03_l_ctrl_dst" -p "eyelid_lw_03_l_ctrl_offset";
	rename -uid "278553D2-4FAF-925D-C7D9-8F8186ACA9D5";
	setAttr ".ds" 2;
createNode transform -n "eyelid_lw_03_l_ctrl" -p "eyelid_lw_03_l_ctrl_dst";
	rename -uid "661AFD6B-41AF-BC1B-15B8-839B26A2DA5E";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_lw_03_l_ctrlShape" -p "eyelid_lw_03_l_ctrl";
	rename -uid "5CC3927A-4F3A-950E-D7A7-3282231FBE3A";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode transform -n "null1";
	rename -uid "A99963C7-44AF-4DB3-C971-F0A9736B0520";
createNode joint -n "eyelid_up_01_l_sdk_ctrl_offset" -p "null1";
	rename -uid "164E1353-4DB3-29A1-0C93-F8B691990E0E";
	setAttr ".t" -type "double3" 2.7212145328521729 20.99317306374164 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_up_01_l_sdk_ctrl_dst" -p "eyelid_up_01_l_sdk_ctrl_offset";
	rename -uid "8559B757-4C4D-66D6-2CDB-8EA17F519AD5";
	setAttr ".ds" 2;
createNode transform -n "eyelid_up_01_l_sdk_ctrl" -p "eyelid_up_01_l_sdk_ctrl_dst";
	rename -uid "618E5C64-4124-15FF-330C-A1BA0A603990";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_up_01_l_sdk_ctrlShape" -p "eyelid_up_01_l_sdk_ctrl";
	rename -uid "83F95B44-4AD9-732C-4EF9-E4836017410B";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_up_02_l_sdk_ctrl_offset" -p "null1";
	rename -uid "3C9DF751-4CDE-3BB6-4A26-B59AC39E810A";
	setAttr ".t" -type "double3" 5.5353140830993652 21.450910509572939 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_up_02_l_sdk_ctrl_dst" -p "eyelid_up_02_l_sdk_ctrl_offset";
	rename -uid "D5BCC1C7-4C7C-1704-5D9A-FDB77C8D09A1";
	setAttr ".ds" 2;
createNode transform -n "eyelid_up_02_l_sdk_ctrl" -p "eyelid_up_02_l_sdk_ctrl_dst";
	rename -uid "84EBECB9-4059-0F05-09E6-0E913CC4EE86";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_up_02_l_sdk_ctrlShape" -p "eyelid_up_02_l_sdk_ctrl";
	rename -uid "1023F235-4748-F9E6-4F54-579BADF69E97";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_up_03_l_sdk_ctrl_offset" -p "null1";
	rename -uid "36760586-4072-B962-DE7A-EEA816049BC4";
	setAttr ".t" -type "double3" 8.657109260559082 19.135684967041016 -7.8886090522101181e-31 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_up_03_l_sdk_ctrl_dst" -p "eyelid_up_03_l_sdk_ctrl_offset";
	rename -uid "C9ABBA5C-4048-5F14-3060-779ADEAABDF6";
	setAttr ".ds" 2;
createNode transform -n "eyelid_up_03_l_sdk_ctrl" -p "eyelid_up_03_l_sdk_ctrl_dst";
	rename -uid "1ADFCADE-4249-DDF2-47A6-C58BBA8215C9";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_up_03_l_sdk_ctrlShape" -p "eyelid_up_03_l_sdk_ctrl";
	rename -uid "ECF28076-4A63-D906-B86A-668ABD80FCCB";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_lw_01_l_sdk_ctrl_offset" -p "null1";
	rename -uid "18A09B71-4558-B0FE-428A-8BB6A2B3F684";
	setAttr ".t" -type "double3" 5.4875741004943848 14.858467102050781 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_lw_01_l_sdk_ctrl_dst" -p "eyelid_lw_01_l_sdk_ctrl_offset";
	rename -uid "39848EB9-4591-1A02-40E7-C1A2FCA78D77";
	setAttr ".ds" 2;
createNode transform -n "eyelid_lw_01_l_sdk_ctrl" -p "eyelid_lw_01_l_sdk_ctrl_dst";
	rename -uid "22128CE8-41EE-3085-A0C0-44987AD3076C";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_lw_01_l_sdk_ctrlShape" -p "eyelid_lw_01_l_sdk_ctrl";
	rename -uid "4BD4D4DA-4102-8485-AB27-A582996BC5DB";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_lw_02_l_sdk_ctrl_offset" -p "null1";
	rename -uid "3EDED344-487F-998F-8DB3-B4A220FB31F3";
	setAttr ".t" -type "double3" 8.190037727355957 15.306610107421875 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_lw_02_l_sdk_ctrl_dst" -p "eyelid_lw_02_l_sdk_ctrl_offset";
	rename -uid "DB05E729-4C66-CCB3-DCCF-218B93E4B9DB";
	setAttr ".ds" 2;
createNode transform -n "eyelid_lw_02_l_sdk_ctrl" -p "eyelid_lw_02_l_sdk_ctrl_dst";
	rename -uid "F1BA5D7C-4A51-B5FE-3C31-EDBC6F8D2E1C";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_lw_02_l_sdk_ctrlShape" -p "eyelid_lw_02_l_sdk_ctrl";
	rename -uid "80D669F9-481B-7E27-B6E5-41986DF11F17";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode joint -n "eyelid_lw_03_l_sdk_ctrl_offset" -p "null1";
	rename -uid "BA7E6FC5-4133-FB7A-1EDD-989B983CEAE7";
	setAttr ".t" -type "double3" 9.1893625259399414 15.875866889953613 0 ;
	setAttr ".ds" 2;
createNode joint -n "eyelid_lw_03_l_sdk_ctrl_dst" -p "eyelid_lw_03_l_sdk_ctrl_offset";
	rename -uid "B8659284-48E2-431C-95DA-A0BFFFFBED17";
	setAttr ".ds" 2;
createNode transform -n "eyelid_lw_03_l_sdk_ctrl" -p "eyelid_lw_03_l_sdk_ctrl_dst";
	rename -uid "A3D1DBBE-46B2-F644-8774-1884F8D3CEF0";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "eyelid_lw_03_l_sdk_ctrlShape" -p "eyelid_lw_03_l_sdk_ctrl";
	rename -uid "A5604621-4B6C-7E03-330E-CCBA0B15D9AD";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "196A99CD-452C-C824-0E76-16918B3EA40C";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "CDF89872-4044-EF44-6A7A-008CCBA15947";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "82AB61D9-4E05-DBE1-D910-33B8ACB1D860";
createNode displayLayerManager -n "layerManager";
	rename -uid "156A2877-412D-4DBC-A837-F39E1A317DBC";
	setAttr -s 2 ".dli[1]"  1;
	setAttr -s 2 ".dli";
createNode displayLayer -n "defaultLayer";
	rename -uid "7FD63578-4292-A352-1F96-04B99EF75648";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "AFB6D95A-45BB-009E-C75E-D58D3BA53D21";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "3D655CC0-41E7-B2E3-5E1C-78908D8B6DEC";
	setAttr ".g" yes;
createNode eulerToQuat -n "eulerToQuat2";
	rename -uid "7F580A66-4FB1-8AB9-015D-E48CEC5547DD";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "4B1C2158-40BA-FEF8-F1EA-34AAFF86114F";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 508\n            -height 340\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 1\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 508\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 508\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1023\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
		+ "            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n"
		+ "            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n"
		+ "                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n"
		+ "                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1.25\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n"
		+ "                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 0\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n"
		+ "                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n"
		+ "                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n"
		+ "                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n"
		+ "                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 1 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n"
		+ "                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n"
		+ "\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n"
		+ "                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n"
		+ "                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n"
		+ "                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n"
		+ "                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n"
		+ "                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n"
		+ "\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 1\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1023\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 1\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1023\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "DFB5505F-4641-4660-3120-E491C8CF018B";
	setAttr ".b" -type "string" "playbackOptions -min 0 -max 30 -ast 0 -aet 30 ";
	setAttr ".st" 6;
createNode math_Subtract -n "math_Subtract1";
	rename -uid "C57BC300-4482-0D71-C91C-86A7BFFEEDC8";
	setAttr ".input1" 1;
	setAttr ".input2" 1;
createNode eulerToQuat -n "eulerToQuat1";
	rename -uid "303B0853-470C-FBD6-A45A-1B9723FF25E3";
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "D079C3E3-47B4-010D-C581-46838D76A2C4";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "B8907419-48DD-4E89-1455-4A9F3862F3ED";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "D22B06F7-4183-E135-8231-0F99D5AE3F9C";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "50F4AB28-4BFB-0500-B3D0-ACBB5B1BA417";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode displayLayer -n "layer1";
	rename -uid "9BEC20C9-4080-F15B-8EDC-6B83DF485E88";
	setAttr ".ufem" -type "stringArray" 0  ;
	setAttr ".do" 1;
createNode skinCluster -n "skinCluster3";
	rename -uid "4DD14ABC-4776-0125-BE0D-8BAA521C5633";
	setAttr -s 114 ".wl";
	setAttr ".wl[0:113].w"
		1 0 1
		2 0 0.66670000553131104 1 0.33329999446868896
		2 0 0.33329999446868896 1 0.66670000553131104
		1 1 1
		2 1 0.78299504518508911 4 0.21700495481491089
		2 1 0.54608958959579468 4 0.45391041040420532
		2 1 0.28959423303604126 4 0.71040576696395874
		1 4 1
		2 4 0.69309604167938232 5 0.30690395832061768
		2 4 0.33340001106262207 5 0.66659998893737793
		1 5 1
		1 0 1
		2 0 0.66670000553131104 1 0.33329999446868896
		2 0 0.33329999446868896 1 0.66670000553131104
		1 1 1
		2 1 0.75 4 0.25
		2 1 0.51319801807403564 4 0.48680198192596436
		2 1 0.26979711651802063 4 0.73020288348197937
		1 4 1
		2 4 0.66670000553131104 5 0.33329999446868896
		2 4 0.33340001106262213 5 0.66659998893737793
		1 5 0.99999999999999989
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 8 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		2 3 0.12599623203277588 6 0.87400376796722412
		1 6 1
		1 6 1
		2 6 0.79999999701976776 7 0.20000000298023224
		2 6 0.59999999403953552 7 0.40000000596046448
		2 6 0.40000000596046448 7 0.59999999403953552
		2 6 0.20000000298023224 7 0.79999999701976776
		1 7 1
		2 3 0.12599623203277588 6 0.87400376796722412
		1 6 1
		1 6 1
		2 6 0.79999999701976776 7 0.20000000298023224
		2 6 0.59999999403953552 7 0.40000000596046448
		2 6 0.40000000596046448 7 0.59999999403953552
		2 6 0.20000000298023224 7 0.79999999701976776
		1 7 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1
		1 3 1;
	setAttr -s 9 ".pm";
	setAttr ".pm[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.7212145328521729 -20.99317306374164 0 1;
	setAttr ".pm[1]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -5.5353140830993652 -21.450910509572939 0 1;
	setAttr ".pm[2]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -8.1273622512817383 -20.022109688268618 0 1;
	setAttr ".pm[3]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr ".pm[4]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -8.657109260559082 -19.135684967041016 0 1;
	setAttr ".pm[5]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -9.1893625259399414 -15.875866889953613 0 1;
	setAttr ".pm[6]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -5.4875741004943848 -14.858467102050781 0 1;
	setAttr ".pm[7]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -8.190037727355957 -15.306610107421875 0 1;
	setAttr ".pm[8]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -5.3385186195373535 -18.011922836303711 0 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 8 ".ma";
	setAttr -s 9 ".dpf[0:8]"  10 10 10 10 10 10 10 10 10;
	setAttr -s 8 ".lw";
	setAttr ".mmi" yes;
	setAttr ".mi" 4;
	setAttr ".ucm" yes;
	setAttr ".wd" 1;
	setAttr -s 8 ".ifcl";
createNode groupId -n "groupId32";
	rename -uid "AE51E816-4287-B0CA-381F-9789AFAACA83";
	setAttr ".ihi" 0;
createNode groupParts -n "skinCluster3GroupParts";
	rename -uid "1FEBFD10-4C03-9179-6DF7-9B95691BC959";
	setAttr ".ihi" 0;
	setAttr ".ic" -type "componentList" 1 "f[0:66]";
createNode dagPose -n "bindPose2";
	rename -uid "C173327B-435F-244B-2F23-C3B96B764A37";
	setAttr -s 9 ".wm";
	setAttr ".wm[8]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 10 ".xm";
	setAttr ".xm[0]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.7212145328521729 20.99317306374164
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[1]" -type "matrix" "xform" 1 1 1 0 0 0 0 5.5353140830993652 21.450910509572939
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[2]" -type "matrix" "xform" 1 1 1 0 0 0 0 8.1273622512817383 20.022109688268618
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[3]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[4]" -type "matrix" "xform" 1 1 1 0 0 0 0 8.657109260559082 19.135684967041016
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[5]" -type "matrix" "xform" 1 1 1 0 0 0 0 9.1893625259399414 15.875866889953613
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[6]" -type "matrix" "xform" 1 1 1 0 0 0 0 5.4875741004943848 14.858467102050781
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[7]" -type "matrix" "xform" 1 1 1 0 0 0 0 8.190037727355957 15.306610107421875
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[8]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[9]" -type "matrix" "xform" 1 1 1 0 0 0 0 5.3385186195373535 18.011922836303711
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr -s 9 ".m";
	setAttr -s 9 ".p";
	setAttr ".g[8]" yes;
	setAttr ".bp" yes;
createNode polyPlane -n "polyPlane1";
	rename -uid "3D6BEBE4-42BD-6B2C-D3B8-19811E4DDF16";
	setAttr ".sw" 1;
	setAttr ".sh" 1;
	setAttr ".cuv" 2;
createNode polyExtrudeEdge -n "polyExtrudeEdge2";
	rename -uid "2E4CF9D2-4CD4-DFF8-3C10-6596DD4633F3";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[2]";
	setAttr ".ix" -type "matrix" 1 0 0 0 0 0 1 0 0 -1 0 0 9.7508887019650139 16.561978606624773 0.087849415754222893 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 10.250889 16.561979 0.087849416 ;
	setAttr ".rs" 50738;
	setAttr ".lt" -type "double3" 3.5527136788005009e-15 1.367080766655933 1.3877787807814457e-17 ;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" 10.250888701965014 16.061978606624773 0.087849415754222893 ;
	setAttr ".cbx" -type "double3" 10.250888701965014 17.061978606624773 0.087849415754222893 ;
createNode objectSet -n "pPlane8ShapeHiddenFacesSet";
	rename -uid "223E4DED-4A14-DFC2-29B6-6C8752B87D7F";
	setAttr ".ihi" 0;
createNode groupId -n "groupId33";
	rename -uid "B3924879-488B-18FF-1CC4-2A8503AA6447";
	setAttr ".ihi" 0;
createNode groupParts -n "groupParts3";
	rename -uid "C3CE34C1-480F-AD15-A1BA-A989EDC1D96C";
	setAttr ".ihi" 0;
	setAttr ".ic" -type "componentList" 1 "f[66]";
createNode groupId -n "groupId34";
	rename -uid "B9700EB8-4B71-81A9-8271-F0AADEEA774B";
	setAttr ".ihi" 0;
createNode groupParts -n "groupParts4";
	rename -uid "13738412-4963-0A12-643E-7F809A3BE62C";
	setAttr ".ihi" 0;
	setAttr ".ic" -type "componentList" 1 "f[66]";
createNode makeNurbCircle -n "makeNurbCircle1";
	rename -uid "DFB85F79-4537-7B7D-2E62-1D8C4B1F25B4";
	setAttr ".nr" -type "double3" 0 1 0 ;
	setAttr ".tol" 0.0001;
createNode transformGeometry -n "transformGeometry1";
	rename -uid "3D17D5ED-4937-53F2-B9B5-1AB2AC7F9349";
	setAttr ".txf" -type "matrix" 13.499692239521107 0 0 0 0 13.499692239521107 0 0
		 0 0 13.499692239521107 0 0 0 0 1;
createNode controller -n "world_ctl_tag";
	rename -uid "24C68058-48CC-0231-6B3F-2CBA8502A449";
	setAttr ".cwsb" yes;
	setAttr -s 7 ".child";
createNode controller -n "global_C0_ctl_tag";
	rename -uid "D1554D4E-4B30-E912-8D8C-7D9CDE2EF9D3";
	setAttr ".cwsb" yes;
createNode controller -n "local_C0_ctl_tag";
	rename -uid "F9039EBD-490B-67FA-C814-0FBDE9CAB972";
	setAttr ".cwsb" yes;
createNode controller -n "body_C0_ctl_tag";
	rename -uid "49858DBD-4917-D805-B48D-88BF91F6F33F";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "spine_C0_ik0_ctl_tag";
	rename -uid "B7366EA7-4738-FFFE-3637-89B5B1498530";
	setAttr ".cwsb" yes;
	setAttr -s 2 ".child";
createNode controller -n "spine_C0_spinePosition_ctl_tag";
	rename -uid "B2D63716-4AFA-E597-6BCE-55BE65D7CA03";
	setAttr ".cwsb" yes;
createNode controller -n "spine_C0_ik1_ctl_tag";
	rename -uid "48441B41-4A8D-191A-F633-CC962902C048";
	setAttr ".cwsb" yes;
createNode controller -n "spine_C0_tan0_ctl_tag";
	rename -uid "E2909872-4608-B73D-FEB9-7EB2A9A6D083";
createNode controller -n "spine_C0_tan1_ctl_tag";
	rename -uid "44E17139-4FD3-D53F-DE97-6BA8AB2817C2";
createNode controller -n "spine_C0_tan_ctl_tag";
	rename -uid "ED24588C-4523-8B55-F3AD-599249BC0C4C";
createNode controller -n "spine_C0_fk0_ctl_tag";
	rename -uid "AE80EF23-4A73-459C-9FE9-94BB51D10EED";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "spine_C0_fk1_ctl_tag";
	rename -uid "B85A71DA-48E1-7E51-C1AB-0180EA14CC17";
	setAttr ".cwsb" yes;
createNode controller -n "spine_C0_fk2_ctl_tag";
	rename -uid "585D00EB-4F11-A38F-1025-05963E9B069B";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "shoulder_L0_ctl_tag";
	rename -uid "DA99D1A4-48DD-0CC0-559F-E8BEC1DA1A98";
	setAttr ".cwsb" yes;
createNode controller -n "shoulder_L0_orbit_ctl_tag";
	rename -uid "D2548241-4E91-8857-D158-4A82131CC2D8";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "arm_L0_fk0_ctl_tag";
	rename -uid "220A010A-4AFD-3DD8-6254-87BA509506D9";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_fk1_ctl_tag";
	rename -uid "5B2909D9-4DC2-2E3F-CB60-94A27B0444C8";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_fk2_ctl_tag";
	rename -uid "A19C63BD-49BA-9552-08C3-18B02E3AE1EA";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_upv_ctl_tag";
	rename -uid "1F974CE6-4207-2B98-8F14-12B5DDF92A65";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_ikcns_ctl_tag";
	rename -uid "5F6BA57E-422E-36E1-CA99-A19EB17B96BD";
createNode controller -n "arm_L0_ik_ctl_tag";
	rename -uid "389BB568-4927-8011-4043-DFBEA487C974";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_ikRot_ctl_tag";
	rename -uid "3EC65F8E-4CBA-D9B9-5E71-27B80CEBAE55";
createNode controller -n "arm_L0_mid_ctl_tag";
	rename -uid "DBCFC9A3-4C28-2CD9-3D3E-208A82CC1CEF";
createNode controller -n "meta_L0_ctl_tag";
	rename -uid "717C9332-427C-AF9C-5EDA-61881DABE2AC";
	setAttr ".cwsb" yes;
	setAttr -s 5 ".child";
createNode controller -n "finger_L3_fk0_ctl_tag";
	rename -uid "C2346DD2-4184-EEDD-3351-F7B769EE6973";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L3_fk1_ctl_tag";
	rename -uid "05397850-4EA2-A586-7ADE-2787FE91C175";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L3_fk2_ctl_tag";
	rename -uid "3212E7ED-4392-D413-C859-66A7D54BB398";
createNode controller -n "finger_L2_fk0_ctl_tag";
	rename -uid "C30CE683-4937-9C1D-1ED6-058542A5991C";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L2_fk1_ctl_tag";
	rename -uid "1EBF69F7-4C33-4A42-77FF-A0814B6528E5";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L2_fk2_ctl_tag";
	rename -uid "84A34427-40FE-3CC4-5AD8-7AA44FEDA974";
createNode controller -n "finger_L1_fk0_ctl_tag";
	rename -uid "E053CA12-4EC5-258C-000F-78AEB2602A9A";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L1_fk1_ctl_tag";
	rename -uid "9343D3C3-4FE5-2B33-23E4-31BC7A33AD54";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L1_fk2_ctl_tag";
	rename -uid "C7AC73ED-4CAC-BE71-5EB6-42AB657518DF";
createNode controller -n "finger_L0_fk0_ctl_tag";
	rename -uid "CCD63F09-4FB0-F8A6-0451-4E9F43326E6B";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L0_fk1_ctl_tag";
	rename -uid "6A219C9E-4FD3-7CC7-521C-F6B674BF813E";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L0_fk2_ctl_tag";
	rename -uid "594EB801-436A-7C62-5073-57A2718C156D";
createNode controller -n "thumbRoll_L0_ctl_tag";
	rename -uid "EC9AFADC-4128-ED8D-1109-36A7FDA07945";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_L0_fk0_ctl_tag";
	rename -uid "F53DCA18-478D-F1AA-B60D-AF80A1FCC0D3";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_L0_fk1_ctl_tag";
	rename -uid "8AD3A349-40C9-C131-5520-72948D8455CF";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_L0_fk2_ctl_tag";
	rename -uid "5DA2FC44-4C94-0A9C-E769-91935E8286E6";
createNode controller -n "neck_C0_ik_ctl_tag";
	rename -uid "6135F1F5-4052-5639-3504-45A60D0CC26B";
createNode controller -n "neck_C0_fk0_ctl_tag";
	rename -uid "14758EE5-484B-CF4F-D9AD-C5AFCD9F1540";
	setAttr ".cwsb" yes;
createNode controller -n "neck_C0_fk1_ctl_tag";
	rename -uid "C15F20BC-44D0-62EB-DCA6-6386E0490399";
	setAttr ".cwsb" yes;
createNode controller -n "neck_C0_head_ctl_tag";
	rename -uid "365CEA89-4E74-D8EB-9BCB-5E89FDA09E84";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "mouth_C0_jaw_ctl_tag";
	rename -uid "B5ABC54E-47DA-924B-64C9-B998F8AEDD36";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "mouth_C0_lipup_ctl_tag";
	rename -uid "DCA72B48-4E63-F1E4-F74A-26A7ECF85F44";
	setAttr ".cwsb" yes;
createNode controller -n "mouth_C0_liplow_ctl_tag";
	rename -uid "C0B9B9C5-400C-19D5-0259-1B8E62A170FE";
	setAttr ".cwsb" yes;
createNode controller -n "mouth_C0_teethup_ctl_tag";
	rename -uid "E71A3FB7-4460-C6E1-0292-68B1002E01AE";
createNode controller -n "mouth_C0_teethlow_ctl_tag";
	rename -uid "B6141ED1-437E-0DAC-2545-668387EBD54E";
createNode controller -n "tongue_C0_fk0_ctl_tag";
	rename -uid "844AC396-4537-E5DF-AA95-21BBA92EDCCE";
	setAttr ".cwsb" yes;
createNode controller -n "tongue_C0_fk1_ctl_tag";
	rename -uid "D3D282DD-4BB6-C116-503F-89889D0AF046";
	setAttr ".cwsb" yes;
createNode controller -n "tongue_C0_fk2_ctl_tag";
	rename -uid "7E8E43CA-4113-F104-8373-5D8C819C5849";
	setAttr ".cwsb" yes;
createNode controller -n "tongue_C0_fk3_ctl_tag";
	rename -uid "7AB279F7-4D52-372B-5435-5F85EF005ED6";
createNode controller -n "eyeslook_C0_ctl_tag";
	rename -uid "0A8324A1-406D-1458-EA0D-179073518AEF";
createNode controller -n "eye_R0_Over_ctl_tag";
	rename -uid "EA8BC696-4D35-B20F-7FED-F7A90B4A70DC";
	setAttr ".cwsb" yes;
createNode controller -n "eye_R0_fk_ctl_tag";
	rename -uid "4767AA99-4E37-B2FA-42AB-94951F611C68";
	setAttr ".cwsb" yes;
createNode controller -n "eye_R0_ik_ctl_tag";
	rename -uid "909D23D7-4625-2736-3B69-7DAA4D9FECDF";
createNode controller -n "eye_L0_Over_ctl_tag";
	rename -uid "2A6D55E5-460F-6DBA-F31C-68AC9FE68AE0";
	setAttr ".cwsb" yes;
createNode controller -n "eye_L0_fk_ctl_tag";
	rename -uid "BD44CAF5-4765-A5AF-2F1E-03891FF47EAF";
	setAttr ".cwsb" yes;
createNode controller -n "eye_L0_ik_ctl_tag";
	rename -uid "5A029FDC-48A9-5BAE-88BB-E3B5C0D9141E";
createNode controller -n "shoulder_R0_ctl_tag";
	rename -uid "319D753C-42CE-E074-AC76-2EA309424846";
	setAttr ".cwsb" yes;
createNode controller -n "shoulder_R0_orbit_ctl_tag";
	rename -uid "BBE2788B-4B8E-0542-B936-F49392016941";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "arm_R0_fk0_ctl_tag";
	rename -uid "DAB97544-4902-0F41-155B-5387F5049259";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_fk1_ctl_tag";
	rename -uid "2553241F-40A0-B640-066E-6C84DBC57A97";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_fk2_ctl_tag";
	rename -uid "4FA4198D-439F-79A7-A948-41886858D1FF";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_upv_ctl_tag";
	rename -uid "325E279F-4937-C4C5-A107-668DEEFC5628";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_ikcns_ctl_tag";
	rename -uid "29043C50-405F-40F3-F9C4-FE850E3AC3DA";
createNode controller -n "arm_R0_ik_ctl_tag";
	rename -uid "D78A3A43-49CA-32C3-B0CE-4D99CD69716B";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_ikRot_ctl_tag";
	rename -uid "70ED66BD-4815-CDAD-8505-A3BE8DD8723F";
createNode controller -n "arm_R0_mid_ctl_tag";
	rename -uid "541D4176-4255-5BE4-5220-6AB7E79DAA41";
createNode controller -n "meta_R0_ctl_tag";
	rename -uid "5838C29D-48E0-7EA3-9BA2-AD8AF635C3BB";
	setAttr ".cwsb" yes;
	setAttr -s 5 ".child";
createNode controller -n "finger_R3_fk0_ctl_tag";
	rename -uid "D4624DAF-4780-386D-6860-07A4F071417E";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R3_fk1_ctl_tag";
	rename -uid "F9741C30-4533-7B8C-7612-DCB90B015FE3";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R3_fk2_ctl_tag";
	rename -uid "1FA560E7-4E9F-83EA-48CA-4EBE9395C425";
createNode controller -n "finger_R2_fk0_ctl_tag";
	rename -uid "09B33BA7-4C6F-C040-0821-36B9E2106877";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R2_fk1_ctl_tag";
	rename -uid "EDF63CD2-4781-2F44-974C-8BA90DC4BD98";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R2_fk2_ctl_tag";
	rename -uid "FCCD2FD6-4C5F-FA41-333D-BC994FF5C77F";
createNode controller -n "finger_R1_fk0_ctl_tag";
	rename -uid "0E9BB158-422D-50BF-2F33-A2879BC69757";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R1_fk1_ctl_tag";
	rename -uid "B49B3EED-4CC5-C209-EE6A-BC822A2D8A6B";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R1_fk2_ctl_tag";
	rename -uid "7F4E6982-4ABB-898E-3D63-52ADBD88D030";
createNode controller -n "finger_R0_fk0_ctl_tag";
	rename -uid "A7F6CBE0-476F-08AD-A75E-2A9846D150F1";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R0_fk1_ctl_tag";
	rename -uid "57BEA521-4646-07B3-2D4A-15B7142F1966";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R0_fk2_ctl_tag";
	rename -uid "3529F310-45A2-7157-870B-10B9B2A4520A";
createNode controller -n "thumbRoll_R0_ctl_tag";
	rename -uid "A87F8D0A-4247-A906-6A2C-0FA913C413E7";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_R0_fk0_ctl_tag";
	rename -uid "B22D268A-48D0-00AA-EA4A-9D95FB5AA37A";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_R0_fk1_ctl_tag";
	rename -uid "478092DC-40C6-17D5-B8A7-12B8AFF81350";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_R0_fk2_ctl_tag";
	rename -uid "422F89A1-448F-71DD-C61A-F9BF5518FD25";
createNode controller -n "leg_L0_root_ctl_tag";
	rename -uid "3873522A-4F06-E67F-5457-5D8CF75EF1FC";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "leg_L0_fk0_ctl_tag";
	rename -uid "903B082F-4731-1EA5-E078-EE9036901E38";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_fk1_ctl_tag";
	rename -uid "57B2E00A-448D-40E0-8ED5-18ACD6BC2D95";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_fk2_ctl_tag";
	rename -uid "5DBE5082-44DA-CAD1-76DC-C0836CD1DD2B";
createNode controller -n "leg_L0_ikcns_ctl_tag";
	rename -uid "E24AA004-469A-B404-1A33-D283D35D6308";
createNode controller -n "leg_L0_ik_ctl_tag";
	rename -uid "4618DD95-40B3-6794-1288-C2962AE182BA";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_upv_ctl_tag";
	rename -uid "EDBE91FB-4E70-24A4-643B-519B400F4231";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_mid_ctl_tag";
	rename -uid "D6531AF8-418F-E002-9A98-48ACCE40CC6C";
createNode controller -n "foot_L0_heel_ctl_tag";
	rename -uid "76F317DA-4100-47E7-9E8F-BBAFA6EF4C32";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_tip_ctl_tag";
	rename -uid "C1D7BD87-4634-EC82-092A-18991AC1B904";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "foot_L0_roll_ctl_tag";
	rename -uid "D0700499-41AE-FD62-AC61-97A2C1F848AD";
createNode controller -n "foot_L0_bk0_ctl_tag";
	rename -uid "9471819B-49E3-53AA-3F0C-F582E2D73055";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_bk1_ctl_tag";
	rename -uid "A38BBBE7-49AF-EECB-3030-09839CB5B3A3";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_bk2_ctl_tag";
	rename -uid "96F01ACE-4B56-9BEB-66B7-4D8E17BE5A65";
createNode controller -n "foot_L0_fk0_ctl_tag";
	rename -uid "F06A2994-44A3-4284-F237-E8A4837BB820";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_fk1_ctl_tag";
	rename -uid "2705465D-49F6-D606-2912-CBBAD8CD0A65";
createNode controller -n "leg_R0_root_ctl_tag";
	rename -uid "DA8B93A3-45EB-FB20-10B8-598A6556BBEF";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "leg_R0_fk0_ctl_tag";
	rename -uid "134A8D79-45A4-A295-09CA-86B3AD549CDC";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_fk1_ctl_tag";
	rename -uid "080D5859-446B-2B27-1FA5-45A0B5ABD6C6";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_fk2_ctl_tag";
	rename -uid "F58019F6-4A8B-1EE8-45E7-7086BA57F555";
createNode controller -n "leg_R0_ikcns_ctl_tag";
	rename -uid "FF685085-4E17-5322-CF00-0B8749E05399";
createNode controller -n "leg_R0_ik_ctl_tag";
	rename -uid "7BFB32F3-49B7-0CC1-2089-548E22C56B88";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_upv_ctl_tag";
	rename -uid "5534FB7D-45D2-95F1-D4B5-3E9446D8BF86";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_mid_ctl_tag";
	rename -uid "99EBCFFA-4F21-B139-91CD-1B9E80415037";
createNode controller -n "foot_R0_heel_ctl_tag";
	rename -uid "BD1941D2-49B2-658B-8925-57AC152539ED";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_tip_ctl_tag";
	rename -uid "EAEAE145-4788-6D11-7B62-29A3BA328BE8";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "foot_R0_roll_ctl_tag";
	rename -uid "6D7E4172-4260-49B7-99BA-8BA8EC161B19";
createNode controller -n "foot_R0_bk0_ctl_tag";
	rename -uid "CEECAB92-4235-AC6D-7007-14BB64242994";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_bk1_ctl_tag";
	rename -uid "4A93AB4C-496B-C1D7-9129-E2A6B49FF69B";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_bk2_ctl_tag";
	rename -uid "02B8AD6A-4D7F-FFF0-A0B2-5E85233991C7";
createNode controller -n "foot_R0_fk0_ctl_tag";
	rename -uid "BB7A28A0-4A69-5063-7080-4BADAF52FCF2";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_fk1_ctl_tag";
	rename -uid "1852DF02-44EF-2871-549C-D695FB0729A9";
createNode controller -n "legUI_L0_ctl_tag";
	rename -uid "08684834-4A0E-CFE3-D17B-879BA7D2C922";
createNode controller -n "armUI_L0_ctl_tag";
	rename -uid "DD699281-4183-5CBA-2569-0C8E921A292A";
createNode controller -n "spineUI_C0_ctl_tag";
	rename -uid "1C124D3C-48D3-A719-9189-C3A01EC155D0";
createNode controller -n "faceUI_C0_ctl_tag";
	rename -uid "429DA20E-4A9D-9C38-B6CF-0B9D4F39E265";
createNode controller -n "legUI_R0_ctl_tag";
	rename -uid "1DC5BB14-49CC-7DDE-6137-CBB28F16CC0B";
createNode controller -n "armUI_R0_ctl_tag";
	rename -uid "331C2987-4F8F-EA6C-2571-8DBF44A8030B";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "52707D27-4471-AA0F-165F-6BA405BE4670";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "8D268931-483E-13F2-CC79-E89B5E8D01D7";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 54555.125278931228 -33323.433568069791 ;
	setAttr ".tgi[0].vh" -type "double2" 58098.469952739404 -31716.435903506146 ;
	setAttr -s 8 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 56212.85546875;
	setAttr ".tgi[0].ni[0].y" -31420;
	setAttr ".tgi[0].ni[0].nvs" 1923;
	setAttr ".tgi[0].ni[1].x" 56212.85546875;
	setAttr ".tgi[0].ni[1].y" -31934.28515625;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 55838.5703125;
	setAttr ".tgi[0].ni[2].y" -32137.142578125;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 56212.85546875;
	setAttr ".tgi[0].ni[3].y" -32035.71484375;
	setAttr ".tgi[0].ni[3].nvs" 18304;
	setAttr ".tgi[0].ni[4].x" 56212.85546875;
	setAttr ".tgi[0].ni[4].y" -32137.142578125;
	setAttr ".tgi[0].ni[4].nvs" 18304;
	setAttr ".tgi[0].ni[5].x" 56212.85546875;
	setAttr ".tgi[0].ni[5].y" -32238.572265625;
	setAttr ".tgi[0].ni[5].nvs" 18304;
	setAttr ".tgi[0].ni[6].x" 56212.85546875;
	setAttr ".tgi[0].ni[6].y" -32374.28515625;
	setAttr ".tgi[0].ni[6].nvs" 18304;
	setAttr ".tgi[0].ni[7].x" 56212.85546875;
	setAttr ".tgi[0].ni[7].y" -32508.572265625;
	setAttr ".tgi[0].ni[7].nvs" 18304;
createNode multMatrix -n "eyelid_main_l_matrixSum";
	rename -uid "F24D1E27-46E5-4CE8-1E62-14BEA11C0829";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_01_l_ctrl_matrixSum";
	rename -uid "EB91202C-4633-0989-9180-3EA2E127D489";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_01_l_sdk_ctrl_matrixSum";
	rename -uid "707417B8-483F-5D9D-8632-1D9B090567CB";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_01_l_ctrl_posConstraint_mm";
	rename -uid "1900BA44-4B07-0A10-FC1F-38889A91A363";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "eyelid_up_01_l_ctrl_posConstraint_dm";
	rename -uid "37D3E5AD-4DC5-42BE-B877-0488DDDB8224";
createNode multMatrix -n "eyelid_up_01_l_ctrl_rotConstraint_mm";
	rename -uid "1430E7C3-4456-7E26-150C-ECB27C6F8EAC";
	setAttr -s 4 ".i";
createNode composeMatrix -n "root_ctrl_preventShear_cm";
	rename -uid "7F7C9C0E-461F-DF1F-74E1-348DC83C2954";
createNode decomposeMatrix -n "eyelid_up_01_l_ctrl_rotConstraint_dm";
	rename -uid "4E8D4B40-469A-7D82-A8D9-CC96F2968EB1";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "923995AC-4B43-B414-28BB-E8B3EEF554A5";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "0BE08EA3-4D4D-409B-D8F6-BBA68D9F95A6";
createNode multMatrix -n "eyelid_up_02_l_ctrl_matrixSum";
	rename -uid "89673056-40C7-F36E-6885-D1AAAD4C7A21";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_02_l_sdk_ctrl_matrixSum";
	rename -uid "CE692771-4DC9-E541-B8E9-968825AE6E09";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_02_l_ctrl_posConstraint_mm";
	rename -uid "72FAAC21-41AB-1012-054C-22ACDDDF9C8A";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "eyelid_up_02_l_ctrl_posConstraint_dm";
	rename -uid "E4BEF63E-4C4A-5BD4-84F8-23ABCD06AFE2";
createNode multMatrix -n "eyelid_up_02_l_ctrl_rotConstraint_mm";
	rename -uid "EE94AB26-497A-F5CA-01CF-F39C7BE90C0D";
	setAttr -s 4 ".i";
createNode composeMatrix -n "root_ctrl_preventShear_cm1";
	rename -uid "6237F67C-4C0D-A5FA-27E2-63AF0E72C437";
createNode decomposeMatrix -n "eyelid_up_02_l_ctrl_rotConstraint_dm";
	rename -uid "EE9BAD0A-47D2-D71E-AE2E-C090707CBA5F";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "645497F1-4441-76A1-5495-9BB4735FEBDA";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "A8ED8793-4EF0-B766-FEAC-E39925F302DA";
createNode multMatrix -n "eyelid_up_03_l_ctrl_matrixSum";
	rename -uid "7AE0C34B-44C8-4149-A4F9-9AA9AF15082D";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_03_l_sdk_ctrl_matrixSum";
	rename -uid "EF448C2D-42A9-40F0-73F4-308BB902C5BB";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_up_03_l_ctrl_posConstraint_mm";
	rename -uid "5E8B8B16-4134-66A2-11E5-9293997CE400";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "eyelid_up_03_l_ctrl_posConstraint_dm";
	rename -uid "5C9C7A74-40A2-0339-22F7-5CB101DD3363";
createNode multMatrix -n "eyelid_up_03_l_ctrl_rotConstraint_mm";
	rename -uid "4577427E-440E-A2E0-847F-76A4C491DE27";
	setAttr -s 4 ".i";
createNode composeMatrix -n "root_ctrl_preventShear_cm2";
	rename -uid "A335ACC8-487B-E8AA-0429-59BDDC94C54E";
createNode decomposeMatrix -n "eyelid_up_03_l_ctrl_rotConstraint_dm";
	rename -uid "0F5B7730-4F49-2FAF-CE3C-618673FD2888";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "AE1D0A8F-4A23-CF78-808A-FE99CBE80415";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "0CF1B871-40AB-C968-2EAB-AFAB5098683B";
createNode multMatrix -n "eyelid_lw_01_l_ctrl_matrixSum";
	rename -uid "E8F6AD91-4E0D-D109-B7AF-77977654971B";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_lw_01_l_sdk_ctrl_matrixSum";
	rename -uid "04474B4B-46FF-5F76-DFD0-83B217914815";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_lw_01_l_ctrl_posConstraint_mm";
	rename -uid "8BD62D53-4340-7FAE-D857-A7AF92C8822F";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "eyelid_lw_01_l_ctrl_posConstraint_dm";
	rename -uid "6A5995A5-42D6-EF26-BD0E-B8B30873E42F";
createNode multMatrix -n "eyelid_lw_01_l_ctrl_rotConstraint_mm";
	rename -uid "D36CE4DC-45AF-1852-A54F-D087730C32CA";
	setAttr -s 4 ".i";
createNode composeMatrix -n "root_ctrl_preventShear_cm3";
	rename -uid "09EAF2BB-49E0-50E6-788A-4C8749E8DCEA";
createNode decomposeMatrix -n "eyelid_lw_01_l_ctrl_rotConstraint_dm";
	rename -uid "F832554B-45D8-B269-AFDB-B4B93B0E902A";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "AFD15197-4CCA-AFF3-6842-8A9448C91277";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "EFCAD825-4B21-1B09-7362-9894481FB9F4";
createNode multMatrix -n "eyelid_lw_02_l_ctrl_matrixSum";
	rename -uid "0762EF63-4B19-C99C-0AE3-3194496BBB60";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_lw_02_l_sdk_ctrl_matrixSum";
	rename -uid "9D425470-432F-A4EC-368C-28B7DC8B951C";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_lw_02_l_ctrl_posConstraint_mm";
	rename -uid "1FB3D9CA-4634-431D-5A81-2189A3893391";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "eyelid_lw_02_l_ctrl_posConstraint_dm";
	rename -uid "383A4CB5-430B-1D22-A07D-6CBEC699833C";
createNode multMatrix -n "eyelid_lw_02_l_ctrl_rotConstraint_mm";
	rename -uid "57DDD5FE-459E-20E5-5D46-B0839BF5306A";
	setAttr -s 4 ".i";
createNode composeMatrix -n "root_ctrl_preventShear_cm4";
	rename -uid "DBE943CA-4135-C50F-4232-308C0A5F71AA";
createNode decomposeMatrix -n "eyelid_lw_02_l_ctrl_rotConstraint_dm";
	rename -uid "684D4B07-43B5-BB6D-5340-F4AD1270C756";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "1533074A-4D60-6FAF-6614-4EAED9AA213A";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "5ABF9D60-45C7-C0EB-64A2-F7916996182C";
createNode multMatrix -n "eyelid_lw_03_l_ctrl_matrixSum";
	rename -uid "0A013C14-473D-E272-6D04-CD9796B5676A";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_lw_03_l_sdk_ctrl_matrixSum";
	rename -uid "228D17DD-42F4-4911-F038-788D3FCA2FD7";
	setAttr -s 3 ".i";
createNode multMatrix -n "eyelid_lw_03_l_ctrl_posConstraint_mm";
	rename -uid "075255E4-4589-1447-492E-50B3A983CD70";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "eyelid_lw_03_l_ctrl_posConstraint_dm";
	rename -uid "BD50152E-459F-5F89-BC87-AD8E8697F034";
createNode multMatrix -n "eyelid_lw_03_l_ctrl_rotConstraint_mm";
	rename -uid "D54C43AF-4D35-8493-7A0B-1E826452D4DA";
	setAttr -s 4 ".i";
createNode composeMatrix -n "root_ctrl_preventShear_cm5";
	rename -uid "805F9DFE-4210-5314-08DD-27AE5A4D636A";
createNode decomposeMatrix -n "eyelid_lw_03_l_ctrl_rotConstraint_dm";
	rename -uid "349B6B05-4BB0-A84D-5CC7-3290977CC99F";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "DB165607-467F-5AB3-C2D6-BE9167890E08";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "E927FC35-4266-865C-E375-3B9B9CE27ED0";
select -ne :time1;
	setAttr -av -k on ".cch";
	setAttr -av -k on ".fzn";
	setAttr -av -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr ".o" 0;
	setAttr -av ".unw";
	setAttr -av -k on ".etw";
	setAttr -av -k on ".tps";
	setAttr -av -k on ".tms";
select -ne :hardwareRenderingGlobals;
	setAttr -av -k on ".cch";
	setAttr -k on ".fzn";
	setAttr -av -k on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -k on ".rm";
	setAttr -k on ".lm";
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr -k on ".hom";
	setAttr -k on ".hodm";
	setAttr -k on ".xry";
	setAttr -k on ".jxr";
	setAttr -k on ".sslt";
	setAttr -k on ".cbr";
	setAttr -k on ".bbr";
	setAttr -av -k on ".mhl";
	setAttr -k on ".cons";
	setAttr -k on ".vac";
	setAttr -av -k on ".hwi";
	setAttr -k on ".csvd";
	setAttr -av ".ta";
	setAttr -av ".tq";
	setAttr -k on ".ts";
	setAttr -av ".etmr";
	setAttr -av ".tmr";
	setAttr -av ".aoon";
	setAttr -av ".aoam";
	setAttr -av ".aora";
	setAttr -k on ".aofr";
	setAttr -av ".aosm";
	setAttr -av -k on ".hff";
	setAttr -av -k on ".hfd";
	setAttr -av -k on ".hfs";
	setAttr -av -k on ".hfe";
	setAttr -av ".hfc";
	setAttr -av -k on ".hfcr";
	setAttr -av -k on ".hfcg";
	setAttr -av -k on ".hfcb";
	setAttr -av -k on ".hfa";
	setAttr -av ".mbe";
	setAttr -k on ".mbt";
	setAttr -av -k on ".mbsof";
	setAttr -k on ".mbsc";
	setAttr -k on ".mbc";
	setAttr -k on ".mbfa";
	setAttr -k on ".mbftb";
	setAttr -k on ".mbftg";
	setAttr -k on ".mbftr";
	setAttr -k on ".mbfta";
	setAttr -k on ".mbfe";
	setAttr -k on ".mbme";
	setAttr -k on ".mbcsx";
	setAttr -k on ".mbcsy";
	setAttr -k on ".mbasx";
	setAttr -k on ".mbasy";
	setAttr -av -k on ".blen";
	setAttr -k on ".blth";
	setAttr -k on ".blfr";
	setAttr -k on ".blfa";
	setAttr -av -k on ".blat";
	setAttr -av ".msaa";
	setAttr -av ".aasc";
	setAttr -k on ".aasq";
	setAttr -k on ".laa";
	setAttr ".fprt" yes;
	setAttr -k on ".rtfm";
select -ne :renderPartition;
	setAttr -av -k on ".cch";
	setAttr -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -s 2 ".st";
	setAttr -cb on ".an";
	setAttr -cb on ".pt";
select -ne :renderGlobalsList1;
	setAttr -k on ".cch";
	setAttr -cb on ".ihi";
	setAttr -k on ".nds";
	setAttr -cb on ".bnm";
select -ne :defaultShaderList1;
	setAttr -k on ".cch";
	setAttr -cb on ".ihi";
	setAttr -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -s 5 ".s";
select -ne :postProcessList1;
	setAttr -k on ".cch";
	setAttr -cb on ".ihi";
	setAttr -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -s 2 ".p";
select -ne :defaultRenderUtilityList1;
	setAttr -k on ".cch";
	setAttr -k on ".nds";
	setAttr -s 3 ".u";
select -ne :defaultRenderingList1;
	setAttr -av -k on ".cch";
	setAttr -k on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
select -ne :initialShadingGroup;
	setAttr -av -k on ".cch";
	setAttr -k on ".fzn";
	setAttr -av -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -k on ".bbx";
	setAttr -k on ".vwm";
	setAttr -k on ".tpv";
	setAttr -k on ".uit";
	setAttr -s 2 ".dsm";
	setAttr -k on ".mwc";
	setAttr -av -cb on ".an";
	setAttr -cb on ".il";
	setAttr -cb on ".vo";
	setAttr -cb on ".eo";
	setAttr -cb on ".fo";
	setAttr -cb on ".epo";
	setAttr ".ro" yes;
	setAttr -cb on ".ai_override";
	setAttr -cb on ".ai_surface_shader";
	setAttr -cb on ".ai_surface_shaderr";
	setAttr -cb on ".ai_surface_shaderg";
	setAttr -cb on ".ai_surface_shaderb";
	setAttr -cb on ".ai_volume_shader";
	setAttr -cb on ".ai_volume_shaderr";
	setAttr -cb on ".ai_volume_shaderg";
	setAttr -cb on ".ai_volume_shaderb";
select -ne :initialParticleSE;
	setAttr -av -k on ".cch";
	setAttr -k on ".fzn";
	setAttr -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -k on ".bbx";
	setAttr -k on ".vwm";
	setAttr -k on ".tpv";
	setAttr -k on ".uit";
	setAttr -k on ".mwc";
	setAttr -av -cb on ".an";
	setAttr -cb on ".il";
	setAttr -cb on ".vo";
	setAttr -cb on ".eo";
	setAttr -cb on ".fo";
	setAttr -cb on ".epo";
	setAttr ".ro" yes;
	setAttr -cb on ".ai_override";
	setAttr -k on ".ai_surface_shader";
	setAttr -cb on ".ai_surface_shaderr";
	setAttr -cb on ".ai_surface_shaderg";
	setAttr -cb on ".ai_surface_shaderb";
	setAttr -k on ".ai_volume_shader";
	setAttr -cb on ".ai_volume_shaderr";
	setAttr -cb on ".ai_volume_shaderg";
	setAttr -cb on ".ai_volume_shaderb";
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr -av -k on ".cch";
	setAttr -av -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -av -cb on ".macc";
	setAttr -av -cb on ".macd";
	setAttr -av -cb on ".macq";
	setAttr -av -k on ".mcfr";
	setAttr -cb on ".ifg";
	setAttr -av -k on ".clip";
	setAttr -av -k on ".edm";
	setAttr -av -k on ".edl";
	setAttr -av -cb on ".ren";
	setAttr -av -k on ".esr";
	setAttr -av -k on ".ors";
	setAttr -cb on ".sdf";
	setAttr -av -k on ".outf";
	setAttr -av -cb on ".imfkey";
	setAttr -av -k on ".gama";
	setAttr -av -k on ".exrc";
	setAttr -av -k on ".expt";
	setAttr -av -cb on ".an";
	setAttr -cb on ".ar";
	setAttr -av -k on ".fs";
	setAttr -av -k on ".ef";
	setAttr -av -k on ".bfs";
	setAttr -av -cb on ".me";
	setAttr -cb on ".se";
	setAttr -av -k on ".be";
	setAttr -av -cb on ".ep";
	setAttr -av -k on ".fec";
	setAttr -av -k on ".ofc";
	setAttr -cb on ".ofe";
	setAttr -cb on ".efe";
	setAttr -cb on ".oft";
	setAttr -cb on ".umfn";
	setAttr -cb on ".ufe";
	setAttr -av -cb on ".pff";
	setAttr -av -cb on ".peie";
	setAttr -av -cb on ".ifp";
	setAttr -k on ".rv";
	setAttr -av -k on ".comp";
	setAttr -av -k on ".cth";
	setAttr -av -k on ".soll";
	setAttr -av -cb on ".sosl";
	setAttr -av -k on ".rd";
	setAttr -av -k on ".lp";
	setAttr -av -k on ".sp";
	setAttr -av -k on ".shs";
	setAttr -av -k on ".lpr";
	setAttr -cb on ".gv";
	setAttr -cb on ".sv";
	setAttr -av -k on ".mm";
	setAttr -av -k on ".npu";
	setAttr -av -k on ".itf";
	setAttr -av -k on ".shp";
	setAttr -cb on ".isp";
	setAttr -av -k on ".uf";
	setAttr -av -k on ".oi";
	setAttr -av -k on ".rut";
	setAttr -av -k on ".mot";
	setAttr -av -k on ".mb";
	setAttr -av -k on ".mbf";
	setAttr -av -k on ".mbso";
	setAttr -av -k on ".mbsc";
	setAttr -av -k on ".afp";
	setAttr -av -k on ".pfb";
	setAttr -av -k on ".pram";
	setAttr -av -k on ".poam";
	setAttr -av -k on ".prlm";
	setAttr -av -k on ".polm";
	setAttr -av -cb on ".prm";
	setAttr -av -cb on ".pom";
	setAttr -cb on ".pfrm";
	setAttr -cb on ".pfom";
	setAttr -av -k on ".bll";
	setAttr -av -k on ".bls";
	setAttr -av -k on ".smv";
	setAttr -av -k on ".ubc";
	setAttr -av -k on ".mbc";
	setAttr -cb on ".mbt";
	setAttr -av -k on ".udbx";
	setAttr -av -k on ".smc";
	setAttr -av -k on ".kmv";
	setAttr -cb on ".isl";
	setAttr -cb on ".ism";
	setAttr -cb on ".imb";
	setAttr -av -k on ".rlen";
	setAttr -av -k on ".frts";
	setAttr -av -k on ".tlwd";
	setAttr -av -k on ".tlht";
	setAttr -av -k on ".jfc";
	setAttr -cb on ".rsb";
	setAttr -av -cb on ".ope";
	setAttr -av -cb on ".oppf";
	setAttr -av -k on ".rcp";
	setAttr -av -k on ".icp";
	setAttr -av -k on ".ocp";
	setAttr -cb on ".hbl";
	setAttr ".dss" -type "string" "lambert1";
select -ne :defaultResolution;
	setAttr -av -k on ".cch";
	setAttr -av -k on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -k on ".bnm";
	setAttr -av -k on ".w";
	setAttr -av -k on ".h";
	setAttr -av ".pa" 1;
	setAttr -av -k on ".al";
	setAttr -av -k on ".dar";
	setAttr -av -k on ".ldar";
	setAttr -av -k on ".dpi";
	setAttr -av -k on ".off";
	setAttr -av -k on ".fld";
	setAttr -av -k on ".zsl";
	setAttr -av -k on ".isu";
	setAttr -av -k on ".pdu";
select -ne :defaultColorMgtGlobals;
	setAttr ".cfe" yes;
	setAttr ".cfp" -type "string" "<MAYA_RESOURCES>/OCIO-configs/Maya2022-default/config.ocio";
	setAttr ".vtn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".vn" -type "string" "ACES 1.0 SDR-video";
	setAttr ".dn" -type "string" "sRGB";
	setAttr ".wsn" -type "string" "ACEScg";
	setAttr ".otn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".potn" -type "string" "ACES 1.0 SDR-video (sRGB)";
select -ne :hardwareRenderGlobals;
	setAttr -av -k on ".cch";
	setAttr -av -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -av ".ctrs" 256;
	setAttr -av ".btrs" 512;
	setAttr -av -k off -cb on ".fbfm";
	setAttr -av -k off -cb on ".ehql";
	setAttr -av -k off -cb on ".eams";
	setAttr -av -k off -cb on ".eeaa";
	setAttr -av -k off -cb on ".engm";
	setAttr -av -k off -cb on ".mes";
	setAttr -av -k off -cb on ".emb";
	setAttr -av -k off -cb on ".mbbf";
	setAttr -av -k off -cb on ".mbs";
	setAttr -av -k off -cb on ".trm";
	setAttr -av -k off -cb on ".tshc";
	setAttr -av -k off -cb on ".enpt";
	setAttr -av -k off -cb on ".clmt";
	setAttr -av -k off -cb on ".tcov";
	setAttr -av -k off -cb on ".lith";
	setAttr -av -k off -cb on ".sobc";
	setAttr -av -k off -cb on ".cuth";
	setAttr -av -k off -cb on ".hgcd";
	setAttr -av -k off -cb on ".hgci";
	setAttr -av -k off -cb on ".mgcs";
	setAttr -av -k off -cb on ".twa";
	setAttr -av -k off -cb on ".twz";
	setAttr -av -k on ".hwcc";
	setAttr -av -k on ".hwdp";
	setAttr -av -k on ".hwql";
	setAttr -av -k on ".hwfr";
	setAttr -av -k on ".soll";
	setAttr -av -k on ".sosl";
	setAttr -av -k on ".bswa";
	setAttr -av -k on ".shml";
	setAttr -av -k on ".hwel";
select -ne :defaultHideFaceDataSet;
connectAttr "root.s" "eyeball_l.is";
connectAttr "root.s" "eyelid_up_01_l.is";
connectAttr "eyelid_up_01_l_ctrl_posConstraint_dm.otx" "eyelid_up_01_l.tx";
connectAttr "eyelid_up_01_l_ctrl_posConstraint_dm.oty" "eyelid_up_01_l.ty";
connectAttr "eyelid_up_01_l_ctrl_posConstraint_dm.otz" "eyelid_up_01_l.tz";
connectAttr "eyelid_up_01_l_ctrl_rotConstraint_dm.orx" "eyelid_up_01_l.rx";
connectAttr "eyelid_up_01_l_ctrl_rotConstraint_dm.ory" "eyelid_up_01_l.ry";
connectAttr "eyelid_up_01_l_ctrl_rotConstraint_dm.orz" "eyelid_up_01_l.rz";
connectAttr "multiplyDivide3.ox" "eyelid_up_01_l.sx";
connectAttr "multiplyDivide3.oy" "eyelid_up_01_l.sy";
connectAttr "multiplyDivide3.oz" "eyelid_up_01_l.sz";
connectAttr "root.s" "eyelid_up_02_l.is";
connectAttr "eyelid_up_02_l_ctrl_posConstraint_dm.otx" "eyelid_up_02_l.tx";
connectAttr "eyelid_up_02_l_ctrl_posConstraint_dm.oty" "eyelid_up_02_l.ty";
connectAttr "eyelid_up_02_l_ctrl_posConstraint_dm.otz" "eyelid_up_02_l.tz";
connectAttr "eyelid_up_02_l_ctrl_rotConstraint_dm.orx" "eyelid_up_02_l.rx";
connectAttr "eyelid_up_02_l_ctrl_rotConstraint_dm.ory" "eyelid_up_02_l.ry";
connectAttr "eyelid_up_02_l_ctrl_rotConstraint_dm.orz" "eyelid_up_02_l.rz";
connectAttr "multiplyDivide5.ox" "eyelid_up_02_l.sx";
connectAttr "multiplyDivide5.oy" "eyelid_up_02_l.sy";
connectAttr "multiplyDivide5.oz" "eyelid_up_02_l.sz";
connectAttr "root.s" "eyelid_up_03_l.is";
connectAttr "eyelid_up_03_l_ctrl_posConstraint_dm.otx" "eyelid_up_03_l.tx";
connectAttr "eyelid_up_03_l_ctrl_posConstraint_dm.oty" "eyelid_up_03_l.ty";
connectAttr "eyelid_up_03_l_ctrl_posConstraint_dm.otz" "eyelid_up_03_l.tz";
connectAttr "eyelid_up_03_l_ctrl_rotConstraint_dm.orx" "eyelid_up_03_l.rx";
connectAttr "eyelid_up_03_l_ctrl_rotConstraint_dm.ory" "eyelid_up_03_l.ry";
connectAttr "eyelid_up_03_l_ctrl_rotConstraint_dm.orz" "eyelid_up_03_l.rz";
connectAttr "multiplyDivide7.ox" "eyelid_up_03_l.sx";
connectAttr "multiplyDivide7.oy" "eyelid_up_03_l.sy";
connectAttr "multiplyDivide7.oz" "eyelid_up_03_l.sz";
connectAttr "root.s" "eyelid_lw_01_l.is";
connectAttr "eyelid_lw_01_l_ctrl_posConstraint_dm.otx" "eyelid_lw_01_l.tx";
connectAttr "eyelid_lw_01_l_ctrl_posConstraint_dm.oty" "eyelid_lw_01_l.ty";
connectAttr "eyelid_lw_01_l_ctrl_posConstraint_dm.otz" "eyelid_lw_01_l.tz";
connectAttr "eyelid_lw_01_l_ctrl_rotConstraint_dm.orx" "eyelid_lw_01_l.rx";
connectAttr "eyelid_lw_01_l_ctrl_rotConstraint_dm.ory" "eyelid_lw_01_l.ry";
connectAttr "eyelid_lw_01_l_ctrl_rotConstraint_dm.orz" "eyelid_lw_01_l.rz";
connectAttr "multiplyDivide9.ox" "eyelid_lw_01_l.sx";
connectAttr "multiplyDivide9.oy" "eyelid_lw_01_l.sy";
connectAttr "multiplyDivide9.oz" "eyelid_lw_01_l.sz";
connectAttr "root.s" "eyelid_lw_02_l.is";
connectAttr "eyelid_lw_02_l_ctrl_posConstraint_dm.otx" "eyelid_lw_02_l.tx";
connectAttr "eyelid_lw_02_l_ctrl_posConstraint_dm.oty" "eyelid_lw_02_l.ty";
connectAttr "eyelid_lw_02_l_ctrl_posConstraint_dm.otz" "eyelid_lw_02_l.tz";
connectAttr "eyelid_lw_02_l_ctrl_rotConstraint_dm.orx" "eyelid_lw_02_l.rx";
connectAttr "eyelid_lw_02_l_ctrl_rotConstraint_dm.ory" "eyelid_lw_02_l.ry";
connectAttr "eyelid_lw_02_l_ctrl_rotConstraint_dm.orz" "eyelid_lw_02_l.rz";
connectAttr "multiplyDivide11.ox" "eyelid_lw_02_l.sx";
connectAttr "multiplyDivide11.oy" "eyelid_lw_02_l.sy";
connectAttr "multiplyDivide11.oz" "eyelid_lw_02_l.sz";
connectAttr "root.s" "eyelid_lw_03_l.is";
connectAttr "eyelid_lw_03_l_ctrl_posConstraint_dm.otx" "eyelid_lw_03_l.tx";
connectAttr "eyelid_lw_03_l_ctrl_posConstraint_dm.oty" "eyelid_lw_03_l.ty";
connectAttr "eyelid_lw_03_l_ctrl_posConstraint_dm.otz" "eyelid_lw_03_l.tz";
connectAttr "eyelid_lw_03_l_ctrl_rotConstraint_dm.orx" "eyelid_lw_03_l.rx";
connectAttr "eyelid_lw_03_l_ctrl_rotConstraint_dm.ory" "eyelid_lw_03_l.ry";
connectAttr "eyelid_lw_03_l_ctrl_rotConstraint_dm.orz" "eyelid_lw_03_l.rz";
connectAttr "multiplyDivide13.ox" "eyelid_lw_03_l.sx";
connectAttr "multiplyDivide13.oy" "eyelid_lw_03_l.sy";
connectAttr "multiplyDivide13.oz" "eyelid_lw_03_l.sz";
connectAttr "groupParts4.og" "eye_geoShape.i";
connectAttr "groupId32.id" "eye_geoShape.iog.og[1].gid";
connectAttr ":initialShadingGroup.mwc" "eye_geoShape.iog.og[1].gco";
connectAttr "groupId33.id" "eye_geoShape.iog.og[7].gid";
connectAttr "pPlane8ShapeHiddenFacesSet.mwc" "eye_geoShape.iog.og[7].gco";
connectAttr "groupId34.id" "eye_geoShape.iog.og[8].gid";
connectAttr "polyExtrudeEdge2.out" "eyelid_geoShape.i";
connectAttr "transformGeometry1.og" "root_ctrlShape.cr";
connectAttr "eyelid_main_l_offset.s" "eyelid_main_l_dst.is";
connectAttr "eyelid_main_l_matrixSum.o" "eyelid_main_l.matrixSum";
connectAttr "eyelid_up_01_l_ctrl_offset.s" "eyelid_up_01_l_ctrl_dst.is";
connectAttr "eyelid_up_01_l_sdk_ctrl.tx" "eyelid_up_01_l_ctrl_dst.tx";
connectAttr "eyelid_up_01_l_sdk_ctrl.ty" "eyelid_up_01_l_ctrl_dst.ty";
connectAttr "eyelid_up_01_l_sdk_ctrl.tz" "eyelid_up_01_l_ctrl_dst.tz";
connectAttr "eyelid_up_01_l_sdk_ctrl.rx" "eyelid_up_01_l_ctrl_dst.rx";
connectAttr "eyelid_up_01_l_sdk_ctrl.ry" "eyelid_up_01_l_ctrl_dst.ry";
connectAttr "eyelid_up_01_l_sdk_ctrl.rz" "eyelid_up_01_l_ctrl_dst.rz";
connectAttr "eyelid_up_01_l_sdk_ctrl.sx" "eyelid_up_01_l_ctrl_dst.sx";
connectAttr "eyelid_up_01_l_sdk_ctrl.sy" "eyelid_up_01_l_ctrl_dst.sy";
connectAttr "eyelid_up_01_l_sdk_ctrl.sz" "eyelid_up_01_l_ctrl_dst.sz";
connectAttr "eyelid_up_01_l_ctrl_matrixSum.o" "eyelid_up_01_l_ctrl.matrixSum";
connectAttr "eyelid_up_02_l_ctrl_offset.s" "eyelid_up_02_l_ctrl_dst.is";
connectAttr "eyelid_up_02_l_sdk_ctrl.tx" "eyelid_up_02_l_ctrl_dst.tx";
connectAttr "eyelid_up_02_l_sdk_ctrl.ty" "eyelid_up_02_l_ctrl_dst.ty";
connectAttr "eyelid_up_02_l_sdk_ctrl.tz" "eyelid_up_02_l_ctrl_dst.tz";
connectAttr "eyelid_up_02_l_sdk_ctrl.rx" "eyelid_up_02_l_ctrl_dst.rx";
connectAttr "eyelid_up_02_l_sdk_ctrl.ry" "eyelid_up_02_l_ctrl_dst.ry";
connectAttr "eyelid_up_02_l_sdk_ctrl.rz" "eyelid_up_02_l_ctrl_dst.rz";
connectAttr "eyelid_up_02_l_sdk_ctrl.sx" "eyelid_up_02_l_ctrl_dst.sx";
connectAttr "eyelid_up_02_l_sdk_ctrl.sy" "eyelid_up_02_l_ctrl_dst.sy";
connectAttr "eyelid_up_02_l_sdk_ctrl.sz" "eyelid_up_02_l_ctrl_dst.sz";
connectAttr "eyelid_up_02_l_ctrl_matrixSum.o" "eyelid_up_02_l_ctrl.matrixSum";
connectAttr "eyelid_up_03_l_ctrl_offset.s" "eyelid_up_03_l_ctrl_dst.is";
connectAttr "eyelid_up_03_l_sdk_ctrl.tx" "eyelid_up_03_l_ctrl_dst.tx";
connectAttr "eyelid_up_03_l_sdk_ctrl.ty" "eyelid_up_03_l_ctrl_dst.ty";
connectAttr "eyelid_up_03_l_sdk_ctrl.tz" "eyelid_up_03_l_ctrl_dst.tz";
connectAttr "eyelid_up_03_l_sdk_ctrl.rx" "eyelid_up_03_l_ctrl_dst.rx";
connectAttr "eyelid_up_03_l_sdk_ctrl.ry" "eyelid_up_03_l_ctrl_dst.ry";
connectAttr "eyelid_up_03_l_sdk_ctrl.rz" "eyelid_up_03_l_ctrl_dst.rz";
connectAttr "eyelid_up_03_l_sdk_ctrl.sx" "eyelid_up_03_l_ctrl_dst.sx";
connectAttr "eyelid_up_03_l_sdk_ctrl.sy" "eyelid_up_03_l_ctrl_dst.sy";
connectAttr "eyelid_up_03_l_sdk_ctrl.sz" "eyelid_up_03_l_ctrl_dst.sz";
connectAttr "eyelid_up_03_l_ctrl_matrixSum.o" "eyelid_up_03_l_ctrl.matrixSum";
connectAttr "eyelid_lw_01_l_ctrl_offset.s" "eyelid_lw_01_l_ctrl_dst.is";
connectAttr "eyelid_lw_01_l_sdk_ctrl.tx" "eyelid_lw_01_l_ctrl_dst.tx";
connectAttr "eyelid_lw_01_l_sdk_ctrl.ty" "eyelid_lw_01_l_ctrl_dst.ty";
connectAttr "eyelid_lw_01_l_sdk_ctrl.tz" "eyelid_lw_01_l_ctrl_dst.tz";
connectAttr "eyelid_lw_01_l_sdk_ctrl.rx" "eyelid_lw_01_l_ctrl_dst.rx";
connectAttr "eyelid_lw_01_l_sdk_ctrl.ry" "eyelid_lw_01_l_ctrl_dst.ry";
connectAttr "eyelid_lw_01_l_sdk_ctrl.rz" "eyelid_lw_01_l_ctrl_dst.rz";
connectAttr "eyelid_lw_01_l_sdk_ctrl.sx" "eyelid_lw_01_l_ctrl_dst.sx";
connectAttr "eyelid_lw_01_l_sdk_ctrl.sy" "eyelid_lw_01_l_ctrl_dst.sy";
connectAttr "eyelid_lw_01_l_sdk_ctrl.sz" "eyelid_lw_01_l_ctrl_dst.sz";
connectAttr "eyelid_lw_01_l_ctrl_matrixSum.o" "eyelid_lw_01_l_ctrl.matrixSum";
connectAttr "eyelid_lw_02_l_ctrl_offset.s" "eyelid_lw_02_l_ctrl_dst.is";
connectAttr "eyelid_lw_02_l_sdk_ctrl.tx" "eyelid_lw_02_l_ctrl_dst.tx";
connectAttr "eyelid_lw_02_l_sdk_ctrl.ty" "eyelid_lw_02_l_ctrl_dst.ty";
connectAttr "eyelid_lw_02_l_sdk_ctrl.tz" "eyelid_lw_02_l_ctrl_dst.tz";
connectAttr "eyelid_lw_02_l_sdk_ctrl.rx" "eyelid_lw_02_l_ctrl_dst.rx";
connectAttr "eyelid_lw_02_l_sdk_ctrl.ry" "eyelid_lw_02_l_ctrl_dst.ry";
connectAttr "eyelid_lw_02_l_sdk_ctrl.rz" "eyelid_lw_02_l_ctrl_dst.rz";
connectAttr "eyelid_lw_02_l_sdk_ctrl.sx" "eyelid_lw_02_l_ctrl_dst.sx";
connectAttr "eyelid_lw_02_l_sdk_ctrl.sy" "eyelid_lw_02_l_ctrl_dst.sy";
connectAttr "eyelid_lw_02_l_sdk_ctrl.sz" "eyelid_lw_02_l_ctrl_dst.sz";
connectAttr "eyelid_lw_02_l_ctrl_matrixSum.o" "eyelid_lw_02_l_ctrl.matrixSum";
connectAttr "eyelid_lw_03_l_ctrl_offset.s" "eyelid_lw_03_l_ctrl_dst.is";
connectAttr "eyelid_lw_03_l_sdk_ctrl.tx" "eyelid_lw_03_l_ctrl_dst.tx";
connectAttr "eyelid_lw_03_l_sdk_ctrl.ty" "eyelid_lw_03_l_ctrl_dst.ty";
connectAttr "eyelid_lw_03_l_sdk_ctrl.tz" "eyelid_lw_03_l_ctrl_dst.tz";
connectAttr "eyelid_lw_03_l_sdk_ctrl.rx" "eyelid_lw_03_l_ctrl_dst.rx";
connectAttr "eyelid_lw_03_l_sdk_ctrl.ry" "eyelid_lw_03_l_ctrl_dst.ry";
connectAttr "eyelid_lw_03_l_sdk_ctrl.rz" "eyelid_lw_03_l_ctrl_dst.rz";
connectAttr "eyelid_lw_03_l_sdk_ctrl.sx" "eyelid_lw_03_l_ctrl_dst.sx";
connectAttr "eyelid_lw_03_l_sdk_ctrl.sy" "eyelid_lw_03_l_ctrl_dst.sy";
connectAttr "eyelid_lw_03_l_sdk_ctrl.sz" "eyelid_lw_03_l_ctrl_dst.sz";
connectAttr "eyelid_lw_03_l_ctrl_matrixSum.o" "eyelid_lw_03_l_ctrl.matrixSum";
connectAttr "eyelid_up_01_l_sdk_ctrl_offset.s" "eyelid_up_01_l_sdk_ctrl_dst.is";
connectAttr "eyelid_up_01_l_sdk_ctrl_matrixSum.o" "eyelid_up_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "eyelid_up_02_l_sdk_ctrl_offset.s" "eyelid_up_02_l_sdk_ctrl_dst.is";
connectAttr "eyelid_up_02_l_sdk_ctrl_matrixSum.o" "eyelid_up_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "eyelid_up_03_l_sdk_ctrl_offset.s" "eyelid_up_03_l_sdk_ctrl_dst.is";
connectAttr "eyelid_up_03_l_sdk_ctrl_matrixSum.o" "eyelid_up_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "eyelid_lw_01_l_sdk_ctrl_offset.s" "eyelid_lw_01_l_sdk_ctrl_dst.is";
connectAttr "eyelid_lw_01_l_sdk_ctrl_matrixSum.o" "eyelid_lw_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "eyelid_lw_02_l_sdk_ctrl_offset.s" "eyelid_lw_02_l_sdk_ctrl_dst.is";
connectAttr "eyelid_lw_02_l_sdk_ctrl_matrixSum.o" "eyelid_lw_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "eyelid_lw_03_l_sdk_ctrl_offset.s" "eyelid_lw_03_l_sdk_ctrl_dst.is";
connectAttr "eyelid_lw_03_l_sdk_ctrl_matrixSum.o" "eyelid_lw_03_l_sdk_ctrl.matrixSum"
		;
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr ":defaultArnoldDisplayDriver.msg" ":defaultArnoldRenderOptions.drivers"
		 -na;
connectAttr ":defaultArnoldFilter.msg" ":defaultArnoldRenderOptions.filt";
connectAttr ":defaultArnoldDriver.msg" ":defaultArnoldRenderOptions.drvr";
connectAttr "layerManager.dli[1]" "layer1.id";
connectAttr "skinCluster3GroupParts.og" "skinCluster3.ip[0].ig";
connectAttr "eye_geoShapeOrig.o" "skinCluster3.orggeom[0]";
connectAttr "bindPose2.msg" "skinCluster3.bp";
connectAttr "eyelid_up_01_l.wm" "skinCluster3.ma[0]";
connectAttr "eyelid_up_02_l.wm" "skinCluster3.ma[1]";
connectAttr "root.wm" "skinCluster3.ma[3]";
connectAttr "eyelid_up_03_l.wm" "skinCluster3.ma[4]";
connectAttr "eyelid_lw_03_l.wm" "skinCluster3.ma[5]";
connectAttr "eyelid_lw_01_l.wm" "skinCluster3.ma[6]";
connectAttr "eyelid_lw_02_l.wm" "skinCluster3.ma[7]";
connectAttr "eyeball_l.wm" "skinCluster3.ma[8]";
connectAttr "eyelid_up_01_l.liw" "skinCluster3.lw[0]";
connectAttr "eyelid_up_02_l.liw" "skinCluster3.lw[1]";
connectAttr "root.liw" "skinCluster3.lw[3]";
connectAttr "eyelid_up_03_l.liw" "skinCluster3.lw[4]";
connectAttr "eyelid_lw_03_l.liw" "skinCluster3.lw[5]";
connectAttr "eyelid_lw_01_l.liw" "skinCluster3.lw[6]";
connectAttr "eyelid_lw_02_l.liw" "skinCluster3.lw[7]";
connectAttr "eyeball_l.liw" "skinCluster3.lw[8]";
connectAttr "eyelid_up_01_l.obcc" "skinCluster3.ifcl[0]";
connectAttr "eyelid_up_02_l.obcc" "skinCluster3.ifcl[1]";
connectAttr "root.obcc" "skinCluster3.ifcl[3]";
connectAttr "eyelid_up_03_l.obcc" "skinCluster3.ifcl[4]";
connectAttr "eyelid_lw_03_l.obcc" "skinCluster3.ifcl[5]";
connectAttr "eyelid_lw_01_l.obcc" "skinCluster3.ifcl[6]";
connectAttr "eyelid_lw_02_l.obcc" "skinCluster3.ifcl[7]";
connectAttr "eyeball_l.obcc" "skinCluster3.ifcl[8]";
connectAttr "eyeball_l.msg" "skinCluster3.ptt";
connectAttr "eye_geoShapeOrig.w" "skinCluster3GroupParts.ig";
connectAttr "groupId32.id" "skinCluster3GroupParts.gi";
connectAttr "eyelid_up_01_l.msg" "bindPose2.m[0]";
connectAttr "eyelid_up_02_l.msg" "bindPose2.m[1]";
connectAttr "root.msg" "bindPose2.m[3]";
connectAttr "eyelid_up_03_l.msg" "bindPose2.m[4]";
connectAttr "eyelid_lw_03_l.msg" "bindPose2.m[5]";
connectAttr "eyelid_lw_01_l.msg" "bindPose2.m[6]";
connectAttr "eyelid_lw_02_l.msg" "bindPose2.m[7]";
connectAttr "eye.msg" "bindPose2.m[8]";
connectAttr "eyeball_l.msg" "bindPose2.m[9]";
connectAttr "bindPose2.w" "bindPose2.p[0]";
connectAttr "bindPose2.w" "bindPose2.p[1]";
connectAttr "bindPose2.m[8]" "bindPose2.p[3]";
connectAttr "bindPose2.w" "bindPose2.p[4]";
connectAttr "bindPose2.w" "bindPose2.p[5]";
connectAttr "bindPose2.w" "bindPose2.p[6]";
connectAttr "bindPose2.w" "bindPose2.p[7]";
connectAttr "bindPose2.w" "bindPose2.p[8]";
connectAttr "bindPose2.m[3]" "bindPose2.p[9]";
connectAttr "eyelid_up_01_l.bps" "bindPose2.wm[0]";
connectAttr "eyelid_up_02_l.bps" "bindPose2.wm[1]";
connectAttr "root.bps" "bindPose2.wm[3]";
connectAttr "eyelid_up_03_l.bps" "bindPose2.wm[4]";
connectAttr "eyelid_lw_03_l.bps" "bindPose2.wm[5]";
connectAttr "eyelid_lw_01_l.bps" "bindPose2.wm[6]";
connectAttr "eyelid_lw_02_l.bps" "bindPose2.wm[7]";
connectAttr "eyeball_l.bps" "bindPose2.wm[9]";
connectAttr "polyPlane1.out" "polyExtrudeEdge2.ip";
connectAttr "eyelid_geoShape.wm" "polyExtrudeEdge2.mp";
connectAttr "groupId33.msg" "pPlane8ShapeHiddenFacesSet.gn" -na;
connectAttr "eye_geoShape.iog.og[7]" "pPlane8ShapeHiddenFacesSet.dsm" -na;
connectAttr "skinCluster3.og[0]" "groupParts3.ig";
connectAttr "groupId33.id" "groupParts3.gi";
connectAttr "groupParts3.og" "groupParts4.ig";
connectAttr "groupId34.id" "groupParts4.gi";
connectAttr "makeNurbCircle1.oc" "transformGeometry1.ig";
connectAttr "global_C0_ctl_tag.pare" "world_ctl_tag.child[0]";
connectAttr "legUI_L0_ctl_tag.pare" "world_ctl_tag.child[1]";
connectAttr "armUI_L0_ctl_tag.pare" "world_ctl_tag.child[2]";
connectAttr "spineUI_C0_ctl_tag.pare" "world_ctl_tag.child[3]";
connectAttr "faceUI_C0_ctl_tag.pare" "world_ctl_tag.child[4]";
connectAttr "legUI_R0_ctl_tag.pare" "world_ctl_tag.child[5]";
connectAttr "armUI_R0_ctl_tag.pare" "world_ctl_tag.child[6]";
connectAttr "world_ctl_tag.prep" "global_C0_ctl_tag.prep";
connectAttr "local_C0_ctl_tag.pare" "global_C0_ctl_tag.child[0]";
connectAttr "global_C0_ctl_tag.prep" "local_C0_ctl_tag.prep";
connectAttr "body_C0_ctl_tag.pare" "local_C0_ctl_tag.child[0]";
connectAttr "local_C0_ctl_tag.prep" "body_C0_ctl_tag.prep";
connectAttr "spine_C0_ik0_ctl_tag.pare" "body_C0_ctl_tag.child[0]";
connectAttr "spine_C0_spinePosition_ctl_tag.pare" "body_C0_ctl_tag.child[1]";
connectAttr "spine_C0_fk0_ctl_tag.pare" "body_C0_ctl_tag.child[2]";
connectAttr "body_C0_ctl_tag.prep" "spine_C0_ik0_ctl_tag.prep";
connectAttr "spine_C0_tan0_ctl_tag.pare" "spine_C0_ik0_ctl_tag.child[0]";
connectAttr "spine_C0_tan1_ctl_tag.pare" "spine_C0_ik0_ctl_tag.child[1]";
connectAttr "body_C0_ctl_tag.prep" "spine_C0_spinePosition_ctl_tag.prep";
connectAttr "spine_C0_ik1_ctl_tag.pare" "spine_C0_spinePosition_ctl_tag.child[0]"
		;
connectAttr "spine_C0_spinePosition_ctl_tag.prep" "spine_C0_ik1_ctl_tag.prep";
connectAttr "spine_C0_tan_ctl_tag.pare" "spine_C0_ik1_ctl_tag.child[0]";
connectAttr "spine_C0_ik0_ctl_tag.prep" "spine_C0_tan0_ctl_tag.prep";
connectAttr "spine_C0_ik0_ctl_tag.prep" "spine_C0_tan1_ctl_tag.prep";
connectAttr "spine_C0_ik1_ctl_tag.prep" "spine_C0_tan_ctl_tag.prep";
connectAttr "body_C0_ctl_tag.prep" "spine_C0_fk0_ctl_tag.prep";
connectAttr "spine_C0_fk1_ctl_tag.pare" "spine_C0_fk0_ctl_tag.child[0]";
connectAttr "leg_L0_root_ctl_tag.pare" "spine_C0_fk0_ctl_tag.child[1]";
connectAttr "leg_R0_root_ctl_tag.pare" "spine_C0_fk0_ctl_tag.child[2]";
connectAttr "spine_C0_fk0_ctl_tag.prep" "spine_C0_fk1_ctl_tag.prep";
connectAttr "spine_C0_fk2_ctl_tag.pare" "spine_C0_fk1_ctl_tag.child[0]";
connectAttr "spine_C0_fk1_ctl_tag.prep" "spine_C0_fk2_ctl_tag.prep";
connectAttr "shoulder_L0_ctl_tag.pare" "spine_C0_fk2_ctl_tag.child[0]";
connectAttr "neck_C0_ik_ctl_tag.pare" "spine_C0_fk2_ctl_tag.child[1]";
connectAttr "neck_C0_fk0_ctl_tag.pare" "spine_C0_fk2_ctl_tag.child[2]";
connectAttr "shoulder_R0_ctl_tag.pare" "spine_C0_fk2_ctl_tag.child[3]";
connectAttr "spine_C0_fk2_ctl_tag.prep" "shoulder_L0_ctl_tag.prep";
connectAttr "shoulder_L0_orbit_ctl_tag.pare" "shoulder_L0_ctl_tag.child[0]";
connectAttr "shoulder_L0_ctl_tag.prep" "shoulder_L0_orbit_ctl_tag.prep";
connectAttr "arm_L0_fk0_ctl_tag.pare" "shoulder_L0_orbit_ctl_tag.child[0]";
connectAttr "arm_L0_upv_ctl_tag.pare" "shoulder_L0_orbit_ctl_tag.child[1]";
connectAttr "arm_L0_ikcns_ctl_tag.pare" "shoulder_L0_orbit_ctl_tag.child[2]";
connectAttr "arm_L0_mid_ctl_tag.pare" "shoulder_L0_orbit_ctl_tag.child[3]";
connectAttr "shoulder_L0_orbit_ctl_tag.prep" "arm_L0_fk0_ctl_tag.prep";
connectAttr "arm_L0_fk1_ctl_tag.pare" "arm_L0_fk0_ctl_tag.child[0]";
connectAttr "arm_L0_fk0_ctl_tag.prep" "arm_L0_fk1_ctl_tag.prep";
connectAttr "arm_L0_fk2_ctl_tag.pare" "arm_L0_fk1_ctl_tag.child[0]";
connectAttr "arm_L0_fk1_ctl_tag.prep" "arm_L0_fk2_ctl_tag.prep";
connectAttr "meta_L0_ctl_tag.pare" "arm_L0_fk2_ctl_tag.child[0]";
connectAttr "shoulder_L0_orbit_ctl_tag.prep" "arm_L0_upv_ctl_tag.prep";
connectAttr "arm_L0_ik_ctl_tag.pare" "arm_L0_upv_ctl_tag.child[0]";
connectAttr "shoulder_L0_orbit_ctl_tag.prep" "arm_L0_ikcns_ctl_tag.prep";
connectAttr "arm_L0_upv_ctl_tag.prep" "arm_L0_ik_ctl_tag.prep";
connectAttr "arm_L0_ikRot_ctl_tag.pare" "arm_L0_ik_ctl_tag.child[0]";
connectAttr "arm_L0_ik_ctl_tag.prep" "arm_L0_ikRot_ctl_tag.prep";
connectAttr "shoulder_L0_orbit_ctl_tag.prep" "arm_L0_mid_ctl_tag.prep";
connectAttr "arm_L0_fk2_ctl_tag.prep" "meta_L0_ctl_tag.prep";
connectAttr "finger_L3_fk0_ctl_tag.pare" "meta_L0_ctl_tag.child[0]";
connectAttr "finger_L2_fk0_ctl_tag.pare" "meta_L0_ctl_tag.child[1]";
connectAttr "finger_L1_fk0_ctl_tag.pare" "meta_L0_ctl_tag.child[2]";
connectAttr "finger_L0_fk0_ctl_tag.pare" "meta_L0_ctl_tag.child[3]";
connectAttr "thumbRoll_L0_ctl_tag.pare" "meta_L0_ctl_tag.child[4]";
connectAttr "meta_L0_ctl_tag.prep" "finger_L3_fk0_ctl_tag.prep";
connectAttr "finger_L3_fk1_ctl_tag.pare" "finger_L3_fk0_ctl_tag.child[0]";
connectAttr "finger_L3_fk0_ctl_tag.prep" "finger_L3_fk1_ctl_tag.prep";
connectAttr "finger_L3_fk2_ctl_tag.pare" "finger_L3_fk1_ctl_tag.child[0]";
connectAttr "finger_L3_fk1_ctl_tag.prep" "finger_L3_fk2_ctl_tag.prep";
connectAttr "meta_L0_ctl_tag.prep" "finger_L2_fk0_ctl_tag.prep";
connectAttr "finger_L2_fk1_ctl_tag.pare" "finger_L2_fk0_ctl_tag.child[0]";
connectAttr "finger_L2_fk0_ctl_tag.prep" "finger_L2_fk1_ctl_tag.prep";
connectAttr "finger_L2_fk2_ctl_tag.pare" "finger_L2_fk1_ctl_tag.child[0]";
connectAttr "finger_L2_fk1_ctl_tag.prep" "finger_L2_fk2_ctl_tag.prep";
connectAttr "meta_L0_ctl_tag.prep" "finger_L1_fk0_ctl_tag.prep";
connectAttr "finger_L1_fk1_ctl_tag.pare" "finger_L1_fk0_ctl_tag.child[0]";
connectAttr "finger_L1_fk0_ctl_tag.prep" "finger_L1_fk1_ctl_tag.prep";
connectAttr "finger_L1_fk2_ctl_tag.pare" "finger_L1_fk1_ctl_tag.child[0]";
connectAttr "finger_L1_fk1_ctl_tag.prep" "finger_L1_fk2_ctl_tag.prep";
connectAttr "meta_L0_ctl_tag.prep" "finger_L0_fk0_ctl_tag.prep";
connectAttr "finger_L0_fk1_ctl_tag.pare" "finger_L0_fk0_ctl_tag.child[0]";
connectAttr "finger_L0_fk0_ctl_tag.prep" "finger_L0_fk1_ctl_tag.prep";
connectAttr "finger_L0_fk2_ctl_tag.pare" "finger_L0_fk1_ctl_tag.child[0]";
connectAttr "finger_L0_fk1_ctl_tag.prep" "finger_L0_fk2_ctl_tag.prep";
connectAttr "meta_L0_ctl_tag.prep" "thumbRoll_L0_ctl_tag.prep";
connectAttr "thumb_L0_fk0_ctl_tag.pare" "thumbRoll_L0_ctl_tag.child[0]";
connectAttr "thumbRoll_L0_ctl_tag.prep" "thumb_L0_fk0_ctl_tag.prep";
connectAttr "thumb_L0_fk1_ctl_tag.pare" "thumb_L0_fk0_ctl_tag.child[0]";
connectAttr "thumb_L0_fk0_ctl_tag.prep" "thumb_L0_fk1_ctl_tag.prep";
connectAttr "thumb_L0_fk2_ctl_tag.pare" "thumb_L0_fk1_ctl_tag.child[0]";
connectAttr "thumb_L0_fk1_ctl_tag.prep" "thumb_L0_fk2_ctl_tag.prep";
connectAttr "spine_C0_fk2_ctl_tag.prep" "neck_C0_ik_ctl_tag.prep";
connectAttr "spine_C0_fk2_ctl_tag.prep" "neck_C0_fk0_ctl_tag.prep";
connectAttr "neck_C0_fk1_ctl_tag.pare" "neck_C0_fk0_ctl_tag.child[0]";
connectAttr "neck_C0_fk0_ctl_tag.prep" "neck_C0_fk1_ctl_tag.prep";
connectAttr "neck_C0_head_ctl_tag.pare" "neck_C0_fk1_ctl_tag.child[0]";
connectAttr "neck_C0_fk1_ctl_tag.prep" "neck_C0_head_ctl_tag.prep";
connectAttr "mouth_C0_jaw_ctl_tag.pare" "neck_C0_head_ctl_tag.child[0]";
connectAttr "eyeslook_C0_ctl_tag.pare" "neck_C0_head_ctl_tag.child[1]";
connectAttr "eye_R0_Over_ctl_tag.pare" "neck_C0_head_ctl_tag.child[2]";
connectAttr "eye_L0_Over_ctl_tag.pare" "neck_C0_head_ctl_tag.child[3]";
connectAttr "neck_C0_head_ctl_tag.prep" "mouth_C0_jaw_ctl_tag.prep";
connectAttr "mouth_C0_lipup_ctl_tag.pare" "mouth_C0_jaw_ctl_tag.child[0]";
connectAttr "mouth_C0_liplow_ctl_tag.pare" "mouth_C0_jaw_ctl_tag.child[1]";
connectAttr "tongue_C0_fk0_ctl_tag.pare" "mouth_C0_jaw_ctl_tag.child[2]";
connectAttr "mouth_C0_jaw_ctl_tag.prep" "mouth_C0_lipup_ctl_tag.prep";
connectAttr "mouth_C0_teethup_ctl_tag.pare" "mouth_C0_lipup_ctl_tag.child[0]";
connectAttr "mouth_C0_jaw_ctl_tag.prep" "mouth_C0_liplow_ctl_tag.prep";
connectAttr "mouth_C0_teethlow_ctl_tag.pare" "mouth_C0_liplow_ctl_tag.child[0]";
connectAttr "mouth_C0_lipup_ctl_tag.prep" "mouth_C0_teethup_ctl_tag.prep";
connectAttr "mouth_C0_liplow_ctl_tag.prep" "mouth_C0_teethlow_ctl_tag.prep";
connectAttr "mouth_C0_jaw_ctl_tag.prep" "tongue_C0_fk0_ctl_tag.prep";
connectAttr "tongue_C0_fk1_ctl_tag.pare" "tongue_C0_fk0_ctl_tag.child[0]";
connectAttr "tongue_C0_fk0_ctl_tag.prep" "tongue_C0_fk1_ctl_tag.prep";
connectAttr "tongue_C0_fk2_ctl_tag.pare" "tongue_C0_fk1_ctl_tag.child[0]";
connectAttr "tongue_C0_fk1_ctl_tag.prep" "tongue_C0_fk2_ctl_tag.prep";
connectAttr "tongue_C0_fk3_ctl_tag.pare" "tongue_C0_fk2_ctl_tag.child[0]";
connectAttr "tongue_C0_fk2_ctl_tag.prep" "tongue_C0_fk3_ctl_tag.prep";
connectAttr "neck_C0_head_ctl_tag.prep" "eyeslook_C0_ctl_tag.prep";
connectAttr "neck_C0_head_ctl_tag.prep" "eye_R0_Over_ctl_tag.prep";
connectAttr "eye_R0_fk_ctl_tag.pare" "eye_R0_Over_ctl_tag.child[0]";
connectAttr "eye_R0_Over_ctl_tag.prep" "eye_R0_fk_ctl_tag.prep";
connectAttr "eye_R0_ik_ctl_tag.pare" "eye_R0_fk_ctl_tag.child[0]";
connectAttr "eye_R0_fk_ctl_tag.prep" "eye_R0_ik_ctl_tag.prep";
connectAttr "neck_C0_head_ctl_tag.prep" "eye_L0_Over_ctl_tag.prep";
connectAttr "eye_L0_fk_ctl_tag.pare" "eye_L0_Over_ctl_tag.child[0]";
connectAttr "eye_L0_Over_ctl_tag.prep" "eye_L0_fk_ctl_tag.prep";
connectAttr "eye_L0_ik_ctl_tag.pare" "eye_L0_fk_ctl_tag.child[0]";
connectAttr "eye_L0_fk_ctl_tag.prep" "eye_L0_ik_ctl_tag.prep";
connectAttr "spine_C0_fk2_ctl_tag.prep" "shoulder_R0_ctl_tag.prep";
connectAttr "shoulder_R0_orbit_ctl_tag.pare" "shoulder_R0_ctl_tag.child[0]";
connectAttr "shoulder_R0_ctl_tag.prep" "shoulder_R0_orbit_ctl_tag.prep";
connectAttr "arm_R0_fk0_ctl_tag.pare" "shoulder_R0_orbit_ctl_tag.child[0]";
connectAttr "arm_R0_upv_ctl_tag.pare" "shoulder_R0_orbit_ctl_tag.child[1]";
connectAttr "arm_R0_ikcns_ctl_tag.pare" "shoulder_R0_orbit_ctl_tag.child[2]";
connectAttr "arm_R0_mid_ctl_tag.pare" "shoulder_R0_orbit_ctl_tag.child[3]";
connectAttr "shoulder_R0_orbit_ctl_tag.prep" "arm_R0_fk0_ctl_tag.prep";
connectAttr "arm_R0_fk1_ctl_tag.pare" "arm_R0_fk0_ctl_tag.child[0]";
connectAttr "arm_R0_fk0_ctl_tag.prep" "arm_R0_fk1_ctl_tag.prep";
connectAttr "arm_R0_fk2_ctl_tag.pare" "arm_R0_fk1_ctl_tag.child[0]";
connectAttr "arm_R0_fk1_ctl_tag.prep" "arm_R0_fk2_ctl_tag.prep";
connectAttr "meta_R0_ctl_tag.pare" "arm_R0_fk2_ctl_tag.child[0]";
connectAttr "shoulder_R0_orbit_ctl_tag.prep" "arm_R0_upv_ctl_tag.prep";
connectAttr "arm_R0_ik_ctl_tag.pare" "arm_R0_upv_ctl_tag.child[0]";
connectAttr "shoulder_R0_orbit_ctl_tag.prep" "arm_R0_ikcns_ctl_tag.prep";
connectAttr "arm_R0_upv_ctl_tag.prep" "arm_R0_ik_ctl_tag.prep";
connectAttr "arm_R0_ikRot_ctl_tag.pare" "arm_R0_ik_ctl_tag.child[0]";
connectAttr "arm_R0_ik_ctl_tag.prep" "arm_R0_ikRot_ctl_tag.prep";
connectAttr "shoulder_R0_orbit_ctl_tag.prep" "arm_R0_mid_ctl_tag.prep";
connectAttr "arm_R0_fk2_ctl_tag.prep" "meta_R0_ctl_tag.prep";
connectAttr "finger_R3_fk0_ctl_tag.pare" "meta_R0_ctl_tag.child[0]";
connectAttr "finger_R2_fk0_ctl_tag.pare" "meta_R0_ctl_tag.child[1]";
connectAttr "finger_R1_fk0_ctl_tag.pare" "meta_R0_ctl_tag.child[2]";
connectAttr "finger_R0_fk0_ctl_tag.pare" "meta_R0_ctl_tag.child[3]";
connectAttr "thumbRoll_R0_ctl_tag.pare" "meta_R0_ctl_tag.child[4]";
connectAttr "meta_R0_ctl_tag.prep" "finger_R3_fk0_ctl_tag.prep";
connectAttr "finger_R3_fk1_ctl_tag.pare" "finger_R3_fk0_ctl_tag.child[0]";
connectAttr "finger_R3_fk0_ctl_tag.prep" "finger_R3_fk1_ctl_tag.prep";
connectAttr "finger_R3_fk2_ctl_tag.pare" "finger_R3_fk1_ctl_tag.child[0]";
connectAttr "finger_R3_fk1_ctl_tag.prep" "finger_R3_fk2_ctl_tag.prep";
connectAttr "meta_R0_ctl_tag.prep" "finger_R2_fk0_ctl_tag.prep";
connectAttr "finger_R2_fk1_ctl_tag.pare" "finger_R2_fk0_ctl_tag.child[0]";
connectAttr "finger_R2_fk0_ctl_tag.prep" "finger_R2_fk1_ctl_tag.prep";
connectAttr "finger_R2_fk2_ctl_tag.pare" "finger_R2_fk1_ctl_tag.child[0]";
connectAttr "finger_R2_fk1_ctl_tag.prep" "finger_R2_fk2_ctl_tag.prep";
connectAttr "meta_R0_ctl_tag.prep" "finger_R1_fk0_ctl_tag.prep";
connectAttr "finger_R1_fk1_ctl_tag.pare" "finger_R1_fk0_ctl_tag.child[0]";
connectAttr "finger_R1_fk0_ctl_tag.prep" "finger_R1_fk1_ctl_tag.prep";
connectAttr "finger_R1_fk2_ctl_tag.pare" "finger_R1_fk1_ctl_tag.child[0]";
connectAttr "finger_R1_fk1_ctl_tag.prep" "finger_R1_fk2_ctl_tag.prep";
connectAttr "meta_R0_ctl_tag.prep" "finger_R0_fk0_ctl_tag.prep";
connectAttr "finger_R0_fk1_ctl_tag.pare" "finger_R0_fk0_ctl_tag.child[0]";
connectAttr "finger_R0_fk0_ctl_tag.prep" "finger_R0_fk1_ctl_tag.prep";
connectAttr "finger_R0_fk2_ctl_tag.pare" "finger_R0_fk1_ctl_tag.child[0]";
connectAttr "finger_R0_fk1_ctl_tag.prep" "finger_R0_fk2_ctl_tag.prep";
connectAttr "meta_R0_ctl_tag.prep" "thumbRoll_R0_ctl_tag.prep";
connectAttr "thumb_R0_fk0_ctl_tag.pare" "thumbRoll_R0_ctl_tag.child[0]";
connectAttr "thumbRoll_R0_ctl_tag.prep" "thumb_R0_fk0_ctl_tag.prep";
connectAttr "thumb_R0_fk1_ctl_tag.pare" "thumb_R0_fk0_ctl_tag.child[0]";
connectAttr "thumb_R0_fk0_ctl_tag.prep" "thumb_R0_fk1_ctl_tag.prep";
connectAttr "thumb_R0_fk2_ctl_tag.pare" "thumb_R0_fk1_ctl_tag.child[0]";
connectAttr "thumb_R0_fk1_ctl_tag.prep" "thumb_R0_fk2_ctl_tag.prep";
connectAttr "spine_C0_fk0_ctl_tag.prep" "leg_L0_root_ctl_tag.prep";
connectAttr "leg_L0_fk0_ctl_tag.pare" "leg_L0_root_ctl_tag.child[0]";
connectAttr "leg_L0_ikcns_ctl_tag.pare" "leg_L0_root_ctl_tag.child[1]";
connectAttr "leg_L0_upv_ctl_tag.pare" "leg_L0_root_ctl_tag.child[2]";
connectAttr "leg_L0_mid_ctl_tag.pare" "leg_L0_root_ctl_tag.child[3]";
connectAttr "leg_L0_root_ctl_tag.prep" "leg_L0_fk0_ctl_tag.prep";
connectAttr "leg_L0_fk1_ctl_tag.pare" "leg_L0_fk0_ctl_tag.child[0]";
connectAttr "leg_L0_fk0_ctl_tag.prep" "leg_L0_fk1_ctl_tag.prep";
connectAttr "leg_L0_fk2_ctl_tag.pare" "leg_L0_fk1_ctl_tag.child[0]";
connectAttr "leg_L0_fk1_ctl_tag.prep" "leg_L0_fk2_ctl_tag.prep";
connectAttr "leg_L0_root_ctl_tag.prep" "leg_L0_ikcns_ctl_tag.prep";
connectAttr "leg_L0_upv_ctl_tag.prep" "leg_L0_ik_ctl_tag.prep";
connectAttr "foot_L0_heel_ctl_tag.pare" "leg_L0_ik_ctl_tag.child[0]";
connectAttr "leg_L0_root_ctl_tag.prep" "leg_L0_upv_ctl_tag.prep";
connectAttr "leg_L0_ik_ctl_tag.pare" "leg_L0_upv_ctl_tag.child[0]";
connectAttr "leg_L0_root_ctl_tag.prep" "leg_L0_mid_ctl_tag.prep";
connectAttr "leg_L0_ik_ctl_tag.prep" "foot_L0_heel_ctl_tag.prep";
connectAttr "foot_L0_tip_ctl_tag.pare" "foot_L0_heel_ctl_tag.child[0]";
connectAttr "foot_L0_heel_ctl_tag.prep" "foot_L0_tip_ctl_tag.prep";
connectAttr "foot_L0_roll_ctl_tag.pare" "foot_L0_tip_ctl_tag.child[0]";
connectAttr "foot_L0_bk0_ctl_tag.pare" "foot_L0_tip_ctl_tag.child[1]";
connectAttr "foot_L0_fk0_ctl_tag.pare" "foot_L0_tip_ctl_tag.child[2]";
connectAttr "foot_L0_tip_ctl_tag.prep" "foot_L0_roll_ctl_tag.prep";
connectAttr "foot_L0_tip_ctl_tag.prep" "foot_L0_bk0_ctl_tag.prep";
connectAttr "foot_L0_bk1_ctl_tag.pare" "foot_L0_bk0_ctl_tag.child[0]";
connectAttr "foot_L0_bk0_ctl_tag.prep" "foot_L0_bk1_ctl_tag.prep";
connectAttr "foot_L0_bk2_ctl_tag.pare" "foot_L0_bk1_ctl_tag.child[0]";
connectAttr "foot_L0_bk1_ctl_tag.prep" "foot_L0_bk2_ctl_tag.prep";
connectAttr "foot_L0_tip_ctl_tag.prep" "foot_L0_fk0_ctl_tag.prep";
connectAttr "foot_L0_fk1_ctl_tag.pare" "foot_L0_fk0_ctl_tag.child[0]";
connectAttr "foot_L0_fk0_ctl_tag.prep" "foot_L0_fk1_ctl_tag.prep";
connectAttr "spine_C0_fk0_ctl_tag.prep" "leg_R0_root_ctl_tag.prep";
connectAttr "leg_R0_fk0_ctl_tag.pare" "leg_R0_root_ctl_tag.child[0]";
connectAttr "leg_R0_ikcns_ctl_tag.pare" "leg_R0_root_ctl_tag.child[1]";
connectAttr "leg_R0_upv_ctl_tag.pare" "leg_R0_root_ctl_tag.child[2]";
connectAttr "leg_R0_mid_ctl_tag.pare" "leg_R0_root_ctl_tag.child[3]";
connectAttr "leg_R0_root_ctl_tag.prep" "leg_R0_fk0_ctl_tag.prep";
connectAttr "leg_R0_fk1_ctl_tag.pare" "leg_R0_fk0_ctl_tag.child[0]";
connectAttr "leg_R0_fk0_ctl_tag.prep" "leg_R0_fk1_ctl_tag.prep";
connectAttr "leg_R0_fk2_ctl_tag.pare" "leg_R0_fk1_ctl_tag.child[0]";
connectAttr "leg_R0_fk1_ctl_tag.prep" "leg_R0_fk2_ctl_tag.prep";
connectAttr "leg_R0_root_ctl_tag.prep" "leg_R0_ikcns_ctl_tag.prep";
connectAttr "leg_R0_upv_ctl_tag.prep" "leg_R0_ik_ctl_tag.prep";
connectAttr "foot_R0_heel_ctl_tag.pare" "leg_R0_ik_ctl_tag.child[0]";
connectAttr "leg_R0_root_ctl_tag.prep" "leg_R0_upv_ctl_tag.prep";
connectAttr "leg_R0_ik_ctl_tag.pare" "leg_R0_upv_ctl_tag.child[0]";
connectAttr "leg_R0_root_ctl_tag.prep" "leg_R0_mid_ctl_tag.prep";
connectAttr "leg_R0_ik_ctl_tag.prep" "foot_R0_heel_ctl_tag.prep";
connectAttr "foot_R0_tip_ctl_tag.pare" "foot_R0_heel_ctl_tag.child[0]";
connectAttr "foot_R0_heel_ctl_tag.prep" "foot_R0_tip_ctl_tag.prep";
connectAttr "foot_R0_roll_ctl_tag.pare" "foot_R0_tip_ctl_tag.child[0]";
connectAttr "foot_R0_bk0_ctl_tag.pare" "foot_R0_tip_ctl_tag.child[1]";
connectAttr "foot_R0_fk0_ctl_tag.pare" "foot_R0_tip_ctl_tag.child[2]";
connectAttr "foot_R0_tip_ctl_tag.prep" "foot_R0_roll_ctl_tag.prep";
connectAttr "foot_R0_tip_ctl_tag.prep" "foot_R0_bk0_ctl_tag.prep";
connectAttr "foot_R0_bk1_ctl_tag.pare" "foot_R0_bk0_ctl_tag.child[0]";
connectAttr "foot_R0_bk0_ctl_tag.prep" "foot_R0_bk1_ctl_tag.prep";
connectAttr "foot_R0_bk2_ctl_tag.pare" "foot_R0_bk1_ctl_tag.child[0]";
connectAttr "foot_R0_bk1_ctl_tag.prep" "foot_R0_bk2_ctl_tag.prep";
connectAttr "foot_R0_tip_ctl_tag.prep" "foot_R0_fk0_ctl_tag.prep";
connectAttr "foot_R0_fk1_ctl_tag.pare" "foot_R0_fk0_ctl_tag.child[0]";
connectAttr "foot_R0_fk0_ctl_tag.prep" "foot_R0_fk1_ctl_tag.prep";
connectAttr "world_ctl_tag.prep" "legUI_L0_ctl_tag.prep";
connectAttr "world_ctl_tag.prep" "armUI_L0_ctl_tag.prep";
connectAttr "world_ctl_tag.prep" "spineUI_C0_ctl_tag.prep";
connectAttr "world_ctl_tag.prep" "faceUI_C0_ctl_tag.prep";
connectAttr "world_ctl_tag.prep" "legUI_R0_ctl_tag.prep";
connectAttr "world_ctl_tag.prep" "armUI_R0_ctl_tag.prep";
connectAttr "eyelid_up_01_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "eyelid_up_02_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn";
connectAttr "root.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn";
connectAttr "eyelid_lw_02_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn";
connectAttr "eyelid_lw_01_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[4].dn";
connectAttr "eyeball_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[5].dn";
connectAttr "eyelid_up_03_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[6].dn";
connectAttr "eyelid_lw_03_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[7].dn";
connectAttr "eyelid_main_l.m" "eyelid_main_l_matrixSum.i[0]";
connectAttr "eyelid_main_l_dst.m" "eyelid_main_l_matrixSum.i[1]";
connectAttr "eyelid_main_l_offset.m" "eyelid_main_l_matrixSum.i[2]";
connectAttr "eyelid_up_01_l_ctrl.m" "eyelid_up_01_l_ctrl_matrixSum.i[0]";
connectAttr "eyelid_up_01_l_ctrl_dst.m" "eyelid_up_01_l_ctrl_matrixSum.i[1]";
connectAttr "eyelid_up_01_l_ctrl_offset.m" "eyelid_up_01_l_ctrl_matrixSum.i[2]";
connectAttr "eyelid_up_01_l_sdk_ctrl.m" "eyelid_up_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "eyelid_up_01_l_sdk_ctrl_dst.m" "eyelid_up_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "eyelid_up_01_l_sdk_ctrl_offset.m" "eyelid_up_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "eyelid_up_01_l_ctrl.matrixSum" "eyelid_up_01_l_ctrl_posConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_up_01_l_ctrl_posConstraint_mm.i[1]"
		;
connectAttr "eyelid_up_01_l_ctrl_posConstraint_mm.o" "eyelid_up_01_l_ctrl_posConstraint_dm.imat"
		;
connectAttr "eyelid_up_01_l_ctrl.matrixSum" "eyelid_up_01_l_ctrl_rotConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_up_01_l_ctrl_rotConstraint_mm.i[1]"
		;
connectAttr "root_ctrl_preventShear_cm.omat" "eyelid_up_01_l_ctrl_rotConstraint_mm.i[2]"
		;
connectAttr "root_ctrl.s" "root_ctrl_preventShear_cm.is";
connectAttr "eyelid_up_01_l_ctrl_rotConstraint_mm.o" "eyelid_up_01_l_ctrl_rotConstraint_dm.imat"
		;
connectAttr "eyelid_up_01_l_ctrl.s" "multiplyDivide2.i1";
connectAttr "eyelid_up_01_l_sdk_ctrl.s" "multiplyDivide2.i2";
connectAttr "multiplyDivide2.o" "multiplyDivide3.i1";
connectAttr "eyelid_main_l.s" "multiplyDivide3.i2";
connectAttr "eyelid_up_02_l_ctrl.m" "eyelid_up_02_l_ctrl_matrixSum.i[0]";
connectAttr "eyelid_up_02_l_ctrl_dst.m" "eyelid_up_02_l_ctrl_matrixSum.i[1]";
connectAttr "eyelid_up_02_l_ctrl_offset.m" "eyelid_up_02_l_ctrl_matrixSum.i[2]";
connectAttr "eyelid_up_02_l_sdk_ctrl.m" "eyelid_up_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "eyelid_up_02_l_sdk_ctrl_dst.m" "eyelid_up_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "eyelid_up_02_l_sdk_ctrl_offset.m" "eyelid_up_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "eyelid_up_02_l_ctrl.matrixSum" "eyelid_up_02_l_ctrl_posConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_up_02_l_ctrl_posConstraint_mm.i[1]"
		;
connectAttr "eyelid_up_02_l_ctrl_posConstraint_mm.o" "eyelid_up_02_l_ctrl_posConstraint_dm.imat"
		;
connectAttr "eyelid_up_02_l_ctrl.matrixSum" "eyelid_up_02_l_ctrl_rotConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_up_02_l_ctrl_rotConstraint_mm.i[1]"
		;
connectAttr "root_ctrl_preventShear_cm1.omat" "eyelid_up_02_l_ctrl_rotConstraint_mm.i[2]"
		;
connectAttr "root_ctrl.s" "root_ctrl_preventShear_cm1.is";
connectAttr "eyelid_up_02_l_ctrl_rotConstraint_mm.o" "eyelid_up_02_l_ctrl_rotConstraint_dm.imat"
		;
connectAttr "eyelid_up_02_l_ctrl.s" "multiplyDivide4.i1";
connectAttr "eyelid_up_02_l_sdk_ctrl.s" "multiplyDivide4.i2";
connectAttr "multiplyDivide4.o" "multiplyDivide5.i1";
connectAttr "eyelid_main_l.s" "multiplyDivide5.i2";
connectAttr "eyelid_up_03_l_ctrl.m" "eyelid_up_03_l_ctrl_matrixSum.i[0]";
connectAttr "eyelid_up_03_l_ctrl_dst.m" "eyelid_up_03_l_ctrl_matrixSum.i[1]";
connectAttr "eyelid_up_03_l_ctrl_offset.m" "eyelid_up_03_l_ctrl_matrixSum.i[2]";
connectAttr "eyelid_up_03_l_sdk_ctrl.m" "eyelid_up_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "eyelid_up_03_l_sdk_ctrl_dst.m" "eyelid_up_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "eyelid_up_03_l_sdk_ctrl_offset.m" "eyelid_up_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "eyelid_up_03_l_ctrl.matrixSum" "eyelid_up_03_l_ctrl_posConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_up_03_l_ctrl_posConstraint_mm.i[1]"
		;
connectAttr "eyelid_up_03_l_ctrl_posConstraint_mm.o" "eyelid_up_03_l_ctrl_posConstraint_dm.imat"
		;
connectAttr "eyelid_up_03_l_ctrl.matrixSum" "eyelid_up_03_l_ctrl_rotConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_up_03_l_ctrl_rotConstraint_mm.i[1]"
		;
connectAttr "root_ctrl_preventShear_cm2.omat" "eyelid_up_03_l_ctrl_rotConstraint_mm.i[2]"
		;
connectAttr "root_ctrl.s" "root_ctrl_preventShear_cm2.is";
connectAttr "eyelid_up_03_l_ctrl_rotConstraint_mm.o" "eyelid_up_03_l_ctrl_rotConstraint_dm.imat"
		;
connectAttr "eyelid_up_03_l_ctrl.s" "multiplyDivide6.i1";
connectAttr "eyelid_up_03_l_sdk_ctrl.s" "multiplyDivide6.i2";
connectAttr "multiplyDivide6.o" "multiplyDivide7.i1";
connectAttr "eyelid_main_l.s" "multiplyDivide7.i2";
connectAttr "eyelid_lw_01_l_ctrl.m" "eyelid_lw_01_l_ctrl_matrixSum.i[0]";
connectAttr "eyelid_lw_01_l_ctrl_dst.m" "eyelid_lw_01_l_ctrl_matrixSum.i[1]";
connectAttr "eyelid_lw_01_l_ctrl_offset.m" "eyelid_lw_01_l_ctrl_matrixSum.i[2]";
connectAttr "eyelid_lw_01_l_sdk_ctrl.m" "eyelid_lw_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "eyelid_lw_01_l_sdk_ctrl_dst.m" "eyelid_lw_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "eyelid_lw_01_l_sdk_ctrl_offset.m" "eyelid_lw_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "eyelid_lw_01_l_ctrl.matrixSum" "eyelid_lw_01_l_ctrl_posConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_lw_01_l_ctrl_posConstraint_mm.i[1]"
		;
connectAttr "eyelid_lw_01_l_ctrl_posConstraint_mm.o" "eyelid_lw_01_l_ctrl_posConstraint_dm.imat"
		;
connectAttr "eyelid_lw_01_l_ctrl.matrixSum" "eyelid_lw_01_l_ctrl_rotConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_lw_01_l_ctrl_rotConstraint_mm.i[1]"
		;
connectAttr "root_ctrl_preventShear_cm3.omat" "eyelid_lw_01_l_ctrl_rotConstraint_mm.i[2]"
		;
connectAttr "root_ctrl.s" "root_ctrl_preventShear_cm3.is";
connectAttr "eyelid_lw_01_l_ctrl_rotConstraint_mm.o" "eyelid_lw_01_l_ctrl_rotConstraint_dm.imat"
		;
connectAttr "eyelid_lw_01_l_ctrl.s" "multiplyDivide8.i1";
connectAttr "eyelid_lw_01_l_sdk_ctrl.s" "multiplyDivide8.i2";
connectAttr "multiplyDivide8.o" "multiplyDivide9.i1";
connectAttr "eyelid_main_l.s" "multiplyDivide9.i2";
connectAttr "eyelid_lw_02_l_ctrl.m" "eyelid_lw_02_l_ctrl_matrixSum.i[0]";
connectAttr "eyelid_lw_02_l_ctrl_dst.m" "eyelid_lw_02_l_ctrl_matrixSum.i[1]";
connectAttr "eyelid_lw_02_l_ctrl_offset.m" "eyelid_lw_02_l_ctrl_matrixSum.i[2]";
connectAttr "eyelid_lw_02_l_sdk_ctrl.m" "eyelid_lw_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "eyelid_lw_02_l_sdk_ctrl_dst.m" "eyelid_lw_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "eyelid_lw_02_l_sdk_ctrl_offset.m" "eyelid_lw_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "eyelid_lw_02_l_ctrl.matrixSum" "eyelid_lw_02_l_ctrl_posConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_lw_02_l_ctrl_posConstraint_mm.i[1]"
		;
connectAttr "eyelid_lw_02_l_ctrl_posConstraint_mm.o" "eyelid_lw_02_l_ctrl_posConstraint_dm.imat"
		;
connectAttr "eyelid_lw_02_l_ctrl.matrixSum" "eyelid_lw_02_l_ctrl_rotConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_lw_02_l_ctrl_rotConstraint_mm.i[1]"
		;
connectAttr "root_ctrl_preventShear_cm4.omat" "eyelid_lw_02_l_ctrl_rotConstraint_mm.i[2]"
		;
connectAttr "root_ctrl.s" "root_ctrl_preventShear_cm4.is";
connectAttr "eyelid_lw_02_l_ctrl_rotConstraint_mm.o" "eyelid_lw_02_l_ctrl_rotConstraint_dm.imat"
		;
connectAttr "eyelid_lw_02_l_ctrl.s" "multiplyDivide10.i1";
connectAttr "eyelid_lw_02_l_sdk_ctrl.s" "multiplyDivide10.i2";
connectAttr "multiplyDivide10.o" "multiplyDivide11.i1";
connectAttr "eyelid_main_l.s" "multiplyDivide11.i2";
connectAttr "eyelid_lw_03_l_ctrl.m" "eyelid_lw_03_l_ctrl_matrixSum.i[0]";
connectAttr "eyelid_lw_03_l_ctrl_dst.m" "eyelid_lw_03_l_ctrl_matrixSum.i[1]";
connectAttr "eyelid_lw_03_l_ctrl_offset.m" "eyelid_lw_03_l_ctrl_matrixSum.i[2]";
connectAttr "eyelid_lw_03_l_sdk_ctrl.m" "eyelid_lw_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "eyelid_lw_03_l_sdk_ctrl_dst.m" "eyelid_lw_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "eyelid_lw_03_l_sdk_ctrl_offset.m" "eyelid_lw_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "eyelid_lw_03_l_ctrl.matrixSum" "eyelid_lw_03_l_ctrl_posConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_lw_03_l_ctrl_posConstraint_mm.i[1]"
		;
connectAttr "eyelid_lw_03_l_ctrl_posConstraint_mm.o" "eyelid_lw_03_l_ctrl_posConstraint_dm.imat"
		;
connectAttr "eyelid_lw_03_l_ctrl.matrixSum" "eyelid_lw_03_l_ctrl_rotConstraint_mm.i[0]"
		;
connectAttr "eyelid_main_l.matrixSum" "eyelid_lw_03_l_ctrl_rotConstraint_mm.i[1]"
		;
connectAttr "root_ctrl_preventShear_cm5.omat" "eyelid_lw_03_l_ctrl_rotConstraint_mm.i[2]"
		;
connectAttr "root_ctrl.s" "root_ctrl_preventShear_cm5.is";
connectAttr "eyelid_lw_03_l_ctrl_rotConstraint_mm.o" "eyelid_lw_03_l_ctrl_rotConstraint_dm.imat"
		;
connectAttr "eyelid_lw_03_l_ctrl.s" "multiplyDivide12.i1";
connectAttr "eyelid_lw_03_l_sdk_ctrl.s" "multiplyDivide12.i2";
connectAttr "multiplyDivide12.o" "multiplyDivide13.i1";
connectAttr "eyelid_main_l.s" "multiplyDivide13.i2";
connectAttr "eulerToQuat1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "eulerToQuat2.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "multiplyDivide1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "eye_geoShape.iog.og[1]" ":initialShadingGroup.dsm" -na;
connectAttr "eyelid_geoShape.iog" ":initialShadingGroup.dsm" -na;
connectAttr "groupId32.msg" ":initialShadingGroup.gn" -na;
connectAttr "pPlane8ShapeHiddenFacesSet.msg" ":defaultHideFaceDataSet.dnsm" -na;
connectAttr "groupId34.msg" ":defaultLastHiddenSet.gn" -na;
connectAttr "eye_geoShape.iog.og[8]" ":defaultLastHiddenSet.dsm" -na;
// End of eye.ma
