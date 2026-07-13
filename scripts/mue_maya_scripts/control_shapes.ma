//Maya ASCII 2023 scene
//Name: control_shapes.ma
//Last modified: Mon, Jul 13, 2026 10:48:38 AM
//Codeset: 932
requires maya "2023";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "92F172A4-43EA-68C5-B39D-FAB936D56B05";
createNode transform -s -n "persp";
	rename -uid "FAA278FB-4B10-5A96-3EBD-66A9F9131695";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 8.0536662807407922 4.636050809547184 16.755640107593404 ;
	setAttr ".r" -type "double3" -14.138352782543624 -5015.0000000029113 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "FD148B2A-4541-6097-33D0-5299A840D0E4";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 19.761108550828851;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 0 0 -1 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "AC496252-4709-C1BF-FA48-26AB34440053";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.51452283091455586 1000.1 0.74443410360415896 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "D9A79FDB-42F4-61E1-8885-4E91FA078E69";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 7.4395466094506268;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "A163C0CB-4D39-EAD2-4F7A-7498C256132A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -0.94679071663591885 -0.15214194847265383 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "3513F996-4E5F-7C10-C0CF-7AAE5CD61062";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 13.486187333201986;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "683117C7-4F43-ECBC-AD46-52B7690A575D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1002122869322 -2.470073721614459 -2.6015336637630631 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "3F26604E-4FFD-5822-C81C-119FC28CD0D3";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 997.83189836078088;
	setAttr ".ow" 10.884848709332163;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 2.2683139261513023 2.2204460492503131e-16 0.39338227852778274 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode joint -n "sec_neg_z";
	rename -uid "77D89585-4FC7-34E1-3C3A-EA97B89CF36C";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1.2949913448673493 -4.0059342843254506e-32 0.31282565644233123 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -5.6000161363664454 0 ;
	setAttr ".radi" 0.54322592019516958;
createNode joint -n "joint2" -p "sec_neg_z";
	rename -uid "23AA1FA3-49B7-54CB-BBFB-A6A3B87B725E";
	setAttr ".t" -type "double3" 1.8357011237732792 0 1.9706458687096529e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.5431366271061062 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "hand_l" -p "|sec_neg_z|joint2";
	rename -uid "16C73A0D-4F4B-452B-386B-589D9D83DEE4";
	setAttr ".t" -type "double3" 1.5629443140745951 0 6.9388939039072284e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 7.9517144071073345 -13.908086341486944 -22.696958239514565 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "sec_neg_y";
	rename -uid "1B8EB169-4F3C-355C-D2A6-7B9319E84C8B";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.91681412696225995 -3.0531133177191805e-16 4.1697641035250639 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 90 -5.6000161363664507 0 ;
	setAttr ".radi" 0.54322592019516958;
createNode joint -n "joint2" -p "sec_neg_y";
	rename -uid "BB8326C4-4F1F-0BD8-18E7-F3850AD094A9";
	setAttr ".t" -type "double3" 1.8357011237732792 0 1.9706458687096529e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.5431366271061062 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "joint3" -p "|sec_neg_y|joint2";
	rename -uid "19A4E3D9-4DE8-AB02-D168-70A5A15273FA";
	setAttr ".t" -type "double3" 1.5629443140745947 8.8817841970012523e-16 6.5225602696727947e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 9.1431527634725569 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "sec_pos_y";
	rename -uid "68F92788-492E-125E-FE3F-9FB64E5FF92C";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1.1102196020375001 3.0531133177191805e-16 2.1972682011378257 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -90 -5.6000161363664507 0 ;
	setAttr ".radi" 0.54322592019516958;
createNode joint -n "joint2" -p "sec_pos_y";
	rename -uid "62797E73-4EFD-1692-9F4A-CD9B9EC03828";
	setAttr ".t" -type "double3" 1.8357011237732792 0 1.9706458687096529e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.5431366271061062 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "joint3" -p "|sec_pos_y|joint2";
	rename -uid "45BA9505-4DB5-74FB-F4B7-8698E3ED6967";
	setAttr ".t" -type "double3" 1.5629443140745947 4.4408920985006262e-16 6.6613381477509392e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 9.1431527634725569 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "sec_pos_z";
	rename -uid "D0BCFF5E-4049-546B-16F5-78AACE485A59";
	setAttr ".v" no;
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".t" -type "double3" 1.2156201983379344 -2.1381382311458067e-16 1.122312881331605 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 180 -5.600016136366448 0 ;
	setAttr ".radi" 0.54322592019516958;
createNode joint -n "joint2" -p "sec_pos_z";
	rename -uid "F5F36622-4F29-4BBE-9F22-31AF16C145BE";
	setAttr ".t" -type "double3" 1.8357011237732794 0 1.7763568394002505e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.5431366271061062 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode joint -n "joint3" -p "|sec_pos_z|joint2";
	rename -uid "7BB92712-4CDB-748A-2739-D2A2CFDAFCCE";
	setAttr ".t" -type "double3" 1.5629443140745949 0 8.8817841970012523e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 9.1431527634725569 0 ;
	setAttr ".radi" 0.52911780934868602;
