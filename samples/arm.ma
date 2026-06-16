//Maya ASCII 2023 scene
//Name: arm.ma
//Last modified: Wed, Jun 17, 2026 01:27:59 AM
//Codeset: 932
requires maya "2023";
requires -nodeType "math_Multiply" "mayaMathNodes" "1.6.0";
requires -nodeType "mue_choiceTransform" -nodeType "mue_ikTwoBone" "mue_for_maya" "1.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "A01349BB-447D-1292-3D3C-CEB55AA8780F";
createNode transform -s -n "persp";
	rename -uid "34188A56-4FD4-48DE-CFB6-6D9364A02D1B";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 148.92514332919112 83.715194316100892 75.463211018460598 ;
	setAttr ".r" -type "double3" -39.338352729642878 40.600000000000698 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "F7729307-4048-34AC-40AE-AF83EFF0BF33";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 182.2412243896091;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 0 -4.9303806576313238e-31 5.3290705182007514e-15 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "FE33DE87-493C-7C67-B90A-319E1E7CBBEF";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "5C5B1EED-4A64-96AF-1BCB-FAAB2C88CA5D";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
createNode transform -s -n "front";
	rename -uid "4E42B331-4EAA-1A6E-10F6-43A5E6548E78";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "20538AA2-4661-E213-04C7-F29E70B00C40";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "55002ABB-4F24-52FA-6AA1-00BE81F862DA";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "9769DDA6-400C-64F7-806E-F0A99A6BE0F0";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode transform -n "target_pv";
	rename -uid "308C08C0-4AD5-5C4D-4544-948C0E562B7B";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 59.490313456243044 16.939480872403507 38.8224782350689 ;
createNode locator -n "target_pvShape" -p "target_pv";
	rename -uid "BCAF567D-405A-9AB2-8285-B28D49A21E25";
	setAttr -k off ".v";
createNode transform -n "root";
	rename -uid "DF38DAB1-46C6-BE4E-EE54-3FBE26CA72F4";
createNode joint -n "parent_target" -p "root";
	rename -uid "54D75141-4BB0-BBB7-99C4-C995B83DC2D9";
	setAttr ".t" -type "double3" 5.881584248826579 7.9957684272759488 -8.2007790413722432 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "upperarm_fwd_l" -p "parent_target";
	rename -uid "C999A349-46F1-6D10-0DE5-E489726F6A00";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -33.548502053883773 0 ;
	setAttr ".radi" 1.6846268727611453;
createNode joint -n "lowerarm_fwd_l" -p "upperarm_fwd_l";
	rename -uid "AC0D278F-404C-58C0-B418-76BFD4E1CD92";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 51.390660770480061 0 ;
	setAttr ".radi" 1.2792279006941119;
createNode joint -n "hand_fwd_l" -p "lowerarm_fwd_l";
	rename -uid "501B574A-4CC8-C044-FD89-9E80AE0EF4F8";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 2;
createNode joint -n "joint1" -p "hand_fwd_l";
	rename -uid "E5BA831F-48CA-406F-4406-85B549017F65";
	setAttr ".t" -type "double3" 10.990023913660053 -1.4210854715202004e-14 16.9923744813991 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 263.27841333914893 0 ;
createNode transform -n "pCone3" -p "hand_fwd_l";
	rename -uid "898F8E48-4683-1467-E7C5-11A3384A2B8B";
	setAttr ".s" -type "double3" 7.9809633975566934 7.9809633975566934 7.9809633975566934 ;
createNode mesh -n "pConeShape3" -p "pCone3";
	rename -uid "D6C1B7D7-49C2-CFF3-C9DB-2EBA96B54FD0";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 2 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[1].gtagnm" -type "string" "sides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[1:20]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 42 ".uvst[0].uvsp[0:41]" -type "float2" 0.7377643 0.1727457
		 0.70225441 0.1030536 0.64694643 0.04774563 0.5772543 0.012235746 0.5 -1.1920929e-07
		 0.4227457 0.012235761 0.35305363 0.047745675 0.2977457 0.10305364 0.26223582 0.17274573
		 0.24999994 0.25 0.26223582 0.32725427 0.2977457 0.39694634 0.35305366 0.4522543 0.42274573
		 0.48776418 0.5 0.5 0.57725424 0.48776415 0.64694631 0.45225427 0.70225424 0.39694631
		 0.73776412 0.32725424 0.75 0.25 0.25 0.5 0.27500001 0.5 0.30000001 0.5 0.32500002
		 0.5 0.35000002 0.5 0.37500003 0.5 0.40000004 0.5 0.42500004 0.5 0.45000005 0.5 0.47500005
		 0.5 0.50000006 0.5 0.52500004 0.5 0.55000001 0.5 0.57499999 0.5 0.59999996 0.5 0.62499994
		 0.5 0.64999992 0.5 0.67499989 0.5 0.69999987 0.5 0.72499985 0.5 0.74999982 0.5 0.5
		 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 21 ".vt[0:20]"  0.95105714 -1 -0.30901718 0.80901754 -1 -0.5877856
		 0.5877856 -1 -0.80901748 0.30901715 -1 -0.95105702 0 -1 -1.000000476837 -0.30901715 -1 -0.95105696
		 -0.58778548 -1 -0.8090173 -0.80901724 -1 -0.58778542 -0.95105678 -1 -0.30901706 -1.000000238419 -1 0
		 -0.95105678 -1 0.30901706 -0.80901718 -1 0.58778536 -0.58778536 -1 0.80901712 -0.30901706 -1 0.95105666
		 -2.9802322e-08 -1 1.000000119209 0.30901697 -1 0.9510566 0.58778524 -1 0.80901706
		 0.809017 -1 0.5877853 0.95105654 -1 0.309017 1 -1 0 0 1 0;
	setAttr -s 40 ".ed[0:39]"  0 1 0 1 2 0 2 3 0 3 4 0 4 5 0 5 6 0 6 7 0
		 7 8 0 8 9 0 9 10 0 10 11 0 11 12 0 12 13 0 13 14 0 14 15 0 15 16 0 16 17 0 17 18 0
		 18 19 0 19 0 0 0 20 1 1 20 1 2 20 1 3 20 1 4 20 1 5 20 1 6 20 1 7 20 1 8 20 1 9 20 1
		 10 20 1 11 20 1 12 20 1 13 20 1 14 20 1 15 20 1 16 20 1 17 20 1 18 20 1 19 20 1;
	setAttr -s 21 -ch 80 ".fc[0:20]" -type "polyFaces" 
		f 20 -20 -19 -18 -17 -16 -15 -14 -13 -12 -11 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
		mu 0 20 0 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1
		f 3 0 21 -21
		mu 0 3 20 21 41
		f 3 1 22 -22
		mu 0 3 21 22 41
		f 3 2 23 -23
		mu 0 3 22 23 41
		f 3 3 24 -24
		mu 0 3 23 24 41
		f 3 4 25 -25
		mu 0 3 24 25 41
		f 3 5 26 -26
		mu 0 3 25 26 41
		f 3 6 27 -27
		mu 0 3 26 27 41
		f 3 7 28 -28
		mu 0 3 27 28 41
		f 3 8 29 -29
		mu 0 3 28 29 41
		f 3 9 30 -30
		mu 0 3 29 30 41
		f 3 10 31 -31
		mu 0 3 30 31 41
		f 3 11 32 -32
		mu 0 3 31 32 41
		f 3 12 33 -33
		mu 0 3 32 33 41
		f 3 13 34 -34
		mu 0 3 33 34 41
		f 3 14 35 -35
		mu 0 3 34 35 41
		f 3 15 36 -36
		mu 0 3 35 36 41
		f 3 16 37 -37
		mu 0 3 36 37 41
		f 3 17 38 -38
		mu 0 3 37 38 41
		f 3 18 39 -39
		mu 0 3 38 39 41
		f 3 19 20 -40
		mu 0 3 39 40 41;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pCone2" -p "lowerarm_fwd_l";
	rename -uid "3E36412F-4ADE-F1FE-3AF7-9BB435EA2B42";
	setAttr ".s" -type "double3" 7.9809633975566934 7.9809633975566934 7.9809633975566934 ;
