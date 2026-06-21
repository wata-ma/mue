//Maya ASCII 2023 scene
//Name: mouth.ma
//Last modified: Wed, Jun 17, 2026 01:53:29 AM
//Codeset: 932
requires maya "2023";
requires -nodeType "floatCondition" "lookdevKit" "1.0";
requires -nodeType "inverseMatrix" "matrixNodes" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "math_LerpMatrix" -nodeType "math_LerpVector" "mayaMathNodes" "1.6.0";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "CDB99E91-4CFC-8F66-EA6F-9598607A2E4A";
createNode transform -s -n "persp";
	rename -uid "EDBBE740-427E-03CF-0085-98A43A89FBF0";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 39.176339874685908 31.440548438995961 65.187893992207748 ;
	setAttr ".r" -type "double3" -19.600404298142056 24.544531180292083 -8.7412582505214886e-16 ;
	setAttr ".rp" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".rpt" -type "double3" 8.3814939335035767e-16 2.2649896461719454e-15 3.1297134667874818e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "5D75C733-49D1-1FFE-F02D-1DA9418A7AA6";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999979;
	setAttr ".coi" 72.518827726214923;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" -6.1030185985786334e-15 23.703690081043625 2.5896636846529608 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "16C90456-4E50-DDCD-0EB5-4F9B200BD093";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "0493E100-448E-CE0E-057C-FE9C5DCF3BA8";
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
	rename -uid "54AB61F2-488A-7A6E-1625-83896F56D32A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.96301737338796289 24.54339059780304 1000.1971508145474 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "4E05A69C-4485-C930-8745-39B748BD4A42";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1971508145474;
	setAttr ".ow" 25.115628459378794;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".tp" -type "double3" 0 18.064085447263018 0 ;
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "E9496D42-4614-D8C0-7898-7EAAEE0BE026";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1547022984533 23.758744620832275 6.6436972579619926 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "4D70598B-41DA-A0A3-7B91-72B6A8480C37";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1547022984533;
	setAttr ".ow" 15.575084048502578;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 0 23.758744620832275 6.6436972579619926 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode joint -n "root";
	rename -uid "A8A87F51-4BCB-89A1-50B5-CE989594E1D1";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
createNode joint -n "lip_up" -p "root";
	rename -uid "4C0B93CC-4F4C-1C95-34B9-8DB437C4D6F8";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 27.684354142946443 7.1966298427834943 1;
createNode joint -n "lip_up_01_l" -p "root";
	rename -uid "CADA0066-48D7-4125-811A-809ECC78F2C3";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.1571238348868174 27.404726979164824 6.9315978436432406 1;
createNode joint -n "lip_up_02_l" -p "root";
	rename -uid "669DB8AB-4A87-44CB-3900-DAA3059D0DF1";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.4340878828229044 26.64573896318613 6.1234608132227617 1;
createNode joint -n "lip_up_03_l" -p "root";
	rename -uid "8297C5D2-45B8-9DBA-5DCB-98A163881E6B";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 25.167709668911829 4.7956786801959197 1;
createNode joint -n "lip_bottom" -p "root";
	rename -uid "819BB0CA-45A0-AAAF-1658-A4A8F6932044";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".dla" yes;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 20.17436745852568 7.1966298427834978 1;
createNode transform -n "pCone1" -p "lip_bottom";
	rename -uid "2B2BADE8-4D3E-0D51-D59E-EC98DC030619";
createNode mesh -n "pConeShape1" -p "pCone1";
	rename -uid "E1BC3B3F-4F7A-2011-C950-5FA3E13975C2";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 2 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[1].gtagnm" -type "string" "sides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[1:20]";
	setAttr ".pv" -type "double2" 0.49999997019767761 0.49999994039535522 ;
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  2.0980835e-05 -7.6293945e-06 
		-7.1525574e-06 -8.5830688e-06 -7.6293945e-06 6.6757202e-06 -6.6757202e-06 -7.6293945e-06 
		8.5830688e-06 7.6293945e-06 -7.6293945e-06 5.7220459e-06 0 -7.6293945e-06 -1.9073486e-06 
		-7.6293945e-06 -7.6293945e-06 4.7683716e-06 -2.8610229e-06 -7.6293945e-06 5.7220459e-06 
		5.7220459e-06 -7.6293945e-06 2.8610229e-06 3.1471252e-05 -7.6293945e-06 -5.2452087e-06 
		-6.6757202e-06 -7.6293945e-06 0 3.1471252e-05 -7.6293945e-06 5.2452087e-06 5.7220459e-06 
		-7.6293945e-06 -1.9073486e-06 1.9073486e-06 -7.6293945e-06 -2.8610229e-06 -5.2452087e-06 
		-7.6293945e-06 -1.4305115e-05 -2.2737368e-13 -7.6293945e-06 6.6757202e-06 -9.059906e-06 
		-7.6293945e-06 -1.4305115e-05 -9.5367432e-07 -7.6293945e-06 -1.5258789e-05 -1.5258789e-05 
		-7.6293945e-06 -1.9073486e-06 -1.4305115e-05 -7.6293945e-06 -1.9073486e-06 7.6293945e-06 
		-7.6293945e-06 0 0 7.6293945e-06 0;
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
createNode joint -n "lip_bottom_01_l" -p "root";
	rename -uid "4DD9C1EE-4CE5-580A-9D86-D19AD5B6B3A2";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.2769640479360862 20.613781573039653 6.9315978436432442 1;
createNode transform -n "pCone3" -p "lip_bottom_01_l";
	rename -uid "065C618A-4178-D884-BCBA-BEB57F2093E7";
createNode mesh -n "pConeShape3" -p "pCone3";
	rename -uid "A535AF8D-4148-FA15-5BC8-C1A398E43D06";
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
createNode joint -n "lip_bottom_02_l" -p "root";
	rename -uid "6FF9609A-40DA-14E4-7CF6-DF873D24B921";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.5938748335552617 21.093142425236728 6.1234608132227635 1;
createNode joint -n "lip_bottom_03_l" -p "root";
	rename -uid "DFDB905F-421F-4A27-EC26-5DBB6E8A7FCC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 22.371438031095582 4.795678680195917 1;
createNode joint -n "lip_up_01_r" -p "root";
	rename -uid "11811CDE-4736-3DC8-4F94-C88FBE43B611";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.1571199999999995 27.404726885955764 6.9315978436432388 1;
createNode joint -n "lip_up_02_r" -p "root";
	rename -uid "5C36A03E-49C4-0588-111E-048B9674AE8E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4340900000000003 26.645736885955767 6.1234608132227617 1;
createNode joint -n "lip_up_03_r" -p "root";
	rename -uid "89627740-47EC-BB81-0187-8FBF843D5A7A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311600000000004 25.16770688595577 4.7956786801959161 1;
createNode joint -n "lip_bottom_01_r" -p "root";
	rename -uid "8C014586-4BC5-6968-700C-53B0B94A0AFC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.277000000000001 20.613781573039656 6.9315978436432424 1;
createNode joint -n "lip_bottom_02_r" -p "root";
	rename -uid "D419D86C-49A9-864A-0AA3-029C62BB08CA";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.5940000000000003 21.093142425236728 6.1234608132227635 1;
createNode joint -n "lip_bottom_03_r" -p "root";
	rename -uid "71183105-4822-62F3-BB24-3EB72697A0AF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6309999999999993 22.371438031095582 4.795678680195917 1;
createNode joint -n "jaw" -p "root";
	rename -uid "58120CC1-4914-9731-3EC4-7BB049F6705E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 90 -61.771223818630467 -90 ;
	setAttr ".bps" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 21.338128624816161 0.32196966617824962 1;
	setAttr ".radi" 0.80581632838317041;
createNode joint -n "jaw_tip" -p "jaw";
	rename -uid "8828EDA5-4191-5610-50B9-84B221089791";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 6.9124490154079634 -8.8817841970012523e-16 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.80581632838317041;
createNode parentConstraint -n "jaw_parentConstraint1" -p "jaw";
	rename -uid "418477C1-4936-D7A0-D5BB-56A9B6508A35";
	addAttr -dcb 0 -ci true -k true -sn "w0" -ln "jaw_ctrlW0" -dv 1 -min 0 -at "double";
	setAttr -k on ".nds";
	setAttr -k off ".v";
	setAttr -k off ".tx";
	setAttr -k off ".ty";
	setAttr -k off ".tz";
	setAttr -k off ".rx";
	setAttr -k off ".ry";
	setAttr -k off ".rz";
	setAttr -k off ".sx";
	setAttr -k off ".sy";
	setAttr -k off ".sz";
	setAttr ".erp" yes;
	setAttr ".tg[0].tot" -type "double3" -1.7763568394002505e-15 0 0 ;
	setAttr ".tg[0].tor" -type "double3" 0 0 3.1805546814635168e-15 ;
	setAttr ".rst" -type "double3" 0 21.338128624816161 0.32196966617824962 ;
	setAttr -k on ".w0";
createNode transform -n "null1";
	rename -uid "EF031E09-4A28-B962-DF9E-EF934F720EA4";
createNode joint -n "root_ctrl_offset" -p "null1";
	rename -uid "3FE84CD2-40B4-5DB1-F9A1-B18B09B7BE4D";
	setAttr ".ds" 2;
createNode joint -n "root_ctrl_dst" -p "root_ctrl_offset";
	rename -uid "40CC540C-4C4C-FC9C-1E24-9A80E6DCD548";
	setAttr ".ds" 2;
createNode transform -n "root_ctrl" -p "root_ctrl_dst";
	rename -uid "0250B510-4B3A-CA1E-8069-AFB1ADBD182C";
	addAttr -s false -ci true -h true -sn "controllerTag" -ln "controllerTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "root_ctrlShape" -p "root_ctrl";
	rename -uid "41592132-4C87-DDAF-B8E9-DCBF2010B769";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-21.180214934403622 3.0198066269804258e-14 10.709802336647106
		-21.180214934403605 3.6415315207705135e-14 -8.177888736663558
		2.2204460492503134e-14 3.4255525927344328e-14 -17.621734273318868
		21.180214934403658 3.8191672047105385e-14 -8.1778887366635544
		21.180214934403629 3.3750779948604759e-14 10.70980233664709
		2.3092638912203256e-14 3.4255525927344278e-14 20.153647873302472
		-21.180214934403622 3.0198066269804258e-14 10.709802336647106
		;
createNode joint -n "mouth_master_ctrl_offset" -p "root_ctrl";
	rename -uid "606009EE-4994-5435-9A40-499639661A12";
	setAttr ".t" -type "double3" 0 23.703690081043622 2.503697395324707 ;
	setAttr ".s" -type "double3" 1 1.0000000000000029 1 ;
	setAttr ".ds" 2;
createNode joint -n "mouth_master_ctrl_dst" -p "mouth_master_ctrl_offset";
	rename -uid "05ED9ECC-47DA-07F2-50FE-89B64B8F12FE";
	setAttr ".ds" 2;
createNode transform -n "mouth_master_ctrl" -p "mouth_master_ctrl_dst";
	rename -uid "3DF80979-44B9-69CC-ADCE-C78547327605";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "mouth_master_ctrlShape" -p "mouth_master_ctrl";
	rename -uid "A2E69AA7-4B37-B7F0-2DCB-C397C0AB12EE";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "jaw_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "4716468B-4F80-4E97-A2AE-BD983F228EA3";
	setAttr ".t" -type "double3" 0 -2.3655614562274607 -2.1817277291464574 ;
	setAttr ".jo" -type "double3" 90 -61.771223818630467 -90 ;
	setAttr ".ds" 2;
createNode joint -n "jaw_ctrl_dst" -p "jaw_ctrl_offset";
	rename -uid "0BDAAB95-4FA3-E7D3-D9EB-9DA9D40B1913";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "jaw_ctrl" -p "jaw_ctrl_dst";
	rename -uid "E09E3027-48AC-1DF5-8E83-1EA67019D261";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fixLip" -ln "fixLip" -at "double";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -3.5527136788005009e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -3.5527136788005009e-15 0 ;
	setAttr -k on ".fixLip";
createNode nurbsCurve -n "jaw_ctrlShape" -p "jaw_ctrl";
	rename -uid "7C3489E5-4FF3-FA12-D52D-8D9A8CC1AD0A";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-6.704306489151153e-16 -1.4382674709732168 0.72726175674128835
		-6.7043064891511816e-16 -1.4382674709732159 -0.55532917808478388
		-6.7043064891511816e-16 -1.8036423936643376e-15 -1.1966246454978204
		-6.7043064891511816e-16 1.4382674709732162 -0.55532917808478366
		-6.7043064891511668e-16 1.4382674709732146 0.72726175674128779
		-6.704306489151153e-16 -1.7433295907286084e-15 1.3685572241543278
		-6.704306489151153e-16 -1.4382674709732168 0.72726175674128835
		;
createNode joint -n "lip_l_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "19CBD113-41EE-1D25-EFA0-609289C9B5B4";
	setAttr ".t" -type "double3" 8.4599859217225948 0 9.836756564851612e-08 ;
	setAttr ".ds" 2;
createNode joint -n "lip_l_main_ctrl_dst" -p "lip_l_main_ctrl_offset";
	rename -uid "75C3AA92-4BD1-D542-1259-E28C73525B17";
	setAttr ".ds" 2;
createNode transform -n "lip_l_main_ctrl" -p "lip_l_main_ctrl_dst";
	rename -uid "FD30A5CA-41DD-F6A1-2197-D29EC17ADC89";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_l_main_ctrlShape" -p "lip_l_main_ctrl";
	rename -uid "9CE6D6C3-4DE5-771D-9877-E29FFBF2F3A9";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_r_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "B362F0C2-4CD5-3C69-2A4D-D8B56B366737";
	setAttr ".t" -type "double3" -8.4599859217225948 0 9.836756564851612e-08 ;
	setAttr ".ds" 2;
createNode joint -n "lip_r_main_ctrl_dst" -p "lip_r_main_ctrl_offset";
	rename -uid "7805AC09-495F-5162-44AF-2BBB07D9E3A4";
	setAttr ".ds" 2;
createNode transform -n "lip_r_main_ctrl" -p "lip_r_main_ctrl_dst";
	rename -uid "9DD7E16B-45F8-E5AB-6F4F-D091B3A02FB7";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_r_main_ctrlShape" -p "lip_r_main_ctrl";
	rename -uid "E4ED8A13-4A77-FD71-A8DB-5E8B7448B94D";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "C541666E-4D7E-26D1-741F-2E97DAA3780B";
	setAttr ".t" -type "double3" 0 3.9806640619028215 4.6929324474587872 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_main_ctrl_dst" -p "lip_up_main_ctrl_offset";
	rename -uid "A6329F1E-48A6-F067-A896-E4B923E59AC9";
	setAttr ".ds" 2;
createNode transform -n "lip_up_main_ctrl" -p "lip_up_main_ctrl_dst";
	rename -uid "165D8D9B-49AB-EF9C-2BA1-14AFC35886DB";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_main_ctrlShape" -p "lip_up_main_ctrl";
	rename -uid "0D5FABE2-41BC-3718-B046-E6B1E2A354F7";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 1.8345656606968186 0.72726175674128746
		-2.3261618824439053e-15 1.834565660696819 -0.55532917808478477
		-2.3261618824439053e-15 3.2728331316700352 -1.1966246454978213
		-2.3261618824439053e-15 4.7111006026432509 -0.55532917808478455
		-2.3261618824439053e-15 4.71110060264325 0.7272617567412869
		-2.3261618824439033e-15 3.2728331316700352 1.3685572241543269
		-2.3261618824439033e-15 1.8345656606968186 0.72726175674128746
		;
createNode joint -n "lip_bottom_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "3CDA0C39-4A3B-86E0-A61D-74853C85638D";
	setAttr ".t" -type "double3" 0 -3.5293226225179417 4.692932447458789 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_main_ctrl_dst" -p "lip_bottom_main_ctrl_offset";
	rename -uid "30C97232-4445-BA9E-DA6A-779093CB50B7";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_main_ctrl" -p "lip_bottom_main_ctrl_dst";
	rename -uid "5CA605B4-45B1-86D5-A32F-01AD57648C87";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_main_ctrlShape" -p "lip_bottom_main_ctrl";
	rename -uid "94418D1B-424C-08B2-6987-82A476DA102F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -4.9392170673225335 0.72726175674128835
		-2.3261618824439053e-15 -4.9392170673225326 -0.55532917808478388
		-2.3261618824439053e-15 -3.5009495963493169 -1.1966246454978204
		-2.3261618824439053e-15 -2.0626821253761012 -0.55532917808478366
		-2.3261618824439053e-15 -2.0626821253761021 0.72726175674128779
		-2.3261618824439033e-15 -3.5009495963493169 1.3685572241543278
		-2.3261618824439033e-15 -4.9392170673225335 0.72726175674128835
		;
createNode joint -n "lip_up_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "3B8F76F4-4671-C29D-E6F4-E786A2E09FC4";
	setAttr ".t" -type "double3" 0 3.9806640619028215 4.6929324474587872 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_ctrl_dst" -p "lip_up_ctrl_offset";
	rename -uid "A92B693C-4944-785B-C794-8598D7F2BC90";
	setAttr ".ds" 2;
createNode transform -n "lip_up_ctrl" -p "lip_up_ctrl_dst";
	rename -uid "2A29E8D7-492F-1D24-ECA4-74B6B613432C";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtJaw";
createNode nurbsCurve -n "lip_up_ctrlShape" -p "lip_up_ctrl";
	rename -uid "9D63A91A-4121-E63A-14C3-D1BDF2BD9A6F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "48FFC4DA-45F5-9670-3212-248A9ABF29EC";
	setAttr ".t" -type "double3" 0 -3.5293226225179417 4.692932447458789 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_ctrl_dst" -p "lip_bottom_ctrl_offset";
	rename -uid "5E25395E-4032-67B3-B085-02B209095FDA";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_ctrl" -p "lip_bottom_ctrl_dst";
	rename -uid "750EC6A3-4526-B90F-3B03-90B4A5D57EAE";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtJaw" 1;
createNode nurbsCurve -n "lip_bottom_ctrlShape" -p "lip_bottom_ctrl";
	rename -uid "B3E74B5F-497F-AD34-D630-A5A2238C7502";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_01_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "DE49B2BE-4238-568C-8D6A-50AEE8DA2C6E";
	setAttr ".t" -type "double3" 2.1571238348868174 3.7010368981212025 4.4279004483185327 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_l_ctrl_dst" -p "lip_up_01_l_ctrl_offset";
	rename -uid "123E2D2C-4272-6018-B5B5-BE8E4EB670EC";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_l_ctrl" -p "lip_up_01_l_ctrl_dst";
	rename -uid "459EF71F-4E70-C2C4-51C3-928B5549F4AD";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.18299999999999994;
	setAttr -k on ".wtJaw";
createNode nurbsCurve -n "lip_up_01_l_ctrlShape" -p "lip_up_01_l_ctrl";
	rename -uid "0FCBBE40-4857-5BFB-EBDC-03A2F9BFD1B2";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_02_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "BCB108E5-4F78-5DCF-2DDE-7894A65B3B05";
	setAttr ".t" -type "double3" 4.4340878828229044 2.9420488821425081 3.6197634178980547 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_l_ctrl_dst" -p "lip_up_02_l_ctrl_offset";
	rename -uid "9489890C-47C5-2DC2-B8AF-5DA3C46825A5";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_l_ctrl" -p "lip_up_02_l_ctrl_dst";
	rename -uid "1239F29F-4A7F-0308-9BE2-8795EADD4E6D";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.44399999999999995;
	setAttr -k on ".wtJaw" 0.044999999999999971;
createNode nurbsCurve -n "lip_up_02_l_ctrlShape" -p "lip_up_02_l_ctrl";
	rename -uid "7F86E3E5-4566-1696-0119-AFBA43DFE155";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_03_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "D412B1AB-4F86-E59A-1FA5-9AAEB106806E";
	setAttr ".t" -type "double3" 6.6311584553928107 1.4640195878682079 2.2919812848712109 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_l_ctrl_dst" -p "lip_up_03_l_ctrl_offset";
	rename -uid "BAA119CA-4CE2-ECFD-AB90-A29FDCD052AE";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_l_ctrl" -p "lip_up_03_l_ctrl_dst";
	rename -uid "5D00E170-48C7-DFCD-3A1B-5B83340552D3";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.66399999999999992;
	setAttr -k on ".wtJaw" 0.23799999999999996;
createNode nurbsCurve -n "lip_up_03_l_ctrlShape" -p "lip_up_03_l_ctrl";
	rename -uid "174153D0-479D-3020-67D1-35948C17DB54";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_01_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "C1167A78-4128-9850-A45E-A0A8B2FEE9E8";
	setAttr ".t" -type "double3" 2.2769640479360853 -3.0899085080039654 4.4279004483185354 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_l_ctrl_dst" -p "lip_bottom_01_l_ctrl_offset";
	rename -uid "76021007-49A5-EDF3-0EFE-2CABA32BE4DF";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_l_ctrl" -p "lip_bottom_01_l_ctrl_dst";
	rename -uid "3A13E85F-405B-1B23-D647-9EB68CCAAE3B";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner";
	setAttr -k on ".wtJaw" 1;
createNode nurbsCurve -n "lip_bottom_01_l_ctrlShape" -p "lip_bottom_01_l_ctrl";
	rename -uid "6AA47507-4678-2408-67C6-B4BB4C2B5740";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_02_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "9DEED455-41D6-46FD-243F-DF877D63BDCB";
	setAttr ".t" -type "double3" 4.5938748335552617 -2.6105476558068936 3.6197634178980556 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_l_ctrl_dst" -p "lip_bottom_02_l_ctrl_offset";
	rename -uid "00DD5A7F-4FEC-B066-58CC-F1BB63B231CC";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_l_ctrl" -p "lip_bottom_02_l_ctrl_dst";
	rename -uid "09C504F7-4A78-37D0-55F4-CA947BFA2753";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.13899999999999998;
	setAttr -k on ".wtJaw" 0.95500000000000007;
createNode nurbsCurve -n "lip_bottom_02_l_ctrlShape" -p "lip_bottom_02_l_ctrl";
	rename -uid "ED045AE3-4C2A-86B4-BE4A-16B22B9B96C4";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_03_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "9A859D00-47B6-744D-892C-678A480E6A66";
	setAttr ".t" -type "double3" 6.6311584553928107 -1.332252049948039 2.2919812848712091 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_l_ctrl_dst" -p "lip_bottom_03_l_ctrl_offset";
	rename -uid "B382FF68-46D9-3C05-7F95-2C9823071FEB";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_l_ctrl" -p "lip_bottom_03_l_ctrl_dst";
	rename -uid "44A01B4B-4A22-4150-613F-C7870F3964CA";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.46199999999999997;
	setAttr -k on ".wtJaw" 0.762;
createNode nurbsCurve -n "lip_bottom_03_l_ctrlShape" -p "lip_bottom_03_l_ctrl";
	rename -uid "92428EC9-44BA-6704-C59C-6994DA167C9C";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_01_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "B446F66E-4896-0294-15B8-178DA0DB6BFD";
	setAttr ".t" -type "double3" -2.15712 3.7010368049121425 4.4279004483185318 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_r_ctrl_dst" -p "lip_up_01_r_ctrl_offset";
	rename -uid "11DA092E-4C8C-C63A-D9EA-5991FD4C8E5B";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_r_ctrl" -p "lip_up_01_r_ctrl_dst";
	rename -uid "4BA7BD2C-48D7-0551-8B28-22BD1D2F169E";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.25;
	setAttr -k on ".wtJaw" 0.03;
createNode nurbsCurve -n "lip_up_01_r_ctrlShape" -p "lip_up_01_r_ctrl";
	rename -uid "5E90493B-48D1-8B6A-8098-E49EDF89DA7A";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_02_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "3D156B81-4400-0AB1-8753-84B14C493AAA";
	setAttr ".t" -type "double3" -4.43409 2.9420468049121453 3.6197634178980547 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_r_ctrl_dst" -p "lip_up_02_r_ctrl_offset";
	rename -uid "25E1787D-45D0-B1AE-BE1C-A58ED94E848A";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_r_ctrl" -p "lip_up_02_r_ctrl_dst";
	rename -uid "EFBC7EDF-4771-9823-47EF-56987042F975";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.5;
	setAttr -k on ".wtJaw" 0.095999999999999974;
createNode nurbsCurve -n "lip_up_02_r_ctrlShape" -p "lip_up_02_r_ctrl";
	rename -uid "3934FB15-4B50-DFEA-7C0F-11999E6060F2";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_up_03_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "7373930C-4264-7E90-D402-D2BC1B6E1A85";
	setAttr ".t" -type "double3" -6.63116 1.4640168049121485 2.2919812848712091 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_r_ctrl_dst" -p "lip_up_03_r_ctrl_offset";
	rename -uid "14A13E93-45C8-912A-884B-739EB0984816";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_r_ctrl" -p "lip_up_03_r_ctrl_dst";
	rename -uid "AAFF3CDE-45FD-30FE-0CA2-14AF400BA63C";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.75;
	setAttr -k on ".wtJaw" 0.26299999999999996;