createNode transform -n "pCube1";
	rename -uid "7EDB2449-40EE-9338-45E8-8AACBBA50AEA";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 4.6669156219042733 1.8036760961285214 -1.1083552236436844 ;
	setAttr ".r" -type "double3" 13.678990321544399 -28.285395831256661 0.86780831760563848 ;
createNode mesh -n "pCubeShape1" -p "pCube1";
	rename -uid "DA791634-40A7-8C82-2A17-2ABFDB556EA3";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
createNode transform -n "world_axis";
	rename -uid "3B3514D4-434B-B87A-DF35-96898595A0B0";
	setAttr ".v" no;
createNode transform -n "hand" -p "world_axis";
	rename -uid "1448CF98-47A5-D1B7-B988-AD8A8EA5CAAB";
createNode nurbsCurve -n "handShape" -p "hand";
	rename -uid "F37D03A4-4A2F-DCF4-9498-9D9C8B4C0B2F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 23 0 no 3
		24 -1.2405758504946296 0 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31 36 37 39
		 40 43 45.149999999999999 47.299999999999997
		24
		0.001847278019256539 -6.6764451064116773e-20 -0.46354653970410659
		0.46702407876579261 -1.4850809837685693e-19 -0.65616859992794274
		1.03749020424702 -1.8819800892887609e-19 -0.56011143069614766
		1.559924635747151 -2.6383064855494079e-19 -0.77097403919372365
		1.6257450822476682 -2.3917328370423515e-19 -0.62719018988754638
		1.1581864698435005 -1.6354064407817023e-19 -0.41308007137173952
		1.226394220180165 -1.4504819139468257e-19 -0.29885797882164311
		1.9073105983750331 -2.1300399806494374e-19 -0.40282681432171691
		1.9395677312064203 -1.7468021114671834e-19 -0.20309331703461306
		1.2586513530115524 -1.0672440447645699e-19 -0.099124481534539066
		1.2907828388585967 -8.0519680957161153e-20 0.040862759769117941
		1.9799775050149524 -1.2426003769703799e-19 0.058995632517583226
		1.9753458936427168 -8.1565815509578304e-20 0.26775556748234142
		1.2861512274863625 -3.7825458769701603e-20 0.24962269473387586
		1.2378541633213347 -5.2433013115162065e-21 0.39376500455264007
		1.8921279836816192 -5.8635462290882005e-21 0.61248877645339972
		1.829546750404256 3.6298660805514579e-20 0.79898458029905983
		1.1755173955306901 3.914915205913976e-20 0.59133081779435359
		0.80626242231643575 6.5033465996727287e-20 0.59368151553079285
		0.7970168792254686 8.8908943971762104e-20 0.70816831975611672
		1.1528917179704363 1.2365429369115728e-19 0.99996968770070715
		0.99685645029433867 1.7070883505049196e-19 1.1788890754169354
		0.52050238903013646 1.2425252417058012e-19 0.78855565489895763
		-0.018458419145553167 1.2008733904329945e-19 0.5853444983493844
		;
createNode transform -n "triangle" -p "world_axis";
	rename -uid "A5709FF9-43F6-5F02-5369-8CBA9951DDD4";
createNode nurbsCurve -n "triangleShape" -p "triangle";
	rename -uid "9B689C82-4817-A39C-6D20-138D5FA4A7A6";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 3 0 no 3
		4 0 1 2.0005554082040669 3.0011108164081337
		4
		0 -1 0
		0 1 0
		1.7333333492279053 0 0
		0 -1 0
		;
createNode transform -n "pole_vector" -p "world_axis";
	rename -uid "B9C71E1A-451D-05B2-5DEF-B5BE1BF3146B";
createNode nurbsCurve -n "pole_vectorShape" -p "pole_vector";
	rename -uid "7C546D85-4BAA-664C-B108-5AA1DB1C2956";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 20 0 no 3
		21 0 2.2360679774997898 4.4721359549995796 6.7082039324993694 8.9442719099991592
		 11.180339887498949 13.416407864998739 15.652475842498529 17.888543819998318 20.888543819998318
		 23.888543819998318 26.124611797498108 28.9530389222443 31.781466046990491 34.017534024490281
		 37.017534024490281 40.017534024490281 42.253602001990075 45.082029126736266 47.910456251482458
		 50.73888337622865
		21
		0 1 -2
		-0.66666666666666663 0.66666666666666663 -2
		-1 0 -2
		-0.66666666666666663 -0.66666666666666663 -2
		0 -1 -2
		0.66666666666666663 -0.66666666666666663 -2
		1 0 -2
		0.66666666666666663 0.66666666666666663 -2
		0 1 -2
		0 0 4.4408920985006262e-16
		0 -1 -2
		-0.66666666666666663 -0.66666666666666663 -2
		0 0 4.4408920985006262e-16
		0.66666666666666663 0.66666666666666663 -2
		1 0 -2
		0 0 4.4408920985006262e-16
		-1 0 -2
		-0.66666666666666663 0.66666666666666663 -2
		0 0 4.4408920985006262e-16
		0.66666666666666663 -0.66666666666666663 -2
		0 0 4.4408920985006262e-16
		;