createNode mesh -n "pConeShape2" -p "pCone2";
	rename -uid "735FE014-4555-E125-13BC-6D8B3E8952F1";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 2 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[1].gtagnm" -type "string" "sides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[1:20]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 42 ".uvst[0].uvsp[0:41]" -type "float2" 0.7377643 0.1727457
		 0.70225441 0.1030536 0.64694643 0.04774563 0.5772543 0.012235746 0.5 -1.1920929e-07
		 0.4227457 0.012235761 0.35305363 0.047745675 0.2977457 0.10305364 0.26223582 0.17274573
		 0.24999994 0.25 0.26223582 0.32725427 0.2977457 0.39694634 0.35305366 0.4522543 0.42274573
		 0.48776418 0.5 0.5 0.57725424 0.48776415 0.64694631 0.45225427 0.70225424 0.39694631
		 0.73776412 0.32725424 0.75 0.25 0.25 0.5 0.27500001 0.5 0.30000001 0.5 0.32500002
		 0.5 0.35000002 0.5 0.37500003 0.5 0.40000004 0.5 0.42500004 0.5 0.45000005 0.5 0.47500005
		 0.5 0.50000006 0.5 0.52500004 0.5 0.55000001 0.5 0.57499999 0.5 0.59999996 0.5 0.62499994
		 0.5 0.64999992 0.5 0.67499989 0.5 0.69999987 0.5 0.72499985 0.5 0.74999982 0.5 0.5
		 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 21 ".vt[0:20]"  0.95105714 -1 -0.30901718 0.80901754 -1 -0.5877856
		 0.5877856 -1 -0.80901748 0.30901715 -1 -0.95105702 0 -1 -1.000000476837 -0.30901715 -1 -0.95105696
		 -0.58778548 -1 -0.8090173 -0.80901724 -1 -0.58778542 -0.95105678 -1 -0.30901706 -1.000000238419 -1 0
		 -0.95105678 -1 0.30901706 -0.80901718 -1 0.58778536 -0.58778536 -1 0.80901712 -0.30901706 -1 0.95105666
		 -2.9802322e-08 -1 1.000000119209 0.30901697 -1 0.9510566 0.58778524 -1 0.80901706
		 0.809017 -1 0.5877853 0.95105654 -1 0.309017 1 -1 0 0 1 0;
	setAttr -s 40 ".ed[0:39]"  0 1 0 1 2 0 2 3 0 3 4 0 4 5 0 5 6 0 6 7 0
		 7 8 0 8 9 0 9 10 0 10 11 0 11 12 0 12 13 0 13 14 0 14 15 0 15 16 0 16 17 0 17 18 0
		 18 19 0 19 0 0 0 20 1 1 20 1 2 20 1 3 20 1 4 20 1 5 20 1 6 20 1 7 20 1 8 20 1 9 20 1
		 10 20 1 11 20 1 12 20 1 13 20 1 14 20 1 15 20 1 16 20 1 17 20 1 18 20 1 19 20 1;
	setAttr -s 21 -ch 80 ".fc[0:20]" -type "polyFaces" 
		f 20 -20 -19 -18 -17 -16 -15 -14 -13 -12 -11 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
		mu 0 20 0 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1
		f 3 0 21 -21
		mu 0 3 20 21 41
		f 3 1 22 -22
		mu 0 3 21 22 41
		f 3 2 23 -23
		mu 0 3 22 23 41
		f 3 3 24 -24
		mu 0 3 23 24 41
		f 3 4 25 -25
		mu 0 3 24 25 41
		f 3 5 26 -26
		mu 0 3 25 26 41
		f 3 6 27 -27
		mu 0 3 26 27 41
		f 3 7 28 -28
		mu 0 3 27 28 41
		f 3 8 29 -29
		mu 0 3 28 29 41
		f 3 9 30 -30
		mu 0 3 29 30 41
		f 3 10 31 -31
		mu 0 3 30 31 41
		f 3 11 32 -32
		mu 0 3 31 32 41
		f 3 12 33 -33
		mu 0 3 32 33 41
		f 3 13 34 -34
		mu 0 3 33 34 41
		f 3 14 35 -35
		mu 0 3 34 35 41
		f 3 15 36 -36
		mu 0 3 35 36 41
		f 3 16 37 -37
		mu 0 3 36 37 41
		f 3 17 38 -38
		mu 0 3 37 38 41
		f 3 18 39 -39
		mu 0 3 38 39 41
		f 3 19 20 -40
		mu 0 3 39 40 41;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pCone1" -p "upperarm_fwd_l";
	rename -uid "F01691A3-4A3E-F768-BB83-0DBF5D18196E";
	setAttr ".r" -type "double3" 0 0 -1.694767225371753e-30 ;
	setAttr ".s" -type "double3" 7.9809633975566934 7.9809633975566934 7.9809633975566934 ;
createNode mesh -n "pConeShape1" -p "pCone1";
	rename -uid "7AC12644-4D6F-47B5-B1DA-3281FBF05633";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
createNode transform -n "root_ctrl";
	rename -uid "DF50DDDA-4562-D81C-1239-8BBE4020B7CD";
createNode nurbsCurve -n "root_ctrlShape" -p "root_ctrl";
	rename -uid "E7BE34DA-4FDA-0C4A-F80C-A3B702AC0CB2";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 8 2 no 3
		13 -2 -1 0 1 2 3 4 5 6 7 8 9 10
		11
		13.955633151599308 8.545360734590393e-16 -13.95563315159931
		1.208496504622824e-15 1.208496504622824e-15 -19.736245674495315
		-13.955633151599308 8.545360734590391e-16 -13.955633151599306
		-19.736245674495322 6.2648672204137939e-32 -1.0231304609256546e-15
		-13.955633151599308 -8.545360734590391e-16 13.955633151599308
		-1.9769932274506753e-15 -1.2084965046228249e-15 19.736245674495326
		13.955633151599308 -8.545360734590391e-16 13.955633151599306
		19.736245674495322 -1.6480224164209437e-31 2.6914248542001844e-15
		13.955633151599308 8.545360734590393e-16 -13.95563315159931
		1.208496504622824e-15 1.208496504622824e-15 -19.736245674495315
		-13.955633151599308 8.545360734590391e-16 -13.955633151599306
		;