createNode nurbsCurve -n "lip_up_03_r_ctrlShape" -p "lip_up_03_r_ctrl";
	rename -uid "97A0C276-4D40-7B10-CA05-7B81AE1CD084";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_01_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "EB6D4D2D-4FC1-8C18-8EFA-87B22217BE61";
	setAttr ".t" -type "double3" -2.277 -3.0899085080039654 4.4279004483185354 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_r_ctrl_dst" -p "lip_bottom_01_r_ctrl_offset";
	rename -uid "E254EC59-4FE0-BC95-80D5-59B1D8BB20FC";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_r_ctrl" -p "lip_bottom_01_r_ctrl_dst";
	rename -uid "1FC2E325-4DED-3500-D442-34BF057917F3";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.25;
	setAttr -k on ".wtJaw" 0.97;
createNode nurbsCurve -n "lip_bottom_01_r_ctrlShape" -p "lip_bottom_01_r_ctrl";
	rename -uid "6047C374-4A6A-E375-CB4A-A7AFE12D4404";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_02_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "E9DEF5AF-4873-10C4-7885-009C9259B22C";
	setAttr ".t" -type "double3" -4.594 -2.6105476558068936 3.6197634178980556 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_r_ctrl_dst" -p "lip_bottom_02_r_ctrl_offset";
	rename -uid "A0FE369A-44C9-8A54-D5C5-36AA791A1651";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_r_ctrl" -p "lip_bottom_02_r_ctrl_dst";
	rename -uid "F4F64BB1-43FF-E0A9-2A29-3793FBF39EFE";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.5;
	setAttr -k on ".wtJaw" 0.904;
createNode nurbsCurve -n "lip_bottom_02_r_ctrlShape" -p "lip_bottom_02_r_ctrl";
	rename -uid "3379580A-4A9C-2053-4D79-64B09A211C2F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode joint -n "lip_bottom_03_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "1DF9EC79-4042-C555-86FD-969A3C7C75D2";
	setAttr ".t" -type "double3" -6.6309999999999993 -1.332252049948039 2.2919812848712091 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_r_ctrl_dst" -p "lip_bottom_03_r_ctrl_offset";
	rename -uid "6D482956-4518-84AC-E3D2-AC8DC2E8C734";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_r_ctrl" -p "lip_bottom_03_r_ctrl_dst";
	rename -uid "7DA40A1B-4CBF-312F-CB29-9B870403B616";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.75;
	setAttr -k on ".wtJaw" 0.7370000000000001;
createNode nurbsCurve -n "lip_bottom_03_r_ctrlShape" -p "lip_bottom_03_r_ctrl";
	rename -uid "45052C45-45EC-DD12-E2DE-7795A77BAF28";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		-2.3261618824439053e-15 -1.4382674709732144 -0.55532917808478388
		-2.3261618824439053e-15 1.5078200733932445e-15 -1.1966246454978204
		-2.3261618824439053e-15 1.4382674709732175 -0.55532917808478366
		-2.3261618824439053e-15 1.4382674709732164 0.72726175674128779
		-2.3261618824439033e-15 1.5681328763289732e-15 1.3685572241543278
		-2.3261618824439033e-15 -1.4382674709732148 0.72726175674128835
		;
createNode transform -n "lip_l";
	rename -uid "098F31D4-4B68-53C3-F95D-7AAF8088592F";
	setAttr ".t" -type "double3" 8.4599859217225948 23.703690081043622 2.5036974936922727 ;
createNode locator -n "lip_lShape" -p "lip_l";
	rename -uid "0823FDFE-43AF-E527-B6C3-29A4442953F0";
	setAttr -k off ".v";
createNode transform -n "lip_r";
	rename -uid "E58BCF59-41C6-730C-2925-8FAA105551E4";
	setAttr ".t" -type "double3" -8.4599859217225948 23.703690081043622 2.5036974936922727 ;
createNode locator -n "lip_rShape" -p "lip_r";
	rename -uid "ADEE3515-4555-8435-0E97-8CAA9412BDE8";
	setAttr -k off ".v";
createNode transform -n "locator3";
	rename -uid "6381085E-4C91-6F05-1839-B083BD887BAB";
	setAttr ".t" -type "double3" 0 23.703690081043622 2.503697395324707 ;
	setAttr ".s" -type "double3" 1 1.0000000000000029 1 ;
createNode locator -n "locatorShape3" -p "locator3";
	rename -uid "02FB6120-466B-A62C-524C-BE98F1C3D968";
	setAttr -k off ".v";
createNode transform -n "SDK_grp";
	rename -uid "91720339-4253-A9F2-6C24-E3A1DD705556";
	setAttr ".v" no;
createNode joint -n "lip_up_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "10335834-4732-B3E5-35D3-119B298B50E6";
	setAttr ".t" -type "double3" 0 27.684354142946443 7.1966298427834943 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_sdk_ctrl_dst" -p "lip_up_sdk_ctrl_offset";
	rename -uid "D002E51E-48CE-07EA-9B4F-AA9985B81440";
	setAttr ".ds" 2;
createNode transform -n "lip_up_sdk_ctrl" -p "lip_up_sdk_ctrl_dst";
	rename -uid "5791B7B1-43FE-950D-71FA-7AB87337CC90";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_sdk_ctrlShape" -p "lip_up_sdk_ctrl";
	rename -uid "C885BC38-41A1-B86F-5FCB-9CA411BF84A8";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_up_01_l_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "CBFAB22F-4511-D494-B252-79AFAD966975";
	setAttr ".t" -type "double3" 2.1571238348868174 27.404726979164824 6.9315978436432397 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_l_sdk_ctrl_dst" -p "lip_up_01_l_sdk_ctrl_offset";
	rename -uid "7371F81D-450A-06C5-2864-11978079B5F4";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_l_sdk_ctrl" -p "lip_up_01_l_sdk_ctrl_dst";
	rename -uid "81489D42-4476-D9E8-BD68-B5B53163360B";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_01_l_sdk_ctrlShape" -p "lip_up_01_l_sdk_ctrl";
	rename -uid "B0BC90F5-4B2F-10C4-342B-4A8108C45B73";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_up_02_l_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "6B0DBCFD-4F52-0705-BFD0-349D9F4C182A";
	setAttr ".t" -type "double3" 4.4340878828229044 26.64573896318613 6.1234608132227617 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_l_sdk_ctrl_dst" -p "lip_up_02_l_sdk_ctrl_offset";
	rename -uid "E683F38F-4190-12B5-3466-7594BECE4BDE";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_l_sdk_ctrl" -p "lip_up_02_l_sdk_ctrl_dst";
	rename -uid "F9992B1F-4DCA-4D09-FFA9-0B951E374277";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_02_l_sdk_ctrlShape" -p "lip_up_02_l_sdk_ctrl";
	rename -uid "66D0A437-4235-721A-65FC-FE9569BDD451";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_up_03_l_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "C03C0205-4E41-C750-4223-D786CE58CC19";
	setAttr ".t" -type "double3" 6.6311584553928107 25.167709668911829 4.7956786801959179 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_l_sdk_ctrl_dst" -p "lip_up_03_l_sdk_ctrl_offset";
	rename -uid "C1AF25DA-4F98-5EE2-8D5F-9E98B6252663";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_l_sdk_ctrl" -p "lip_up_03_l_sdk_ctrl_dst";
	rename -uid "4897410B-4789-E6E4-9301-D195E668453A";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_03_l_sdk_ctrlShape" -p "lip_up_03_l_sdk_ctrl";
	rename -uid "C80FC4AD-49DD-B648-30CC-639165200E89";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "1D4EBB82-4FCB-3ACC-3DC9-6F8920570BEE";
	setAttr ".t" -type "double3" 0 20.17436745852568 7.196629842783496 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_sdk_ctrl_dst" -p "lip_bottom_sdk_ctrl_offset";
	rename -uid "5CA765CC-4E45-435C-B9EB-03AB3D21FCF0";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_sdk_ctrl" -p "lip_bottom_sdk_ctrl_dst";
	rename -uid "99590425-4DE9-1D9A-12D2-C2A4B2BA8A77";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_sdk_ctrlShape" -p "lip_bottom_sdk_ctrl";
	rename -uid "702F7E15-401C-B39F-2E8A-E1A3C7B536AD";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_01_l_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "D985ED34-46FD-224B-71A6-B898C02DA5C6";
	setAttr ".t" -type "double3" 2.2769640479360853 20.613781573039656 6.9315978436432424 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_l_sdk_ctrl_dst" -p "lip_bottom_01_l_sdk_ctrl_offset";
	rename -uid "E978F0C7-4B35-EDDE-2289-D1A5ACF43AD3";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_l_sdk_ctrl" -p "lip_bottom_01_l_sdk_ctrl_dst";
	rename -uid "5166A1AA-4FB5-926A-13BF-BEBB085E1059";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_01_l_sdk_ctrlShape" -p "lip_bottom_01_l_sdk_ctrl";
	rename -uid "003073C2-41CC-64F2-83DB-FA92C9CBBA15";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_02_l_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "2CBE07EE-470F-3453-B500-7B85B1E3D310";
	setAttr ".t" -type "double3" 4.5938748335552617 21.093142425236728 6.1234608132227626 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_l_sdk_ctrl_dst" -p "lip_bottom_02_l_sdk_ctrl_offset";
	rename -uid "5A9D267B-4DC6-E24E-5BB5-2DA217386306";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_l_sdk_ctrl" -p "lip_bottom_02_l_sdk_ctrl_dst";
	rename -uid "F926122E-481B-A235-A02C-8096276793F3";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_02_l_sdk_ctrlShape" -p "lip_bottom_02_l_sdk_ctrl";
	rename -uid "AC1A72AE-4297-9085-B397-00843A17936C";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_03_l_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "EC12A677-42D6-D9E1-0DBE-4B90FEA742D8";
	setAttr ".t" -type "double3" 6.6311584553928107 22.371438031095582 4.7956786801959161 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_l_sdk_ctrl_dst" -p "lip_bottom_03_l_sdk_ctrl_offset";
	rename -uid "4644764F-4DD7-C524-E859-82A9A58B06DA";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_l_sdk_ctrl" -p "lip_bottom_03_l_sdk_ctrl_dst";
	rename -uid "35030230-4A19-240F-F88F-CAA395B85C1C";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_03_l_sdk_ctrlShape" -p "lip_bottom_03_l_sdk_ctrl";
	rename -uid "8568322B-4D6B-968B-DB02-B2B095C27CC0";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_up_01_r_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "148B88C3-44EA-0BF5-2163-D885750F064F";
	setAttr ".t" -type "double3" -2.15712 27.404726885955764 6.9315978436432388 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_r_sdk_ctrl_dst" -p "lip_up_01_r_sdk_ctrl_offset";
	rename -uid "10676873-4EC2-4352-B5CD-44A9EDB6ABC4";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_r_sdk_ctrl" -p "lip_up_01_r_sdk_ctrl_dst";
	rename -uid "6BA3E086-4367-C948-FCFD-0EA07F62EB69";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_01_r_sdk_ctrlShape" -p "lip_up_01_r_sdk_ctrl";
	rename -uid "66E7B319-4323-B74B-109D-7A9EE7BEB4B1";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_up_02_r_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "F6F3CDDA-4587-C5C7-1946-AE9386E4E10F";
	setAttr ".t" -type "double3" -4.43409 26.645736885955767 6.1234608132227617 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_r_sdk_ctrl_dst" -p "lip_up_02_r_sdk_ctrl_offset";
	rename -uid "227B4A06-41CF-342A-7FA8-599D8248AB6B";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_r_sdk_ctrl" -p "lip_up_02_r_sdk_ctrl_dst";
	rename -uid "AB3F1923-42F2-3549-C913-A3BDE6A763EC";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_02_r_sdk_ctrlShape" -p "lip_up_02_r_sdk_ctrl";
	rename -uid "711507E7-43A4-F591-BC9E-35A857628A1C";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_up_03_r_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "19528A05-41E8-567B-27BA-8CABE6B17B82";
	setAttr ".t" -type "double3" -6.63116 25.16770688595577 4.7956786801959161 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_r_sdk_ctrl_dst" -p "lip_up_03_r_sdk_ctrl_offset";
	rename -uid "9EACCA28-4390-F4BB-DD4D-B9B2C66C90CC";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_r_sdk_ctrl" -p "lip_up_03_r_sdk_ctrl_dst";
	rename -uid "FE65A81E-426D-A17B-C3EF-F6807905712B";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_03_r_sdk_ctrlShape" -p "lip_up_03_r_sdk_ctrl";
	rename -uid "067AA1D3-4FC6-8342-6B18-65AF22AB00FF";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_01_r_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "AB2F7521-454E-00C7-419F-FA8CCC6206F6";
	setAttr ".t" -type "double3" -2.277 20.613781573039656 6.9315978436432424 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_r_sdk_ctrl_dst" -p "lip_bottom_01_r_sdk_ctrl_offset";
	rename -uid "5238D918-4110-55F1-3E19-0C9E7010D460";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_r_sdk_ctrl" -p "lip_bottom_01_r_sdk_ctrl_dst";
	rename -uid "862393FA-4ABB-BA0C-83E6-BA936E7AE5A6";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_01_r_sdk_ctrlShape" -p "lip_bottom_01_r_sdk_ctrl";
	rename -uid "322D0302-45A4-5E53-07B2-D5AC0A1E68B3";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_02_r_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "1434169F-4AE8-9B2B-57C0-DFB270E71693";
	setAttr ".t" -type "double3" -4.594 21.093142425236728 6.1234608132227626 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_r_sdk_ctrl_dst" -p "lip_bottom_02_r_sdk_ctrl_offset";
	rename -uid "D34492C2-4DFB-9147-27BB-28871BABF0A9";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_r_sdk_ctrl" -p "lip_bottom_02_r_sdk_ctrl_dst";
	rename -uid "D42EB0BA-4A6A-061C-D3F1-36944BE88C3D";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_02_r_sdk_ctrlShape" -p "lip_bottom_02_r_sdk_ctrl";
	rename -uid "EAFBA306-4BA0-485C-AA57-738E3605AEF7";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode joint -n "lip_bottom_03_r_sdk_ctrl_offset" -p "SDK_grp";
	rename -uid "56D05E42-44D8-5EBA-42E5-4D83BFBF4471";
	setAttr ".t" -type "double3" -6.6309999999999993 22.371438031095582 4.7956786801959161 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_r_sdk_ctrl_dst" -p "lip_bottom_03_r_sdk_ctrl_offset";
	rename -uid "3A8E0C19-44B3-EFCE-2062-BBB803D97F5E";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_r_sdk_ctrl" -p "lip_bottom_03_r_sdk_ctrl_dst";
	rename -uid "620B86A0-47F7-44D7-3663-A7A7FF79B13F";
	addAttr -s false -ci true -h true -sn "MUE_Control" -ln "MUE_Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_03_r_sdk_ctrlShape" -p "lip_bottom_03_r_sdk_ctrl";
	rename -uid "A430D3E6-48D4-C71C-C628-368407E2228D";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		-2.6184076451725127e-15 -1.6189632244522032 -0.62509758089444989
		-2.6184076451725127e-15 1.6972540206743966e-15 -1.3469617672874457
		-2.6184076451725127e-15 1.6189632244522076 -0.62509758089444933
		-2.6184076451725116e-15 1.6189632244522059 0.81863079189154331
		-2.6184076451725092e-15 1.7651441815013715e-15 1.5404949782845438
		-2.6184076451725092e-15 -1.6189632244522034 0.81863079189154442
		;
createNode transform -n "lip_geo";
	rename -uid "9377ACB4-40E5-1C63-36F5-739D96384EA6";
	setAttr -l on ".tx";
	setAttr -l on ".ty";
	setAttr -l on ".tz";
	setAttr -l on ".rx";
	setAttr -l on ".ry";
	setAttr -l on ".rz";
	setAttr -l on ".sx";
	setAttr -l on ".sy";
	setAttr -l on ".sz";
createNode mesh -n "lip_geoShape" -p "lip_geo";
	rename -uid "5B250E25-41C6-1765-D2F9-599C23808B5C";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.5 1 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr ".vcs" 2;