createNode transform -n "ik_effector" -p "world_axis";
	rename -uid "ED3B1290-4C39-CCDC-A899-DA9FF27E3DF4";
createNode nurbsCurve -n "ik_effectorShape" -p "ik_effector";
	rename -uid "CF396197-4350-F0EC-1B12-7195EFF4452E";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 9;
	setAttr ".ls" 2;
	setAttr ".cc" -type "nurbsCurve" 
		1 71 0 no 3
		72 0 0.041666666666666664 0.083333333333333329 0.125 0.16666666666666666 0.20833333333333334
		 0.25 0.29166666666666669 0.33333333333333331 0.375 0.41666666666666669 0.45833333333333331
		 0.5 0.54166666666666663 0.58333333333333337 0.625 0.66666666666666663 0.70833333333333337
		 0.75 0.79166666666666663 0.83333333333333337 0.875 0.91666666666666663 0.95833333333333337
		 0.99583333333333335 1 1.0041666666666667 1.0416666666666667 1.0833333333333333 1.125
		 1.2083333333333333 1.25 1.2916666666666667 1.3333333333333333 1.375 1.4166666666666667
		 1.4583333333333333 1.5 1.5416666666666665 1.5833333333333335 1.625 1.6666666666666665
		 1.75 1.7916666666666665 1.8333333333333335 1.875 1.9166666666666665 1.9583333333333335
		 1.9958333333333333 2 2.0041666666666664 2.041666666666667 2.083333333333333 2.125
		 2.208333333333333 2.25 2.291666666666667 2.333333333333333 2.375 2.416666666666667
		 2.458333333333333 2.5 2.5416666666666665 2.5833333333333335 2.625 2.6666666666666665
		 2.75 2.7916666666666665 2.8333333333333335 2.875 2.9166666666666665 2.9583333333333335
		
		72
		0 0 0
		0 0 1
		0 -0.125 0.5
		0 0.125 0.5
		0 0.024999999999999967 0.95000000000000007
		0 0 1
		0 0 1
		0 0 1
		-0.125 0 0.5
		0.125 0 0.5
		0 0 1
		0 0 0.10000000000000031
		0 0 0
		0 0 -0.099999999999999645
		0 0 -1
		0 -0.125 -0.5
		0 0.125 -0.5
		0 0.024999999999999967 -0.95000000000000018
		0 0 -1
		0 0 -1
		0 0 -1
		-0.125 0 -0.5
		0.125 0 -0.5
		0 0 -1
		0 0 -0.099999999999999756
		0 0 0
		0.099999999999999464 0 0
		1 0 0
		0.5 -0.125 0
		0.5 0.125 0
		1 0 0
		1 0 0
		1 0 0
		0.5 0 0.125
		0.5 0 -0.125
		1 0 0
		0.10000000000000031 0 0
		0 0 0
		-0.099999999999999645 0 0
		-1 0 0
		-0.5 -0.125 0
		-0.5 0.125 0
		-1 0 0
		-1 0 0
		-1 0 0
		-0.5 0 0.125
		-0.5 0 -0.125
		-1 0 0
		-0.099999999999999756 0 0
		0 0 0
		0 -0.099999999999999464 0
		0 -1 0
		-0.125 -0.5 0
		0.125 -0.5 0
		0 -1 0
		0 -1 0
		0 -1 0
		0 -0.5 0.125
		0 -0.5 -0.125
		0 -1 0
		0 -0.10000000000000031 0
		0 0 0
		0 0.099999999999999645 0
		0 1 0
		-0.125 0.5 0
		0.125 0.5 0
		0 1 0
		0 1 0
		0 1 0
		0 0.5 0.125
		0 0.5 -0.125
		0 1 0
		;
createNode transform -n "null1";
	rename -uid "AB8B61F5-4266-ED00-E6A3-14BC31981C89";
	setAttr ".v" no;
createNode transform -n "cube" -p "null1";
	rename -uid "277FD7C3-47BD-9758-00AC-AD9C3CF898E6";
createNode nurbsCurve -n "cubeShape" -p "cube";
	rename -uid "09014E49-4B15-A4E7-1B90-4D925A2AC6EE";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-1 -1 -1
		1 -1 -1
		1 -1 1
		-1 -1 1
		-1 -1 -1
		-1 1 -1
		-1 1 1
		1 1 1
		1 1 -1
		-1 1 -1
		1 1 -1
		1 -1 -1
		1 -1 1
		1 1 1
		-1 1 1
		-1 -1 1
		;
createNode transform -n "cuboid_flat" -p "null1";
	rename -uid "98441A41-402C-EC00-B1E5-0B9FAAD7271B";