createNode joint -n "parent_ctrl_offset" -p "root_ctrl";
	rename -uid "53B7300B-422E-54C6-0206-F29318482109";
	setAttr ".t" -type "double3" 5.881584248826579 7.9957684272759488 -8.2007790413722432 ;
	setAttr ".ds" 2;
createNode joint -n "parent_ctrl_dst" -p "parent_ctrl_offset";
	rename -uid "2B225E31-4699-9D5D-F721-E99B0E85590E";
	setAttr ".ds" 2;
createNode transform -n "parent_ctrl" -p "parent_ctrl_dst";
	rename -uid "6F239A17-4E2C-67A0-FAA7-04A701F1DBE8";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "parent_ctrlShape" -p "parent_ctrl";
	rename -uid "AAF27F3B-47DC-D763-A72B-26BBE82AD26F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-1.1647170855950757e-14 -7.2014536466316637 3.6414240993689568
		-1.1647170855950772e-14 -7.2014536466316521 -2.7805518899023398
		-1.1647170855950772e-14 7.549705868446505e-15 -5.9915398845379757
		-1.1647170855950772e-14 7.2014536466316734 -2.7805518899023389
		-1.1647170855950764e-14 7.2014536466316654 3.6414240993689484
		-1.1647170855950757e-14 7.8516941031843605e-15 6.8524120940046087
		-1.1647170855950757e-14 -7.2014536466316637 3.6414240993689568
		;
createNode joint -n "upperarm_fwd_l_fk_ctrl_offset" -p "parent_ctrl";
	rename -uid "D11D6855-4EA1-E2F9-75B1-0A88A46CEEA3";
	setAttr ".t" -type "double3" 17.804508188259597 8.9437124451275736 -14.617885587191395 ;
	setAttr ".jo" -type "double3" -180 -33.548502053883773 -4.2369180634293825e-31 ;
	setAttr ".ds" 2;
createNode joint -n "upperarm_fwd_l_fk_ctrl_dst" -p "upperarm_fwd_l_fk_ctrl_offset";
	rename -uid "DF3A3627-419E-2BBC-DCE5-B2BE7EE025D1";
	setAttr ".t" -type "double3" 0 -3.5527136788005009e-15 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "upperarm_fwd_l_fk_ctrl" -p "upperarm_fwd_l_fk_ctrl_dst";
	rename -uid "6576B02B-43AF-08BE-4CBE-ABB9401AD424";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 -7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 -7.1054273576010019e-15 ;
	setAttr -k on ".fk";
createNode joint -n "lowerarm_fwd_l_fk_ctrl_offset" -p "upperarm_fwd_l_fk_ctrl";
	rename -uid "9E9C1408-44AE-5F46-719A-429AD48ABD4F";
	setAttr ".t" -type "double3" 47.233205934774254 -7.1054273576010019e-15 -2.1316282072803006e-14 ;
	setAttr ".jo" -type "double3" 0 -51.390660770480181 0 ;
	setAttr ".ds" 2;
createNode joint -n "lowerarm_fwd_l_fk_ctrl_dst" -p "lowerarm_fwd_l_fk_ctrl_offset";
	rename -uid "398CC24E-4854-CC76-8507-C584CDB94DD6";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "lowerarm_fwd_l_fk_ctrl" -p "lowerarm_fwd_l_fk_ctrl_dst";
	rename -uid "29DBCA9C-4113-4E08-D0EB-B2A2738BDC47";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr -k on ".fk";
createNode joint -n "hand_fwd_l_fk_ctrl_offset" -p "lowerarm_fwd_l_fk_ctrl";
	rename -uid "DA9BCE7D-4341-F5EE-D462-1DA207C2BB81";
	setAttr ".t" -type "double3" 41.674762863246322 3.5527136788005009e-15 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 179.99999999999997 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "hand_fwd_l_fk_ctrl_dst" -p "hand_fwd_l_fk_ctrl_offset";
	rename -uid "C76E8BEB-4217-D241-87F6-5582F1BF7F1F";
	setAttr ".t" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "hand_fwd_l_fk_ctrl" -p "hand_fwd_l_fk_ctrl_dst";
	rename -uid "E13FEFBF-47EA-112B-1735-8DA3A1C0C954";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 -3.5527136788005009e-15 ;
	setAttr -k on ".fk";
createNode joint -n "upperarm_fwd_l_ik_ctrl_offset" -p "parent_ctrl";
	rename -uid "04C590BC-4CE4-BC52-DADB-ED851F1F8682";
	setAttr ".t" -type "double3" 17.804508188259597 8.9437124451275736 -14.617885587191395 ;
	setAttr ".jo" -type "double3" -180 -33.548502053883773 -4.2369180634293825e-31 ;
	setAttr ".ds" 2;
createNode joint -n "upperarm_fwd_l_ik_ctrl_dst" -p "upperarm_fwd_l_ik_ctrl_offset";
	rename -uid "02B203F4-4D7B-E3AF-57ED-C5ACD32CF9D4";
	setAttr ".t" -type "double3" 0 -3.5527136788005009e-15 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "upperarm_fwd_l_ik_ctrl" -p "upperarm_fwd_l_ik_ctrl_dst";
	rename -uid "DA083198-4138-BB98-A268-05954B386EA3";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 -7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 -7.1054273576010019e-15 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode joint -n "lowerarm_fwd_l_ik_ctrl_offset" -p "upperarm_fwd_l_ik_ctrl";
	rename -uid "6EE0C953-4606-F834-7E5D-44BFE795368D";
	setAttr ".t" -type "double3" 47.233205934774254 -7.1054273576010019e-15 -2.1316282072803006e-14 ;
	setAttr ".jo" -type "double3" 0 -51.390660770480181 0 ;
	setAttr ".ds" 2;
createNode joint -n "lowerarm_fwd_l_ik_ctrl_dst" -p "lowerarm_fwd_l_ik_ctrl_offset";
	rename -uid "4F6165F1-47AC-C067-44C9-D584B8E1E82A";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "lowerarm_fwd_l_ik_ctrl" -p "lowerarm_fwd_l_ik_ctrl_dst";
	rename -uid "105B5CB6-4666-D810-52BE-20838CFE505B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode joint -n "arm_fwd_l_ik_eff_ctrl_offset" -p "parent_ctrl";
	rename -uid "D55B05A5-455A-1789-1801-04A79104AACC";
	setAttr ".t" -type "double3" 96.839908136950982 8.9437124451275807 -1.2837722495826025 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0 17.842158716596405 0 ;
	setAttr ".ds" 2;
createNode joint -n "arm_fwd_l_ik_eff_ctrl_dst" -p "arm_fwd_l_ik_eff_ctrl_offset";
	rename -uid "3B7EBF51-45A7-F965-F757-A5886CC4ADC7";
	setAttr ".ds" 2;