createNode mesh -n "polySurfaceShape1" -p "lip_geo";
	rename -uid "29953CEA-4764-91A1-F78A-29A43470E560";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 5 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 2 "e[3]" "e[5]";
	setAttr ".gtag[1].gtagnm" -type "string" "front";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "e[0]" "e[4]";
	setAttr ".gtag[2].gtagnm" -type "string" "left";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "e[1]";
	setAttr ".gtag[3].gtagnm" -type "string" "right";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "e[2]";
	setAttr ".gtag[4].gtagnm" -type "string" "rim";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "e[0:5]";
	setAttr ".pv" -type "double2" 0.5 0.5 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 62 ".uvst[0].uvsp[0:61]" -type "float2" 0 0 1 0 0 1 1 1 0.5
		 0 0.5 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1
		 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1
		 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 32 ".pt[0:31]" -type "float3"  1.7881393e-07 0 -2.0861626e-07 
		-1.7881393e-07 0 -2.0861626e-07 1.4230609e-06 0 -8.4936619e-07 -1.4230609e-06 0 -8.4936619e-07 
		0 0 -5.9604645e-08 0 0 1.7881393e-06 -3.8743019e-07 0 -2.8312206e-07 4.1127205e-06 
		0 -5.364418e-07 3.8743019e-07 0 -2.8312206e-07 -4.1127205e-06 0 -5.364418e-07 -1.7881393e-07 
		0 -2.2351742e-08 3.2633543e-06 0 3.9860606e-07 1.7881393e-07 0 -2.2351742e-08 -3.2633543e-06 
		0 3.9860606e-07 -5.9604645e-07 0 -9.3132257e-09 -4.3213367e-07 0 1.0291114e-07 5.9604645e-07 
		0 -9.3132257e-09 4.3213367e-07 0 1.0291114e-07 0 0 3.7252903e-08 -1.013279e-06 0 
		1.0617077e-06 0 0 3.7252903e-08 1.013279e-06 0 1.0617077e-06 4.1723251e-07 0 2.5331974e-07 
		1.758337e-06 0 1.3113022e-06 -4.1723251e-07 0 2.5331974e-07 -1.758337e-06 0 1.3113022e-06 
		-2.9802322e-08 0 -2.9802322e-08 7.4505806e-09 0 -1.6763806e-06 2.9802322e-08 0 -2.9802322e-08 
		-7.4505806e-09 0 -1.6763806e-06 0 0 -2.9802322e-08 0 0 -1.6763806e-06;
	setAttr -s 32 ".vt[0:31]"  -2.41091919 0 0.0061664581 2.41091919 0 0.0061664581
		 -2.41091919 0 -0.99383354 2.41091919 0 -0.99383354 0 0 0.5 0 0 -0.5 -4.55801964 0 -0.44472504
		 -4.55801964 0 -1.44472504 4.55801964 0 -0.44472504 4.55801964 0 -1.44472504 -7.054327965 0 -2.0080947876
		 -6.18414068 0 -2.50081635 7.054327965 0 -2.0080947876 6.18414068 0 -2.50081635 -7.11016989 0 -3.81802368
		 -6.2399826 0 -3.8180275 7.11016989 0 -3.81802368 6.2399826 0 -3.8180275 -7.052613735 0 -5.13457298
		 -6.24169731 0 -4.81891251 7.052613735 0 -5.13457298 6.24169731 0 -4.81891251 -4.62987614 0 -6.86960793
		 -4.22501564 0 -6.099336624 4.62987614 0 -6.86960793 4.22501564 0 -6.099336624 -2.10708189 0 -7.65933037
		 -2.085022449 0 -6.78942108 2.10708189 0 -7.65933037 2.085022449 0 -6.78942108 0 0 -7.65933037
		 0 0 -6.78942108;
	setAttr -s 48 ".ed[0:47]"  0 4 0 0 2 0 1 3 0 2 5 0 4 1 0 5 3 0 4 5 1
		 0 6 0 2 7 0 6 7 0 1 8 0 3 9 0 8 9 0 6 10 0 7 11 0 10 11 0 8 12 0 9 13 0 12 13 0 10 14 0
		 11 15 0 14 15 0 12 16 0 13 17 0 16 17 0 14 18 0 15 19 0 18 19 0 16 20 0 17 21 0 20 21 0
		 18 22 0 19 23 0 22 23 0 20 24 0 21 25 0 24 25 0 22 26 0 23 27 0 26 27 0 24 28 0 25 29 0
		 28 29 0 26 30 0 27 31 0 30 31 0 28 30 0 29 31 0;
	setAttr -s 16 -ch 64 ".fc[0:15]" -type "polyFaces" 
		f 4 0 6 -4 -2
		mu 0 4 0 4 5 2
		f 4 -7 4 2 -6
		mu 0 4 5 4 1 3
		f 4 1 8 -10 -8
		mu 0 4 6 7 8 9
		f 4 -3 10 12 -12
		mu 0 4 10 11 12 13
		f 4 9 14 -16 -14
		mu 0 4 14 15 16 17
		f 4 -13 16 18 -18
		mu 0 4 18 19 20 21
		f 4 15 20 -22 -20
		mu 0 4 22 23 24 25
		f 4 -19 22 24 -24
		mu 0 4 26 27 28 29
		f 4 21 26 -28 -26
		mu 0 4 30 31 32 33
		f 4 -25 28 30 -30
		mu 0 4 34 35 36 37
		f 4 27 32 -34 -32
		mu 0 4 38 39 40 41
		f 4 -31 34 36 -36
		mu 0 4 42 43 44 45
		f 4 33 38 -40 -38
		mu 0 4 46 47 48 49
		f 4 -37 40 42 -42
		mu 0 4 50 51 52 53
		f 4 39 44 -46 -44
		mu 0 4 54 55 56 57
		f 4 -43 46 45 -48
		mu 0 4 58 59 60 61;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode mesh -n "lip_geoShape2Orig" -p "lip_geo";
	rename -uid "E03F5E07-442B-11B3-FF75-299AE1CFA0B8";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 5 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 2 "e[2]" "e[4]";
	setAttr ".gtag[1].gtagnm" -type "string" "front";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "e[0]" "e[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "left";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 2 "e[1]" "e[48]";
	setAttr ".gtag[3].gtagnm" -type "string" "right";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 2 "e[46]" "e[62]";
	setAttr ".gtag[4].gtagnm" -type "string" "rim";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 4 "e[0:4]" "e[46]" "e[48]" "e[62]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 93 ".uvst[0].uvsp[0:92]" -type "float2" 0 0 1 0 0 1 1 1 0.5
		 0 0.5 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1
		 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1
		 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0.45577201 0
		 0 0.45577201 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201
		 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.54422796
		 1 0.45577201 1 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796
		 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 1
		 0.45577201 0.54422796 0 0.5 0.45577201;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 48 ".pt[0:47]" -type "float3"  0 20.017511 6.386292 0 20.017511 
		6.386292 0 21.972136 8.3409157 0 21.972136 8.3409157 0 19.030334 6.2524767 0 21.13928 
		8.3614225 0 21.066372 6.3609457 0 22.880089 8.1746626 0 21.066372 6.3609457 0 22.880089 
		8.1746626 0 26.447046 4.5290823 0 24.150066 8.6419144 0 26.447048 4.5290813 0 24.150066 
		8.6419144 0 28.501297 6.5833311 0 25.35252 9.6062288 0 28.501297 6.5833302 0 25.35252 
		9.6062288 0 29.995565 8.0775995 0 26.076939 10.52823 0 29.995565 8.0775986 0 26.076939 
		10.52823 0 28.644152 13.3675 0 26.671215 12.040205 0 28.644152 13.3675 0 26.671215 
		12.040205 0 28.714735 15.089572 0 26.73588 13.110717 0 28.714735 15.089572 0 26.73588 
		13.110717 0 28.389118 15.415188 0 26.410263 13.436333 0 20.908373 7.2771549 0 21.893013 
		7.1875868 0 25.400148 6.4035959 0 27.066172 7.9610829 0 28.209564 9.1945286 0 27.744942 
		12.762556 0 27.812828 14.187665 0 27.487211 14.513281 0 27.812828 14.187665 0 27.744942 
		12.762556 0 28.209564 9.1945276 0 27.066174 7.9610825 0 25.400148 6.4035954 0 21.893013 
		7.1875868 0 20.908373 7.2771549 0 19.991533 7.2136755;
	setAttr -s 48 ".vt[0:47]"  -2.73636556 -0.32864431 0.49021265 2.73636556 -0.32864431 0.49021265
		 -1.98293734 -0.32864431 -1.46441126 1.98293734 -0.32864431 -1.46441126 0 0.098036483 1.050708532
		 0 0.098036483 -1.058237314 -5.1733017 -0.86574781 -0.021544397 -3.74888587 -0.86574781 -1.83526111
		 5.1733017 -0.86574781 -0.021544397 3.74888587 -0.86574781 -1.83526111 -8.0065822601 -4.47201729 -1.79595053
		 -5.086343765 -1.26711071 -2.7038765 8.0065822601 -4.47201824 -1.79595053 5.086343765 -1.26711071 -2.7038765
		 -8.069963455 -4.47201729 -3.85019946 -5.13227892 -1.38618076 -3.78726077 8.069963455 -4.47201824 -3.85019946
		 5.13227892 -1.38618076 -3.78726077 -8.0046367645 -4.47201729 -5.34446812 -5.13369036 -1.28738856 -4.61046982
		 8.0046367645 -4.47201824 -5.34446812 5.13369036 -1.28738856 -4.61046982 -5.25485611 -1.15136027 -7.31371212
		 -3.4749999 -0.82853985 -5.66359615 5.25485611 -1.15136027 -7.31371212 3.4749999 -0.82853985 -5.66359615
		 -2.39151406 -0.32561573 -8.21003914 -1.71489501 -0.32561573 -6.23118401 2.39151406 -0.32561573 -8.21003914
		 1.71489501 -0.32561573 -6.23118401 0 0 -8.21003914 0 0 -6.23118401 -2.3929739 -0.32864428 -0.40065023
		 -4.52409267 -0.86574781 -0.84818572 -6.67561913 -3.011310577 -2.2097578 -6.73104858 -3.065579414 -3.82151365
		 -6.69613934 -3.020552635 -5.0099320412 -4.44364738 -1.0042277575 -6.56163502 -2.083129883 -0.3256157 -7.30813217
		 0 0 -7.30813217 2.083129883 -0.3256157 -7.30813217 4.44364738 -1.0042277575 -6.56163502
		 6.69613934 -3.020553112 -5.0099320412 6.73104858 -3.065579891 -3.82151365 6.67561913 -3.011311054 -2.2097578
		 4.52409267 -0.86574781 -0.84818572 2.3929739 -0.32864428 -0.40065023 0 0.098036483 0.089510024;
	setAttr -s 80 ".ed[0:79]"  0 4 0 0 32 0 2 5 0 4 1 0 5 3 0 0 6 0 2 7 0
		 1 8 0 3 9 0 6 10 0 7 11 0 8 12 0 9 13 0 10 14 0 11 15 0 12 16 0 13 17 0 14 18 0 15 19 0
		 16 20 0 17 21 0 18 22 0 19 23 0 20 24 0 21 25 0 22 26 0 23 27 0 24 28 0 25 29 0 26 30 0
		 27 31 0 28 30 0 29 31 0 6 33 0 10 34 0 14 35 0 18 36 0 22 37 0 26 38 0 30 39 0 28 40 0
		 24 41 0 20 42 0 16 43 0 12 44 0 8 45 0 1 46 0 4 47 1 32 2 0 33 7 0 34 11 0 35 15 0
		 36 19 0 37 23 0 38 27 0 39 31 0 40 29 0 41 25 0 42 21 0 43 17 0 44 13 0 45 9 0 46 3 0
		 47 5 1 32 33 1 33 34 1 34 35 1 35 36 1 36 37 1 37 38 1 38 39 1 39 40 1 40 41 1 41 42 1
		 42 43 1 43 44 1 44 45 1 45 46 1 46 47 1 47 32 1;
	setAttr -s 32 -ch 128 ".fc[0:31]" -type "polyFaces" 
		f 4 79 -2 0 47
		mu 0 4 92 63 0 4
		f 4 3 46 78 -48
		mu 0 4 4 1 90 92
		f 4 -6 1 64 -34
		mu 0 4 9 6 62 65
		f 4 7 45 77 -47
		mu 0 4 11 12 88 91
		f 4 -10 33 65 -35
		mu 0 4 17 14 64 67
		f 4 11 44 76 -46
		mu 0 4 19 20 86 89
		f 4 -14 34 66 -36
		mu 0 4 25 22 66 69
		f 4 15 43 75 -45
		mu 0 4 27 28 84 87
		f 4 -18 35 67 -37
		mu 0 4 33 30 68 71
		f 4 19 42 74 -44
		mu 0 4 35 36 82 85
		f 4 -22 36 68 -38
		mu 0 4 41 38 70 73
		f 4 23 41 73 -43
		mu 0 4 43 44 80 83
		f 4 -26 37 69 -39
		mu 0 4 49 46 72 75
		f 4 27 40 72 -42
		mu 0 4 51 52 78 81
		f 4 -30 38 70 -40
		mu 0 4 57 54 74 77
		f 4 31 39 71 -41
		mu 0 4 59 60 76 79
		f 4 -65 48 6 -50
		mu 0 4 65 62 7 8
		f 4 -66 49 10 -51
		mu 0 4 67 64 15 16
		f 4 -67 50 14 -52
		mu 0 4 69 66 23 24
		f 4 -68 51 18 -53
		mu 0 4 71 68 31 32
		f 4 -69 52 22 -54
		mu 0 4 73 70 39 40
		f 4 -70 53 26 -55
		mu 0 4 75 72 47 48
		f 4 -71 54 30 -56
		mu 0 4 77 74 55 56
		f 4 -72 55 -33 -57
		mu 0 4 79 76 61 58
		f 4 -73 56 -29 -58
		mu 0 4 81 78 53 50
		f 4 -74 57 -25 -59
		mu 0 4 83 80 45 42
		f 4 -75 58 -21 -60
		mu 0 4 85 82 37 34
		f 4 -76 59 -17 -61
		mu 0 4 87 84 29 26
		f 4 -77 60 -13 -62
		mu 0 4 89 86 21 18
		f 4 -78 61 -9 -63
		mu 0 4 91 88 13 10
		f 4 -79 62 -5 -64
		mu 0 4 92 90 3 5
		f 4 -49 -80 63 -3
		mu 0 4 2 63 92 5;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode mesh -n "lip_geoShape3Orig" -p "lip_geo";
	rename -uid "C7553FD5-4B39-0E9B-04C4-4BBD99850B66";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 5 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 2 "e[2]" "e[4]";
	setAttr ".gtag[1].gtagnm" -type "string" "front";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "e[0]" "e[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "left";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 2 "e[1]" "e[48]";
	setAttr ".gtag[3].gtagnm" -type "string" "right";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 2 "e[46]" "e[62]";
	setAttr ".gtag[4].gtagnm" -type "string" "rim";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 4 "e[0:4]" "e[46]" "e[48]" "e[62]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 93 ".uvst[0].uvsp[0:92]" -type "float2" 0 0 1 0 0 1 1 1 0.5
		 0 0.5 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1
		 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1
		 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0.45577201 0
		 0 0.45577201 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201
		 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.54422796
		 1 0.45577201 1 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796
		 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 1
		 0.45577201 0.54422796 0 0.5 0.45577201;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 48 ".vt[0:47]"  -2.73636556 19.68886757 6.87650442 2.73636556 19.68886757 6.87650442
		 -1.98293734 21.64349174 6.87650442 1.98293734 21.64349174 6.87650442 0 19.12837029 7.30318546
		 0 21.64343643 7.30318546 -5.1733017 20.20062447 6.33940125 -3.74888587 22.014341354 6.33940125
		 5.1733017 20.20062447 6.33940125 3.74888587 22.014341354 6.33940125 -8.0065822601 21.97502899 2.73313189
		 -5.086343765 22.88295555 5.93803787 8.0065822601 21.97502899 2.73313093 5.086343765 22.88295555 5.93803787
		 -8.069963455 24.029279709 2.73313165 -5.13227892 23.96633911 5.81896782 8.069963455 24.029277802 2.73313069
		 5.13227892 23.96633911 5.81896782 -8.0046367645 25.52354813 2.73313141 -5.13369036 24.78955078 5.9177599
		 8.0046367645 25.52354813 2.73313046 5.13369036 24.78955078 5.9177599 -5.25485611 27.49279213 6.053788185
		 -3.4749999 25.84267426 6.37660885 5.25485611 27.49279213 6.053788185 3.4749999 25.84267426 6.37660885
		 -2.39151406 28.3891201 6.87953281 -1.71489501 26.41026497 6.87953281 2.39151406 28.3891201 6.87953281
		 1.71489501 26.41026497 6.87953281 0 28.38911819 7.2051487 0 26.41026306 7.2051487
		 -2.3929739 20.57972908 6.8765049 -4.52409267 21.027265549 6.33940125 -6.67561913 22.38883781 4.19383812
		 -6.73104858 24.00059127808 4.13956928 -6.69613934 25.18901062 4.18459654 -4.44364738 26.74071312 6.20092106
		 -2.083129883 27.48721313 6.87953281 0 27.48721123 7.2051487 2.083129883 27.48721313 6.87953281
		 4.44364738 26.74071312 6.20092106 6.69613934 25.18901062 4.18459558 6.73104858 24.00059318542 4.13956881
		 6.67561913 22.38883781 4.19383764 4.52409267 21.027265549 6.33940125 2.3929739 20.57972908 6.8765049
		 0 20.089569092 7.30318546;
	setAttr -s 80 ".ed[0:79]"  0 4 0 0 32 0 2 5 0 4 1 0 5 3 0 0 6 0 2 7 0
		 1 8 0 3 9 0 6 10 0 7 11 0 8 12 0 9 13 0 10 14 0 11 15 0 12 16 0 13 17 0 14 18 0 15 19 0
		 16 20 0 17 21 0 18 22 0 19 23 0 20 24 0 21 25 0 22 26 0 23 27 0 24 28 0 25 29 0 26 30 0
		 27 31 0 28 30 0 29 31 0 6 33 0 10 34 0 14 35 0 18 36 0 22 37 0 26 38 0 30 39 0 28 40 0
		 24 41 0 20 42 0 16 43 0 12 44 0 8 45 0 1 46 0 4 47 1 32 2 0 33 7 0 34 11 0 35 15 0
		 36 19 0 37 23 0 38 27 0 39 31 0 40 29 0 41 25 0 42 21 0 43 17 0 44 13 0 45 9 0 46 3 0
		 47 5 1 32 33 1 33 34 1 34 35 1 35 36 1 36 37 1 37 38 1 38 39 1 39 40 1 40 41 1 41 42 1
		 42 43 1 43 44 1 44 45 1 45 46 1 46 47 1 47 32 1;
	setAttr -s 32 -ch 128 ".fc[0:31]" -type "polyFaces" 
		f 4 79 -2 0 47
		mu 0 4 92 63 0 4
		f 4 3 46 78 -48
		mu 0 4 4 1 90 92
		f 4 -6 1 64 -34
		mu 0 4 9 6 62 65
		f 4 7 45 77 -47
		mu 0 4 11 12 88 91
		f 4 -10 33 65 -35
		mu 0 4 17 14 64 67
		f 4 11 44 76 -46
		mu 0 4 19 20 86 89
		f 4 -14 34 66 -36
		mu 0 4 25 22 66 69
		f 4 15 43 75 -45
		mu 0 4 27 28 84 87
		f 4 -18 35 67 -37
		mu 0 4 33 30 68 71
		f 4 19 42 74 -44
		mu 0 4 35 36 82 85
		f 4 -22 36 68 -38
		mu 0 4 41 38 70 73
		f 4 23 41 73 -43
		mu 0 4 43 44 80 83
		f 4 -26 37 69 -39
		mu 0 4 49 46 72 75
		f 4 27 40 72 -42
		mu 0 4 51 52 78 81
		f 4 -30 38 70 -40
		mu 0 4 57 54 74 77
		f 4 31 39 71 -41
		mu 0 4 59 60 76 79
		f 4 -65 48 6 -50
		mu 0 4 65 62 7 8
		f 4 -66 49 10 -51
		mu 0 4 67 64 15 16
		f 4 -67 50 14 -52
		mu 0 4 69 66 23 24
		f 4 -68 51 18 -53
		mu 0 4 71 68 31 32
		f 4 -69 52 22 -54
		mu 0 4 73 70 39 40
		f 4 -70 53 26 -55
		mu 0 4 75 72 47 48
		f 4 -71 54 30 -56
		mu 0 4 77 74 55 56
		f 4 -72 55 -33 -57
		mu 0 4 79 76 61 58
		f 4 -73 56 -29 -58
		mu 0 4 81 78 53 50
		f 4 -74 57 -25 -59
		mu 0 4 83 80 45 42
		f 4 -75 58 -21 -60
		mu 0 4 85 82 37 34
		f 4 -76 59 -17 -61
		mu 0 4 87 84 29 26
		f 4 -77 60 -13 -62
		mu 0 4 89 86 21 18
		f 4 -78 61 -9 -63
		mu 0 4 91 88 13 10
		f 4 -79 62 -5 -64
		mu 0 4 92 90 3 5
		f 4 -49 -80 63 -3
		mu 0 4 2 63 92 5;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".vcs" 2;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "8767C095-47AD-08DF-3340-19ABEE8C4E51";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "EF3A7BDB-4C69-CA5D-6AE8-1EA6561C3646";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "CF5217ED-4FCA-E8F3-1E90-10B0C87D0B13";
createNode displayLayerManager -n "layerManager";
	rename -uid "FA962938-4D97-129A-2475-B9AEC5D17203";
createNode displayLayer -n "defaultLayer";
	rename -uid "227AB1C1-4658-2C08-DBDF-56A28036245B";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "62D36DEB-443C-4873-DCBC-399734C8A902";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "1AEA4170-423E-E9DD-D4E5-DB805F60AF93";
	setAttr ".g" yes;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "2D4F408D-4993-2FB0-FFD2-70BB281BF965";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n"
		+ "\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n"
		+ "            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n"
		+ "            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n"
		+ "            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n"
		+ "            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 1\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n"
		+ "            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n"
		+ "            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 798\n            -height 725\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n"
		+ "            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n"
		+ "            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n"
		+ "            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n"
		+ "                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n"
		+ "                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n"
		+ "                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 0\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n"
		+ "                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n"
		+ "                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n"
		+ "                -manageSequencer 1 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n"
		+ "                -showInvisible 0\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n"
		+ "                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n"
		+ "                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName;\n            stereoCameraView -e \n                -pluginObjects \"gpuCacheDisplayFilter\" 1 \n"
		+ "                $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 1\\n    -activeComponentsXray 0\\n    -displayTextures 1\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 798\\n    -height 725\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 1\\n    -activeComponentsXray 0\\n    -displayTextures 1\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 798\\n    -height 725\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "21B8FF1A-4BC5-C8A4-B996-07A0784AB921";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode multMatrix -n "root_ctrl_matrixSum";
	rename -uid "374C6B36-4BE6-5565-F770-C7A03BC79416";
	setAttr -s 3 ".i";
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "24E030A9-4E88-18A3-EE22-109B7057ACE8";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "64ED49C8-4556-93EA-E331-7B8069E3FCAA";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "164F1143-47DC-63BC-1083-2C9CD7E1FDE9";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "891A5CCF-4079-7971-29B5-92A0BFAC94C5";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode decomposeMatrix -n "decomposeMatrix1_TEST";
	rename -uid "E7D642DD-4407-F195-31AA-3E8D19782551";
createNode multMatrix -n "lip_lw_ctrl_result_mm";
	rename -uid "C5439465-4983-3B6B-6BD2-4BA0E936586E";
createNode math_LerpMatrix -n "lip_lw_ctrl_lerpMatJaw_lm";
	rename -uid "6F6EE874-4014-D1E3-C737-BDA2FFBFBD46";
	setAttr ".input2" -type "matrix" 0 0 -9.9999999999999998e-13 0 -0.47299333031369994 0.88106600744708974 0 0
		 0.88106600744708974 0.47299333031369994 0 0 6.6074806640905734 2.2263180073019662 0 1;
createNode floatCondition -n "floatCondition8";
	rename -uid "E3F28B47-4A87-5F47-861A-7A9A7049CD2F";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_lw_ctrl_constrainR_mm2";
	rename -uid "D94D72D3-437F-9A33-8FAC-228826FE413B";
	setAttr -s 2 ".i";
	setAttr ".i[3]" -type "matrix" 1.3325775686612509 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr ".i[5]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 23.703690081043622 10.420095438416912 1;
createNode multMatrix -n "multMatrix2";
	rename -uid "CFB29B07-4FF6-B419-0BB5-58AB67A22D57";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "F23079C1-4FAD-6DA7-8E77-34A04A53EF1E";
createNode dagPose -n "bindPose1";
	rename -uid "AD1F7849-4A49-53D4-653B-76B5FCE43FDB";
	setAttr -s 16 ".wm";
	setAttr -s 16 ".xm";
	setAttr ".xm[0]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[1]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 27.684354142946443 7.1966298427834943 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[2]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.1571238348868174 27.404726979164824
		 6.9315978436432406 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[3]" -type "matrix" "xform" 1 1 1 0 0 0 0 4.4340878828229044 26.64573896318613
		 6.1234608132227617 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[4]" -type "matrix" "xform" 1 1 1 0 0 0 0 6.6311584553928107 25.167709668911829
		 4.7956786801959197 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[5]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 20.17436745852568 7.1966298427834978 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[6]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.2769640479360862 20.613781573039653
		 6.9315978436432442 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[7]" -type "matrix" "xform" 1 1 1 0 0 0 0 4.5938748335552617 21.093142425236728
		 6.1234608132227635 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[8]" -type "matrix" "xform" 1 1 1 0 0 0 0 6.6311584553928107 22.371438031095582
		 4.795678680195917 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[9]" -type "matrix" "xform" 1 1 1 0 0 0 0 -2.1571199999999995 27.404726885955764
		 6.9315978436432388 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[10]" -type "matrix" "xform" 1 1 1 0 0 0 0 -4.4340900000000003 26.645736885955767
		 6.1234608132227617 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[11]" -type "matrix" "xform" 1 1 1 0 0 0 0 -6.6311600000000004 25.16770688595577
		 4.7956786801959161 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[12]" -type "matrix" "xform" 1 1 1 0 0 0 0 -2.277000000000001 20.613781573039656
		 6.9315978436432424 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[13]" -type "matrix" "xform" 1 1 1 0 0 0 0 -4.5940000000000003 21.093142425236728
		 6.1234608132227635 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[14]" -type "matrix" "xform" 1 1 1 0 0 0 0 -6.6309999999999993 22.371438031095582
		 4.795678680195917 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[15]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 21.338128624816161
		 0.32196966617824962 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.1724340399637716 -0.68575979895424943 -0.1724340399637716 0.68575979895424943 1
		 1 1 yes;
	setAttr -s 16 ".m";
	setAttr -s 16 ".p";
	setAttr ".bp" yes;
createNode multMatrix -n "mouth_master_ctrl_matrixSum";
	rename -uid "86F50BCF-4128-576B-4A33-7B9941B1DC79";
	setAttr -s 3 ".i";
createNode composeMatrix -n "mouth_master_ctrl_composeScaleMatrix_cm";
	rename -uid "B09C60CC-45DA-819D-676D-D384B82B0450";
createNode inverseMatrix -n "mouth_master_ctrl_inverseScaleMatrix_im";
	rename -uid "66390436-4BDD-1DE6-BF7D-6C885971B528";
createNode multMatrix -n "jaw_ctrl_matrixSum";
	rename -uid "1AAA506D-4BDD-2EB5-985C-BBA3D0CDFDAB";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_l_main_ctrl_matrixSum";
	rename -uid "28628B93-49E2-96F7-DFAF-11AFC18E0D12";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_r_main_ctrl_matrixSum";
	rename -uid "3FFA6EF6-41BC-BD9E-078B-35AD75DA689F";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_main_ctrl_matrixSum";
	rename -uid "4C34FB4D-47C0-DF60-834A-3286CEB5DD1E";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_main_ctrl_matrixSum";
	rename -uid "9426DEB0-40D1-6AB6-9AB2-F28E3A62D1BF";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_ctrl_matrixSum";
	rename -uid "9F0CFE9B-4EA1-C9A8-3CDB-74B2E13472FC";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_ctrl_matrixSum";
	rename -uid "EE7A1460-4BFA-0E2F-1868-7EBFC3DB15EF";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_l_ctrl_matrixSum";
	rename -uid "F944AF58-495B-261C-3A50-78BB8DF6D655";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_l_ctrl_matrixSum";
	rename -uid "37952B66-46A0-0046-712D-B9986D08DBD0";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_l_ctrl_matrixSum";
	rename -uid "AE803768-46DC-A1E8-0492-86946D7F0968";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_l_ctrl_matrixSum";
	rename -uid "493585C3-4954-4B09-54E3-FAB424E8BAD5";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_l_ctrl_matrixSum";
	rename -uid "8328FDB7-49C8-CC2D-5C94-EBBBD61970AB";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_l_ctrl_matrixSum";
	rename -uid "6F825559-4F8D-B0EF-3C52-03BF3B080D76";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_r_ctrl_matrixSum";
	rename -uid "1531C0B1-4CAD-E81A-09A8-82A5E5CEFDD5";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_r_ctrl_matrixSum";
	rename -uid "C3EADDE5-48A0-EF61-EBA4-4A8DD0868441";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_r_ctrl_matrixSum";
	rename -uid "90F97103-46B5-37DE-58EB-40922EB491C1";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_r_ctrl_matrixSum";
	rename -uid "7603E0B4-476A-902E-8775-9EA900D88689";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_r_ctrl_matrixSum";
	rename -uid "81A2DC2A-4496-D374-200C-3B9D2EE14FB2";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_r_ctrl_matrixSum";
	rename -uid "D4C52365-4D6D-4685-8E35-4D87441F63CD";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_sdk_ctrl_matrixSum";
	rename -uid "C1307CD8-4437-11C0-9380-FE97B33F2655";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_l_sdk_ctrl_matrixSum";
	rename -uid "E2E3C01A-4CED-E190-9E4E-939F4D6B640E";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_l_sdk_ctrl_matrixSum";
	rename -uid "AC189405-4B62-4C51-4F72-23B349D510AB";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_l_sdk_ctrl_matrixSum";
	rename -uid "89F56922-4C23-FB90-4ED8-76B92A8AD653";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_sdk_ctrl_matrixSum";
	rename -uid "7448439C-447F-977A-6784-D584AEF3AAC7";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_l_sdk_ctrl_matrixSum";
	rename -uid "982F9630-40B8-D108-5D38-DA913BD756BA";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_l_sdk_ctrl_matrixSum";
	rename -uid "46C5D9CC-42FB-9D8B-D56B-2F9D9016CE3A";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_l_sdk_ctrl_matrixSum";
	rename -uid "F287FDAA-4838-36B6-2574-CEB2E3F3A80C";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_r_sdk_ctrl_matrixSum";
	rename -uid "453A1F21-4736-0E60-A88D-79B848D1A591";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_r_sdk_ctrl_matrixSum";
	rename -uid "DCFFF2D6-403E-B2C3-2952-DF926285FE70";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_r_sdk_ctrl_matrixSum";
	rename -uid "E34CFBA2-4CAB-DF7C-84CE-E3A58E4F8726";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_r_sdk_ctrl_matrixSum";
	rename -uid "8D4809E5-4B0E-7217-324B-6CB5050BE4C3";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_r_sdk_ctrl_matrixSum";
	rename -uid "F0DAF5BF-4273-D501-3F46-92888DB5AC76";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_r_sdk_ctrl_matrixSum";
	rename -uid "CB21540D-4E83-1233-CC52-82AC1CF73C15";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_ctrl_jaw_mm";
	rename -uid "D091F557-4D67-E498-C028-CF86B6A042B6";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.0553070516148626 8.8431119913253653 0 1;
createNode math_LerpMatrix -n "lip_up_ctrl_lerpMatJaw_lm";
	rename -uid "D4341615-4CBC-6ACB-1E11-E3AAC0A13B41";
createNode floatCondition -n "floatCondition9";
	rename -uid "C70FA153-4112-F117-D6A9-B4B6B4FF3A08";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_ctrl_result_mm";
	rename -uid "27359EF6-4A34-47C5-61C9-A1917469A624";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_result_dm";
	rename -uid "F4434269-4539-08A6-93C2-C6981076E04B";
createNode multMatrix -n "lip_up_ctrl_jaw_R_mm";
	rename -uid "C7C543A3-4D96-E311-8DD8-F592794474E0";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.0553070516148626 8.8431119913253653 0 1;
createNode pickMatrix -n "lip_up_ctrl_jaw_R_mm1";
	rename -uid "B91E522C-4D55-2499-1003-6F9DF0A73095";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_ctrl_lerpMatJaw_R_lm";
	rename -uid "A0D740A0-4FC7-4A50-BF70-A49F02398304";
createNode floatCondition -n "floatCondition10";
	rename -uid "0C2D367F-47E1-5A19-7337-04A338534532";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_ctrl_result_R_mm";
	rename -uid "3C68F76D-443E-2071-52C7-47AAA7BD1CF0";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_result_R_dm";
	rename -uid "D46241EA-4F87-C759-03C6-16B9B0AD3389";
createNode multMatrix -n "lip_bottom_ctrl_jaw_mm";
	rename -uid "79B335C5-4B63-382D-9195-F1BFF371E297";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.6074806640905814 2.2263180073019591 0 1;
createNode math_LerpMatrix -n "lip_bottom_ctrl_lerpMatJaw_lm";
	rename -uid "40941BC6-4C1F-B99B-BB6D-A3B01EC8AA38";