createNode nurbsCurve -n "cuboid_flatShape" -p "cuboid_flat";
	rename -uid "B001346C-48E9-2805-4ABD-1EAF34CB7170";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-4.4408920985006262e-16 -1 -1
		0.99999999999999956 -1 -1
		0.99999999999999956 -1 1
		-4.4408920985006262e-16 -1 1
		-4.4408920985006262e-16 -1 -1
		-4.4408920985006262e-16 1 -1
		-4.4408920985006262e-16 1 1
		0.99999999999999956 1 1
		0.99999999999999956 1 -1
		-4.4408920985006262e-16 1 -1
		0.99999999999999956 1 -1
		0.99999999999999956 -1 -1
		0.99999999999999956 -1 1
		0.99999999999999956 1 1
		-4.4408920985006262e-16 1 1
		-4.4408920985006262e-16 -1 1
		;
createNode transform -n "cuboid_tall" -p "null1";
	rename -uid "5A578D56-4234-0D97-9E48-71B89A454FE1";
createNode nurbsCurve -n "cuboid_tallShape" -p "cuboid_tall";
	rename -uid "695DAF38-496E-DDE0-AA6D-86AEF9A0A640";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -0.5 -0.5
		2 -0.5 -0.5
		2 -0.5 0.5
		0 -0.5 0.5
		0 -0.5 -0.5
		0 0.5 -0.5
		0 0.5 0.5
		2 0.5 0.5
		2 0.5 -0.5
		0 0.5 -0.5
		2 0.5 -0.5
		2 -0.5 -0.5
		2 -0.5 0.5
		2 0.5 0.5
		0 0.5 0.5
		0 -0.5 0.5
		;
createNode transform -n "octagon" -p "null1";
	rename -uid "E1DAF072-4E07-2230-28D0-4AA75C8EFE91";
createNode nurbsCurve -n "octagonShape" -p "octagon";
	rename -uid "E31D6FAE-446D-AA99-FD81-DB9EBAB38B40";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		4.4408920985006262e-16 0 -1
		3.1401849173675503e-16 0.70710678118654757 -0.70710678118654757
		2.7192621468937821e-32 1 -6.123233995736766e-17
		-3.1401849173675498e-16 0.70710678118654757 0.70710678118654746
		-4.4408920985006262e-16 1.2246467991473532e-16 1
		-3.1401849173675508e-16 -0.70710678118654746 0.70710678118654768
		-8.1577864406813458e-32 -1 1.8369701987210297e-16
		3.1401849173675493e-16 -0.70710678118654768 -0.70710678118654735
		4.4408920985006262e-16 0 -1
		;
createNode transform -n "bracketCross";
	rename -uid "3CBC6156-4963-8889-29B9-FFBB2EA65A02";
createNode nurbsCurve -n "bracketCrossShape" -p "bracketCross";
	rename -uid "CD64E338-42F0-8CE5-B3A3-A5B70D1D2068";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 22;
	setAttr ".cc" -type "nurbsCurve" 
		1 10 0 no 3
		11 0 2 4 6 8 9 10 12 14 16 18
		11
		0 0 -1
		2 0 -1
		2 0 1
		0 0 1
		2 0 1
		2 0 0
		2 1 0
		0 1 0
		2 1 0
		2 -1 0
		0 -1 0
		;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "657C7588-43A9-322D-B1D6-C8A8FB00AAFE";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "4046ACA8-4F69-AC5E-91AC-7ABE2C9D8BE1";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "1EF44B78-47A8-A338-FFFE-47BFB466DDB3";
createNode displayLayerManager -n "layerManager";
	rename -uid "6DC69BEC-4999-B8FD-89F8-97A2BCFF29C8";
createNode displayLayer -n "defaultLayer";
	rename -uid "948CD898-403B-3B8D-CBFB-FEB876C16854";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "6A35FA93-42E5-FEE1-B46B-6C83AAE1F4C5";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "6D479656-4CB8-4D6D-3B88-318A5D6CC063";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "881ADD03-4C93-1839-C990-BFA07DA71595";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "905195DB-4843-9F51-CF89-BDA383C811DB";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "C02F1422-4010-19A9-C395-7D87C8802A2E";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "2C65C36C-4B6D-8583-F935-8BA5E856CD58";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "17AD13F9-477C-88A1-0525-F5A844616B3D";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 530\n            -height 340\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 529\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 530\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1066\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 0\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
		+ "            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n"
		+ "            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n"
		+ "                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n"
		+ "                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n"
		+ "                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 1\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n"
		+ "                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n"
		+ "                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n"
		+ "                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n"
		+ "                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 1 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n"
		+ "                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n"
		+ "\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n"
		+ "                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n"
		+ "                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1066\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1066\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "C9C954EA-4A61-0FF2-BA4C-C8BDD1DF9211";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode controller -n "world_ctl_tag";
	rename -uid "BF5C4F69-480B-89AF-06BC-508AB525FFA5";
	setAttr ".cwsb" yes;
	setAttr -s 7 ".child";
createNode controller -n "global_C0_ctl_tag";
	rename -uid "20F59563-4B6B-1E77-0D8E-B3A63932C591";
	setAttr ".cwsb" yes;
createNode controller -n "local_C0_ctl_tag";
	rename -uid "9791EE6C-4A38-A644-BBB9-DBBCFEF5DE5C";
	setAttr ".cwsb" yes;