createNode transform -n "arm_fwd_l_ik_eff_ctrl" -p "arm_fwd_l_ik_eff_ctrl_dst";
	rename -uid "28BD7462-47DE-BBB5-2EB3-B68E255207A1";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".stretch";
	setAttr -k on ".fk";
createNode joint -n "hand_fwd_l_ik_ctrl_offset" -p "arm_fwd_l_ik_eff_ctrl";
	rename -uid "3A7143B3-4836-05E6-330B-4ABAD0B8EA6B";
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "hand_fwd_l_ik_ctrl_dst" -p "hand_fwd_l_ik_ctrl_offset";
	rename -uid "33127A0C-4737-7CFF-DECD-9C94B97B6020";
	setAttr ".ds" 2;
createNode transform -n "hand_fwd_l_ik_ctrl" -p "hand_fwd_l_ik_ctrl_dst";
	rename -uid "6AA86EC2-4B1F-67A6-4E4A-6D87251CB499";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".fk";
createNode joint -n "arm_fwd_l_ik_pv_ctrl_offset" -p "parent_ctrl";
	rename -uid "112848AE-4E54-2E11-7B5D-FA9881405929";
	setAttr ".t" -type "double3" 53.608729207416467 8.9437124451275594 47.023257276441143 ;
	setAttr ".ds" 2;
createNode joint -n "arm_fwd_l_ik_pv_ctrl_dst" -p "arm_fwd_l_ik_pv_ctrl_offset";
	rename -uid "44E73338-4416-8116-929A-E6979507935A";
	setAttr ".ds" 2;
createNode transform -n "arm_fwd_l_ik_pv_ctrl" -p "arm_fwd_l_ik_pv_ctrl_dst";
	rename -uid "5C0E3A63-4B0A-BB25-59EE-BC81634CBABF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".lock";
	setAttr -av -k on ".fk";
createNode transform -n "arm_fwd_l_setup_grp";
	rename -uid "14262DC9-482A-9219-A2DC-DDAE42E81228";
createNode joint -n "upperarm_fwd_l_fk" -p "arm_fwd_l_setup_grp";
	rename -uid "1A7B56F8-46C0-9EDE-C82F-B19AF465184D";
	setAttr ".r" -type "double3" -180 -4.7708320221952748e-14 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -33.548502053883773 0 ;
	setAttr ".radi" 1.6846268727611453;
createNode joint -n "lowerarm_fwd_l_fk" -p "upperarm_fwd_l_fk";
	rename -uid "481277FE-42A4-D362-73D1-DE8070D77617";
	setAttr ".r" -type "double3" 0 257.21867845903978 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.1317581922780584e-30 51.390660770480061 2.2635163845561176e-30 ;
	setAttr ".radi" 1.2792279006941119;
createNode joint -n "hand_fwd_l_fk" -p "lowerarm_fwd_l_fk";
	rename -uid "682B8603-4DB0-F78D-3235-F48C0C7987C7";
	setAttr ".r" -type "double3" 180 1.2404163257707713e-13 1.5137916827289432e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 7.0622500768802538e-31 0 7.062250076880252e-31 ;
	setAttr ".radi" 2;
createNode joint -n "upperarm_fwd_l_ik" -p "arm_fwd_l_setup_grp";
	rename -uid "7098935F-4ECC-3743-3EE9-008E9BC51DEE";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -33.548502053883773 0 ;
	setAttr ".radi" 1.6846268727611453;
createNode joint -n "lowerarm_fwd_l_ik" -p "upperarm_fwd_l_ik";
	rename -uid "D1808430-4FF5-FD6D-9E9A-5DA57201BFAD";
	setAttr ".t" -type "double3" 47.233205934774247 -3.5527136788005009e-15 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.1317581922780584e-30 51.390660770480061 2.2635163845561176e-30 ;
	setAttr ".radi" 1.2792279006941119;
createNode joint -n "hand_fwd_l_ik" -p "lowerarm_fwd_l_ik";
	rename -uid "43E59741-43B3-B43A-9035-C1A5908AA8D9";
	setAttr ".t" -type "double3" 41.674762863246315 0 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 7.0622500768802538e-31 0 7.062250076880252e-31 ;
	setAttr ".radi" 2;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "1808200F-4176-21C7-1EE2-E193B6A654A4";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "5A238F95-485B-C8C7-0206-04A5D6B0C3AF";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "8273957B-4363-2888-FA19-64A036F74232";
createNode displayLayerManager -n "layerManager";
	rename -uid "3EBFE7A0-40F7-C5D7-FA54-C885A631C0F9";
createNode displayLayer -n "defaultLayer";
	rename -uid "F0F0561E-4F44-26CF-9F06-C3BDC597402B";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "67DF2783-475D-AC5F-FAD9-3F86585DE1EC";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "7992EBDD-48E5-88BC-4101-5FAF4803D0B5";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "D0C8F406-4BA5-A2E2-6944-B58EFF5F55CD";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "339D97E3-404E-C6CB-1712-0D8E0AD6CF41";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "1B005E36-44A2-2BE8-E120-E18AB04969F1";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "6BF6D3B0-434A-5C18-6FD6-0BB873149D47";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "7594EDAF-46AC-A033-5937-0590D0EF0977";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n"
		+ "\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n"
		+ "            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n"
		+ "            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n"
		+ "            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n"
		+ "            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n"
		+ "            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n"
		+ "            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 798\n            -height 725\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n"
		+ "            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n"
		+ "            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n"
		+ "            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n"
		+ "                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n"
		+ "                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n"
		+ "                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 1\n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n"
		+ "                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n"
		+ "                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n"
		+ "                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 1 \n                $editorName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -transitionFrames 1\n"
		+ "                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n"
		+ "                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n"
		+ "                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 798\\n    -height 725\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 798\\n    -height 725\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "8C53800D-41B8-0B6E-7B19-0D9C9ECD827D";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode multMatrix -n "parent_ctrl_matrixSum";
	rename -uid "5657AB35-4669-5301-7375-15A53D8759EB";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "33835443-4DE2-01AB-74F2-08B76A4BE89A";
createNode multMatrix -n "upperarm_fwd_l_fk_ctrl_matrixSum";
	rename -uid "630E6E42-4A2C-C72A-5D47-86B5D5C55E53";
	setAttr -s 3 ".i";
createNode multMatrix -n "lowerarm_fwd_l_fk_ctrl_matrixSum";
	rename -uid "5C70ECDE-4845-D2BC-D7AF-9BA1B9574D00";
	setAttr -s 3 ".i";
createNode multMatrix -n "hand_fwd_l_fk_ctrl_matrixSum";
	rename -uid "A51C0303-4C57-57F0-3AF1-90A0E4C664BC";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md1";
	rename -uid "8DB4A07E-4492-81D3-9E9B-4EBEACDB08AA";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multiplyDivide -n "lowerarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "2F14C33D-460F-EEBC-C705-D3B4EA9EEC5B";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multiplyDivide -n "hand_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "4157401C-47C9-A4DF-0B4F-B68823980D1F";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multMatrix -n "upperarm_fwd_l_fk_ctrl_constrainT_mm";
	rename -uid "5D4FEB55-45D9-B263-EC97-8B9A7467B95E";