createNode floatCondition -n "floatCondition11";
	rename -uid "C4CEF252-4373-23F6-41CF-71A56539AFA8";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_ctrl_result_mm";
	rename -uid "00509579-441C-DD5E-6144-4CA1B5CD5D82";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_result_dm";
	rename -uid "68FE37E7-4AE2-5F88-0F59-278452C62324";
createNode multMatrix -n "lip_bottom_ctrl_jaw_R_mm";
	rename -uid "891C6EAC-4C2E-23FD-31F8-14A1DD4DE7FE";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.6074806640905814 2.2263180073019591 0 1;
createNode pickMatrix -n "lip_bottom_ctrl_jaw_R_mm1";
	rename -uid "9FED801A-47E0-8543-8E4B-0D87515A3D66";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_ctrl_lerpMatJaw_R_lm";
	rename -uid "1BAE85E7-4D56-C9F7-7DE3-A8BCB898C200";
createNode floatCondition -n "floatCondition12";
	rename -uid "189F2E56-425C-373D-484B-05B45C1A4B58";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_ctrl_result_R_mm";
	rename -uid "A4717EB1-4CCD-94F6-82B4-F4B11B8041DF";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_result_R_dm";
	rename -uid "699EE1A6-4B64-0B78-0A26-568C7654C769";
createNode multMatrix -n "lip_up_01_l_ctrl_mainTop_mm";
	rename -uid "CAFB6B35-43EF-2877-8277-5BBB6C19BF4A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.1571238348868174 -0.279627163781619 -0.26503199914025455 1;
createNode multMatrix -n "lip_up_01_l_ctrl_mainCorner_mm";
	rename -uid "87C728B2-4A63-2244-34D5-CB9FFA1C5E85";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.302862086835777 3.7010368981212025 4.427900349950967 1;
createNode math_LerpMatrix -n "lip_up_01_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "FC0DE1D9-4E53-5888-21C4-7A910B222B13";
createNode multMatrix -n "lip_up_01_l_ctrl_jaw_mm";
	rename -uid "AD9C5FA3-41F6-582E-3CDC-DFA7C314AA51";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581497298799 8.4713836346454983 -2.1571238348868174 1;
createNode math_LerpMatrix -n "lip_up_01_l_ctrl_lerpMatJaw_lm";
	rename -uid "1E2DFB9B-4BDF-2499-83F8-99B30D37C903";
createNode floatCondition -n "floatCondition13";
	rename -uid "F01FDF46-44F8-F1F0-C642-68A3B6E03650";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_l_ctrl_result_mm";
	rename -uid "286528E0-46B9-98FB-237B-B8B3B7C0A732";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_result_dm";
	rename -uid "5B507AF9-4F2E-39B7-E19A-13817AFD6236";
createNode multMatrix -n "lip_up_01_l_ctrl_jaw_R_mm";
	rename -uid "BD5A193E-47BD-F771-186F-C1AFF39F45D3";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581497298799 8.4713836346454983 -2.1571238348868174 1;
createNode pickMatrix -n "lip_up_01_l_ctrl_jaw_R_mm1";
	rename -uid "C4321BA8-4855-BEDA-A51D-03BE769EE67C";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_01_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "500481E8-4FCC-701E-D261-00BEE45A8181";
createNode floatCondition -n "floatCondition14";
	rename -uid "AC2E80E8-483C-9BEA-D19A-F285EA445009";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_l_ctrl_result_R_mm";
	rename -uid "DCA55FB9-4EFD-5921-B5B3-63A230DAF3E1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_result_R_dm";
	rename -uid "D652DE2B-4572-8D65-4104-F2A2F63815D5";
createNode multMatrix -n "lip_up_02_l_ctrl_mainTop_mm";
	rename -uid "F217D205-45B4-B885-EC51-0AB60B937DFF";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.4340878828229044 -1.0386151797603134 -1.0731690295607326 1;
createNode multMatrix -n "lip_up_02_l_ctrl_mainCorner_mm";
	rename -uid "90994365-49C4-D8A8-492F-838C6D9F1A6E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.0258980388996903 2.9420488821425081 3.619763319530489 1;
createNode math_LerpMatrix -n "lip_up_02_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "46D4183D-4D6A-8B30-8B8B-5282F8330349";
createNode multMatrix -n "lip_up_02_l_ctrl_jaw_mm";
	rename -uid "9F28C030-457B-4805-8A5A-50BEA56CD174";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010323522131111 7.4204216683385518 -4.4340878828229044 1;
createNode math_LerpMatrix -n "lip_up_02_l_ctrl_lerpMatJaw_lm";
	rename -uid "B54B2EC9-40D9-C424-2A77-5D94C2E5252C";
createNode floatCondition -n "floatCondition15";
	rename -uid "BEE4E0F0-4B55-B4D9-7FC9-93A76CE6A1DD";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_l_ctrl_result_mm";
	rename -uid "59989F78-41A6-4526-4AF3-6898468E012E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_result_dm";
	rename -uid "34633539-4373-F5E8-FD5E-04921E78247C";
createNode multMatrix -n "lip_up_02_l_ctrl_jaw_R_mm";
	rename -uid "14D79B19-4DFD-5FE1-E8FF-8E819C7BB8CD";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010323522131111 7.4204216683385518 -4.4340878828229044 1;
createNode pickMatrix -n "lip_up_02_l_ctrl_jaw_R_mm1";
	rename -uid "165FAC0F-4835-3A67-FF18-6984D85827BB";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_02_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "4F262D95-453E-2489-42F2-55BAD99100C0";
createNode floatCondition -n "floatCondition16";
	rename -uid "AB950691-4596-64E8-37D4-62B3C82F98C4";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_l_ctrl_result_R_mm";
	rename -uid "0A2D535B-4637-821E-E34D-0084C37804A9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_result_R_dm";
	rename -uid "667E4559-425F-A99A-1E68-278711D52189";
createNode multMatrix -n "lip_up_03_l_ctrl_mainTop_mm";
	rename -uid "27ED0422-4788-D48F-D09F-FAB4B5B62774";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 -2.5166444740346137 -2.4009511625875763 1;
createNode multMatrix -n "lip_up_03_l_ctrl_mainCorner_mm";
	rename -uid "23C7FDD9-4A8B-6CF1-1775-B8865BAEC9DB";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -1.8288274663297841 1.4640195878682079 2.2919811865036452 1;
createNode math_LerpMatrix -n "lip_up_03_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "07D87BBD-4D86-C83B-4FE5-EEBD4361CCC4";
createNode multMatrix -n "lip_up_03_l_ctrl_jaw_mm";
	rename -uid "C45B4FDA-4457-4A53-A972-4A857E8651BE";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302666477075789 5.490148206111062 -6.6311584553928107 1;
createNode math_LerpMatrix -n "lip_up_03_l_ctrl_lerpMatJaw_lm";
	rename -uid "1B7DAB19-4F7B-D703-BD40-E1A0339FAFEA";
createNode floatCondition -n "floatCondition17";
	rename -uid "F9A5C913-4C16-1347-A305-AE88E9DC3B5E";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_l_ctrl_result_mm";
	rename -uid "4D92631B-4ADB-7808-AC8F-7F893579D014";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_result_dm";
	rename -uid "DDA33BD6-4F55-0329-036D-3ABCFB9B0F79";
createNode multMatrix -n "lip_up_03_l_ctrl_jaw_R_mm";
	rename -uid "BB444132-4270-591E-0360-88A6D7DA4733";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302666477075789 5.490148206111062 -6.6311584553928107 1;
createNode pickMatrix -n "lip_up_03_l_ctrl_jaw_R_mm1";
	rename -uid "13A97C03-409F-F789-DE51-D2A3D3570EF9";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_03_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "89179FBA-42AB-40CA-10EE-F0B86653765F";
createNode floatCondition -n "floatCondition18";
	rename -uid "A7C13B6B-498C-5AEF-A0FB-A6A53382D08A";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_l_ctrl_result_R_mm";
	rename -uid "3D16D1DB-4ED5-923C-6BFA-E8B4691E9FD9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_result_R_dm";
	rename -uid "21B70A5F-404F-F736-7D2B-53B4789A5BA4";
createNode multMatrix -n "lip_bottom_01_l_ctrl_mainTop_mm";
	rename -uid "8DE066A0-4068-A3F8-E671-F89611120395";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.2769640479360853 0.43941411451397627 -0.26503199914025366 1;
createNode multMatrix -n "lip_bottom_01_l_ctrl_mainCorner_mm";
	rename -uid "34E8DB86-4490-8B55-07EB-6CB613CC55C5";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.1830218737865099 -3.0899085080039654 4.4279003499509697 1;
createNode math_LerpMatrix -n "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "D88EF4B6-41E7-E164-2C1A-27B64B452A64";
createNode multMatrix -n "lip_bottom_01_l_ctrl_jaw_mm";
	rename -uid "E201DAD3-4EDD-2DF4-9DC4-B7B044F6D6E7";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515472 2.4881124788796392 -2.2769640479360853 1;
createNode math_LerpMatrix -n "lip_bottom_01_l_ctrl_lerpMatJaw_lm";
	rename -uid "6890B396-4097-21B5-C0F3-7D9F1DF081A2";
createNode floatCondition -n "floatCondition19";
	rename -uid "E99D508D-4AEC-5FB7-F5BD-608E343CB253";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_l_ctrl_result_mm";
	rename -uid "D9FD27BD-42A1-0083-EEA8-A3977E79CDE6";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_result_dm";
	rename -uid "9E24D6C7-4F30-0A97-F3C9-6584E9E235E5";
createNode multMatrix -n "lip_bottom_01_l_ctrl_jaw_R_mm";
	rename -uid "1B9C5D68-4634-1EA6-9F39-6DA06A738D5B";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515472 2.4881124788796392 -2.2769640479360858 1;
createNode pickMatrix -n "lip_bottom_01_l_ctrl_jaw_R_mm1";
	rename -uid "3BAA98D9-48C3-17EB-A001-1B9AB6E1CBFD";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "8FC74EC8-4927-7CFA-8A98-47AC4E9189C8";
createNode floatCondition -n "floatCondition20";
	rename -uid "8DD7ADD6-4E23-53A7-282A-37B4D555B2AE";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_l_ctrl_result_R_mm";
	rename -uid "531969EF-455B-E424-8CF3-B8A1F15E9C59";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_result_R_dm";
	rename -uid "D2F27CD9-4FB1-9F9A-F31E-D9A86006A14A";
createNode multMatrix -n "lip_bottom_02_l_ctrl_mainTop_mm";
	rename -uid "A3C34040-44A4-7523-1CFD-A4990A4B8F64";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.5938748335552617 0.91877496671104808 -1.0731690295607335 1;
createNode multMatrix -n "lip_bottom_02_l_ctrl_mainCorner_mm";
	rename -uid "E4C0BBA0-4925-3759-E208-08A2A4716036";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -3.8661110881673331 -2.6105476558068936 3.6197633195304899 1;
createNode math_LerpMatrix -n "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "9FBAB734-40CE-B326-4EC3-1B9A70F880A4";
createNode multMatrix -n "lip_bottom_02_l_ctrl_jaw_mm";
	rename -uid "91BCA8C8-4A58-B6CB-9FC0-9B92232B4AEB";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861203 2.52821760568294 -4.5938748335552617 1;
createNode math_LerpMatrix -n "lip_bottom_02_l_ctrl_lerpMatJaw_lm";
	rename -uid "4F8A5751-4717-B7B1-79ED-06AD4E925B09";
createNode floatCondition -n "floatCondition21";
	rename -uid "55F823B3-4493-7429-D02D-2FA094F0090F";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_l_ctrl_result_mm";
	rename -uid "FB66D82B-4FBC-13BE-F4A1-A5B9A523F85C";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_result_dm";
	rename -uid "D91A0596-4727-D163-F10D-4F8449F80091";
createNode multMatrix -n "lip_bottom_02_l_ctrl_jaw_R_mm";
	rename -uid "DCCCCE10-44A8-C793-84F6-4A82ED54237B";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861203 2.52821760568294 -4.5938748335552617 1;
createNode pickMatrix -n "lip_bottom_02_l_ctrl_jaw_R_mm1";
	rename -uid "5D726325-4441-B350-A397-3EA49FF053E6";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "88ED35FB-4C3C-142B-4B04-F2B1413A3344";
createNode floatCondition -n "floatCondition22";
	rename -uid "D911F597-41E4-B75F-B374-A9BD56D05452";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_l_ctrl_result_R_mm";
	rename -uid "82B2F688-4115-7FC1-7B71-7480450F9F92";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_result_R_dm";
	rename -uid "1ADAB70B-4B5D-9861-D002-12A08CB8C265";
createNode multMatrix -n "lip_bottom_03_l_ctrl_mainTop_mm";
	rename -uid "84F9F112-4BD6-4846-3EEC-3295C5A50983";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 2.1970705725699027 -2.4009511625875799 1;
createNode multMatrix -n "lip_bottom_03_l_ctrl_mainCorner_mm";
	rename -uid "D1F5B9EC-4968-2325-4FB2-9EB0B2969FB2";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -1.8288274663297841 -1.332252049948039 2.2919811865036435 1;
createNode math_LerpMatrix -n "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "97507280-4DC5-F0CC-CFDC-20AB0A6BE9C6";
createNode multMatrix -n "lip_bottom_03_l_ctrl_jaw_mm";
	rename -uid "49ECAD30-4DDC-9FB0-EBBB-E190796AEF62";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400284 3.026448318442764 -6.6311584553928107 1;
createNode math_LerpMatrix -n "lip_bottom_03_l_ctrl_lerpMatJaw_lm";
	rename -uid "C471732B-41EC-6BED-B6A0-3FBA4CFDD093";
createNode floatCondition -n "floatCondition23";
	rename -uid "8368DBEC-4F01-1D88-2825-30AD27717D11";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_l_ctrl_result_mm";
	rename -uid "53897160-421B-A9D5-680B-49BDCE9AF0AB";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_result_dm";
	rename -uid "D9818E12-4C22-1777-DB93-90B48E1C5FAA";
createNode multMatrix -n "lip_bottom_03_l_ctrl_jaw_R_mm";
	rename -uid "8654F74C-4BB6-1D46-4EA1-199809216394";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400284 3.026448318442764 -6.6311584553928107 1;
createNode pickMatrix -n "lip_bottom_03_l_ctrl_jaw_R_mm1";
	rename -uid "8E8DC684-4895-0D13-FC00-A495837C51A1";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "3D9DC052-4D8A-6F0A-7AB9-8396BE562E1F";
createNode floatCondition -n "floatCondition24";
	rename -uid "C17EB5FE-4121-E0BD-F302-8CACC635137C";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_l_ctrl_result_R_mm";
	rename -uid "4EF2CFE0-41CA-D90C-2AF2-3382BE828900";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_result_R_dm";
	rename -uid "A0522F45-43FB-AB97-3982-3FA2A31C7A1E";
createNode multMatrix -n "lip_up_01_r_ctrl_mainTop_mm";
	rename -uid "73D2DB9B-41A2-624E-57BE-27AE7F48404E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.1571199999999999 -0.27962725699067903 -0.26503199914025544 1;
createNode multMatrix -n "lip_up_01_r_ctrl_mainCorner_mm";
	rename -uid "AF259ACB-436F-9FBF-9B68-2686A7D1A176";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.3028659217225949 3.7010368049121425 4.4279003499509662 1;
createNode math_LerpMatrix -n "lip_up_01_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "393E016A-411C-4DAB-2F55-71897CA90BE4";
createNode multMatrix -n "lip_up_01_r_ctrl_jaw_mm";
	rename -uid "48216831-44C6-428F-5253-0C8F41477E34";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581938171426 8.471383552522159 2.1571199999999999 1;
createNode math_LerpMatrix -n "lip_up_01_r_ctrl_lerpMatJaw_lm";
	rename -uid "D4EAC7DA-48D7-6B57-81A2-7DBCFC6A2BA4";
createNode floatCondition -n "floatCondition25";
	rename -uid "90381581-4E71-B981-F261-C7B4C1D11026";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_r_ctrl_result_mm";
	rename -uid "0F097879-4BDC-AB2E-481E-D9B0F5CEA139";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_result_dm";
	rename -uid "32BA1AC1-4176-668F-4143-5AA69D843F8F";
createNode multMatrix -n "lip_up_01_r_ctrl_jaw_R_mm";
	rename -uid "9E802242-4E83-104F-20CF-78BC1A77EAF0";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581938171426 8.471383552522159 2.1571199999999995 1;
createNode pickMatrix -n "lip_up_01_r_ctrl_jaw_R_mm1";
	rename -uid "511F3FB9-4925-48E7-B8DC-C7A70BA0BBD8";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_01_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "A2E04D1A-44FB-92F8-27BC-73AAB90516A3";
createNode floatCondition -n "floatCondition26";
	rename -uid "18D4F7E8-4BA1-93B1-66CB-A58C791D0EB4";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_r_ctrl_result_R_mm";
	rename -uid "A71819C8-4141-FDBE-8F2B-D48043AA47E3";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_result_R_dm";
	rename -uid "A5009E53-4B24-FB95-0D99-A780F533FCBC";
createNode multMatrix -n "lip_up_02_r_ctrl_mainTop_mm";
	rename -uid "4DE02179-41F9-E2FC-9F3C-43A1F9B12E2D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4340900000000003 -1.0386172569906762 -1.0731690295607326 1;
createNode multMatrix -n "lip_up_02_r_ctrl_mainCorner_mm";
	rename -uid "EA323E26-45D1-D9F9-0946-2C9EE7083B17";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.0258959217225945 2.9420468049121453 3.619763319530489 1;
createNode math_LerpMatrix -n "lip_up_02_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "E9DCEBDD-4C88-B68A-FB39-6D8586EF9DB8";
createNode multMatrix -n "lip_up_02_r_ctrl_jaw_mm";
	rename -uid "8CBC7B57-4C3F-1FE3-6DC7-C1A493873D5A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010333347292187 7.4204198381614894 4.4340900000000003 1;
createNode math_LerpMatrix -n "lip_up_02_r_ctrl_lerpMatJaw_lm";
	rename -uid "C88A181C-45BA-0AA0-7130-A5A3A0C1DF13";
createNode floatCondition -n "floatCondition27";
	rename -uid "A78C6F33-4C03-6101-A27C-A6B962BE6460";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_r_ctrl_result_mm";
	rename -uid "A9995655-4B9D-FB40-3DB8-83956093E038";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_result_dm";
	rename -uid "A8E59A43-4AB7-4CA0-2B28-C4974DE44154";
createNode multMatrix -n "lip_up_02_r_ctrl_jaw_R_mm";
	rename -uid "F25229D8-41FB-80D8-BCDE-BEAE3C2828EC";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010333347292187 7.4204198381614894 4.4340900000000003 1;
createNode pickMatrix -n "lip_up_02_r_ctrl_jaw_R_mm1";
	rename -uid "2D515215-41BC-C3CB-3F3E-8A947DFC8F91";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_02_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "E8F68BED-45B1-B48F-A1AA-A2965E2A42FC";
createNode floatCondition -n "floatCondition28";
	rename -uid "5EE2614A-4EA4-1254-AA02-E9852C90470D";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_r_ctrl_result_R_mm";
	rename -uid "58132575-4504-7041-29B8-36A25FDA75E7";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_result_R_dm";
	rename -uid "016D6537-4BD1-44C8-453D-2282B28B4858";
createNode multMatrix -n "lip_up_03_r_ctrl_mainTop_mm";
	rename -uid "D3B3A910-4695-C5B9-CA02-87B771B1105A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311600000000004 -2.516647256990673 -2.4009511625875781 1;
createNode multMatrix -n "lip_up_03_r_ctrl_mainCorner_mm";
	rename -uid "EA394B65-4035-027D-2D10-349784849CC7";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 1.8288259217225944 1.4640168049121485 2.2919811865036435 1;
createNode math_LerpMatrix -n "lip_up_03_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "276E45C2-4E91-EF37-18C4-A798F4783C35";
createNode multMatrix -n "lip_up_03_r_ctrl_jaw_mm";
	rename -uid "D13E3AB8-4944-CAC5-B9EB-909C812C6AED";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302679640272313 5.4901457541430752 6.6311600000000004 1;
createNode math_LerpMatrix -n "lip_up_03_r_ctrl_lerpMatJaw_lm";
	rename -uid "64D2EA37-472C-43C5-118A-BF8D47A5AD9D";
createNode floatCondition -n "floatCondition29";
	rename -uid "C16DE92B-4AA5-8B98-A67A-988F1C146F17";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_r_ctrl_result_mm";
	rename -uid "F4EAD425-4DE1-5D4F-CE35-66836A2417CD";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_result_dm";
	rename -uid "368F6E4C-456A-5786-D67A-9283E10763CC";
createNode multMatrix -n "lip_up_03_r_ctrl_jaw_R_mm";
	rename -uid "0EF40EB1-4E31-E6F8-5E41-21869AC07272";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302679640272313 5.4901457541430752 6.6311600000000004 1;
createNode pickMatrix -n "lip_up_03_r_ctrl_jaw_R_mm1";
	rename -uid "1338F00D-4A27-BD6D-9CF8-739494B3FE43";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_03_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "29DC0D83-41E5-C624-A456-159E68213533";
createNode floatCondition -n "floatCondition30";
	rename -uid "A1C20DD0-42EA-9202-C382-C09183F15E5D";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_r_ctrl_result_R_mm";
	rename -uid "F4EC4097-449F-0B45-BFFA-D3A98CC7143E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_result_R_dm";
	rename -uid "7C299606-4219-BA0B-16DB-14A3498DD887";
createNode multMatrix -n "lip_bottom_01_r_ctrl_mainTop_mm";
	rename -uid "B3F5E4B4-4402-4731-7EBE-B3995B876921";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.2770000000000001 0.43941411451397627 -0.26503199914025366 1;
createNode multMatrix -n "lip_bottom_01_r_ctrl_mainCorner_mm";
	rename -uid "BF21F96F-4E3C-E9B0-CA50-A9B7B1AD9CCB";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.1829859217225946 -3.0899085080039654 4.4279003499509697 1;
createNode math_LerpMatrix -n "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "6874D638-4BB0-50AA-B0BB-D9A377359BB0";
createNode multMatrix -n "lip_bottom_01_r_ctrl_jaw_mm";
	rename -uid "02B8DACE-4582-AC3B-AE0A-47B59E3FD50D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515472 2.4881124788796392 2.2770000000000001 1;
createNode math_LerpMatrix -n "lip_bottom_01_r_ctrl_lerpMatJaw_lm";
	rename -uid "F63C1CC2-4C37-AA7E-6D48-56AC7C40CBA9";
createNode floatCondition -n "floatCondition31";
	rename -uid "8894CDB3-489B-410B-F8C2-6F8081E6D8DD";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_r_ctrl_result_mm";
	rename -uid "9880716B-456F-AFEB-8960-F38C062877F4";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_result_dm";
	rename -uid "E4DD9C7C-49DB-AC1B-F416-9395808E70F8";
createNode multMatrix -n "lip_bottom_01_r_ctrl_jaw_R_mm";
	rename -uid "7F81FB9D-46DE-85E6-5C62-4FAEFA3C02E1";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515463 2.4881124788796392 2.2770000000000006 1;
createNode pickMatrix -n "lip_bottom_01_r_ctrl_jaw_R_mm1";
	rename -uid "E47E50F9-417A-220B-4F2A-67AF6D94ECD0";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "F246BDAB-4FD3-D8C2-ABD8-1984F2261D44";
createNode floatCondition -n "floatCondition32";
	rename -uid "670F6793-4692-A8EC-1B24-2494E28F6660";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_r_ctrl_result_R_mm";
	rename -uid "3A45A99B-4D92-1B98-BD30-C7895F214404";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_result_R_dm";
	rename -uid "C7FB53DE-4DDB-CA68-296C-E6B157F1B266";
createNode multMatrix -n "lip_bottom_02_r_ctrl_mainTop_mm";
	rename -uid "7C289533-43A2-FAF8-C2BB-E2B8097675FD";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.5940000000000003 0.91877496671104808 -1.0731690295607335 1;
createNode multMatrix -n "lip_bottom_02_r_ctrl_mainCorner_mm";
	rename -uid "32E8E536-4F07-860A-1258-819AABFC4AC8";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 3.8659859217225945 -2.6105476558068936 3.6197633195304899 1;
createNode math_LerpMatrix -n "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "2BE2FDDB-48BD-FA7A-9480-18AA39E42F2E";
createNode multMatrix -n "lip_bottom_02_r_ctrl_jaw_mm";
	rename -uid "DCE305A2-4B06-9A6F-9FE1-95B318793603";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861203 2.52821760568294 4.5940000000000003 1;
createNode math_LerpMatrix -n "lip_bottom_02_r_ctrl_lerpMatJaw_lm";
	rename -uid "9EF8E605-4828-C11F-60A0-97AC22CD325C";
createNode floatCondition -n "floatCondition33";
	rename -uid "01588FDD-4892-9C65-E033-6099F57341E1";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_r_ctrl_result_mm";
	rename -uid "3099952B-4D89-872A-D13E-16A57BA8ACB0";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_result_dm";
	rename -uid "ECAF0EEA-42B2-7340-F523-9EBBF7112020";