createNode controller -n "body_C0_ctl_tag";
	rename -uid "EC73FE3A-4DF4-B386-7520-B5AB36437360";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "spine_C0_ik0_ctl_tag";
	rename -uid "8E3723AA-47B6-5556-A2E1-219F90EECA3D";
	setAttr ".cwsb" yes;
	setAttr -s 2 ".child";
createNode controller -n "spine_C0_spinePosition_ctl_tag";
	rename -uid "854AEA84-4D77-18C2-90A5-38889A34AD97";
	setAttr ".cwsb" yes;
createNode controller -n "spine_C0_ik1_ctl_tag";
	rename -uid "AEBEE2A3-4614-40FE-C521-E5B8F0C14EEC";
	setAttr ".cwsb" yes;
createNode controller -n "spine_C0_tan0_ctl_tag";
	rename -uid "B1691D7B-45DA-085C-F3EA-87B84FC00591";
createNode controller -n "spine_C0_tan1_ctl_tag";
	rename -uid "DE0550BA-41BC-4D40-353A-44B0ABF3AFD2";
createNode controller -n "spine_C0_tan_ctl_tag";
	rename -uid "258E5420-47B0-C5F9-0D8E-71A506B09392";
createNode controller -n "spine_C0_fk0_ctl_tag";
	rename -uid "14CE14E1-4E7D-31EB-B910-4580FF37A897";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "spine_C0_fk1_ctl_tag";
	rename -uid "0B1A52D8-4A78-D5CB-0522-A48A208F7219";
	setAttr ".cwsb" yes;
createNode controller -n "spine_C0_fk2_ctl_tag";
	rename -uid "D195FA07-477C-5A80-39A7-01826D9AD55D";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "shoulder_L0_ctl_tag";
	rename -uid "261F0A7B-4EBD-7783-DF11-2A8C96CF1CFB";
	setAttr ".cwsb" yes;
createNode controller -n "shoulder_L0_orbit_ctl_tag";
	rename -uid "11A72C7D-4C75-E383-624E-80B0A58C9DAF";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "arm_L0_fk0_ctl_tag";
	rename -uid "61673618-42E6-80AD-57BD-E091340E2A76";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_fk1_ctl_tag";
	rename -uid "5DC91943-4026-6D10-4528-F2A9DAFA427D";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_fk2_ctl_tag";
	rename -uid "17850268-49D9-EAE5-4E58-13B446B5B22D";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_upv_ctl_tag";
	rename -uid "F7D99AFB-4076-2C34-A8A5-9CAEE3BDA941";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_ikcns_ctl_tag";
	rename -uid "93C316FE-4A18-7954-6862-6CB37F794135";
createNode controller -n "arm_L0_ik_ctl_tag";
	rename -uid "1F3C7ACA-4480-5343-1A1B-67B8421BBF9C";
	setAttr ".cwsb" yes;
createNode controller -n "arm_L0_ikRot_ctl_tag";
	rename -uid "2ABB8E8D-4A41-92C1-9EE9-CDAA7038F3E3";
createNode controller -n "arm_L0_mid_ctl_tag";
	rename -uid "49B54237-4582-1DEB-A4F2-4DAB431C85AB";
createNode controller -n "meta_L0_ctl_tag";
	rename -uid "3139E80E-4E86-4E92-76EC-E99619F5CBEE";
	setAttr ".cwsb" yes;
	setAttr -s 5 ".child";
createNode controller -n "finger_L3_fk0_ctl_tag";
	rename -uid "1D442C4C-4A4F-7CD9-B2ED-54BE75621078";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L3_fk1_ctl_tag";
	rename -uid "E672AE09-434C-7EDD-42B2-3889C632FD3D";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L3_fk2_ctl_tag";
	rename -uid "8F6F78D0-4DD9-9D60-8703-B7B5589973B8";
createNode controller -n "finger_L2_fk0_ctl_tag";
	rename -uid "FD88F693-4E76-3584-B9F0-84A76EB40700";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L2_fk1_ctl_tag";
	rename -uid "70078A6A-4DE2-7B39-8161-7E976FB3CC20";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L2_fk2_ctl_tag";
	rename -uid "51E1B25E-45D1-B1B9-3961-75A0C8A92687";
createNode controller -n "finger_L1_fk0_ctl_tag";
	rename -uid "93CD4B3E-47B4-949B-0CDE-F48B5E4E1BF5";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L1_fk1_ctl_tag";
	rename -uid "16F543D7-4B17-2ED0-D231-97BA9B2B75AF";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L1_fk2_ctl_tag";
	rename -uid "1C20E78E-4B03-4844-ACEC-1FB328CC032F";
createNode controller -n "finger_L0_fk0_ctl_tag";
	rename -uid "297D5950-4459-CB6A-D2C2-67886DB45BA0";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L0_fk1_ctl_tag";
	rename -uid "29FFB145-4CD4-DB0E-027B-04B54F965D59";
	setAttr ".cwsb" yes;
createNode controller -n "finger_L0_fk2_ctl_tag";
	rename -uid "6DDACBB2-4CD4-60DE-FE03-DD8312D6025C";