createNode decomposeMatrix -n "upperarm_fwd_l_fk_ctrl_constrainT_dm";
	rename -uid "9DC8E78A-49E4-87FC-26BB-A08D10A7DD88";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lowerarm_fwd_l_fk_ctrl_constrainT_mm";
	rename -uid "F61B850C-4FED-E421-FC9B-C0B367E4C451";
createNode decomposeMatrix -n "lowerarm_fwd_l_fk_ctrl_constrainT_dm";
	rename -uid "FF920680-449F-4CEC-6ABD-C69C9D9D7D9C";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "hand_fwd_l_fk_ctrl_constrainT_mm";
	rename -uid "3387164B-48B1-B1FB-0A40-DEA6EF95AE98";
createNode decomposeMatrix -n "hand_fwd_l_fk_ctrl_constrainT_dm";
	rename -uid "BCAD38E3-4583-6F2D-9BB5-F591FE8C13ED";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "upperarm_fwd_l_ik_ctrl_matrixSum";
	rename -uid "180FC9D5-4AEE-3C6B-09D0-4F869ED19B3C";
	setAttr -s 3 ".i";
createNode multMatrix -n "lowerarm_fwd_l_ik_ctrl_matrixSum";
	rename -uid "78CD531F-44C3-C6C1-AFD1-2AB57B5C424E";
	setAttr -s 3 ".i";
createNode multMatrix -n "arm_fwd_l_ik_eff_ctrl_matrixSum";
	rename -uid "48DA5E04-43BE-AC1E-8D7A-9C8A4D9E8C9C";
	setAttr -s 3 ".i";
createNode multMatrix -n "hand_fwd_l_ik_ctrl_matrixSum";
	rename -uid "38FB518F-45BD-8ED9-9F43-97AAEE47DFD9";
	setAttr -s 3 ".i";
createNode multMatrix -n "arm_fwd_l_ik_pv_ctrl_matrixSum";
	rename -uid "86336C17-48F8-9C88-A6F6-D18119AEFDC4";
	setAttr -s 3 ".i";
createNode multMatrix -n "upperarm_fwd_l_ik_ctrl_constrainT_mm";
	rename -uid "0C46B799-490A-3CF6-9E76-ACB13365225F";
createNode decomposeMatrix -n "upperarm_fwd_l_ik_ctrl_constrainT_dm";
	rename -uid "8549B547-4D28-231F-4469-69897CF9D910";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "0DA33A70-493F-3FCF-8DB9-67A429D61AFC";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "223A946A-4897-8DF2-65E2-E3BB19BF0BFC";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "061124BC-437A-7389-E5D8-118AC3C02C8B";
createNode mue_ikTwoBone -n "mue_ikTwoBone1";
	rename -uid "37A8043D-4FF2-0A7B-C9C4-28BE645068B5";
	setAttr ".uv" 1;
createNode math_Multiply -n "len_up";
	rename -uid "D1EDA4CF-4F1F-4AF8-3448-97AA8E2F4125";
	setAttr ".input2" 47.233205934774247;
createNode math_Multiply -n "len_low";
	rename -uid "12F71F52-46B9-4208-7517-D2A6EC9519F6";
	setAttr ".input2" 41.674762863246315;
createNode composeMatrix -n "composeMatrix1";
	rename -uid "995BED28-4C75-DE2A-269B-5F87DA966A04";
createNode multMatrix -n "multMatrix1";
	rename -uid "86C7E99A-4CBA-18CD-392B-C29A62055DB6";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.83341829735126327 0 -0.55264268894116519 0 0 1 0 0
		 0.55264268894116519 0 0.83341829735126305 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "8E8B6D06-4883-927D-3813-86A84CA883B8";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "00CD033B-4DC0-ADE1-FC89-A09F06E2413B";
createNode multMatrix -n "multMatrix2";
	rename -uid "3E00CFCB-4934-3815-5FF6-4C85A18E777E";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.62400697649601367 0 0.78141876947274791 0 0 1 0 0
		 -0.7814187694727478 0 0.62400697649601367 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "B5CB0686-4832-3BBD-C0D3-DBA715BA570F";
createNode multMatrix -n "hand_fwd_l_ik_ctrl_constrainR_mm";
	rename -uid "25083155-4272-586B-A601-7AA29B7788E4";
	setAttr -s 6 ".i";
createNode composeMatrix -n "composeMatrix3";
	rename -uid "A009FFE6-44D8-730D-FDEB-3DB7F1CFE7A6";
createNode decomposeMatrix -n "hand_fwd_l_ik_ctrl_constrainR_dm";
	rename -uid "4D331573-466B-630E-CBAF-998A30A4C0E5";
createNode distanceBetween -n "distanceBetween1";
	rename -uid "FE07C657-45DF-7130-72FE-C89FB5F1FFAE";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "BC504E40-4A5F-E496-E18F-5BA1187E7960";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 88.907967 1 1 ;
createNode condition -n "condition1";
	rename -uid "ED8BB7F8-4882-2472-1E91-FAA1FCCF3164";
	setAttr ".op" 2;
	setAttr ".st" 88.907966613769531;
createNode mue_choiceTransform -n "mue_choiceTransform1";
	rename -uid "7CDD2829-4483-62CB-E5F6-7CA4D93DC6B4";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "063FED34-4339-7CD2-D547-5D9521C19BC8";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "908CD7E6-4AA3-411F-8500-4EA5E3D48AA5";
createNode distanceBetween -n "distanceBetween2";
	rename -uid "E8464330-49F9-4EAC-4DA7-63AE97EE769C";
createNode distanceBetween -n "distanceBetween3";
	rename -uid "B5459378-41BB-167A-23A0-0487D1AA39D9";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "46B09769-490E-E53B-B421-B78850F6A733";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 47.233208 41.674763 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform2";
	rename -uid "812FA399-40BE-A377-AE56-85AE1E7B7858";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform3";
	rename -uid "ABA5074F-4EF0-8FD7-912D-9C8CF7453B74";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform4";
	rename -uid "69890124-443E-DFC3-03C6-7FA7B5D86C7E";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform5";
	rename -uid "97467E6D-436D-F558-4768-3FAEFEA3ECCE";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform6";
	rename -uid "A67B3573-4854-2BBC-F6F9-389181BE0554";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse1";
	rename -uid "06BC4863-43B5-A6FD-3218-0DA47243907A";
createNode polyCone -n "polyCone1";
	rename -uid "B8358324-4DD8-9A4C-7B95-D6AF1C94BED3";
	setAttr ".cuv" 3;
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "0BBF4F53-4906-2D4A-4649-678314CAE1AA";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" -574.40473907996829 -576.19045329472465 ;
	setAttr ".tgi[0].vh" -type "double2" 911.30948759733838 97.619043740015343 ;