createNode multMatrix -n "lip_bottom_02_r_ctrl_jaw_R_mm";
	rename -uid "62484D3E-4B0F-8579-EF21-56B736660A3B";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861203 2.52821760568294 4.5940000000000003 1;
createNode pickMatrix -n "lip_bottom_02_r_ctrl_jaw_R_mm1";
	rename -uid "AD482540-430F-C80D-C545-6882593706C7";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "F7B5E87E-4AD7-4CA4-ED94-A9A5FF31F996";
createNode floatCondition -n "floatCondition34";
	rename -uid "CC2094D4-4FDE-A29F-334E-C58A225E0824";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_r_ctrl_result_R_mm";
	rename -uid "44EFF1C2-4345-5C88-8C17-09BF2F89785B";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_result_R_dm";
	rename -uid "69C32D8E-40B4-7538-C95E-E3B07F5B66CA";
createNode multMatrix -n "lip_bottom_03_r_ctrl_mainTop_mm";
	rename -uid "7C59CA80-4124-F4BA-3B67-68AAD5937DCE";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6309999999999993 2.1970705725699027 -2.4009511625875799 1;
createNode multMatrix -n "lip_bottom_03_r_ctrl_mainCorner_mm";
	rename -uid "D368F0CC-493D-BD24-0704-5CA52B3C0E0C";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 1.8289859217225954 -1.332252049948039 2.2919811865036435 1;
createNode math_LerpMatrix -n "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "E950B223-4974-ED22-391D-FF834938C78B";
createNode multMatrix -n "lip_bottom_03_r_ctrl_jaw_mm";
	rename -uid "F52EA532-4FCD-66E2-39E9-01925DFDD506";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400284 3.026448318442764 6.6309999999999993 1;
createNode math_LerpMatrix -n "lip_bottom_03_r_ctrl_lerpMatJaw_lm";
	rename -uid "DF810204-4B40-7DD1-9B91-50ADD0E2003E";
createNode floatCondition -n "floatCondition35";
	rename -uid "3B8E7A68-4BF9-FA23-F7BE-65A2CEB938B1";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_r_ctrl_result_mm";
	rename -uid "DDD94D8A-4A08-8E8C-5E7C-A88472878BEC";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_result_dm";
	rename -uid "95741642-41AE-0313-376B-69BED823DBB4";
createNode multMatrix -n "lip_bottom_03_r_ctrl_jaw_R_mm";
	rename -uid "A611431D-4AF8-3E74-41A9-1B85CA5D4E70";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400284 3.026448318442764 6.6309999999999993 1;
createNode pickMatrix -n "lip_bottom_03_r_ctrl_jaw_R_mm1";
	rename -uid "A2407569-4C15-5BDF-8D70-EEB101C24C6C";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "CFEE2B93-49B2-AC76-D063-16B9F623BCC1";
createNode floatCondition -n "floatCondition36";
	rename -uid "26725E66-46D8-7610-B559-969D92B9BE5F";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_r_ctrl_result_R_mm";
	rename -uid "C86F5033-4A6D-A45A-FACE-E7B1716418C9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_result_R_dm";
	rename -uid "7D8EC7DA-4430-2589-E2B8-118A18C53205";
createNode multMatrix -n "lip_up_ctrl_constrainS_mm";
	rename -uid "D4F93757-4976-AE34-BA1F-36A4C0C80A04";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_ctrl_constrainS_dm";
	rename -uid "2B96BF6E-4271-EFE9-E5BE-B9AF9BEEAF4D";
createNode multiplyDivide -n "lip_up_ctrl_multiplyScaleJawTweak_md";
	rename -uid "629AEED1-4786-1B74-F44D-84BCCFE50E2A";
createNode multiplyDivide -n "lip_up_ctrl_constrainS_md";
	rename -uid "0D7AF43E-4B71-4549-3557-89BF45B9EDD0";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_ctrl_constrainS_mm";
	rename -uid "F55BA2F7-4D17-356D-4831-8991BE220E9D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_ctrl_constrainS_dm";
	rename -uid "77A892B7-438B-68C8-B27B-9C9BB890A88B";
createNode multiplyDivide -n "lip_bottom_ctrl_multiplyScaleJawTweak_md";
	rename -uid "5FD3DB4A-4BDF-E53C-CAAB-EB8666134853";
createNode multiplyDivide -n "lip_bottom_ctrl_constrainS_md";
	rename -uid "F0344BCA-451D-4D8E-CEFC-C09EBD5C0320";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_ctrl_constrainR_mm";
	rename -uid "61E5EF4E-4BFF-9ABD-DDFC-E0974C2B4DD1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_constrainR_dm";
	rename -uid "4ADE1A47-4528-4CD3-E920-988AE7C6178C";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_ctrl_constrainR_mm";
	rename -uid "BA93B58F-4E50-DACF-4181-8F9E8A8321AF";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_constrainR_dm";
	rename -uid "D21D2E43-49A1-1643-57D9-D384615943A2";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_ctrl_constrainT_mm";
	rename -uid "89AF6B21-4645-D780-A060-2E9A48F77DC3";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_constrainT_dm";
	rename -uid "8F6B50B8-44D3-BD57-79F2-869913F7AE61";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_ctrl_constrainT_mm";
	rename -uid "E704ABEB-429B-9A81-7865-D5B66655AD80";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_constrainT_dm";
	rename -uid "67CA1E57-43D0-B508-D74C-928A58DE3238";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_l_ctrl_constrainS_mm";
	rename -uid "650A0C1C-4439-7001-C45F-D597E418D43C";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_01_l_ctrl_constrainS_dm";
	rename -uid "7B59BF45-4209-3AEE-A0EE-BE9BA1133B8A";
createNode multiplyDivide -n "lip_up_01_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "41B482E8-4E37-4281-A5FD-FAB067E3922A";
createNode math_LerpVector -n "lip_up_01_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "8C12E71C-45F8-46D7-5EAE-85AB28ECDC08";
createNode multiplyDivide -n "lip_up_01_l_ctrl_constrainS_md";
	rename -uid "089832C1-4E59-F23D-55A5-639CC4776BFB";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_l_ctrl_constrainS_mm";
	rename -uid "57837241-42A7-AE5E-0ED8-0A99A2D8EE86";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_02_l_ctrl_constrainS_dm";
	rename -uid "55EC8E25-41C8-5673-ACFF-9AA8611825E0";
createNode multiplyDivide -n "lip_up_02_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "A4AB3877-46C6-40C5-F7DC-AB8BF11DC35B";
createNode math_LerpVector -n "lip_up_02_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "5215A51C-4F4F-655E-52B4-C2A529AB16CC";
createNode multiplyDivide -n "lip_up_02_l_ctrl_constrainS_md";
	rename -uid "F1201359-4F24-7E3E-7C48-708280F68618";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_l_ctrl_constrainS_mm";
	rename -uid "4AA6C70C-44F6-BE0A-D0FA-DFB29995154F";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_03_l_ctrl_constrainS_dm";
	rename -uid "BFB91C5B-4A4F-F7DF-1D72-C98ACDA450BD";
createNode multiplyDivide -n "lip_up_03_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "B19EFBF8-4FB2-596A-898F-B690E2A8E69A";
createNode math_LerpVector -n "lip_up_03_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "606DF398-43D4-B4BC-A17A-63A5AD1B8DEB";
createNode multiplyDivide -n "lip_up_03_l_ctrl_constrainS_md";
	rename -uid "2A1E7630-46C1-4178-BFE1-F68BE48AF79D";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_l_ctrl_constrainS_mm";
	rename -uid "15FB7545-4DE6-891C-AB7A-40B779D85E54";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_constrainS_dm";
	rename -uid "694F4A90-4E60-D5B9-EE9E-8BAF71D6D7CD";
createNode multiplyDivide -n "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "42BD8BED-4B03-3E4B-2805-C6A9D118C332";
createNode math_LerpVector -n "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "1A78D150-4D97-6364-6577-D5A1DE6FCED1";
createNode multiplyDivide -n "lip_bottom_01_l_ctrl_constrainS_md";
	rename -uid "0B2A4422-4399-C03B-6BE8-84A584037F9B";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_l_ctrl_constrainS_mm";
	rename -uid "FEA51FF7-4998-FC1A-D7E8-4B9168A08E12";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_constrainS_dm";
	rename -uid "006DBEF7-4652-8612-27DB-40B6F7FA7357";
createNode multiplyDivide -n "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "F5A47E3D-4CE9-7B7B-CA4C-06AD83573911";
createNode math_LerpVector -n "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "3A3529B2-4231-4E6A-7F2A-07A0562B062D";
createNode multiplyDivide -n "lip_bottom_02_l_ctrl_constrainS_md";
	rename -uid "6F472709-4177-9602-23F6-1E98BB5A260E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_l_ctrl_constrainS_mm";
	rename -uid "F36ADA49-4C73-AFFF-086E-FF8191562DE8";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_constrainS_dm";
	rename -uid "34A3F8B9-4358-E174-2485-53803C50504F";
createNode multiplyDivide -n "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "7FD54057-4FC2-3CE4-5FDB-DAA4E010DF73";
createNode math_LerpVector -n "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "1E7EA344-46C8-77AE-AC4C-34ACB486E4B3";
createNode multiplyDivide -n "lip_bottom_03_l_ctrl_constrainS_md";
	rename -uid "13ABED28-4D03-DCE6-9026-76BCDB130999";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_r_ctrl_constrainS_mm";
	rename -uid "4E0DDA0A-441D-0B93-805D-86869F1E5160";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_01_r_ctrl_constrainS_dm";
	rename -uid "4F1615DB-49CE-9D2E-8712-7B90AAC1BC75";
createNode multiplyDivide -n "lip_up_01_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "7302960E-48D9-681E-432E-FFB16D35F98B";
createNode math_LerpVector -n "lip_up_01_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "A5E19A8E-465B-F4AA-1468-3798D10BB0DE";
createNode multiplyDivide -n "lip_up_01_r_ctrl_constrainS_md";
	rename -uid "C8E8BBF9-4120-679D-9F75-B08CA95FEC2E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_r_ctrl_constrainS_mm";
	rename -uid "F07330C9-4A12-14FB-6C58-5A898080AEF1";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_02_r_ctrl_constrainS_dm";
	rename -uid "32F37FE9-4F9B-B4A1-DFED-9C9C12740CA3";
createNode multiplyDivide -n "lip_up_02_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "F2887D8C-46D8-6D78-2D83-11A08C4672A9";
createNode math_LerpVector -n "lip_up_02_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "16443201-44B4-4A5A-5556-5BB8273EDA48";
createNode multiplyDivide -n "lip_up_02_r_ctrl_constrainS_md";
	rename -uid "E2D01A2F-4317-1578-DC60-8CB4DA4197DD";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_r_ctrl_constrainS_mm";
	rename -uid "B5F76940-440E-E1DF-CADC-A4B3663172C6";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_03_r_ctrl_constrainS_dm";
	rename -uid "39F1C25C-47B5-AF3D-8467-4F86A54248BD";
createNode multiplyDivide -n "lip_up_03_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "7623D078-4F9E-6055-9E54-5DA4568AA656";
createNode math_LerpVector -n "lip_up_03_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "A8C9685A-48B9-0E60-2673-FBBBF747812C";
createNode multiplyDivide -n "lip_up_03_r_ctrl_constrainS_md";
	rename -uid "EAC855FD-4978-DC45-0109-0EA1C1FFF6B7";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_r_ctrl_constrainS_mm";
	rename -uid "CB8AC88C-4A31-FA45-036C-1E850012326F";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_constrainS_dm";
	rename -uid "885269B2-456D-EFD9-0548-2EAC2F26FD69";
createNode multiplyDivide -n "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "7E7EE920-4B7C-FA87-26BF-74A0541140F1";
createNode math_LerpVector -n "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "27F319FF-4694-1C51-4034-83B75F997614";
createNode multiplyDivide -n "lip_bottom_01_r_ctrl_constrainS_md";
	rename -uid "832BE13F-484E-9F1A-C420-9F922591441A";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_r_ctrl_constrainS_mm";
	rename -uid "ED79414B-4026-69AC-EF7B-F8AF85542A81";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_constrainS_dm";
	rename -uid "F7F2D6DB-4DFE-9077-32D5-3692BB68FB51";
createNode multiplyDivide -n "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "820DACFB-449E-BFF0-4758-C2B83834FACE";
createNode math_LerpVector -n "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "69FCEC6C-4E2A-56B9-C4AB-02B6DDB36440";
createNode multiplyDivide -n "lip_bottom_02_r_ctrl_constrainS_md";
	rename -uid "6FF2858D-4D06-21FE-F404-AFB96C1281D7";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_r_ctrl_constrainS_mm";
	rename -uid "D71DB314-4269-E4A2-858E-F0A7AC9296F6";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_constrainS_dm";
	rename -uid "7A119358-49AA-A044-063A-BCBF05B38C24";
createNode multiplyDivide -n "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "DB23B429-408D-818B-FB5D-DBB9736A1C9D";
createNode math_LerpVector -n "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "9475D928-4FA5-3D32-BBEA-EEAD6FD8854B";
createNode multiplyDivide -n "lip_bottom_03_r_ctrl_constrainS_md";
	rename -uid "5C3E3585-440D-9232-509A-BB998BC31E45";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_l_ctrl_constrainR_mm";
	rename -uid "816755A6-4E39-2BF0-FCBB-2281A3D99805";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_constrainR_dm";
	rename -uid "9269013B-4C1A-00DB-F58A-8BBCBC14C7D9";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_l_ctrl_constrainR_mm";
	rename -uid "719C886B-43E6-D117-D4A4-5C98FF319820";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_constrainR_dm";
	rename -uid "C4AC52EA-4EA2-5DE4-55D2-13944C573536";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_l_ctrl_constrainR_mm";
	rename -uid "C98F8B70-45C7-3D4A-F738-0BBE221FA960";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_constrainR_dm";
	rename -uid "8BCCD69C-4676-1B2E-ED60-A79093C76F7E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_l_ctrl_constrainR_mm";
	rename -uid "14003AC5-46AC-0B24-E1EA-12B4D86540B9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_constrainR_dm";
	rename -uid "C67B7163-46B6-2AC4-E2B0-C9B4D579CD32";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_l_ctrl_constrainR_mm";
	rename -uid "8C888FA3-4A56-C409-7FE0-FF94EC818E97";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_constrainR_dm";
	rename -uid "0DD0A98E-4AF8-9C93-791F-708268775AE1";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_l_ctrl_constrainR_mm";
	rename -uid "5D052C52-4113-4495-D499-5E8B272018ED";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_constrainR_dm";
	rename -uid "F1A9A306-481E-216B-756C-A8B23DE6E1DE";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_r_ctrl_constrainR_mm";
	rename -uid "B4C0D20B-4C68-8873-13BE-B7A2208CF715";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_constrainR_dm";
	rename -uid "7665948D-40FD-3B47-589B-86998BB5E04E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_r_ctrl_constrainR_mm";
	rename -uid "56CB03A3-4DC8-D61C-A965-C3B92FC75A38";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_constrainR_dm";
	rename -uid "49375CCA-4640-EC8B-1348-4A9B1251D0CF";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_r_ctrl_constrainR_mm";
	rename -uid "1CC933BC-4700-4F4B-7D2C-48A2350C9EC2";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_constrainR_dm";
	rename -uid "52E5C3AC-44D7-C138-B401-10B4660DD4E4";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_r_ctrl_constrainR_mm";
	rename -uid "5BBD7053-4706-A3D0-C9E1-598E406909C4";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_constrainR_dm";
	rename -uid "5381FA2A-4DFC-9724-55AB-358DC0D815E3";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_r_ctrl_constrainR_mm";
	rename -uid "26C576C6-4A75-FCAB-79A5-A6B1F677A12A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_constrainR_dm";
	rename -uid "8969B03D-4240-C445-2460-C4BC6D5B28CD";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_r_ctrl_constrainR_mm";
	rename -uid "A2381F0C-4FAA-9DDA-4855-8C9E2D6C8EC7";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_constrainR_dm";
	rename -uid "77771EF5-41D1-2FE3-9CB8-6B9DF72187BA";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_l_ctrl_constrainT_mm";
	rename -uid "55F83892-4181-75BB-A8F7-3C9FFD1A8DFD";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_constrainT_dm";
	rename -uid "7F16F8C1-45FE-2541-E4D3-9C9887155467";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_l_ctrl_constrainT_mm";
	rename -uid "B1EA0920-43F0-3AC1-817D-1EA916B2A8F3";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_constrainT_dm";
	rename -uid "4BAF3BF4-4128-C3AB-D4E4-54869886CEC9";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_l_ctrl_constrainT_mm";
	rename -uid "A3BDFDC4-43BA-5E4E-CC3A-2D999A64354D";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_constrainT_dm";
	rename -uid "7B926DFD-48B7-D724-37D5-63ACACE0A004";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_l_ctrl_constrainT_mm";
	rename -uid "FB47D24F-4EDE-977D-7C86-A3B731DBBA7F";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_constrainT_dm";
	rename -uid "007CC42F-446D-6936-2C87-C1B09C272223";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_l_ctrl_constrainT_mm";
	rename -uid "D88EFECD-4A7F-0E65-458B-66A9003FE80C";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_constrainT_dm";
	rename -uid "B430E959-4691-DCBA-1C6E-12ADC7981F14";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_l_ctrl_constrainT_mm";
	rename -uid "7AD10724-4DFB-80F8-4B76-209396B754D9";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_constrainT_dm";
	rename -uid "CC03D542-4952-8CED-C4E6-9B9712272D59";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_r_ctrl_constrainT_mm";
	rename -uid "F6406568-438B-B352-96BE-318456306A05";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_constrainT_dm";
	rename -uid "608A080D-4149-3B20-2879-1197E961E864";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_r_ctrl_constrainT_mm";
	rename -uid "3368CD6A-4155-D376-B569-4DAF532E9B73";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_constrainT_dm";
	rename -uid "52F976C8-4AF2-FB76-4D56-9ABDBABCEB96";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_r_ctrl_constrainT_mm";
	rename -uid "F951267D-45D4-4994-9454-DCA23A63DCE9";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_constrainT_dm";
	rename -uid "911BF836-416F-5E42-B528-F39F2CB82B3D";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_r_ctrl_constrainT_mm";
	rename -uid "8C52B4B6-4255-C30E-5DC5-4EB46B898160";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_constrainT_dm";
	rename -uid "06ED1F64-4BBB-6A7F-73D7-A5A5D93A1B88";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_r_ctrl_constrainT_mm";
	rename -uid "60870435-4EAB-845D-AF26-6EBC359C86F9";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_constrainT_dm";
	rename -uid "E654B7A3-4204-D520-9346-938947520AAA";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_r_ctrl_constrainT_mm";
	rename -uid "3BF84554-45EA-3031-A7BF-C7A6AC7F4DA3";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_constrainT_dm";
	rename -uid "3C692F57-451C-BF7F-1549-F2A8591D85D1";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode skinCluster -n "skinCluster2";
	rename -uid "C222E345-4973-E3FA-513C-438E66023239";
	setAttr -s 48 ".wl";
	setAttr ".wl[0:47].w"
		1 11 1
		1 5 1
		1 11 1
		1 5 1
		1 4 1
		2 4 0.96145051717758179 11 0.038549482822418213
		1 12 1
		1 12 1
		1 6 1
		1 6 1
		1 13 1
		1 13 1
		1 7 1
		1 7 1
		2 10 0.50165915489196777 13 0.49834084510803223
		2 10 0.50157016515731812 13 0.49842983484268188
		2 3 0.50165915489196777 7 0.49834084510803223
		2 3 0.50157016515731812 7 0.49842983484268188
		1 10 1
		1 10 1
		1 3 1
		1 3 1
		1 9 1
		1 9 1
		1 2 1
		1 2 1
		1 8 1
		1 8 1
		1 1 1
		1 1 1
		1 0 1
		1 0 1
		1 11 1
		1 12 1
		1 13 1
		2 10 0.50188365578651428 13 0.49811634421348572
		1 10 1
		1 9 1
		1 8 1
		1 0 1
		1 1 1
		1 2 1
		1 3 1
		2 3 0.50188365578651428 7 0.49811634421348572
		1 7 1
		1 6 1
		1 5 1
		1 4 1;
	setAttr -s 15 ".pm";
	setAttr ".pm[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 -27.684354142946443 -7.1966298427834943 1;
	setAttr ".pm[1]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.1571238348868174 -27.404726979164824 -6.9315978436432406 1;
	setAttr ".pm[2]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4340878828229044 -26.64573896318613 -6.1234608132227617 1;
	setAttr ".pm[3]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311584553928107 -25.167709668911829 -4.7956786801959197 1;
	setAttr ".pm[4]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 -20.17436745852568 -7.1966298427834978 1;
	setAttr ".pm[5]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.2769640479360862 -20.613781573039653 -6.9315978436432442 1;
	setAttr ".pm[6]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.5938748335552617 -21.093142425236728 -6.1234608132227635 1;
	setAttr ".pm[7]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311584553928107 -22.371438031095582 -4.795678680195917 1;
	setAttr ".pm[8]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.1571199999999995 -27.404726885955764 -6.9315978436432388 1;
	setAttr ".pm[9]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.4340900000000003 -26.645736885955767 -6.1234608132227617 1;
	setAttr ".pm[10]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311600000000004 -25.16770688595577 -4.7956786801959161 1;
	setAttr ".pm[11]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.277000000000001 -20.613781573039656 -6.9315978436432424 1;
	setAttr ".pm[12]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.5940000000000003 -21.093142425236728 -6.1234608132227635 1;
	setAttr ".pm[13]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6309999999999993 -22.371438031095582 -4.795678680195917 1;
	setAttr ".pm[14]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 9.8091159926151441 -18.952589298524874 0 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 15 ".ma";
	setAttr -s 15 ".dpf[0:14]"  10 10 10 10 10 10 10 10 10 10 10 10 10 
		10 10;
	setAttr -s 15 ".lw";
	setAttr -s 15 ".lw";
	setAttr ".mmi" yes;
	setAttr ".mi" 4;
	setAttr ".ucm" yes;
	setAttr ".wd" 1;
	setAttr -s 15 ".ifcl";
	setAttr -s 15 ".ifcl";