createNode controller -n "thumbRoll_L0_ctl_tag";
	rename -uid "235B7395-49FE-34E3-3EEB-FF9D29F84F81";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_L0_fk0_ctl_tag";
	rename -uid "F692A11C-4905-94AA-BD1C-9F94C19D0B26";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_L0_fk1_ctl_tag";
	rename -uid "81B77329-4007-19D6-7C77-85A543C5C944";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_L0_fk2_ctl_tag";
	rename -uid "117EBA37-44FC-B5A8-427E-CEAC32E2A7F5";
createNode controller -n "neck_C0_ik_ctl_tag";
	rename -uid "3E47CED0-420B-81E5-004A-72929EAB0979";
createNode controller -n "neck_C0_fk0_ctl_tag";
	rename -uid "3026C27B-4E2D-34CE-B1EE-81B306BD3FFD";
	setAttr ".cwsb" yes;
createNode controller -n "neck_C0_fk1_ctl_tag";
	rename -uid "4453CEFF-45A4-D80E-133A-8C8D91FE2B95";
	setAttr ".cwsb" yes;
createNode controller -n "neck_C0_head_ctl_tag";
	rename -uid "5705222D-4A4A-5EAE-F316-0BAA553D6225";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "mouth_C0_jaw_ctl_tag";
	rename -uid "DE6FE141-4310-1257-0F26-5F89B72B869A";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "mouth_C0_lipup_ctl_tag";
	rename -uid "18764E34-47DA-B8C4-1A2D-F9A6C2ADB62B";
	setAttr ".cwsb" yes;
createNode controller -n "mouth_C0_liplow_ctl_tag";
	rename -uid "6ABC8E92-462D-EE1A-0559-28A78B043C2B";
	setAttr ".cwsb" yes;
createNode controller -n "mouth_C0_teethup_ctl_tag";
	rename -uid "18519F15-417C-63CC-C9F1-6FA2719B085E";
createNode controller -n "mouth_C0_teethlow_ctl_tag";
	rename -uid "702F1CF9-4270-B40B-B32B-89A76EA077AF";
createNode controller -n "tongue_C0_fk0_ctl_tag";
	rename -uid "08657220-4DF2-307E-DD57-8582BEC71644";
	setAttr ".cwsb" yes;
createNode controller -n "tongue_C0_fk1_ctl_tag";
	rename -uid "D864C83F-414B-3F9C-82B5-619E0C80D54C";
	setAttr ".cwsb" yes;
createNode controller -n "tongue_C0_fk2_ctl_tag";
	rename -uid "DB95F014-4C80-673C-C7FA-9C8F77EDB5CE";
	setAttr ".cwsb" yes;
createNode controller -n "tongue_C0_fk3_ctl_tag";
	rename -uid "C5D461BC-43A6-9CAF-7C63-80BC0892841D";
createNode controller -n "eyeslook_C0_ctl_tag";
	rename -uid "FB77AD22-4784-1959-F55A-9F8716585319";
createNode controller -n "eye_R0_Over_ctl_tag";
	rename -uid "0B8E4D44-4398-A394-44D1-16A5B256C6C2";
	setAttr ".cwsb" yes;
createNode controller -n "eye_R0_fk_ctl_tag";
	rename -uid "1DA8F1F8-4D74-9EBC-364F-AABA59878EC0";
	setAttr ".cwsb" yes;
createNode controller -n "eye_R0_ik_ctl_tag";
	rename -uid "0C3A3C92-4B49-FF45-475E-32AD301A89A1";
createNode controller -n "eye_L0_Over_ctl_tag";
	rename -uid "6DDC9488-4FDD-2803-D6DE-31AA1F609CF4";
	setAttr ".cwsb" yes;
createNode controller -n "eye_L0_fk_ctl_tag";
	rename -uid "BBC19E61-4463-5C68-EE0D-06B03A9B4CBB";
	setAttr ".cwsb" yes;
createNode controller -n "eye_L0_ik_ctl_tag";
	rename -uid "DDB2D7C6-4488-E096-464A-66A5FA9E69C7";
createNode controller -n "shoulder_R0_ctl_tag";
	rename -uid "87549819-4670-C4B3-826C-64ACAA97F5B2";
	setAttr ".cwsb" yes;
createNode controller -n "shoulder_R0_orbit_ctl_tag";
	rename -uid "BFE65513-43B2-08D4-FBF9-FD94BB9B7C03";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "arm_R0_fk0_ctl_tag";
	rename -uid "39C6C05C-498A-85FE-DEF3-05A33E92B3AD";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_fk1_ctl_tag";
	rename -uid "A28ABC46-45DF-31BF-FC22-909DC832DFD4";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_fk2_ctl_tag";
	rename -uid "6AA3B668-4D1C-B96F-E33E-D4A0936D3791";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_upv_ctl_tag";
	rename -uid "2BD8925C-4C44-43DF-74F9-DA8FA80C828B";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_ikcns_ctl_tag";
	rename -uid "9B576076-44BE-0CC9-9F48-B19637933AC2";
createNode controller -n "arm_R0_ik_ctl_tag";
	rename -uid "CC9542DE-44DF-5CE7-218C-F7A7C1C0B7A4";
	setAttr ".cwsb" yes;