select -ne :time1;
	setAttr ".o" 1.25;
	setAttr ".unw" 1.25;
select -ne :hardwareRenderingGlobals;
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr ".fprt" yes;
select -ne :renderPartition;
	setAttr -s 2 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 5 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
select -ne :initialShadingGroup;
	setAttr -s 3 ".dsm";
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".dss" -type "string" "lambert1";
select -ne :defaultResolution;
	setAttr ".pa" 1;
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
	setAttr ".ctrs" 256;
	setAttr ".btrs" 512;
connectAttr "parent_target.s" "upperarm_fwd_l.is";
connectAttr "mue_choiceTransform4.osx" "upperarm_fwd_l.sx";
connectAttr "mue_choiceTransform4.osy" "upperarm_fwd_l.sy";
connectAttr "mue_choiceTransform4.osz" "upperarm_fwd_l.sz";
connectAttr "mue_choiceTransform4.otx" "upperarm_fwd_l.tx";
connectAttr "mue_choiceTransform4.oty" "upperarm_fwd_l.ty";
connectAttr "mue_choiceTransform4.otz" "upperarm_fwd_l.tz";
connectAttr "mue_choiceTransform4.orx" "upperarm_fwd_l.rx";
connectAttr "mue_choiceTransform4.ory" "upperarm_fwd_l.ry";
connectAttr "mue_choiceTransform4.orz" "upperarm_fwd_l.rz";
connectAttr "upperarm_fwd_l.s" "lowerarm_fwd_l.is";
connectAttr "mue_choiceTransform5.osx" "lowerarm_fwd_l.sx";
connectAttr "mue_choiceTransform5.osy" "lowerarm_fwd_l.sy";
connectAttr "mue_choiceTransform5.osz" "lowerarm_fwd_l.sz";
connectAttr "mue_choiceTransform5.otx" "lowerarm_fwd_l.tx";
connectAttr "mue_choiceTransform5.oty" "lowerarm_fwd_l.ty";
connectAttr "mue_choiceTransform5.otz" "lowerarm_fwd_l.tz";
connectAttr "mue_choiceTransform5.orx" "lowerarm_fwd_l.rx";
connectAttr "mue_choiceTransform5.ory" "lowerarm_fwd_l.ry";
connectAttr "mue_choiceTransform5.orz" "lowerarm_fwd_l.rz";
connectAttr "lowerarm_fwd_l.s" "hand_fwd_l.is";
connectAttr "mue_choiceTransform6.osx" "hand_fwd_l.sx";
connectAttr "mue_choiceTransform6.osy" "hand_fwd_l.sy";
connectAttr "mue_choiceTransform6.osz" "hand_fwd_l.sz";
connectAttr "mue_choiceTransform6.otx" "hand_fwd_l.tx";
connectAttr "mue_choiceTransform6.oty" "hand_fwd_l.ty";
connectAttr "mue_choiceTransform6.otz" "hand_fwd_l.tz";
connectAttr "mue_choiceTransform6.orx" "hand_fwd_l.rx";
connectAttr "mue_choiceTransform6.ory" "hand_fwd_l.ry";
connectAttr "mue_choiceTransform6.orz" "hand_fwd_l.rz";
connectAttr "hand_fwd_l.s" "joint1.is";
connectAttr "polyCone1.out" "pConeShape1.i";
connectAttr "parent_ctrl_offset.s" "parent_ctrl_dst.is";
connectAttr "parent_ctrl_matrixSum.o" "parent_ctrl.matrixSum";
connectAttr "upperarm_fwd_l_fk_ctrl_offset.s" "upperarm_fwd_l_fk_ctrl_dst.is";
connectAttr "upperarm_fwd_l_fk_ctrl_matrixSum.o" "upperarm_fwd_l_fk_ctrl.matrixSum"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "upperarm_fwd_l_fk_ctrl.v";
connectAttr "lowerarm_fwd_l_fk_ctrl_offset.s" "lowerarm_fwd_l_fk_ctrl_dst.is";
connectAttr "lowerarm_fwd_l_fk_ctrl_matrixSum.o" "lowerarm_fwd_l_fk_ctrl.matrixSum"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "lowerarm_fwd_l_fk_ctrl.fk";
connectAttr "hand_fwd_l_fk_ctrl_offset.s" "hand_fwd_l_fk_ctrl_dst.is";
connectAttr "hand_fwd_l_fk_ctrl_matrixSum.o" "hand_fwd_l_fk_ctrl.matrixSum";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "hand_fwd_l_fk_ctrl.fk";
connectAttr "upperarm_fwd_l_ik_ctrl_offset.s" "upperarm_fwd_l_ik_ctrl_dst.is";
connectAttr "upperarm_fwd_l_ik_ctrl_matrixSum.o" "upperarm_fwd_l_ik_ctrl.matrixSum"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "upperarm_fwd_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "upperarm_fwd_l_ik_ctrl.v";
connectAttr "lowerarm_fwd_l_ik_ctrl_offset.s" "lowerarm_fwd_l_ik_ctrl_dst.is";
connectAttr "lowerarm_fwd_l_ik_ctrl_matrixSum.o" "lowerarm_fwd_l_ik_ctrl.matrixSum"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "lowerarm_fwd_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "lowerarm_fwd_l_ik_ctrl.v";
connectAttr "arm_fwd_l_ik_eff_ctrl_offset.s" "arm_fwd_l_ik_eff_ctrl_dst.is";
connectAttr "arm_fwd_l_ik_eff_ctrl_matrixSum.o" "arm_fwd_l_ik_eff_ctrl.matrixSum"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "arm_fwd_l_ik_eff_ctrl.fk";
connectAttr "reverse1.ox" "arm_fwd_l_ik_eff_ctrl.v";
connectAttr "hand_fwd_l_ik_ctrl_offset.s" "hand_fwd_l_ik_ctrl_dst.is";
connectAttr "hand_fwd_l_ik_ctrl_matrixSum.o" "hand_fwd_l_ik_ctrl.matrixSum";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "hand_fwd_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "hand_fwd_l_ik_ctrl.v";
connectAttr "arm_fwd_l_ik_pv_ctrl_offset.s" "arm_fwd_l_ik_pv_ctrl_dst.is";
connectAttr "arm_fwd_l_ik_pv_ctrl_matrixSum.o" "arm_fwd_l_ik_pv_ctrl.matrixSum";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "arm_fwd_l_ik_pv_ctrl.fk";
connectAttr "reverse1.ox" "arm_fwd_l_ik_pv_ctrl.v";
connectAttr "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md1.ox" "upperarm_fwd_l_fk.sx"
		;
connectAttr "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md1.oy" "upperarm_fwd_l_fk.sy"
		;
connectAttr "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md1.oz" "upperarm_fwd_l_fk.sz"
		;