createNode multiplyDivide -n "lip_up_01_l_ctrl_constrainS_md1";
	rename -uid "41322D9D-42FF-748F-EB3E-91967C643E5A";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multiplyDivide -n "lip_up_ctrl_constrainS_md1";
	rename -uid "539E6D7E-4398-A047-4D03-3FB817506D55";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "510425C8-4441-709F-E117-80A3DA882394";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 3497.3588004018347 -2713.2035903698425 ;
	setAttr ".tgi[0].vh" -type "double2" 4837.1803277590197 -2612.0086109622002 ;
	setAttr -s 10 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 3651.428466796875;
	setAttr ".tgi[0].ni[0].y" -2784.28564453125;
	setAttr ".tgi[0].ni[0].nvs" 18304;
	setAttr ".tgi[0].ni[1].x" 3651.428466796875;
	setAttr ".tgi[0].ni[1].y" -2682.857177734375;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 3292.857177734375;
	setAttr ".tgi[0].ni[2].y" -2594.28564453125;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 3292.857177734375;
	setAttr ".tgi[0].ni[3].y" -2797.142822265625;
	setAttr ".tgi[0].ni[3].nvs" 18304;
	setAttr ".tgi[0].ni[4].x" 4764.28564453125;
	setAttr ".tgi[0].ni[4].y" -2687.142822265625;
	setAttr ".tgi[0].ni[4].nvs" 18304;
	setAttr ".tgi[0].ni[5].x" 3292.857177734375;
	setAttr ".tgi[0].ni[5].y" -2695.71435546875;
	setAttr ".tgi[0].ni[5].nvs" 18304;
	setAttr ".tgi[0].ni[6].x" 4098.5712890625;
	setAttr ".tgi[0].ni[6].y" -2661.428466796875;
	setAttr ".tgi[0].ni[6].nvs" 18305;
	setAttr ".tgi[0].ni[7].x" 3292.857177734375;
	setAttr ".tgi[0].ni[7].y" -2898.571533203125;
	setAttr ".tgi[0].ni[7].nvs" 18304;
	setAttr ".tgi[0].ni[8].x" 4764.28564453125;
	setAttr ".tgi[0].ni[8].y" -2788.571533203125;
	setAttr ".tgi[0].ni[8].nvs" 18304;
	setAttr ".tgi[0].ni[9].x" 4457.14306640625;
	setAttr ".tgi[0].ni[9].y" -2725.71435546875;
	setAttr ".tgi[0].ni[9].nvs" 18304;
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
select -ne :defaultRenderUtilityList1;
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
	setAttr -s 3 ".dsm";
	setAttr -k on ".mwc";
	setAttr -av -cb on ".an";
	setAttr -cb on ".il";
	setAttr -cb on ".vo";
	setAttr -cb on ".eo";
	setAttr -cb on ".fo";
	setAttr -cb on ".epo";
	setAttr ".ro" yes;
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
connectAttr "lip_up_ctrl_constrainR_dm.orx" "lip_up.rx";
connectAttr "lip_up_ctrl_constrainR_dm.ory" "lip_up.ry";
connectAttr "lip_up_ctrl_constrainR_dm.orz" "lip_up.rz";
connectAttr "lip_up_ctrl_constrainT_dm.otx" "lip_up.tx";
connectAttr "lip_up_ctrl_constrainT_dm.oty" "lip_up.ty";
connectAttr "lip_up_ctrl_constrainT_dm.otz" "lip_up.tz";
connectAttr "lip_up_ctrl_constrainS_md1.o" "lip_up.s";
connectAttr "lip_up_01_l_ctrl_constrainR_dm.orx" "lip_up_01_l.rx";
connectAttr "lip_up_01_l_ctrl_constrainR_dm.ory" "lip_up_01_l.ry";
connectAttr "lip_up_01_l_ctrl_constrainR_dm.orz" "lip_up_01_l.rz";
connectAttr "lip_up_01_l_ctrl_constrainT_dm.otx" "lip_up_01_l.tx";
connectAttr "lip_up_01_l_ctrl_constrainT_dm.oty" "lip_up_01_l.ty";
connectAttr "lip_up_01_l_ctrl_constrainT_dm.otz" "lip_up_01_l.tz";
connectAttr "lip_up_01_l_ctrl_constrainS_md1.o" "lip_up_01_l.s";
connectAttr "lip_up_02_l_ctrl_constrainR_dm.orx" "lip_up_02_l.rx";
connectAttr "lip_up_02_l_ctrl_constrainR_dm.ory" "lip_up_02_l.ry";
connectAttr "lip_up_02_l_ctrl_constrainR_dm.orz" "lip_up_02_l.rz";
connectAttr "lip_up_02_l_ctrl_constrainT_dm.otx" "lip_up_02_l.tx";
connectAttr "lip_up_02_l_ctrl_constrainT_dm.oty" "lip_up_02_l.ty";
connectAttr "lip_up_02_l_ctrl_constrainT_dm.otz" "lip_up_02_l.tz";
connectAttr "lip_up_02_l_ctrl_constrainS_md.ox" "lip_up_02_l.sx";
connectAttr "lip_up_02_l_ctrl_constrainS_md.oy" "lip_up_02_l.sy";
connectAttr "lip_up_02_l_ctrl_constrainS_md.oz" "lip_up_02_l.sz";
connectAttr "lip_up_03_l_ctrl_constrainR_dm.orx" "lip_up_03_l.rx";
connectAttr "lip_up_03_l_ctrl_constrainR_dm.ory" "lip_up_03_l.ry";
connectAttr "lip_up_03_l_ctrl_constrainR_dm.orz" "lip_up_03_l.rz";
connectAttr "lip_up_03_l_ctrl_constrainT_dm.otx" "lip_up_03_l.tx";
connectAttr "lip_up_03_l_ctrl_constrainT_dm.oty" "lip_up_03_l.ty";
connectAttr "lip_up_03_l_ctrl_constrainT_dm.otz" "lip_up_03_l.tz";
connectAttr "lip_up_03_l_ctrl_constrainS_md.ox" "lip_up_03_l.sx";
connectAttr "lip_up_03_l_ctrl_constrainS_md.oy" "lip_up_03_l.sy";
connectAttr "lip_up_03_l_ctrl_constrainS_md.oz" "lip_up_03_l.sz";
connectAttr "root.s" "lip_bottom.is";
connectAttr "lip_bottom_ctrl_constrainR_dm.orx" "lip_bottom.rx";
connectAttr "lip_bottom_ctrl_constrainR_dm.ory" "lip_bottom.ry";
connectAttr "lip_bottom_ctrl_constrainR_dm.orz" "lip_bottom.rz";
connectAttr "lip_bottom_ctrl_constrainT_dm.otx" "lip_bottom.tx";
connectAttr "lip_bottom_ctrl_constrainT_dm.oty" "lip_bottom.ty";
connectAttr "lip_bottom_ctrl_constrainT_dm.otz" "lip_bottom.tz";
connectAttr "lip_bottom_ctrl_constrainS_md.ox" "lip_bottom.sx";
connectAttr "lip_bottom_ctrl_constrainS_md.oy" "lip_bottom.sy";
connectAttr "lip_bottom_ctrl_constrainS_md.oz" "lip_bottom.sz";
connectAttr "root.s" "lip_bottom_01_l.is";
connectAttr "lip_bottom_01_l_ctrl_constrainR_dm.orx" "lip_bottom_01_l.rx";
connectAttr "lip_bottom_01_l_ctrl_constrainR_dm.ory" "lip_bottom_01_l.ry";
connectAttr "lip_bottom_01_l_ctrl_constrainR_dm.orz" "lip_bottom_01_l.rz";
connectAttr "lip_bottom_01_l_ctrl_constrainT_dm.otx" "lip_bottom_01_l.tx";
connectAttr "lip_bottom_01_l_ctrl_constrainT_dm.oty" "lip_bottom_01_l.ty";
connectAttr "lip_bottom_01_l_ctrl_constrainT_dm.otz" "lip_bottom_01_l.tz";
connectAttr "lip_bottom_01_l_ctrl_constrainS_md.ox" "lip_bottom_01_l.sx";
connectAttr "lip_bottom_01_l_ctrl_constrainS_md.oy" "lip_bottom_01_l.sy";
connectAttr "lip_bottom_01_l_ctrl_constrainS_md.oz" "lip_bottom_01_l.sz";
connectAttr "root.s" "lip_bottom_02_l.is";
connectAttr "lip_bottom_02_l_ctrl_constrainR_dm.orx" "lip_bottom_02_l.rx";
connectAttr "lip_bottom_02_l_ctrl_constrainR_dm.ory" "lip_bottom_02_l.ry";
connectAttr "lip_bottom_02_l_ctrl_constrainR_dm.orz" "lip_bottom_02_l.rz";
connectAttr "lip_bottom_02_l_ctrl_constrainT_dm.otx" "lip_bottom_02_l.tx";
connectAttr "lip_bottom_02_l_ctrl_constrainT_dm.oty" "lip_bottom_02_l.ty";
connectAttr "lip_bottom_02_l_ctrl_constrainT_dm.otz" "lip_bottom_02_l.tz";
connectAttr "lip_bottom_02_l_ctrl_constrainS_md.ox" "lip_bottom_02_l.sx";
connectAttr "lip_bottom_02_l_ctrl_constrainS_md.oy" "lip_bottom_02_l.sy";
connectAttr "lip_bottom_02_l_ctrl_constrainS_md.oz" "lip_bottom_02_l.sz";
connectAttr "root.s" "lip_bottom_03_l.is";
connectAttr "lip_bottom_03_l_ctrl_constrainR_dm.orx" "lip_bottom_03_l.rx";
connectAttr "lip_bottom_03_l_ctrl_constrainR_dm.ory" "lip_bottom_03_l.ry";
connectAttr "lip_bottom_03_l_ctrl_constrainR_dm.orz" "lip_bottom_03_l.rz";
connectAttr "lip_bottom_03_l_ctrl_constrainT_dm.otx" "lip_bottom_03_l.tx";
connectAttr "lip_bottom_03_l_ctrl_constrainT_dm.oty" "lip_bottom_03_l.ty";
connectAttr "lip_bottom_03_l_ctrl_constrainT_dm.otz" "lip_bottom_03_l.tz";
connectAttr "lip_bottom_03_l_ctrl_constrainS_md.ox" "lip_bottom_03_l.sx";
connectAttr "lip_bottom_03_l_ctrl_constrainS_md.oy" "lip_bottom_03_l.sy";
connectAttr "lip_bottom_03_l_ctrl_constrainS_md.oz" "lip_bottom_03_l.sz";
connectAttr "root.s" "lip_up_01_r.is";
connectAttr "lip_up_01_r_ctrl_constrainR_dm.orx" "lip_up_01_r.rx";
connectAttr "lip_up_01_r_ctrl_constrainR_dm.ory" "lip_up_01_r.ry";
connectAttr "lip_up_01_r_ctrl_constrainR_dm.orz" "lip_up_01_r.rz";
connectAttr "lip_up_01_r_ctrl_constrainT_dm.otx" "lip_up_01_r.tx";
connectAttr "lip_up_01_r_ctrl_constrainT_dm.oty" "lip_up_01_r.ty";
connectAttr "lip_up_01_r_ctrl_constrainT_dm.otz" "lip_up_01_r.tz";
connectAttr "lip_up_01_r_ctrl_constrainS_md.ox" "lip_up_01_r.sx";
connectAttr "lip_up_01_r_ctrl_constrainS_md.oy" "lip_up_01_r.sy";
connectAttr "lip_up_01_r_ctrl_constrainS_md.oz" "lip_up_01_r.sz";
connectAttr "root.s" "lip_up_02_r.is";
connectAttr "lip_up_02_r_ctrl_constrainR_dm.orx" "lip_up_02_r.rx";
connectAttr "lip_up_02_r_ctrl_constrainR_dm.ory" "lip_up_02_r.ry";
connectAttr "lip_up_02_r_ctrl_constrainR_dm.orz" "lip_up_02_r.rz";
connectAttr "lip_up_02_r_ctrl_constrainT_dm.otx" "lip_up_02_r.tx";
connectAttr "lip_up_02_r_ctrl_constrainT_dm.oty" "lip_up_02_r.ty";
connectAttr "lip_up_02_r_ctrl_constrainT_dm.otz" "lip_up_02_r.tz";
connectAttr "lip_up_02_r_ctrl_constrainS_md.ox" "lip_up_02_r.sx";
connectAttr "lip_up_02_r_ctrl_constrainS_md.oy" "lip_up_02_r.sy";
connectAttr "lip_up_02_r_ctrl_constrainS_md.oz" "lip_up_02_r.sz";
connectAttr "root.s" "lip_up_03_r.is";
connectAttr "lip_up_03_r_ctrl_constrainR_dm.orx" "lip_up_03_r.rx";
connectAttr "lip_up_03_r_ctrl_constrainR_dm.ory" "lip_up_03_r.ry";
connectAttr "lip_up_03_r_ctrl_constrainR_dm.orz" "lip_up_03_r.rz";
connectAttr "lip_up_03_r_ctrl_constrainT_dm.otx" "lip_up_03_r.tx";
connectAttr "lip_up_03_r_ctrl_constrainT_dm.oty" "lip_up_03_r.ty";
connectAttr "lip_up_03_r_ctrl_constrainT_dm.otz" "lip_up_03_r.tz";
connectAttr "lip_up_03_r_ctrl_constrainS_md.ox" "lip_up_03_r.sx";
connectAttr "lip_up_03_r_ctrl_constrainS_md.oy" "lip_up_03_r.sy";
connectAttr "lip_up_03_r_ctrl_constrainS_md.oz" "lip_up_03_r.sz";
connectAttr "root.s" "lip_bottom_01_r.is";
connectAttr "lip_bottom_01_r_ctrl_constrainR_dm.orx" "lip_bottom_01_r.rx";
connectAttr "lip_bottom_01_r_ctrl_constrainR_dm.ory" "lip_bottom_01_r.ry";
connectAttr "lip_bottom_01_r_ctrl_constrainR_dm.orz" "lip_bottom_01_r.rz";
connectAttr "lip_bottom_01_r_ctrl_constrainT_dm.otx" "lip_bottom_01_r.tx";
connectAttr "lip_bottom_01_r_ctrl_constrainT_dm.oty" "lip_bottom_01_r.ty";
connectAttr "lip_bottom_01_r_ctrl_constrainT_dm.otz" "lip_bottom_01_r.tz";
connectAttr "lip_bottom_01_r_ctrl_constrainS_md.ox" "lip_bottom_01_r.sx";
connectAttr "lip_bottom_01_r_ctrl_constrainS_md.oy" "lip_bottom_01_r.sy";
connectAttr "lip_bottom_01_r_ctrl_constrainS_md.oz" "lip_bottom_01_r.sz";
connectAttr "root.s" "lip_bottom_02_r.is";
connectAttr "lip_bottom_02_r_ctrl_constrainR_dm.orx" "lip_bottom_02_r.rx";
connectAttr "lip_bottom_02_r_ctrl_constrainR_dm.ory" "lip_bottom_02_r.ry";
connectAttr "lip_bottom_02_r_ctrl_constrainR_dm.orz" "lip_bottom_02_r.rz";
connectAttr "lip_bottom_02_r_ctrl_constrainT_dm.otx" "lip_bottom_02_r.tx";
connectAttr "lip_bottom_02_r_ctrl_constrainT_dm.oty" "lip_bottom_02_r.ty";
connectAttr "lip_bottom_02_r_ctrl_constrainT_dm.otz" "lip_bottom_02_r.tz";
connectAttr "lip_bottom_02_r_ctrl_constrainS_md.ox" "lip_bottom_02_r.sx";
connectAttr "lip_bottom_02_r_ctrl_constrainS_md.oy" "lip_bottom_02_r.sy";
connectAttr "lip_bottom_02_r_ctrl_constrainS_md.oz" "lip_bottom_02_r.sz";
connectAttr "root.s" "lip_bottom_03_r.is";
connectAttr "lip_bottom_03_r_ctrl_constrainR_dm.orx" "lip_bottom_03_r.rx";
connectAttr "lip_bottom_03_r_ctrl_constrainR_dm.ory" "lip_bottom_03_r.ry";
connectAttr "lip_bottom_03_r_ctrl_constrainR_dm.orz" "lip_bottom_03_r.rz";
connectAttr "lip_bottom_03_r_ctrl_constrainT_dm.otx" "lip_bottom_03_r.tx";
connectAttr "lip_bottom_03_r_ctrl_constrainT_dm.oty" "lip_bottom_03_r.ty";
connectAttr "lip_bottom_03_r_ctrl_constrainT_dm.otz" "lip_bottom_03_r.tz";
connectAttr "lip_bottom_03_r_ctrl_constrainS_md.ox" "lip_bottom_03_r.sx";
connectAttr "lip_bottom_03_r_ctrl_constrainS_md.oy" "lip_bottom_03_r.sy";
connectAttr "lip_bottom_03_r_ctrl_constrainS_md.oz" "lip_bottom_03_r.sz";
connectAttr "root.s" "jaw.is";
connectAttr "jaw_parentConstraint1.ctx" "jaw.tx";
connectAttr "jaw_parentConstraint1.cty" "jaw.ty";
connectAttr "jaw_parentConstraint1.ctz" "jaw.tz";
connectAttr "jaw_parentConstraint1.crx" "jaw.rx";
connectAttr "jaw_parentConstraint1.cry" "jaw.ry";
connectAttr "jaw_parentConstraint1.crz" "jaw.rz";
connectAttr "jaw.s" "jaw_tip.is";
connectAttr "jaw.ro" "jaw_parentConstraint1.cro";
connectAttr "jaw.pim" "jaw_parentConstraint1.cpim";
connectAttr "jaw.rp" "jaw_parentConstraint1.crp";
connectAttr "jaw.rpt" "jaw_parentConstraint1.crt";
connectAttr "jaw.jo" "jaw_parentConstraint1.cjo";
connectAttr "jaw_ctrl.t" "jaw_parentConstraint1.tg[0].tt";
connectAttr "jaw_ctrl.rp" "jaw_parentConstraint1.tg[0].trp";
connectAttr "jaw_ctrl.rpt" "jaw_parentConstraint1.tg[0].trt";
connectAttr "jaw_ctrl.r" "jaw_parentConstraint1.tg[0].tr";
connectAttr "jaw_ctrl.ro" "jaw_parentConstraint1.tg[0].tro";
connectAttr "jaw_ctrl.s" "jaw_parentConstraint1.tg[0].ts";
connectAttr "jaw_ctrl.pm" "jaw_parentConstraint1.tg[0].tpm";
connectAttr "jaw_parentConstraint1.w0" "jaw_parentConstraint1.tg[0].tw";
connectAttr "root_ctrl_offset.s" "root_ctrl_dst.is";
connectAttr "root_ctrl_matrixSum.o" "root_ctrl.matrixSum";
connectAttr "mouth_master_ctrl_offset.s" "mouth_master_ctrl_dst.is";
connectAttr "mouth_master_ctrl_matrixSum.o" "mouth_master_ctrl.matrixSum";
connectAttr "jaw_ctrl_offset.s" "jaw_ctrl_dst.is";
connectAttr "jaw_ctrl_matrixSum.o" "jaw_ctrl.matrixSum";
connectAttr "lip_l_main_ctrl_offset.s" "lip_l_main_ctrl_dst.is";
connectAttr "lip_l_main_ctrl_matrixSum.o" "lip_l_main_ctrl.matrixSum";
connectAttr "lip_r_main_ctrl_offset.s" "lip_r_main_ctrl_dst.is";
connectAttr "lip_r_main_ctrl_matrixSum.o" "lip_r_main_ctrl.matrixSum";
connectAttr "lip_up_main_ctrl_offset.s" "lip_up_main_ctrl_dst.is";
connectAttr "lip_up_main_ctrl_matrixSum.o" "lip_up_main_ctrl.matrixSum";
connectAttr "lip_bottom_main_ctrl_offset.s" "lip_bottom_main_ctrl_dst.is";
connectAttr "lip_bottom_main_ctrl_matrixSum.o" "lip_bottom_main_ctrl.matrixSum";
connectAttr "lip_up_ctrl_offset.s" "lip_up_ctrl_dst.is";
connectAttr "lip_up_ctrl_result_dm.otx" "lip_up_ctrl_dst.tx";
connectAttr "lip_up_ctrl_result_dm.oty" "lip_up_ctrl_dst.ty";
connectAttr "lip_up_ctrl_result_dm.otz" "lip_up_ctrl_dst.tz";
connectAttr "lip_up_ctrl_result_R_dm.orx" "lip_up_ctrl_dst.rx";
connectAttr "lip_up_ctrl_result_R_dm.ory" "lip_up_ctrl_dst.ry";
connectAttr "lip_up_ctrl_result_R_dm.orz" "lip_up_ctrl_dst.rz";
connectAttr "lip_up_ctrl_matrixSum.o" "lip_up_ctrl.matrixSum";
connectAttr "lip_bottom_ctrl_offset.s" "lip_bottom_ctrl_dst.is";
connectAttr "lip_bottom_ctrl_result_dm.otx" "lip_bottom_ctrl_dst.tx";
connectAttr "lip_bottom_ctrl_result_dm.oty" "lip_bottom_ctrl_dst.ty";
connectAttr "lip_bottom_ctrl_result_dm.otz" "lip_bottom_ctrl_dst.tz";
connectAttr "lip_bottom_ctrl_result_R_dm.orx" "lip_bottom_ctrl_dst.rx";
connectAttr "lip_bottom_ctrl_result_R_dm.ory" "lip_bottom_ctrl_dst.ry";
connectAttr "lip_bottom_ctrl_result_R_dm.orz" "lip_bottom_ctrl_dst.rz";
connectAttr "lip_bottom_ctrl_matrixSum.o" "lip_bottom_ctrl.matrixSum";
connectAttr "lip_up_01_l_ctrl_offset.s" "lip_up_01_l_ctrl_dst.is";
connectAttr "lip_up_01_l_ctrl_result_dm.otx" "lip_up_01_l_ctrl_dst.tx";
connectAttr "lip_up_01_l_ctrl_result_dm.oty" "lip_up_01_l_ctrl_dst.ty";
connectAttr "lip_up_01_l_ctrl_result_dm.otz" "lip_up_01_l_ctrl_dst.tz";
connectAttr "lip_up_01_l_ctrl_result_R_dm.orx" "lip_up_01_l_ctrl_dst.rx";
connectAttr "lip_up_01_l_ctrl_result_R_dm.ory" "lip_up_01_l_ctrl_dst.ry";
connectAttr "lip_up_01_l_ctrl_result_R_dm.orz" "lip_up_01_l_ctrl_dst.rz";
connectAttr "lip_up_01_l_ctrl_matrixSum.o" "lip_up_01_l_ctrl.matrixSum";
connectAttr "lip_up_02_l_ctrl_offset.s" "lip_up_02_l_ctrl_dst.is";
connectAttr "lip_up_02_l_ctrl_result_dm.otx" "lip_up_02_l_ctrl_dst.tx";
connectAttr "lip_up_02_l_ctrl_result_dm.oty" "lip_up_02_l_ctrl_dst.ty";
connectAttr "lip_up_02_l_ctrl_result_dm.otz" "lip_up_02_l_ctrl_dst.tz";
connectAttr "lip_up_02_l_ctrl_result_R_dm.orx" "lip_up_02_l_ctrl_dst.rx";
connectAttr "lip_up_02_l_ctrl_result_R_dm.ory" "lip_up_02_l_ctrl_dst.ry";
connectAttr "lip_up_02_l_ctrl_result_R_dm.orz" "lip_up_02_l_ctrl_dst.rz";
connectAttr "lip_up_02_l_ctrl_matrixSum.o" "lip_up_02_l_ctrl.matrixSum";
connectAttr "lip_up_03_l_ctrl_offset.s" "lip_up_03_l_ctrl_dst.is";
connectAttr "lip_up_03_l_ctrl_result_dm.otx" "lip_up_03_l_ctrl_dst.tx";
connectAttr "lip_up_03_l_ctrl_result_dm.oty" "lip_up_03_l_ctrl_dst.ty";
connectAttr "lip_up_03_l_ctrl_result_dm.otz" "lip_up_03_l_ctrl_dst.tz";
connectAttr "lip_up_03_l_ctrl_result_R_dm.orx" "lip_up_03_l_ctrl_dst.rx";
connectAttr "lip_up_03_l_ctrl_result_R_dm.ory" "lip_up_03_l_ctrl_dst.ry";
connectAttr "lip_up_03_l_ctrl_result_R_dm.orz" "lip_up_03_l_ctrl_dst.rz";
connectAttr "lip_up_03_l_ctrl_matrixSum.o" "lip_up_03_l_ctrl.matrixSum";
connectAttr "lip_bottom_01_l_ctrl_offset.s" "lip_bottom_01_l_ctrl_dst.is";
connectAttr "lip_bottom_01_l_ctrl_result_dm.otx" "lip_bottom_01_l_ctrl_dst.tx";
connectAttr "lip_bottom_01_l_ctrl_result_dm.oty" "lip_bottom_01_l_ctrl_dst.ty";
connectAttr "lip_bottom_01_l_ctrl_result_dm.otz" "lip_bottom_01_l_ctrl_dst.tz";
connectAttr "lip_bottom_01_l_ctrl_result_R_dm.orx" "lip_bottom_01_l_ctrl_dst.rx"
		;
connectAttr "lip_bottom_01_l_ctrl_result_R_dm.ory" "lip_bottom_01_l_ctrl_dst.ry"
		;
connectAttr "lip_bottom_01_l_ctrl_result_R_dm.orz" "lip_bottom_01_l_ctrl_dst.rz"
		;
connectAttr "lip_bottom_01_l_ctrl_matrixSum.o" "lip_bottom_01_l_ctrl.matrixSum";
connectAttr "lip_bottom_02_l_ctrl_offset.s" "lip_bottom_02_l_ctrl_dst.is";
connectAttr "lip_bottom_02_l_ctrl_result_dm.otx" "lip_bottom_02_l_ctrl_dst.tx";
connectAttr "lip_bottom_02_l_ctrl_result_dm.oty" "lip_bottom_02_l_ctrl_dst.ty";
connectAttr "lip_bottom_02_l_ctrl_result_dm.otz" "lip_bottom_02_l_ctrl_dst.tz";
connectAttr "lip_bottom_02_l_ctrl_result_R_dm.orx" "lip_bottom_02_l_ctrl_dst.rx"
		;
connectAttr "lip_bottom_02_l_ctrl_result_R_dm.ory" "lip_bottom_02_l_ctrl_dst.ry"
		;
connectAttr "lip_bottom_02_l_ctrl_result_R_dm.orz" "lip_bottom_02_l_ctrl_dst.rz"
		;
connectAttr "lip_bottom_02_l_ctrl_matrixSum.o" "lip_bottom_02_l_ctrl.matrixSum";
connectAttr "lip_bottom_03_l_ctrl_offset.s" "lip_bottom_03_l_ctrl_dst.is";
connectAttr "lip_bottom_03_l_ctrl_result_dm.otx" "lip_bottom_03_l_ctrl_dst.tx";
connectAttr "lip_bottom_03_l_ctrl_result_dm.oty" "lip_bottom_03_l_ctrl_dst.ty";
connectAttr "lip_bottom_03_l_ctrl_result_dm.otz" "lip_bottom_03_l_ctrl_dst.tz";
connectAttr "lip_bottom_03_l_ctrl_result_R_dm.orx" "lip_bottom_03_l_ctrl_dst.rx"
		;
connectAttr "lip_bottom_03_l_ctrl_result_R_dm.ory" "lip_bottom_03_l_ctrl_dst.ry"
		;
connectAttr "lip_bottom_03_l_ctrl_result_R_dm.orz" "lip_bottom_03_l_ctrl_dst.rz"
		;