createNode controller -n "arm_R0_ikRot_ctl_tag";
	rename -uid "5F9654FA-4C08-5F6E-D7D6-2AB652F568E6";
createNode controller -n "arm_R0_mid_ctl_tag";
	rename -uid "F5D35C6B-4557-15E6-BFC3-7984FF1245C3";
createNode controller -n "meta_R0_ctl_tag";
	rename -uid "AF84107F-4A15-42BD-92F2-BC8A374347C4";
	setAttr ".cwsb" yes;
	setAttr -s 5 ".child";
createNode controller -n "finger_R3_fk0_ctl_tag";
	rename -uid "2B44F38D-43D5-AFA2-A155-F78F82B9CAB8";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R3_fk1_ctl_tag";
	rename -uid "5A9CF4D8-479C-846E-3157-78BAA53F0F9B";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R3_fk2_ctl_tag";
	rename -uid "3938E5D6-4B58-25DC-CF95-E9B0E8EFB698";
createNode controller -n "finger_R2_fk0_ctl_tag";
	rename -uid "3A4C12B1-46F0-4E3E-CB66-BEA57076637A";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R2_fk1_ctl_tag";
	rename -uid "DD0245B4-42C2-DD43-6FE7-219DCFAD28A6";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R2_fk2_ctl_tag";
	rename -uid "21500CBF-4053-637C-912F-32B7D17025FB";
createNode controller -n "finger_R1_fk0_ctl_tag";
	rename -uid "DC9FE08C-42CC-0CC9-9283-3FB0F218594A";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R1_fk1_ctl_tag";
	rename -uid "9090A77A-426C-9A5D-7026-7EB2CE00D8D2";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R1_fk2_ctl_tag";
	rename -uid "367FDD37-4D7F-F7F0-AD06-538C9FBED568";
createNode controller -n "finger_R0_fk0_ctl_tag";
	rename -uid "5A6061E9-445A-03B1-26F4-8BB01F911BD6";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R0_fk1_ctl_tag";
	rename -uid "7CE11B5F-45BC-1552-94FC-918F521CA2F1";
	setAttr ".cwsb" yes;
createNode controller -n "finger_R0_fk2_ctl_tag";
	rename -uid "DF809F72-4438-143B-F0C7-F6B5D2B80782";
createNode controller -n "thumbRoll_R0_ctl_tag";
	rename -uid "8DD83677-4A70-8E51-27EF-1FA133AAD34A";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_R0_fk0_ctl_tag";
	rename -uid "E2D9812E-440C-B3D3-CB06-64A1A26BCF31";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_R0_fk1_ctl_tag";
	rename -uid "244B570D-43D9-89BA-16C9-F0AF20C14A15";
	setAttr ".cwsb" yes;
createNode controller -n "thumb_R0_fk2_ctl_tag";
	rename -uid "34E75DAC-4F03-B51B-FD43-D190DC93AF23";
createNode controller -n "leg_L0_root_ctl_tag";
	rename -uid "6A795F27-4436-97D9-3672-75A86DA5F8DF";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "leg_L0_fk0_ctl_tag";
	rename -uid "9FE4B865-4141-F9F9-D248-AC9B470F9558";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_fk1_ctl_tag";
	rename -uid "8CC189EC-4FBC-99A3-8E0B-688893B8765E";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_fk2_ctl_tag";
	rename -uid "74F54A2F-48EB-9B1C-A0DE-A48417CFC70C";
createNode controller -n "leg_L0_ikcns_ctl_tag";
	rename -uid "5E6FF5C9-4227-BB63-0247-F4A3EB1D1D8C";
createNode controller -n "leg_L0_ik_ctl_tag";
	rename -uid "4A2985C1-430B-5901-6885-FE807393FEA7";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_upv_ctl_tag";
	rename -uid "2442823D-4C09-A569-E01C-AD95BC22D36B";
	setAttr ".cwsb" yes;
createNode controller -n "leg_L0_mid_ctl_tag";
	rename -uid "A78A4FDD-430F-A375-8562-979336AD57DB";
createNode controller -n "foot_L0_heel_ctl_tag";
	rename -uid "01BF7105-4B33-EEDF-6A38-2EB104D42EFF";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_tip_ctl_tag";
	rename -uid "C36F44E7-4F93-CF22-1E09-CB9B85072C36";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "foot_L0_roll_ctl_tag";
	rename -uid "FE1012CD-4359-5A76-402A-E7B6CF5F2918";
createNode controller -n "foot_L0_bk0_ctl_tag";
	rename -uid "3CB2DD02-4CF0-374E-D639-11BF50E66220";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_bk1_ctl_tag";
	rename -uid "0FCB54FD-4993-A701-EA10-CF99116C6B7D";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_bk2_ctl_tag";
	rename -uid "7978F443-471E-AD82-99B4-B1A4FD647FC0";
createNode controller -n "foot_L0_fk0_ctl_tag";
	rename -uid "4C24108B-4D6A-02DE-8E9F-1CBCEB7D640B";
	setAttr ".cwsb" yes;