connectAttr "upperarm_fwd_l_fk_ctrl_constrainT_dm.otx" "upperarm_fwd_l_fk.tx";
connectAttr "upperarm_fwd_l_fk_ctrl_constrainT_dm.oty" "upperarm_fwd_l_fk.ty";
connectAttr "upperarm_fwd_l_fk_ctrl_constrainT_dm.otz" "upperarm_fwd_l_fk.tz";
connectAttr "upperarm_fwd_l_fk.s" "lowerarm_fwd_l_fk.is";
connectAttr "lowerarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "lowerarm_fwd_l_fk.sx"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "lowerarm_fwd_l_fk.sy"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "lowerarm_fwd_l_fk.sz"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl_constrainT_dm.otx" "lowerarm_fwd_l_fk.tx";
connectAttr "lowerarm_fwd_l_fk_ctrl_constrainT_dm.oty" "lowerarm_fwd_l_fk.ty";
connectAttr "lowerarm_fwd_l_fk_ctrl_constrainT_dm.otz" "lowerarm_fwd_l_fk.tz";
connectAttr "lowerarm_fwd_l_fk.s" "hand_fwd_l_fk.is";
connectAttr "hand_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "hand_fwd_l_fk.sx"
		;
connectAttr "hand_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "hand_fwd_l_fk.sy"
		;
connectAttr "hand_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "hand_fwd_l_fk.sz"
		;
connectAttr "hand_fwd_l_fk_ctrl_constrainT_dm.otx" "hand_fwd_l_fk.tx";
connectAttr "hand_fwd_l_fk_ctrl_constrainT_dm.oty" "hand_fwd_l_fk.ty";
connectAttr "hand_fwd_l_fk_ctrl_constrainT_dm.otz" "hand_fwd_l_fk.tz";
connectAttr "mue_choiceTransform2.osx" "upperarm_fwd_l_ik.sx";
connectAttr "upperarm_fwd_l_ik_ctrl_constrainT_dm.otx" "upperarm_fwd_l_ik.tx";
connectAttr "upperarm_fwd_l_ik_ctrl_constrainT_dm.oty" "upperarm_fwd_l_ik.ty";
connectAttr "upperarm_fwd_l_ik_ctrl_constrainT_dm.otz" "upperarm_fwd_l_ik.tz";
connectAttr "decomposeMatrix4.orx" "upperarm_fwd_l_ik.rx";
connectAttr "decomposeMatrix4.ory" "upperarm_fwd_l_ik.ry";
connectAttr "decomposeMatrix4.orz" "upperarm_fwd_l_ik.rz";
connectAttr "upperarm_fwd_l_ik.s" "lowerarm_fwd_l_ik.is";
connectAttr "mue_choiceTransform3.osx" "lowerarm_fwd_l_ik.sx";
connectAttr "decomposeMatrix5.orx" "lowerarm_fwd_l_ik.rx";
connectAttr "decomposeMatrix5.ory" "lowerarm_fwd_l_ik.ry";
connectAttr "decomposeMatrix5.orz" "lowerarm_fwd_l_ik.rz";
connectAttr "lowerarm_fwd_l_ik.s" "hand_fwd_l_ik.is";
connectAttr "hand_fwd_l_ik_ctrl_constrainR_dm.orx" "hand_fwd_l_ik.rx";
connectAttr "hand_fwd_l_ik_ctrl_constrainR_dm.ory" "hand_fwd_l_ik.ry";
connectAttr "hand_fwd_l_ik_ctrl_constrainR_dm.orz" "hand_fwd_l_ik.rz";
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
connectAttr "parent_ctrl.m" "parent_ctrl_matrixSum.i[0]";
connectAttr "parent_ctrl_dst.m" "parent_ctrl_matrixSum.i[1]";
connectAttr "parent_ctrl_offset.m" "parent_ctrl_matrixSum.i[2]";
connectAttr "upperarm_fwd_l_fk_ctrl.m" "upperarm_fwd_l_fk_ctrl_matrixSum.i[0]";
connectAttr "upperarm_fwd_l_fk_ctrl_dst.m" "upperarm_fwd_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "upperarm_fwd_l_fk_ctrl_offset.m" "upperarm_fwd_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl.m" "lowerarm_fwd_l_fk_ctrl_matrixSum.i[0]";
connectAttr "lowerarm_fwd_l_fk_ctrl_dst.m" "lowerarm_fwd_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl_offset.m" "lowerarm_fwd_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "hand_fwd_l_fk_ctrl.m" "hand_fwd_l_fk_ctrl_matrixSum.i[0]";
connectAttr "hand_fwd_l_fk_ctrl_dst.m" "hand_fwd_l_fk_ctrl_matrixSum.i[1]";
connectAttr "hand_fwd_l_fk_ctrl_offset.m" "hand_fwd_l_fk_ctrl_matrixSum.i[2]";
connectAttr "parent_ctrl.s" "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md1.i1"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.s" "upperarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md1.i2"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.s" "lowerarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl.s" "lowerarm_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl.s" "hand_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "hand_fwd_l_fk_ctrl.s" "hand_fwd_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "upperarm_fwd_l_fk_ctrl.matrixSum" "upperarm_fwd_l_fk_ctrl_constrainT_mm.i[0]"
		;
connectAttr "upperarm_fwd_l_fk_ctrl_constrainT_mm.o" "upperarm_fwd_l_fk_ctrl_constrainT_dm.imat"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl.matrixSum" "lowerarm_fwd_l_fk_ctrl_constrainT_mm.i[0]"
		;
connectAttr "lowerarm_fwd_l_fk_ctrl_constrainT_mm.o" "lowerarm_fwd_l_fk_ctrl_constrainT_dm.imat"
		;
connectAttr "hand_fwd_l_fk_ctrl.matrixSum" "hand_fwd_l_fk_ctrl_constrainT_mm.i[0]"
		;
connectAttr "hand_fwd_l_fk_ctrl_constrainT_mm.o" "hand_fwd_l_fk_ctrl_constrainT_dm.imat"
		;