connectAttr "lip_bottom_03_l_ctrl_matrixSum.o" "lip_bottom_03_l_ctrl.matrixSum";
connectAttr "lip_up_01_r_ctrl_offset.s" "lip_up_01_r_ctrl_dst.is";
connectAttr "lip_up_01_r_ctrl_result_dm.otx" "lip_up_01_r_ctrl_dst.tx";
connectAttr "lip_up_01_r_ctrl_result_dm.oty" "lip_up_01_r_ctrl_dst.ty";
connectAttr "lip_up_01_r_ctrl_result_dm.otz" "lip_up_01_r_ctrl_dst.tz";
connectAttr "lip_up_01_r_ctrl_result_R_dm.orx" "lip_up_01_r_ctrl_dst.rx";
connectAttr "lip_up_01_r_ctrl_result_R_dm.ory" "lip_up_01_r_ctrl_dst.ry";
connectAttr "lip_up_01_r_ctrl_result_R_dm.orz" "lip_up_01_r_ctrl_dst.rz";
connectAttr "lip_up_01_r_ctrl_matrixSum.o" "lip_up_01_r_ctrl.matrixSum";
connectAttr "lip_up_02_r_ctrl_offset.s" "lip_up_02_r_ctrl_dst.is";
connectAttr "lip_up_02_r_ctrl_result_dm.otx" "lip_up_02_r_ctrl_dst.tx";
connectAttr "lip_up_02_r_ctrl_result_dm.oty" "lip_up_02_r_ctrl_dst.ty";
connectAttr "lip_up_02_r_ctrl_result_dm.otz" "lip_up_02_r_ctrl_dst.tz";
connectAttr "lip_up_02_r_ctrl_result_R_dm.orx" "lip_up_02_r_ctrl_dst.rx";
connectAttr "lip_up_02_r_ctrl_result_R_dm.ory" "lip_up_02_r_ctrl_dst.ry";
connectAttr "lip_up_02_r_ctrl_result_R_dm.orz" "lip_up_02_r_ctrl_dst.rz";
connectAttr "lip_up_02_r_ctrl_matrixSum.o" "lip_up_02_r_ctrl.matrixSum";
connectAttr "lip_up_03_r_ctrl_offset.s" "lip_up_03_r_ctrl_dst.is";
connectAttr "lip_up_03_r_ctrl_result_dm.otx" "lip_up_03_r_ctrl_dst.tx";
connectAttr "lip_up_03_r_ctrl_result_dm.oty" "lip_up_03_r_ctrl_dst.ty";
connectAttr "lip_up_03_r_ctrl_result_dm.otz" "lip_up_03_r_ctrl_dst.tz";
connectAttr "lip_up_03_r_ctrl_result_R_dm.orx" "lip_up_03_r_ctrl_dst.rx";
connectAttr "lip_up_03_r_ctrl_result_R_dm.ory" "lip_up_03_r_ctrl_dst.ry";
connectAttr "lip_up_03_r_ctrl_result_R_dm.orz" "lip_up_03_r_ctrl_dst.rz";
connectAttr "lip_up_03_r_ctrl_matrixSum.o" "lip_up_03_r_ctrl.matrixSum";
connectAttr "lip_bottom_01_r_ctrl_offset.s" "lip_bottom_01_r_ctrl_dst.is";
connectAttr "lip_bottom_01_r_ctrl_result_dm.otx" "lip_bottom_01_r_ctrl_dst.tx";
connectAttr "lip_bottom_01_r_ctrl_result_dm.oty" "lip_bottom_01_r_ctrl_dst.ty";
connectAttr "lip_bottom_01_r_ctrl_result_dm.otz" "lip_bottom_01_r_ctrl_dst.tz";
connectAttr "lip_bottom_01_r_ctrl_result_R_dm.orx" "lip_bottom_01_r_ctrl_dst.rx"
		;
connectAttr "lip_bottom_01_r_ctrl_result_R_dm.ory" "lip_bottom_01_r_ctrl_dst.ry"
		;
connectAttr "lip_bottom_01_r_ctrl_result_R_dm.orz" "lip_bottom_01_r_ctrl_dst.rz"
		;
connectAttr "lip_bottom_01_r_ctrl_matrixSum.o" "lip_bottom_01_r_ctrl.matrixSum";
connectAttr "lip_bottom_02_r_ctrl_offset.s" "lip_bottom_02_r_ctrl_dst.is";
connectAttr "lip_bottom_02_r_ctrl_result_dm.otx" "lip_bottom_02_r_ctrl_dst.tx";
connectAttr "lip_bottom_02_r_ctrl_result_dm.oty" "lip_bottom_02_r_ctrl_dst.ty";
connectAttr "lip_bottom_02_r_ctrl_result_dm.otz" "lip_bottom_02_r_ctrl_dst.tz";
connectAttr "lip_bottom_02_r_ctrl_result_R_dm.orx" "lip_bottom_02_r_ctrl_dst.rx"
		;
connectAttr "lip_bottom_02_r_ctrl_result_R_dm.ory" "lip_bottom_02_r_ctrl_dst.ry"
		;
connectAttr "lip_bottom_02_r_ctrl_result_R_dm.orz" "lip_bottom_02_r_ctrl_dst.rz"
		;
connectAttr "lip_bottom_02_r_ctrl_matrixSum.o" "lip_bottom_02_r_ctrl.matrixSum";
connectAttr "lip_bottom_03_r_ctrl_offset.s" "lip_bottom_03_r_ctrl_dst.is";
connectAttr "lip_bottom_03_r_ctrl_result_dm.otx" "lip_bottom_03_r_ctrl_dst.tx";
connectAttr "lip_bottom_03_r_ctrl_result_dm.oty" "lip_bottom_03_r_ctrl_dst.ty";
connectAttr "lip_bottom_03_r_ctrl_result_dm.otz" "lip_bottom_03_r_ctrl_dst.tz";
connectAttr "lip_bottom_03_r_ctrl_result_R_dm.orx" "lip_bottom_03_r_ctrl_dst.rx"
		;
connectAttr "lip_bottom_03_r_ctrl_result_R_dm.ory" "lip_bottom_03_r_ctrl_dst.ry"
		;
connectAttr "lip_bottom_03_r_ctrl_result_R_dm.orz" "lip_bottom_03_r_ctrl_dst.rz"
		;
connectAttr "lip_bottom_03_r_ctrl_matrixSum.o" "lip_bottom_03_r_ctrl.matrixSum";
connectAttr "lip_up_sdk_ctrl_offset.s" "lip_up_sdk_ctrl_dst.is";
connectAttr "lip_up_sdk_ctrl_matrixSum.o" "lip_up_sdk_ctrl.matrixSum";
connectAttr "lip_up_01_l_sdk_ctrl_offset.s" "lip_up_01_l_sdk_ctrl_dst.is";
connectAttr "lip_up_01_l_sdk_ctrl_matrixSum.o" "lip_up_01_l_sdk_ctrl.matrixSum";
connectAttr "lip_up_02_l_sdk_ctrl_offset.s" "lip_up_02_l_sdk_ctrl_dst.is";
connectAttr "lip_up_02_l_sdk_ctrl_matrixSum.o" "lip_up_02_l_sdk_ctrl.matrixSum";
connectAttr "lip_up_03_l_sdk_ctrl_offset.s" "lip_up_03_l_sdk_ctrl_dst.is";
connectAttr "lip_up_03_l_sdk_ctrl_matrixSum.o" "lip_up_03_l_sdk_ctrl.matrixSum";
connectAttr "lip_bottom_sdk_ctrl_offset.s" "lip_bottom_sdk_ctrl_dst.is";
connectAttr "lip_bottom_sdk_ctrl_matrixSum.o" "lip_bottom_sdk_ctrl.matrixSum";
connectAttr "lip_bottom_01_l_sdk_ctrl_offset.s" "lip_bottom_01_l_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_01_l_sdk_ctrl_matrixSum.o" "lip_bottom_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_offset.s" "lip_bottom_02_l_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_matrixSum.o" "lip_bottom_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_offset.s" "lip_bottom_03_l_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_matrixSum.o" "lip_bottom_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "lip_up_01_r_sdk_ctrl_offset.s" "lip_up_01_r_sdk_ctrl_dst.is";
connectAttr "lip_up_01_r_sdk_ctrl_matrixSum.o" "lip_up_01_r_sdk_ctrl.matrixSum";
connectAttr "lip_up_02_r_sdk_ctrl_offset.s" "lip_up_02_r_sdk_ctrl_dst.is";
connectAttr "lip_up_02_r_sdk_ctrl_matrixSum.o" "lip_up_02_r_sdk_ctrl.matrixSum";
connectAttr "lip_up_03_r_sdk_ctrl_offset.s" "lip_up_03_r_sdk_ctrl_dst.is";
connectAttr "lip_up_03_r_sdk_ctrl_matrixSum.o" "lip_up_03_r_sdk_ctrl.matrixSum";
connectAttr "lip_bottom_01_r_sdk_ctrl_offset.s" "lip_bottom_01_r_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl_matrixSum.o" "lip_bottom_01_r_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_offset.s" "lip_bottom_02_r_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_matrixSum.o" "lip_bottom_02_r_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_offset.s" "lip_bottom_03_r_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_matrixSum.o" "lip_bottom_03_r_sdk_ctrl.matrixSum"
		;
connectAttr "skinCluster2.og[0]" "lip_geoShape.i";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "root_ctrl.m" "root_ctrl_matrixSum.i[0]";
connectAttr "root_ctrl_dst.m" "root_ctrl_matrixSum.i[1]";
connectAttr "root_ctrl_offset.m" "root_ctrl_matrixSum.i[2]";
connectAttr ":defaultArnoldDisplayDriver.msg" ":defaultArnoldRenderOptions.drivers"
		 -na;
connectAttr ":defaultArnoldFilter.msg" ":defaultArnoldRenderOptions.filt";
connectAttr ":defaultArnoldDriver.msg" ":defaultArnoldRenderOptions.drvr";
connectAttr "lip_lw_ctrl_lerpMatJaw_lm.output" "lip_lw_ctrl_result_mm.i[1]";
connectAttr "floatCondition8.of" "lip_lw_ctrl_lerpMatJaw_lm.alpha";
connectAttr "composeMatrix2.omat" "multMatrix2.i[0]";
connectAttr "jaw.jo" "composeMatrix2.ir";
connectAttr "root.msg" "bindPose1.m[0]";
connectAttr "lip_up.msg" "bindPose1.m[1]";
connectAttr "lip_up_01_l.msg" "bindPose1.m[2]";
connectAttr "lip_up_02_l.msg" "bindPose1.m[3]";
connectAttr "lip_up_03_l.msg" "bindPose1.m[4]";
connectAttr "lip_bottom.msg" "bindPose1.m[5]";
connectAttr "lip_bottom_01_l.msg" "bindPose1.m[6]";
connectAttr "lip_bottom_02_l.msg" "bindPose1.m[7]";
connectAttr "lip_bottom_03_l.msg" "bindPose1.m[8]";
connectAttr "lip_up_01_r.msg" "bindPose1.m[9]";
connectAttr "lip_up_02_r.msg" "bindPose1.m[10]";
connectAttr "lip_up_03_r.msg" "bindPose1.m[11]";
connectAttr "lip_bottom_01_r.msg" "bindPose1.m[12]";
connectAttr "lip_bottom_02_r.msg" "bindPose1.m[13]";
connectAttr "lip_bottom_03_r.msg" "bindPose1.m[14]";
connectAttr "jaw.msg" "bindPose1.m[15]";
connectAttr "bindPose1.w" "bindPose1.p[0]";
connectAttr "bindPose1.m[0]" "bindPose1.p[1]";
connectAttr "bindPose1.m[0]" "bindPose1.p[2]";
connectAttr "bindPose1.m[0]" "bindPose1.p[3]";
connectAttr "bindPose1.m[0]" "bindPose1.p[4]";
connectAttr "bindPose1.m[0]" "bindPose1.p[5]";
connectAttr "bindPose1.m[0]" "bindPose1.p[6]";
connectAttr "bindPose1.m[0]" "bindPose1.p[7]";
connectAttr "bindPose1.m[0]" "bindPose1.p[8]";
connectAttr "bindPose1.m[0]" "bindPose1.p[9]";
connectAttr "bindPose1.m[0]" "bindPose1.p[10]";
connectAttr "bindPose1.m[0]" "bindPose1.p[11]";
connectAttr "bindPose1.m[0]" "bindPose1.p[12]";
connectAttr "bindPose1.m[0]" "bindPose1.p[13]";
connectAttr "bindPose1.m[0]" "bindPose1.p[14]";
connectAttr "bindPose1.m[0]" "bindPose1.p[15]";
connectAttr "root.bps" "bindPose1.wm[0]";
connectAttr "lip_up.bps" "bindPose1.wm[1]";
connectAttr "lip_up_01_l.bps" "bindPose1.wm[2]";
connectAttr "lip_up_02_l.bps" "bindPose1.wm[3]";
connectAttr "lip_up_03_l.bps" "bindPose1.wm[4]";
connectAttr "lip_bottom.bps" "bindPose1.wm[5]";
connectAttr "lip_bottom_01_l.bps" "bindPose1.wm[6]";
connectAttr "lip_bottom_02_l.bps" "bindPose1.wm[7]";
connectAttr "lip_bottom_03_l.bps" "bindPose1.wm[8]";
connectAttr "lip_up_01_r.bps" "bindPose1.wm[9]";
connectAttr "lip_up_02_r.bps" "bindPose1.wm[10]";
connectAttr "lip_up_03_r.bps" "bindPose1.wm[11]";
connectAttr "lip_bottom_01_r.bps" "bindPose1.wm[12]";
connectAttr "lip_bottom_02_r.bps" "bindPose1.wm[13]";
connectAttr "lip_bottom_03_r.bps" "bindPose1.wm[14]";
connectAttr "jaw.bps" "bindPose1.wm[15]";
connectAttr "mouth_master_ctrl.m" "mouth_master_ctrl_matrixSum.i[0]";
connectAttr "mouth_master_ctrl_dst.m" "mouth_master_ctrl_matrixSum.i[1]";
connectAttr "mouth_master_ctrl_offset.m" "mouth_master_ctrl_matrixSum.i[2]";
connectAttr "mouth_master_ctrl.s" "mouth_master_ctrl_composeScaleMatrix_cm.is";
connectAttr "mouth_master_ctrl_composeScaleMatrix_cm.omat" "mouth_master_ctrl_inverseScaleMatrix_im.imat"
		;