createNode controller -n "foot_L0_fk1_ctl_tag";
	rename -uid "1DC6E21D-4B30-C544-3319-C3AB6B326861";
createNode controller -n "leg_R0_root_ctl_tag";
	rename -uid "5D9EBB97-40AD-1F83-0C46-40BA3E96807A";
	setAttr ".cwsb" yes;
	setAttr -s 4 ".child";
createNode controller -n "leg_R0_fk0_ctl_tag";
	rename -uid "08B76B5E-4BB0-20CB-B929-8199DAEF4749";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_fk1_ctl_tag";
	rename -uid "37B26978-4EDC-4F8F-B16F-249282C62F03";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_fk2_ctl_tag";
	rename -uid "5AF139B9-4304-BAC2-75A9-ED861BB0A050";
createNode controller -n "leg_R0_ikcns_ctl_tag";
	rename -uid "54436236-4189-8B2A-E2BC-5EB0C32DD7B6";
createNode controller -n "leg_R0_ik_ctl_tag";
	rename -uid "0ECCC549-4DE7-0753-82FE-D6A3DC4BAE1F";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_upv_ctl_tag";
	rename -uid "1E2FA3BE-4937-848E-3BDB-39BCB3BA805C";
	setAttr ".cwsb" yes;
createNode controller -n "leg_R0_mid_ctl_tag";
	rename -uid "94978D22-412C-3EB0-7252-6E91ED6A889B";
createNode controller -n "foot_R0_heel_ctl_tag";
	rename -uid "B54F49FC-4BB3-8933-A716-B59F45401E57";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_tip_ctl_tag";
	rename -uid "A1F7A2BF-491E-A3CF-68B0-A99B74C8CDF4";
	setAttr ".cwsb" yes;
	setAttr -s 3 ".child";
createNode controller -n "foot_R0_roll_ctl_tag";
	rename -uid "A90E7F9D-4F6B-B37A-7752-40BFA9948305";
createNode controller -n "foot_R0_bk0_ctl_tag";
	rename -uid "B804E53C-4FDE-DC5B-91CC-55B90398CDA7";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_bk1_ctl_tag";
	rename -uid "A711B3B9-4F50-F569-EB89-009A55D9FF2C";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_bk2_ctl_tag";
	rename -uid "92301B44-4B78-2E8A-2DF5-D1A2E9FB421E";
createNode controller -n "foot_R0_fk0_ctl_tag";
	rename -uid "AF058200-42AE-4105-7119-6BA351632E2D";
	setAttr ".cwsb" yes;
createNode controller -n "foot_R0_fk1_ctl_tag";
	rename -uid "607AA6A9-42E3-8AE7-8B43-83AD01E1F683";
createNode controller -n "legUI_L0_ctl_tag";
	rename -uid "5AA6C164-4759-B6C8-5044-7D8DA3E0D89A";
createNode controller -n "armUI_L0_ctl_tag";
	rename -uid "C9FB285B-41AE-6789-4089-1E89DC0B2DCA";
createNode controller -n "spineUI_C0_ctl_tag";
	rename -uid "29DDE34A-4A82-8988-393B-89B09C0FC39F";
createNode controller -n "faceUI_C0_ctl_tag";
	rename -uid "4B39C5F2-4940-A916-A0CC-ECAFB2E40539";
createNode controller -n "legUI_R0_ctl_tag";
	rename -uid "D1DD982C-434C-CA9E-9C3D-268F070B18C6";
createNode controller -n "armUI_R0_ctl_tag";
	rename -uid "0F6E379F-4201-5782-D25C-588ED2653B39";
createNode polyCube -n "polyCube1";
	rename -uid "DBEF666E-476A-696D-01CB-9C96B4091416";
	setAttr ".cuv" 4;
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "A76D9360-49D5-ADAA-D7D7-6181A98DAC4F";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" -781.49460278457843 -502.97617048971324 ;
	setAttr ".tgi[0].vh" -type "double2" 782.68507892774949 502.97617048971324 ;
select -ne :time1;
	setAttr -av -k on ".cch";
	setAttr -av -k on ".fzn";
	setAttr -av -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr ".o" 1.25;
	setAttr -av ".unw" 1.25;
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
	setAttr -av -cb on ".ren" -type "string" "arnold";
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
connectAttr "sec_neg_z.s" "|sec_neg_z|joint2.is";
connectAttr "|sec_neg_z|joint2.s" "hand_l.is";
connectAttr "sec_neg_y.s" "|sec_neg_y|joint2.is";
connectAttr "|sec_neg_y|joint2.s" "|sec_neg_y|joint2|joint3.is";
connectAttr "sec_pos_y.s" "|sec_pos_y|joint2.is";
connectAttr "|sec_pos_y|joint2.s" "|sec_pos_y|joint2|joint3.is";
connectAttr "sec_pos_z.s" "|sec_pos_z|joint2.is";
connectAttr "|sec_pos_z|joint2.s" "|sec_pos_z|joint2|joint3.is";
connectAttr "polyCube1.out" "pCubeShape1.i";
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
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pCubeShape1.iog" ":initialShadingGroup.dsm" -na;
// End of control_shapes.ma