connectAttr "upperarm_fwd_l_ik_ctrl.m" "upperarm_fwd_l_ik_ctrl_matrixSum.i[0]";
connectAttr "upperarm_fwd_l_ik_ctrl_dst.m" "upperarm_fwd_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "upperarm_fwd_l_ik_ctrl_offset.m" "upperarm_fwd_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "lowerarm_fwd_l_ik_ctrl.m" "lowerarm_fwd_l_ik_ctrl_matrixSum.i[0]";
connectAttr "lowerarm_fwd_l_ik_ctrl_dst.m" "lowerarm_fwd_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "lowerarm_fwd_l_ik_ctrl_offset.m" "lowerarm_fwd_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "arm_fwd_l_ik_eff_ctrl.m" "arm_fwd_l_ik_eff_ctrl_matrixSum.i[0]";
connectAttr "arm_fwd_l_ik_eff_ctrl_dst.m" "arm_fwd_l_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "arm_fwd_l_ik_eff_ctrl_offset.m" "arm_fwd_l_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "hand_fwd_l_ik_ctrl.m" "hand_fwd_l_ik_ctrl_matrixSum.i[0]";
connectAttr "hand_fwd_l_ik_ctrl_dst.m" "hand_fwd_l_ik_ctrl_matrixSum.i[1]";
connectAttr "hand_fwd_l_ik_ctrl_offset.m" "hand_fwd_l_ik_ctrl_matrixSum.i[2]";
connectAttr "arm_fwd_l_ik_pv_ctrl.m" "arm_fwd_l_ik_pv_ctrl_matrixSum.i[0]";
connectAttr "arm_fwd_l_ik_pv_ctrl_dst.m" "arm_fwd_l_ik_pv_ctrl_matrixSum.i[1]";
connectAttr "arm_fwd_l_ik_pv_ctrl_offset.m" "arm_fwd_l_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "upperarm_fwd_l_ik_ctrl.matrixSum" "upperarm_fwd_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "upperarm_fwd_l_ik_ctrl_constrainT_mm.o" "upperarm_fwd_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "upperarm_fwd_l_ik_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "arm_fwd_l_ik_eff_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "arm_fwd_l_ik_pv_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "decomposeMatrix1.ot" "mue_ikTwoBone1.tup";
connectAttr "decomposeMatrix2.ot" "mue_ikTwoBone1.teff";
connectAttr "decomposeMatrix3.ot" "mue_ikTwoBone1.tpv";
connectAttr "len_up.output" "mue_ikTwoBone1.lenup";
connectAttr "len_low.output" "mue_ikTwoBone1.lenlow";
connectAttr "upperarm_fwd_l_ik.sx" "len_up.input1";
connectAttr "lowerarm_fwd_l_ik.sx" "len_low.input1";
connectAttr "mue_ikTwoBone1.rroot" "composeMatrix1.ir";
connectAttr "composeMatrix1.omat" "multMatrix1.i[0]";
connectAttr "multMatrix1.o" "decomposeMatrix4.imat";
connectAttr "mue_ikTwoBone1.rmid" "composeMatrix2.ir";
connectAttr "composeMatrix2.omat" "multMatrix2.i[0]";
connectAttr "multMatrix2.o" "decomposeMatrix5.imat";
connectAttr "hand_fwd_l_ik_ctrl.matrixSum" "hand_fwd_l_ik_ctrl_constrainR_mm.i[0]"
		;
connectAttr "arm_fwd_l_ik_eff_ctrl.matrixSum" "hand_fwd_l_ik_ctrl_constrainR_mm.i[1]"
		;
connectAttr "upperarm_fwd_l_ik.im" "hand_fwd_l_ik_ctrl_constrainR_mm.i[2]";
connectAttr "lowerarm_fwd_l_ik.im" "hand_fwd_l_ik_ctrl_constrainR_mm.i[3]";
connectAttr "composeMatrix3.omat" "hand_fwd_l_ik_ctrl_constrainR_mm.i[4]";
connectAttr "lowerarm_fwd_l_ik.s" "composeMatrix3.is";
connectAttr "hand_fwd_l_ik_ctrl_constrainR_mm.o" "hand_fwd_l_ik_ctrl_constrainR_dm.imat"
		;
connectAttr "upperarm_fwd_l_ik_ctrl.matrixSum" "distanceBetween1.im1";
connectAttr "arm_fwd_l_ik_eff_ctrl.matrixSum" "distanceBetween1.im2";
connectAttr "distanceBetween1.d" "multiplyDivide1.i1x";
connectAttr "distanceBetween1.d" "condition1.ft";
connectAttr "multiplyDivide1.ox" "condition1.ctr";
connectAttr "arm_fwd_l_ik_eff_ctrl.stretch" "mue_choiceTransform1.sel";
connectAttr "condition1.ocr" "mue_choiceTransform1.s[1].sx";
connectAttr "upperarm_fwd_l_ik_ctrl.stretchUp" "multiplyDivide2.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide2.i2x";
connectAttr "lowerarm_fwd_l_ik_ctrl.stretchLow" "multiplyDivide3.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide3.i2x";
connectAttr "upperarm_fwd_l_ik_ctrl.matrixSum" "distanceBetween2.im1";
connectAttr "arm_fwd_l_ik_pv_ctrl.matrixSum" "distanceBetween2.im2";
connectAttr "arm_fwd_l_ik_pv_ctrl.matrixSum" "distanceBetween3.im1";
connectAttr "arm_fwd_l_ik_eff_ctrl.matrixSum" "distanceBetween3.im2";
connectAttr "distanceBetween2.d" "multiplyDivide4.i1x";
connectAttr "distanceBetween3.d" "multiplyDivide4.i1y";
connectAttr "multiplyDivide2.ox" "mue_choiceTransform2.s[0].sx";
connectAttr "multiplyDivide4.ox" "mue_choiceTransform2.s[1].sx";
connectAttr "arm_fwd_l_ik_pv_ctrl.lock" "mue_choiceTransform2.sel";
connectAttr "multiplyDivide3.ox" "mue_choiceTransform3.s[0].sx";
connectAttr "multiplyDivide4.oy" "mue_choiceTransform3.s[1].sx";
connectAttr "arm_fwd_l_ik_pv_ctrl.lock" "mue_choiceTransform3.sel";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "mue_choiceTransform4.sel";
connectAttr "upperarm_fwd_l_ik.t" "mue_choiceTransform4.t[0]";
connectAttr "upperarm_fwd_l_fk.t" "mue_choiceTransform4.t[1]";
connectAttr "upperarm_fwd_l_ik.r" "mue_choiceTransform4.r[0]";
connectAttr "upperarm_fwd_l_fk.r" "mue_choiceTransform4.r[1]";
connectAttr "upperarm_fwd_l_ik.s" "mue_choiceTransform4.s[0]";
connectAttr "upperarm_fwd_l_fk.s" "mue_choiceTransform4.s[1]";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "mue_choiceTransform5.sel";
connectAttr "lowerarm_fwd_l_ik.t" "mue_choiceTransform5.t[0]";
connectAttr "lowerarm_fwd_l_fk.t" "mue_choiceTransform5.t[1]";
connectAttr "lowerarm_fwd_l_ik.r" "mue_choiceTransform5.r[0]";
connectAttr "lowerarm_fwd_l_fk.r" "mue_choiceTransform5.r[1]";
connectAttr "lowerarm_fwd_l_ik.s" "mue_choiceTransform5.s[0]";
connectAttr "lowerarm_fwd_l_fk.s" "mue_choiceTransform5.s[1]";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "mue_choiceTransform6.sel";
connectAttr "hand_fwd_l_ik.t" "mue_choiceTransform6.t[0]";
connectAttr "hand_fwd_l_fk.t" "mue_choiceTransform6.t[1]";
connectAttr "hand_fwd_l_ik.r" "mue_choiceTransform6.r[0]";
connectAttr "hand_fwd_l_fk.r" "mue_choiceTransform6.r[1]";
connectAttr "hand_fwd_l_ik.s" "mue_choiceTransform6.s[0]";
connectAttr "hand_fwd_l_fk.s" "mue_choiceTransform6.s[1]";
connectAttr "upperarm_fwd_l_fk_ctrl.fk" "reverse1.ix";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pConeShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape2.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape3.iog" ":initialShadingGroup.dsm" -na;
// End of arm.ma