connectAttr "jaw_ctrl.m" "jaw_ctrl_matrixSum.i[0]";
connectAttr "jaw_ctrl_dst.m" "jaw_ctrl_matrixSum.i[1]";
connectAttr "jaw_ctrl_offset.m" "jaw_ctrl_matrixSum.i[2]";
connectAttr "lip_l_main_ctrl.m" "lip_l_main_ctrl_matrixSum.i[0]";
connectAttr "lip_l_main_ctrl_dst.m" "lip_l_main_ctrl_matrixSum.i[1]";
connectAttr "lip_l_main_ctrl_offset.m" "lip_l_main_ctrl_matrixSum.i[2]";
connectAttr "lip_r_main_ctrl.m" "lip_r_main_ctrl_matrixSum.i[0]";
connectAttr "lip_r_main_ctrl_dst.m" "lip_r_main_ctrl_matrixSum.i[1]";
connectAttr "lip_r_main_ctrl_offset.m" "lip_r_main_ctrl_matrixSum.i[2]";
connectAttr "lip_up_main_ctrl.m" "lip_up_main_ctrl_matrixSum.i[0]";
connectAttr "lip_up_main_ctrl_dst.m" "lip_up_main_ctrl_matrixSum.i[1]";
connectAttr "lip_up_main_ctrl_offset.m" "lip_up_main_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_main_ctrl.m" "lip_bottom_main_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_main_ctrl_dst.m" "lip_bottom_main_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_main_ctrl_offset.m" "lip_bottom_main_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_ctrl.m" "lip_up_ctrl_matrixSum.i[0]";
connectAttr "lip_up_ctrl_dst.m" "lip_up_ctrl_matrixSum.i[1]";
connectAttr "lip_up_ctrl_offset.m" "lip_up_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_ctrl.m" "lip_bottom_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_ctrl_dst.m" "lip_bottom_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_ctrl_offset.m" "lip_bottom_ctrl_matrixSum.i[2]";
connectAttr "lip_up_01_l_ctrl.m" "lip_up_01_l_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_l_ctrl_dst.m" "lip_up_01_l_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.m" "lip_up_01_l_ctrl_matrixSum.i[2]";
connectAttr "lip_up_02_l_ctrl.m" "lip_up_02_l_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_l_ctrl_dst.m" "lip_up_02_l_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.m" "lip_up_02_l_ctrl_matrixSum.i[2]";
connectAttr "lip_up_03_l_ctrl.m" "lip_up_03_l_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_l_ctrl_dst.m" "lip_up_03_l_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.m" "lip_up_03_l_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_01_l_ctrl.m" "lip_bottom_01_l_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_01_l_ctrl_dst.m" "lip_bottom_01_l_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_01_l_ctrl_offset.m" "lip_bottom_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl.m" "lip_bottom_02_l_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_02_l_ctrl_dst.m" "lip_bottom_02_l_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_02_l_ctrl_offset.m" "lip_bottom_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl.m" "lip_bottom_03_l_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_03_l_ctrl_dst.m" "lip_bottom_03_l_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_03_l_ctrl_offset.m" "lip_bottom_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_01_r_ctrl.m" "lip_up_01_r_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_r_ctrl_dst.m" "lip_up_01_r_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.m" "lip_up_01_r_ctrl_matrixSum.i[2]";
connectAttr "lip_up_02_r_ctrl.m" "lip_up_02_r_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_r_ctrl_dst.m" "lip_up_02_r_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.m" "lip_up_02_r_ctrl_matrixSum.i[2]";
connectAttr "lip_up_03_r_ctrl.m" "lip_up_03_r_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_r_ctrl_dst.m" "lip_up_03_r_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.m" "lip_up_03_r_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_01_r_ctrl.m" "lip_bottom_01_r_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_01_r_ctrl_dst.m" "lip_bottom_01_r_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_01_r_ctrl_offset.m" "lip_bottom_01_r_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl.m" "lip_bottom_02_r_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_02_r_ctrl_dst.m" "lip_bottom_02_r_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_02_r_ctrl_offset.m" "lip_bottom_02_r_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl.m" "lip_bottom_03_r_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_03_r_ctrl_dst.m" "lip_bottom_03_r_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_03_r_ctrl_offset.m" "lip_bottom_03_r_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_sdk_ctrl.m" "lip_up_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_sdk_ctrl_dst.m" "lip_up_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_sdk_ctrl_offset.m" "lip_up_sdk_ctrl_matrixSum.i[2]";
connectAttr "lip_up_01_l_sdk_ctrl.m" "lip_up_01_l_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_l_sdk_ctrl_dst.m" "lip_up_01_l_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_l_sdk_ctrl_offset.m" "lip_up_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_02_l_sdk_ctrl.m" "lip_up_02_l_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_l_sdk_ctrl_dst.m" "lip_up_02_l_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_l_sdk_ctrl_offset.m" "lip_up_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_03_l_sdk_ctrl.m" "lip_up_03_l_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_l_sdk_ctrl_dst.m" "lip_up_03_l_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_l_sdk_ctrl_offset.m" "lip_up_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_sdk_ctrl.m" "lip_bottom_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_sdk_ctrl_dst.m" "lip_bottom_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_sdk_ctrl_offset.m" "lip_bottom_sdk_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_01_l_sdk_ctrl.m" "lip_bottom_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_01_l_sdk_ctrl_dst.m" "lip_bottom_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_01_l_sdk_ctrl_offset.m" "lip_bottom_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl.m" "lip_bottom_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_dst.m" "lip_bottom_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_offset.m" "lip_bottom_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl.m" "lip_bottom_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_dst.m" "lip_bottom_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_offset.m" "lip_bottom_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_01_r_sdk_ctrl.m" "lip_up_01_r_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_r_sdk_ctrl_dst.m" "lip_up_01_r_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_r_sdk_ctrl_offset.m" "lip_up_01_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_02_r_sdk_ctrl.m" "lip_up_02_r_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_r_sdk_ctrl_dst.m" "lip_up_02_r_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_r_sdk_ctrl_offset.m" "lip_up_02_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_03_r_sdk_ctrl.m" "lip_up_03_r_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_r_sdk_ctrl_dst.m" "lip_up_03_r_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_r_sdk_ctrl_offset.m" "lip_up_03_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl.m" "lip_bottom_01_r_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl_dst.m" "lip_bottom_01_r_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl_offset.m" "lip_bottom_01_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl.m" "lip_bottom_02_r_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_dst.m" "lip_bottom_02_r_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_offset.m" "lip_bottom_02_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl.m" "lip_bottom_03_r_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_dst.m" "lip_bottom_03_r_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_offset.m" "lip_bottom_03_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_ctrl_jaw_mm.o" "lip_up_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition9.of" "lip_up_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition9._cnd";
connectAttr "lip_up_ctrl.wtJaw" "floatCondition9._fb";
connectAttr "lip_up_sdk_ctrl.m" "lip_up_ctrl_result_mm.i[0]";
connectAttr "lip_up_ctrl_lerpMatJaw_lm.output" "lip_up_ctrl_result_mm.i[1]";
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_ctrl_result_mm.i[2]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_result_mm.i[3]";
connectAttr "lip_up_ctrl_result_mm.o" "lip_up_ctrl_result_dm.imat";
connectAttr "lip_up_ctrl_jaw_R_mm1.tmat" "lip_up_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_ctrl_jaw_R_mm.o" "lip_up_ctrl_lerpMatJaw_R_lm.input2";
connectAttr "floatCondition10.of" "lip_up_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition10._cnd";
connectAttr "lip_up_ctrl.wtJaw" "floatCondition10._fb";
connectAttr "lip_up_sdk_ctrl.m" "lip_up_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_ctrl_lerpMatJaw_R_lm.output" "lip_up_ctrl_result_R_mm.i[1]";
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_ctrl_result_R_mm.i[2]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_result_R_mm.i[3]";
connectAttr "lip_up_ctrl_result_R_mm.o" "lip_up_ctrl_result_R_dm.imat";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_ctrl_jaw_mm.o" "lip_bottom_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition11.of" "lip_bottom_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition11._cnd";
connectAttr "lip_bottom_ctrl.wtJaw" "floatCondition11._fb";
connectAttr "lip_bottom_sdk_ctrl.m" "lip_bottom_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_ctrl_lerpMatJaw_lm.output" "lip_bottom_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_ctrl_result_mm.i[2]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_result_mm.i[3]";
connectAttr "lip_bottom_ctrl_result_mm.o" "lip_bottom_ctrl_result_dm.imat";
connectAttr "lip_bottom_ctrl_jaw_R_mm1.tmat" "lip_bottom_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_ctrl_jaw_R_mm.o" "lip_bottom_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition12.of" "lip_bottom_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition12._cnd";
connectAttr "lip_bottom_ctrl.wtJaw" "floatCondition12._fb";
connectAttr "lip_bottom_sdk_ctrl.m" "lip_bottom_ctrl_result_R_mm.i[0]";
connectAttr "lip_bottom_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_ctrl_result_R_mm.i[2]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_result_R_mm.i[3]";
connectAttr "lip_bottom_ctrl_result_R_mm.o" "lip_bottom_ctrl_result_R_dm.imat";
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_01_l_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_mainTop_mm.i[2]";
connectAttr "lip_l_main_ctrl.matrixSum" "lip_up_01_l_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_01_l_ctrl_mainTop_mm.o" "lip_up_01_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_01_l_ctrl_mainCorner_mm.o" "lip_up_01_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_01_l_ctrl.wtCorner" "lip_up_01_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_01_l_ctrl_jaw_mm.o" "lip_up_01_l_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition13.of" "lip_up_01_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition13._cnd";
connectAttr "lip_up_01_l_ctrl.wtJaw" "floatCondition13._fb";
connectAttr "lip_up_01_l_sdk_ctrl.m" "lip_up_01_l_ctrl_result_mm.i[0]";
connectAttr "lip_up_01_l_ctrl_lerpMatJaw_lm.output" "lip_up_01_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_01_l_ctrl_result_mm.o" "lip_up_01_l_ctrl_result_dm.imat";
connectAttr "lip_up_01_l_ctrl_jaw_R_mm1.tmat" "lip_up_01_l_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_01_l_ctrl_jaw_R_mm.o" "lip_up_01_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition14.of" "lip_up_01_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition14._cnd";
connectAttr "lip_up_01_l_ctrl.wtJaw" "floatCondition14._fb";
connectAttr "lip_up_01_l_sdk_ctrl.m" "lip_up_01_l_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_01_l_ctrl_lerpMatJaw_R_lm.output" "lip_up_01_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_01_l_ctrl_result_R_mm.o" "lip_up_01_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_02_l_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_mainTop_mm.i[2]";
connectAttr "lip_l_main_ctrl.matrixSum" "lip_up_02_l_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_02_l_ctrl_mainTop_mm.o" "lip_up_02_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_02_l_ctrl_mainCorner_mm.o" "lip_up_02_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_02_l_ctrl.wtCorner" "lip_up_02_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_02_l_ctrl_jaw_mm.o" "lip_up_02_l_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition15.of" "lip_up_02_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition15._cnd";
connectAttr "lip_up_02_l_ctrl.wtJaw" "floatCondition15._fb";
connectAttr "lip_up_02_l_sdk_ctrl.m" "lip_up_02_l_ctrl_result_mm.i[0]";
connectAttr "lip_up_02_l_ctrl_lerpMatJaw_lm.output" "lip_up_02_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_02_l_ctrl_result_mm.o" "lip_up_02_l_ctrl_result_dm.imat";
connectAttr "lip_up_02_l_ctrl_jaw_R_mm1.tmat" "lip_up_02_l_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_02_l_ctrl_jaw_R_mm.o" "lip_up_02_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition16.of" "lip_up_02_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition16._cnd";
connectAttr "lip_up_02_l_ctrl.wtJaw" "floatCondition16._fb";
connectAttr "lip_up_02_l_sdk_ctrl.m" "lip_up_02_l_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_02_l_ctrl_lerpMatJaw_R_lm.output" "lip_up_02_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_02_l_ctrl_result_R_mm.o" "lip_up_02_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_03_l_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_mainTop_mm.i[2]";
connectAttr "lip_l_main_ctrl.matrixSum" "lip_up_03_l_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_03_l_ctrl_mainTop_mm.o" "lip_up_03_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_03_l_ctrl_mainCorner_mm.o" "lip_up_03_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_03_l_ctrl.wtCorner" "lip_up_03_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_03_l_ctrl_jaw_mm.o" "lip_up_03_l_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition17.of" "lip_up_03_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition17._cnd";
connectAttr "lip_up_03_l_ctrl.wtJaw" "floatCondition17._fb";
connectAttr "lip_up_03_l_sdk_ctrl.m" "lip_up_03_l_ctrl_result_mm.i[0]";
connectAttr "lip_up_03_l_ctrl_lerpMatJaw_lm.output" "lip_up_03_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_03_l_ctrl_result_mm.o" "lip_up_03_l_ctrl_result_dm.imat";
connectAttr "lip_up_03_l_ctrl_jaw_R_mm1.tmat" "lip_up_03_l_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_03_l_ctrl_jaw_R_mm.o" "lip_up_03_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition18.of" "lip_up_03_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition18._cnd";
connectAttr "lip_up_03_l_ctrl.wtJaw" "floatCondition18._fb";
connectAttr "lip_up_03_l_sdk_ctrl.m" "lip_up_03_l_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_03_l_ctrl_lerpMatJaw_R_lm.output" "lip_up_03_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_03_l_ctrl_result_R_mm.o" "lip_up_03_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_01_l_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_l_main_ctrl.matrixSum" "lip_bottom_01_l_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_mainTop_mm.o" "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_01_l_ctrl_mainCorner_mm.o" "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_01_l_ctrl.wtCorner" "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_01_l_ctrl_jaw_mm.o" "lip_bottom_01_l_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition19.of" "lip_bottom_01_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition19._cnd";
connectAttr "lip_bottom_01_l_ctrl.wtJaw" "floatCondition19._fb";
connectAttr "lip_bottom_01_l_sdk_ctrl.m" "lip_bottom_01_l_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_01_l_ctrl_lerpMatJaw_lm.output" "lip_bottom_01_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_result_mm.o" "lip_bottom_01_l_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl_jaw_R_mm1.tmat" "lip_bottom_01_l_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_01_l_ctrl_jaw_R_mm.o" "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition20.of" "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition20._cnd";
connectAttr "lip_bottom_01_l_ctrl.wtJaw" "floatCondition20._fb";
connectAttr "lip_bottom_01_l_sdk_ctrl.m" "lip_bottom_01_l_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_01_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_result_R_mm.o" "lip_bottom_01_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_02_l_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_l_main_ctrl.matrixSum" "lip_bottom_02_l_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_mainTop_mm.o" "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_02_l_ctrl_mainCorner_mm.o" "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_02_l_ctrl.wtCorner" "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_02_l_ctrl_jaw_mm.o" "lip_bottom_02_l_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition21.of" "lip_bottom_02_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition21._cnd";
connectAttr "lip_bottom_02_l_ctrl.wtJaw" "floatCondition21._fb";
connectAttr "lip_bottom_02_l_sdk_ctrl.m" "lip_bottom_02_l_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_02_l_ctrl_lerpMatJaw_lm.output" "lip_bottom_02_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_result_mm.o" "lip_bottom_02_l_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl_jaw_R_mm1.tmat" "lip_bottom_02_l_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_02_l_ctrl_jaw_R_mm.o" "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition22.of" "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition22._cnd";
connectAttr "lip_bottom_02_l_ctrl.wtJaw" "floatCondition22._fb";
connectAttr "lip_bottom_02_l_sdk_ctrl.m" "lip_bottom_02_l_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_02_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_result_R_mm.o" "lip_bottom_02_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_03_l_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_l_main_ctrl.matrixSum" "lip_bottom_03_l_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_mainTop_mm.o" "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_03_l_ctrl_mainCorner_mm.o" "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_03_l_ctrl.wtCorner" "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_03_l_ctrl_jaw_mm.o" "lip_bottom_03_l_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition23.of" "lip_bottom_03_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition23._cnd";
connectAttr "lip_bottom_03_l_ctrl.wtJaw" "floatCondition23._fb";
connectAttr "lip_bottom_03_l_sdk_ctrl.m" "lip_bottom_03_l_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_03_l_ctrl_lerpMatJaw_lm.output" "lip_bottom_03_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_result_mm.o" "lip_bottom_03_l_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl_jaw_R_mm1.tmat" "lip_bottom_03_l_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_03_l_ctrl_jaw_R_mm.o" "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition24.of" "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition24._cnd";
connectAttr "lip_bottom_03_l_ctrl.wtJaw" "floatCondition24._fb";
connectAttr "lip_bottom_03_l_sdk_ctrl.m" "lip_bottom_03_l_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_03_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_result_R_mm.o" "lip_bottom_03_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_01_r_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_mainTop_mm.i[2]";
connectAttr "lip_r_main_ctrl.matrixSum" "lip_up_01_r_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_01_r_ctrl_mainTop_mm.o" "lip_up_01_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_01_r_ctrl_mainCorner_mm.o" "lip_up_01_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_01_r_ctrl.wtCorner" "lip_up_01_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_01_r_ctrl_jaw_mm.o" "lip_up_01_r_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition25.of" "lip_up_01_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition25._cnd";
connectAttr "lip_up_01_r_ctrl.wtJaw" "floatCondition25._fb";
connectAttr "lip_up_01_r_sdk_ctrl.m" "lip_up_01_r_ctrl_result_mm.i[0]";
connectAttr "lip_up_01_r_ctrl_lerpMatJaw_lm.output" "lip_up_01_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_01_r_ctrl_result_mm.o" "lip_up_01_r_ctrl_result_dm.imat";
connectAttr "lip_up_01_r_ctrl_jaw_R_mm1.tmat" "lip_up_01_r_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_01_r_ctrl_jaw_R_mm.o" "lip_up_01_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition26.of" "lip_up_01_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition26._cnd";
connectAttr "lip_up_01_r_ctrl.wtJaw" "floatCondition26._fb";
connectAttr "lip_up_01_r_sdk_ctrl.m" "lip_up_01_r_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_01_r_ctrl_lerpMatJaw_R_lm.output" "lip_up_01_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_01_r_ctrl_result_R_mm.o" "lip_up_01_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_02_r_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_mainTop_mm.i[2]";
connectAttr "lip_r_main_ctrl.matrixSum" "lip_up_02_r_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_02_r_ctrl_mainTop_mm.o" "lip_up_02_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_02_r_ctrl_mainCorner_mm.o" "lip_up_02_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_02_r_ctrl.wtCorner" "lip_up_02_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_02_r_ctrl_jaw_mm.o" "lip_up_02_r_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition27.of" "lip_up_02_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition27._cnd";
connectAttr "lip_up_02_r_ctrl.wtJaw" "floatCondition27._fb";
connectAttr "lip_up_02_r_sdk_ctrl.m" "lip_up_02_r_ctrl_result_mm.i[0]";
connectAttr "lip_up_02_r_ctrl_lerpMatJaw_lm.output" "lip_up_02_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_02_r_ctrl_result_mm.o" "lip_up_02_r_ctrl_result_dm.imat";
connectAttr "lip_up_02_r_ctrl_jaw_R_mm1.tmat" "lip_up_02_r_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_02_r_ctrl_jaw_R_mm.o" "lip_up_02_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition28.of" "lip_up_02_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition28._cnd";
connectAttr "lip_up_02_r_ctrl.wtJaw" "floatCondition28._fb";
connectAttr "lip_up_02_r_sdk_ctrl.m" "lip_up_02_r_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_02_r_ctrl_lerpMatJaw_R_lm.output" "lip_up_02_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_02_r_ctrl_result_R_mm.o" "lip_up_02_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_03_r_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_mainTop_mm.i[2]";
connectAttr "lip_r_main_ctrl.matrixSum" "lip_up_03_r_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_03_r_ctrl_mainTop_mm.o" "lip_up_03_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_03_r_ctrl_mainCorner_mm.o" "lip_up_03_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_03_r_ctrl.wtCorner" "lip_up_03_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_03_r_ctrl_jaw_mm.o" "lip_up_03_r_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition29.of" "lip_up_03_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition29._cnd";
connectAttr "lip_up_03_r_ctrl.wtJaw" "floatCondition29._fb";
connectAttr "lip_up_03_r_sdk_ctrl.m" "lip_up_03_r_ctrl_result_mm.i[0]";
connectAttr "lip_up_03_r_ctrl_lerpMatJaw_lm.output" "lip_up_03_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_03_r_ctrl_result_mm.o" "lip_up_03_r_ctrl_result_dm.imat";
connectAttr "lip_up_03_r_ctrl_jaw_R_mm1.tmat" "lip_up_03_r_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_03_r_ctrl_jaw_R_mm.o" "lip_up_03_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition30.of" "lip_up_03_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition30._cnd";
connectAttr "lip_up_03_r_ctrl.wtJaw" "floatCondition30._fb";
connectAttr "lip_up_03_r_sdk_ctrl.m" "lip_up_03_r_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_03_r_ctrl_lerpMatJaw_R_lm.output" "lip_up_03_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_03_r_ctrl_result_R_mm.o" "lip_up_03_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_01_r_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_r_main_ctrl.matrixSum" "lip_bottom_01_r_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_mainTop_mm.o" "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_01_r_ctrl_mainCorner_mm.o" "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_01_r_ctrl.wtCorner" "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_01_r_ctrl_jaw_mm.o" "lip_bottom_01_r_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition31.of" "lip_bottom_01_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition31._cnd";
connectAttr "lip_bottom_01_r_ctrl.wtJaw" "floatCondition31._fb";
connectAttr "lip_bottom_01_r_sdk_ctrl.m" "lip_bottom_01_r_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_01_r_ctrl_lerpMatJaw_lm.output" "lip_bottom_01_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_result_mm.o" "lip_bottom_01_r_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl_jaw_R_mm1.tmat" "lip_bottom_01_r_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_01_r_ctrl_jaw_R_mm.o" "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition32.of" "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition32._cnd";
connectAttr "lip_bottom_01_r_ctrl.wtJaw" "floatCondition32._fb";
connectAttr "lip_bottom_01_r_sdk_ctrl.m" "lip_bottom_01_r_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_01_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_result_R_mm.o" "lip_bottom_01_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_02_r_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_r_main_ctrl.matrixSum" "lip_bottom_02_r_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_mainTop_mm.o" "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_02_r_ctrl_mainCorner_mm.o" "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_02_r_ctrl.wtCorner" "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_02_r_ctrl_jaw_mm.o" "lip_bottom_02_r_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition33.of" "lip_bottom_02_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition33._cnd";
connectAttr "lip_bottom_02_r_ctrl.wtJaw" "floatCondition33._fb";
connectAttr "lip_bottom_02_r_sdk_ctrl.m" "lip_bottom_02_r_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_02_r_ctrl_lerpMatJaw_lm.output" "lip_bottom_02_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_result_mm.o" "lip_bottom_02_r_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl_jaw_R_mm1.tmat" "lip_bottom_02_r_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_02_r_ctrl_jaw_R_mm.o" "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition34.of" "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition34._cnd";
connectAttr "lip_bottom_02_r_ctrl.wtJaw" "floatCondition34._fb";
connectAttr "lip_bottom_02_r_sdk_ctrl.m" "lip_bottom_02_r_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_02_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_result_R_mm.o" "lip_bottom_02_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_03_r_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_r_main_ctrl.matrixSum" "lip_bottom_03_r_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_mainTop_mm.o" "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_03_r_ctrl_mainCorner_mm.o" "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_03_r_ctrl.wtCorner" "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_03_r_ctrl_jaw_mm.o" "lip_bottom_03_r_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition35.of" "lip_bottom_03_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition35._cnd";
connectAttr "lip_bottom_03_r_ctrl.wtJaw" "floatCondition35._fb";
connectAttr "lip_bottom_03_r_sdk_ctrl.m" "lip_bottom_03_r_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_03_r_ctrl_lerpMatJaw_lm.output" "lip_bottom_03_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_result_mm.o" "lip_bottom_03_r_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl_jaw_R_mm1.tmat" "lip_bottom_03_r_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_03_r_ctrl_jaw_R_mm.o" "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition36.of" "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition36._cnd";
connectAttr "lip_bottom_03_r_ctrl.wtJaw" "floatCondition36._fb";
connectAttr "lip_bottom_03_r_sdk_ctrl.m" "lip_bottom_03_r_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_03_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_result_R_mm.o" "lip_bottom_03_r_ctrl_result_R_dm.imat"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_ctrl_constrainS_mm.i[1]";
connectAttr "lip_up_ctrl_constrainS_mm.o" "lip_up_ctrl_constrainS_dm.imat";
connectAttr "lip_up_ctrl_constrainS_dm.os" "lip_up_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_ctrl.s" "lip_up_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_ctrl_multiplyScaleJawTweak_md.o" "lip_up_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_ctrl_constrainS_md.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_ctrl_constrainS_mm.i[2]";
connectAttr "lip_bottom_ctrl_constrainS_mm.o" "lip_bottom_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_ctrl_constrainS_dm.os" "lip_bottom_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_ctrl.s" "lip_bottom_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_bottom_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_ctrl_constrainS_md.i2";
connectAttr "lip_up_ctrl.matrixSum" "lip_up_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_ctrl_constrainR_mm.o" "lip_up_ctrl_constrainR_dm.imat";
connectAttr "lip_bottom_ctrl.matrixSum" "lip_bottom_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_ctrl_constrainR_mm.o" "lip_bottom_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_ctrl.matrixSum" "lip_up_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_ctrl_constrainT_mm.o" "lip_up_ctrl_constrainT_dm.imat";
connectAttr "lip_bottom_ctrl.matrixSum" "lip_bottom_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_ctrl_constrainT_mm.i[1]";
connectAttr "lip_bottom_ctrl_constrainT_mm.o" "lip_bottom_ctrl_constrainT_dm.imat"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainS_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_constrainS_mm.o" "lip_up_01_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_01_l_ctrl_constrainS_dm.os" "lip_up_01_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_01_l_ctrl.s" "lip_up_01_l_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_01_l_ctrl.wtCorner" "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_01_l_ctrl_multiplyScaleJawTweak_md.o" "lip_up_01_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.output" "lip_up_01_l_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_02_l_ctrl_constrainS_mm.o" "lip_up_02_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_02_l_ctrl_constrainS_dm.os" "lip_up_02_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_02_l_ctrl.s" "lip_up_02_l_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_02_l_ctrl.wtCorner" "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_02_l_ctrl_multiplyScaleJawTweak_md.o" "lip_up_02_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.output" "lip_up_02_l_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_03_l_ctrl_constrainS_mm.o" "lip_up_03_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_03_l_ctrl_constrainS_dm.os" "lip_up_03_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_03_l_ctrl.s" "lip_up_03_l_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_03_l_ctrl.wtCorner" "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_03_l_ctrl_multiplyScaleJawTweak_md.o" "lip_up_03_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.output" "lip_up_03_l_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_mm.o" "lip_bottom_01_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_dm.os" "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_01_l_ctrl.s" "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_01_l_ctrl.wtCorner" "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_01_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_01_l_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainS_mm.o" "lip_bottom_02_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainS_dm.os" "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_02_l_ctrl.s" "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_02_l_ctrl.wtCorner" "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_02_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_02_l_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainS_mm.o" "lip_bottom_03_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainS_dm.os" "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_03_l_ctrl.s" "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_03_l_ctrl.wtCorner" "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_03_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_03_l_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_01_r_ctrl_constrainS_mm.o" "lip_up_01_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_01_r_ctrl_constrainS_dm.os" "lip_up_01_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_01_r_ctrl.s" "lip_up_01_r_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_01_r_ctrl.wtCorner" "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_01_r_ctrl_multiplyScaleJawTweak_md.o" "lip_up_01_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.output" "lip_up_01_r_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_02_r_ctrl_constrainS_mm.o" "lip_up_02_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_02_r_ctrl_constrainS_dm.os" "lip_up_02_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_02_r_ctrl.s" "lip_up_02_r_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_02_r_ctrl.wtCorner" "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_02_r_ctrl_multiplyScaleJawTweak_md.o" "lip_up_02_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.output" "lip_up_02_r_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_03_r_ctrl_constrainS_mm.o" "lip_up_03_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_03_r_ctrl_constrainS_dm.os" "lip_up_03_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_03_r_ctrl.s" "lip_up_03_r_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_03_r_ctrl.wtCorner" "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_03_r_ctrl_multiplyScaleJawTweak_md.o" "lip_up_03_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.output" "lip_up_03_r_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainS_mm.o" "lip_bottom_01_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainS_dm.os" "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_01_r_ctrl.s" "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_01_r_ctrl.wtCorner" "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_01_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_01_r_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainS_mm.o" "lip_bottom_02_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainS_dm.os" "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_02_r_ctrl.s" "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_02_r_ctrl.wtCorner" "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_02_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_02_r_ctrl_constrainS_md.i2"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainS_mm.o" "lip_bottom_03_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainS_dm.os" "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_03_r_ctrl.s" "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_03_r_ctrl.wtCorner" "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_03_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_03_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_01_l_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_01_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_01_l_ctrl_constrainR_mm.o" "lip_up_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_02_l_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_02_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_02_l_ctrl_constrainR_mm.o" "lip_up_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_03_l_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_03_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_03_l_ctrl_constrainR_mm.o" "lip_up_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_01_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainR_mm.o" "lip_bottom_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_02_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainR_mm.o" "lip_bottom_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_03_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainR_mm.o" "lip_bottom_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_01_r_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_01_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_01_r_ctrl_constrainR_mm.o" "lip_up_01_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_02_r_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_02_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_02_r_ctrl_constrainR_mm.o" "lip_up_02_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_03_r_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_03_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_03_r_ctrl_constrainR_mm.o" "lip_up_03_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_01_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainR_mm.o" "lip_bottom_01_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_02_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainR_mm.o" "lip_bottom_02_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_03_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainR_mm.o" "lip_bottom_03_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_01_l_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_constrainT_mm.o" "lip_up_01_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_02_l_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_constrainT_mm.o" "lip_up_02_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_03_l_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_constrainT_mm.o" "lip_up_03_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainT_mm.o" "lip_bottom_01_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainT_mm.o" "lip_bottom_02_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainT_mm.o" "lip_bottom_03_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_01_r_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_constrainT_mm.o" "lip_up_01_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_02_r_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_constrainT_mm.o" "lip_up_02_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_03_r_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_constrainT_mm.o" "lip_up_03_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainT_mm.o" "lip_bottom_01_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainT_mm.o" "lip_bottom_02_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainT_mm.o" "lip_bottom_03_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_geoShape3Orig.w" "skinCluster2.ip[0].ig";
connectAttr "lip_geoShape3Orig.o" "skinCluster2.orggeom[0]";
connectAttr "lip_up.wm" "skinCluster2.ma[0]";
connectAttr "lip_up_01_l.wm" "skinCluster2.ma[1]";
connectAttr "lip_up_02_l.wm" "skinCluster2.ma[2]";
connectAttr "lip_up_03_l.wm" "skinCluster2.ma[3]";
connectAttr "lip_bottom.wm" "skinCluster2.ma[4]";
connectAttr "lip_bottom_01_l.wm" "skinCluster2.ma[5]";
connectAttr "lip_bottom_02_l.wm" "skinCluster2.ma[6]";
connectAttr "lip_bottom_03_l.wm" "skinCluster2.ma[7]";
connectAttr "lip_up_01_r.wm" "skinCluster2.ma[8]";
connectAttr "lip_up_02_r.wm" "skinCluster2.ma[9]";
connectAttr "lip_up_03_r.wm" "skinCluster2.ma[10]";
connectAttr "lip_bottom_01_r.wm" "skinCluster2.ma[11]";
connectAttr "lip_bottom_02_r.wm" "skinCluster2.ma[12]";
connectAttr "lip_bottom_03_r.wm" "skinCluster2.ma[13]";
connectAttr "jaw.wm" "skinCluster2.ma[14]";
connectAttr "lip_up.liw" "skinCluster2.lw[0]";
connectAttr "lip_up_01_l.liw" "skinCluster2.lw[1]";
connectAttr "lip_up_02_l.liw" "skinCluster2.lw[2]";
connectAttr "lip_up_03_l.liw" "skinCluster2.lw[3]";
connectAttr "lip_bottom.liw" "skinCluster2.lw[4]";
connectAttr "lip_bottom_01_l.liw" "skinCluster2.lw[5]";
connectAttr "lip_bottom_02_l.liw" "skinCluster2.lw[6]";
connectAttr "lip_bottom_03_l.liw" "skinCluster2.lw[7]";
connectAttr "lip_up_01_r.liw" "skinCluster2.lw[8]";
connectAttr "lip_up_02_r.liw" "skinCluster2.lw[9]";
connectAttr "lip_up_03_r.liw" "skinCluster2.lw[10]";
connectAttr "lip_bottom_01_r.liw" "skinCluster2.lw[11]";
connectAttr "lip_bottom_02_r.liw" "skinCluster2.lw[12]";
connectAttr "lip_bottom_03_r.liw" "skinCluster2.lw[13]";
connectAttr "jaw.liw" "skinCluster2.lw[14]";
connectAttr "lip_up.obcc" "skinCluster2.ifcl[0]";
connectAttr "lip_up_01_l.obcc" "skinCluster2.ifcl[1]";
connectAttr "lip_up_02_l.obcc" "skinCluster2.ifcl[2]";
connectAttr "lip_up_03_l.obcc" "skinCluster2.ifcl[3]";
connectAttr "lip_bottom.obcc" "skinCluster2.ifcl[4]";
connectAttr "lip_bottom_01_l.obcc" "skinCluster2.ifcl[5]";
connectAttr "lip_bottom_02_l.obcc" "skinCluster2.ifcl[6]";
connectAttr "lip_bottom_03_l.obcc" "skinCluster2.ifcl[7]";
connectAttr "lip_up_01_r.obcc" "skinCluster2.ifcl[8]";
connectAttr "lip_up_02_r.obcc" "skinCluster2.ifcl[9]";
connectAttr "lip_up_03_r.obcc" "skinCluster2.ifcl[10]";
connectAttr "lip_bottom_01_r.obcc" "skinCluster2.ifcl[11]";
connectAttr "lip_bottom_02_r.obcc" "skinCluster2.ifcl[12]";
connectAttr "lip_bottom_03_r.obcc" "skinCluster2.ifcl[13]";
connectAttr "jaw.obcc" "skinCluster2.ifcl[14]";
connectAttr "bindPose1.msg" "skinCluster2.bp";
connectAttr "lip_up_01_l_ctrl_constrainS_md.o" "lip_up_01_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_01_l_ctrl_constrainS_md1.i2";
connectAttr "lip_up_ctrl_constrainS_md.o" "lip_up_ctrl_constrainS_md1.i1";
connectAttr "mouth_master_ctrl.s" "lip_up_ctrl_constrainS_md1.i2";
connectAttr "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn"
		;
connectAttr "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_dm.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn"
		;
connectAttr "lip_l_main_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn";
connectAttr "lip_bottom_01_l_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[5].dn"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_md.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[6].dn"
		;
connectAttr "lip_bottom_main_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[7].dn"
		;
connectAttr "skinCluster2.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[8].dn";
connectAttr "lip_bottom_01_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[9].dn";
connectAttr "multMatrix2.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pConeShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape3.iog" ":initialShadingGroup.dsm" -na;
connectAttr "lip_geoShape.iog" ":initialShadingGroup.dsm" -na;
// End of mouth.ma
