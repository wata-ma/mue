//Maya ASCII 2023 scene
//Name: catmullRomSpline4Points.ma
//Last modified: Wed, Jun 17, 2026 03:05:02 PM
//Codeset: 932
file -rdi 1 -ns "chain" -rfn "chainRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/chain.ma";
file -r -ns "chain" -dr 1 -rfn "chainRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/chain.ma";
requires maya "2023";
requires -nodeType "decomposeRotate" -nodeType "composeRotate" "rotationDriver.py" "1.1.20160920";
requires -nodeType "wm_catmullRomSplineInterpolation" "WMNodes" "1.0";
requires -nodeType "math_Multiply" "mayaMathNodes" "1.6.0";
requires -nodeType "quatToEuler" -nodeType "eulerToQuat" -nodeType "axisAngleToQuat"
		 -nodeType "quatInvert" -nodeType "quatProd" "quatNodes" "1.0";
requires "stereoCamera" "10.0";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "3E176D23-4E73-B022-7050-838DFF770CE0";
createNode transform -s -n "persp";
	rename -uid "007695AF-4A45-88A3-E4BC-4093AE28FB4F";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 75.684458093108134 32.082062152748406 13.421679019946982 ;
	setAttr ".r" -type "double3" -9.9383527295927259 66.59999999999458 2.0021223557169017e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "A74FC3C4-4A92-1B8D-000D-1FAC069D93A3";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 62.527624438270792;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "2D9BE4F0-4BF6-027D-5EF6-AE8BAB95502E";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "4A6F66D8-4E98-43CC-4762-C9AB1F0646ED";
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
	rename -uid "09B55C6D-4C59-571F-BB36-BAA209B26B30";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "AEDD8BE5-4B5C-993F-2185-C9A8C670BDB2";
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
	rename -uid "B0C4E04E-4D95-7F57-EF89-3EA0B7560778";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "F978DDC0-4D9A-65FE-A14E-5DA86FFA2932";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode transform -n "parent_ctrl";
	rename -uid "EA0FDD4F-409E-24FB-CCB7-BCA72BC15629";
	setAttr ".t" -type "double3" 13.865388007503949 26.678691305304202 -5.8192453954286663 ;
	setAttr ".r" -type "double3" -14.928150669204843 -41.132153236948405 -11.84542999247804 ;
createNode nurbsCurve -n "parent_ctrlShape" -p "parent_ctrl";
	rename -uid "87D19275-4226-6D91-9B7E-7C85374076DC";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 8 2 no 3
		13 -2 -1 0 1 2 3 4 5 6 7 8 9 10
		11
		19.671152429793988 1.2045106929343444e-15 -19.671152429793992
		1.7034353579711637e-15 1.7034353579711637e-15 -27.81921055372311
		-19.671152429793988 1.2045106929343442e-15 -19.671152429793985
		-27.819210553723121 8.8306389761367876e-32 -1.4421527876094596e-15
		-19.671152429793988 -1.2045106929343444e-15 19.671152429793988
		-2.7866693475957319e-15 -1.7034353579711649e-15 27.819210553723128
		19.671152429793988 -1.2045106929343442e-15 19.671152429793985
		27.819210553723121 -2.3229687832127247e-31 3.7936959208648014e-15
		19.671152429793988 1.2045106929343444e-15 -19.671152429793992
		1.7034353579711637e-15 1.7034353579711637e-15 -27.81921055372311
		-19.671152429793988 1.2045106929343442e-15 -19.671152429793985
		;
createNode joint -n "chain:joint1_ctrl_offset" -p "parent_ctrl";
	rename -uid "F79683E8-40DE-5CFD-CDD2-8BB7EE4B85A0";
	setAttr ".t" -type "double3" 5.2223029505444014 7.3506323154239226 -3.3047221328844536 ;
	setAttr ".jo" -type "double3" 7.5626861815486564 2.5453798572938506 -44.11280970832415 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_ctrl_dst" -p "chain:joint1_ctrl_offset";
	rename -uid "87038405-4505-4A9D-8193-0F93527254B5";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -1.0658141036401503e-14 -1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_ctrl" -p "chain:joint1_ctrl_dst";
	rename -uid "185F2BED-4FB7-5E51-6351-7DA4274A81DE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "rootTwist" -ln "rootTwist" -at "float";
	setAttr ".rp" -type "double3" 0 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr -k on ".rootTwist";
createNode joint -n "chain:joint3_ctrl_offset" -p "parent_ctrl";
	rename -uid "3987F5A6-4F97-7437-D141-EA8B67432170";
	setAttr ".t" -type "double3" 15.056004256879968 -4.3824820095945149 -6.2804405739481197 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0.8862778703429578 40.713233782638213 -78.656811514734514 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_ctrl_dst" -p "chain:joint3_ctrl_offset";
	rename -uid "148C4D7C-47F9-EFDF-C7C0-ACBC3EA451D2";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_ctrl" -p "chain:joint3_ctrl_dst";
	rename -uid "29912564-4177-BD9F-7C15-8691FA683D86";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 3.5527136788005009e-15 ;
createNode joint -n "chain:joint5_ctrl_offset" -p "parent_ctrl";
	rename -uid "9C8A9849-44DB-69DE-48D2-63B9271F4D39";
	setAttr ".t" -type "double3" 15.058155016346186 -15.601062919892675 -19.990119195829912 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" -29.736758758661264 59.46586231566247 -159.06402616625348 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint5_ctrl_dst" -p "chain:joint5_ctrl_offset";
	rename -uid "F92DBB8E-470C-69F5-042E-2A96D8F2BEE6";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint5_ctrl" -p "chain:joint5_ctrl_dst";
	rename -uid "BF4366F2-4FB1-02E4-5183-FE996F76F580";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint8_ctrl_offset" -p "parent_ctrl";
	rename -uid "56AFF14C-4562-D315-E1AA-1DA6D0B88EC9";
	setAttr ".t" -type "double3" -2.0712199597325607 -13.937001944750097 -36.294794225927113 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" -23.20375904640192 21.317235910817804 156.76866781499567 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_ctrl_dst" -p "chain:joint8_ctrl_offset";
	rename -uid "5E3A12A0-45E2-CBC4-F938-43B97C6C7F46";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -4.8849813083506888e-15 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_ctrl" -p "chain:joint8_ctrl_dst";
	rename -uid "FC2B6DA6-413B-3997-0675-B68B1C248229";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "endTwist" -ln "endTwist" -at "float";
	setAttr ".rp" -type "double3" 0 1.1102230246251565e-15 0 ;
	setAttr ".sp" -type "double3" 0 1.1102230246251565e-15 0 ;
	setAttr -k on ".endTwist";
createNode transform -n "setup_grp";
	rename -uid "42486D02-436D-77D7-C026-7080067248CF";
	setAttr ".t" -type "double3" 13.865388007503949 26.678691305304202 -5.8192453954286663 ;
	setAttr ".r" -type "double3" -14.928150669204843 -41.132153236948405 -11.84542999247804 ;
createNode transform -n "chain:joint1_point" -p "setup_grp";
	rename -uid "862A0B05-42A2-375B-029A-158FD0986C68";
createNode transform -n "chain:joint2_point" -p "setup_grp";
	rename -uid "69D7CA28-4AF2-5A69-C159-0FB4F9ED78D0";
createNode transform -n "chain:joint3_point" -p "setup_grp";
	rename -uid "4ABCB0A0-4E12-2913-5C48-B9A46BDFBD82";
createNode transform -n "chain:joint4_point" -p "setup_grp";
	rename -uid "2B78232F-4384-7510-ABA8-8A947A3C8908";
createNode transform -n "chain:joint5_point" -p "setup_grp";
	rename -uid "63C9E864-4118-BA45-5E3D-C1B5C3C5701C";
createNode transform -n "chain:joint6_point" -p "setup_grp";
	rename -uid "DD8DF837-4C00-526C-FEEC-B09640F20AAE";
createNode transform -n "chain:joint7_point" -p "setup_grp";
	rename -uid "3A7DA946-43A4-B69E-42CC-11A7B801FCAB";
createNode transform -n "chain:joint8_point" -p "setup_grp";
	rename -uid "4B437D04-46D8-42EE-CF5D-4F8A2C267258";
createNode fosterParent -n "chainRNfosterParent1";
	rename -uid "32F6ABCB-4074-52CB-2EF9-97A1C41732C5";
createNode transform -n "pCone1" -p "chainRNfosterParent1";
	rename -uid "2368DCFD-4646-B316-936D-CBB53EDEA167";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 0 3.5527136788005009e-15 ;
createNode mesh -n "pConeShape1" -p "pCone1";
	rename -uid "F13843FD-4232-8B78-F546-19AD5C1F6FAD";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 2 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[1].gtagnm" -type "string" "sides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[1:20]";
	setAttr ".pv" -type "double2" 0.46250002086162567 0.75 ;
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
	setAttr -s 21 ".vt[0:20]"  -2.098886013 -1.99616051 -0.64859182 -2.098886013 -1.6980356 -1.23369503
		 -2.098886013 -1.23369503 -1.69803548 -2.098886013 -0.64859176 -1.99616027 -2.098886013 9.3209263e-16 -2.098886967
		 -2.098886013 0.64859176 -1.99616015 -2.098886013 1.23369467 -1.69803512 -2.098886013 1.698035 -1.23369455
		 -2.098886013 1.99615979 -0.64859158 -2.098886013 2.09888649 0 -2.098886013 1.99615979 0.64859158
		 -2.098886013 1.69803488 1.23369443 -2.098886013 1.23369443 1.69803476 -2.098886013 0.64859158 1.99615955
		 -2.098886013 6.2551678e-08 2.098886251 -2.098886013 -0.6485914 1.99615943 -2.098886013 -1.2336942 1.69803464
		 -2.098886013 -1.69803452 1.23369431 -2.098886013 -1.99615932 0.64859146 -2.098886013 -2.098886013 0
		 2.098886013 -9.3209263e-16 0;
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
createNode transform -n "pCone2" -p "chainRNfosterParent1";
	rename -uid "F0BC7AC6-4C6A-08D7-BF39-B18A6A63135C";
	setAttr ".rp" -type "double3" -5.3290705182007514e-15 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -5.3290705182007514e-15 0 -3.5527136788005009e-15 ;
createNode mesh -n "pConeShape2" -p "pCone2";
	rename -uid "3381BC07-4F90-DEEC-998B-90B1501822FC";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode transform -n "pCone3" -p "chainRNfosterParent1";
	rename -uid "BB67D131-4820-7325-6BBE-41844792FDC6";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 7.1054273576010019e-15 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 7.1054273576010019e-15 -3.5527136788005009e-15 ;
createNode mesh -n "pConeShape3" -p "pCone3";
	rename -uid "10374A9E-4484-524E-4112-2E99CBB4DC71";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode transform -n "pCone4" -p "chainRNfosterParent1";
	rename -uid "3064024C-42A1-3D3C-E9EC-05B2FCABE09D";
	setAttr ".rp" -type "double3" -2.2204460492503131e-15 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -2.2204460492503131e-15 0 3.5527136788005009e-15 ;
createNode mesh -n "pConeShape4" -p "pCone4";
	rename -uid "DA17FE85-464D-6973-271E-3F8C016B1381";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode transform -n "pCone5" -p "chainRNfosterParent1";
	rename -uid "F3BE6892-4665-95C7-8E72-82868931327E";
	setAttr ".rp" -type "double3" 8.8817841970012523e-16 -1.7763568394002505e-15 0 ;
	setAttr ".sp" -type "double3" 8.8817841970012523e-16 -1.7763568394002505e-15 0 ;
createNode mesh -n "pConeShape5" -p "pCone5";
	rename -uid "C0D5DF51-436A-55BB-B34A-73B078B8E03A";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode transform -n "pCone6" -p "chainRNfosterParent1";
	rename -uid "716378EE-4399-E89B-039A-B99E393FFF94";
	setAttr ".rp" -type "double3" 0 6.6613381477509392e-16 -7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" 0 6.6613381477509392e-16 -7.1054273576010019e-15 ;
createNode mesh -n "pConeShape6" -p "pCone6";
	rename -uid "06A9EF23-4D99-A47D-FB59-99A10261D825";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode transform -n "pCone7" -p "chainRNfosterParent1";
	rename -uid "B5E73887-44E4-19B3-0AE3-38B983A1CE33";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 1.7763568394002505e-15 0 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 1.7763568394002505e-15 0 ;
createNode mesh -n "pConeShape7" -p "pCone7";
	rename -uid "55D40A3A-4B67-1B6A-B3C8-85B59E4760A1";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode transform -n "pCone8" -p "chainRNfosterParent1";
	rename -uid "8AA25A2F-4488-CC90-2D31-43B794F12ACC";
createNode mesh -n "pConeShape8" -p "pCone8";
	rename -uid "A1E72A75-4A50-BA21-95B4-82B27DE63181";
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
	setAttr -s 21 ".pt[0:20]" -type "float3"  -3.0499432 -0.99616051 -0.33957466 
		-2.9079034 -0.6980356 -0.64590937 -2.6866715 -0.23369497 -0.889018 -2.4079032 0.35140821 
		-1.0451032 -2.098886 1 -1.0988865 -1.7898688 1.6485918 -1.0451032 -1.5111005 2.2336948 
		-0.88901776 -1.2898687 2.698035 -0.64590919 -1.1478292 2.9961598 -0.33957452 -1.0988858 
		3.0988865 0 -1.1478292 2.9961598 0.33957452 -1.2898688 2.6980348 0.64590913 -1.5111006 
		2.2336946 0.88901758 -1.789869 1.6485916 1.0451028 -2.098886 1.0000001 1.0988861 
		-2.407903 0.3514086 1.0451028 -2.6866713 -0.23369423 0.88901752 -2.907903 -0.69803447 
		0.64590907 -3.0499425 -0.99615926 0.33957446 -3.098886 -1.098886 0 2.098886 -1 0;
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
createNode lightLinker -s -n "lightLinker1";
	rename -uid "71603B8A-4918-AD54-121D-F19C443218D9";
	setAttr -s 8 ".lnk";
	setAttr -s 8 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "8DA0C237-492A-01A5-F222-FF9CE162B90F";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "FCC6593D-4674-B89A-D575-A2BA9A7E2ACF";
createNode displayLayerManager -n "layerManager";
	rename -uid "18D25B4B-4CFE-E35F-10F7-DB91F7E29650";
createNode displayLayer -n "defaultLayer";
	rename -uid "CAAFF122-49A0-8B7E-5970-69A5ED98FEAD";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "29C4DE82-4D2C-B8C0-CE42-2794E538377F";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "44670EE8-40B3-3B50-FF2B-E0AD6C8602DF";
	setAttr ".g" yes;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "9A391A2C-4C6B-9228-CCFD-649623B6A5F8";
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
		+ "            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n"
		+ "            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n"
		+ "            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 963\n            -height 725\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 0\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n"
		+ "            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n"
		+ "            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n"
		+ "            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n"
		+ "                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n"
		+ "                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n"
		+ "                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 1\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n"
		+ "                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n"
		+ "                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n"
		+ "                -manageSequencer 1 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n"
		+ "                -showInvisible 0\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n"
		+ "                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n"
		+ "                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n"
		+ "\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 963\\n    -height 725\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 963\\n    -height 725\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "47C9712E-4267-8304-7864-A69229E91170";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode reference -n "chainRN";
	rename -uid "F99C6B04-49BD-F608-B325-06BAA3018D38";
	setAttr -s 64 ".phl";
	setAttr ".phl[1]" 0;
	setAttr ".phl[2]" 0;
	setAttr ".phl[3]" 0;
	setAttr ".phl[4]" 0;
	setAttr ".phl[5]" 0;
	setAttr ".phl[6]" 0;
	setAttr ".phl[7]" 0;
	setAttr ".phl[8]" 0;
	setAttr ".phl[9]" 0;
	setAttr ".phl[10]" 0;
	setAttr ".phl[11]" 0;
	setAttr ".phl[12]" 0;
	setAttr ".phl[13]" 0;
	setAttr ".phl[14]" 0;
	setAttr ".phl[15]" 0;
	setAttr ".phl[16]" 0;
	setAttr ".phl[17]" 0;
	setAttr ".phl[18]" 0;
	setAttr ".phl[19]" 0;
	setAttr ".phl[20]" 0;
	setAttr ".phl[21]" 0;
	setAttr ".phl[22]" 0;
	setAttr ".phl[23]" 0;
	setAttr ".phl[24]" 0;
	setAttr ".phl[25]" 0;
	setAttr ".phl[26]" 0;
	setAttr ".phl[27]" 0;
	setAttr ".phl[28]" 0;
	setAttr ".phl[29]" 0;
	setAttr ".phl[30]" 0;
	setAttr ".phl[31]" 0;
	setAttr ".phl[32]" 0;
	setAttr ".phl[33]" 0;
	setAttr ".phl[34]" 0;
	setAttr ".phl[35]" 0;
	setAttr ".phl[36]" 0;
	setAttr ".phl[37]" 0;
	setAttr ".phl[38]" 0;
	setAttr ".phl[39]" 0;
	setAttr ".phl[40]" 0;
	setAttr ".phl[41]" 0;
	setAttr ".phl[42]" 0;
	setAttr ".phl[43]" 0;
	setAttr ".phl[44]" 0;
	setAttr ".phl[45]" 0;
	setAttr ".phl[46]" 0;
	setAttr ".phl[47]" 0;
	setAttr ".phl[48]" 0;
	setAttr ".phl[49]" 0;
	setAttr ".phl[50]" 0;
	setAttr ".phl[51]" 0;
	setAttr ".phl[52]" 0;
	setAttr ".phl[53]" 0;
	setAttr ".phl[54]" 0;
	setAttr ".phl[55]" 0;
	setAttr ".phl[56]" 0;
	setAttr ".phl[57]" 0;
	setAttr ".phl[58]" 0;
	setAttr ".phl[59]" 0;
	setAttr ".phl[60]" 0;
	setAttr ".phl[61]" 0;
	setAttr ".phl[62]" 0;
	setAttr ".phl[63]" 0;
	setAttr ".phl[64]" 0;
	setAttr ".ed" -type "dataReferenceEdits" 
		"chainRN"
		"chainRN" 0
		"chainRN" 72
		0 "|chainRNfosterParent1|pCone8" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone7" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone6" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone5" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone4" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone3" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone2" "|chain:root|chain:target_parent|chain:joint1|chain:joint2" 
		"-s -r "
		0 "|chainRNfosterParent1|pCone1" "|chain:root|chain:target_parent|chain:joint1" 
		"-s -r "
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.parentInverseMatrix" 
		"chainRN.placeHolderList[1]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.parentInverseMatrix" 
		"chainRN.placeHolderList[2]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateX" 
		"chainRN.placeHolderList[3]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateY" 
		"chainRN.placeHolderList[4]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateZ" 
		"chainRN.placeHolderList[5]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateX" 
		"chainRN.placeHolderList[6]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateY" 
		"chainRN.placeHolderList[7]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateZ" 
		"chainRN.placeHolderList[8]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.parentInverseMatrix" 
		"chainRN.placeHolderList[9]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.parentInverseMatrix" 
		"chainRN.placeHolderList[10]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateX" 
		"chainRN.placeHolderList[11]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateY" 
		"chainRN.placeHolderList[12]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateZ" 
		"chainRN.placeHolderList[13]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateX" 
		"chainRN.placeHolderList[14]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateY" 
		"chainRN.placeHolderList[15]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateZ" 
		"chainRN.placeHolderList[16]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.parentInverseMatrix" 
		"chainRN.placeHolderList[17]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.parentInverseMatrix" 
		"chainRN.placeHolderList[18]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateX" 
		"chainRN.placeHolderList[19]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateY" 
		"chainRN.placeHolderList[20]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateZ" 
		"chainRN.placeHolderList[21]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateX" 
		"chainRN.placeHolderList[22]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateY" 
		"chainRN.placeHolderList[23]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateZ" 
		"chainRN.placeHolderList[24]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.parentInverseMatrix" 
		"chainRN.placeHolderList[25]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.parentInverseMatrix" 
		"chainRN.placeHolderList[26]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateX" 
		"chainRN.placeHolderList[27]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateY" 
		"chainRN.placeHolderList[28]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateZ" 
		"chainRN.placeHolderList[29]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateX" 
		"chainRN.placeHolderList[30]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateY" 
		"chainRN.placeHolderList[31]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateZ" 
		"chainRN.placeHolderList[32]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.parentInverseMatrix" 
		"chainRN.placeHolderList[33]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.parentInverseMatrix" 
		"chainRN.placeHolderList[34]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateX" 
		"chainRN.placeHolderList[35]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateY" 
		"chainRN.placeHolderList[36]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateZ" 
		"chainRN.placeHolderList[37]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateX" 
		"chainRN.placeHolderList[38]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateY" 
		"chainRN.placeHolderList[39]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateZ" 
		"chainRN.placeHolderList[40]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.parentInverseMatrix" 
		"chainRN.placeHolderList[41]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.parentInverseMatrix" 
		"chainRN.placeHolderList[42]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateX" 
		"chainRN.placeHolderList[43]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateY" 
		"chainRN.placeHolderList[44]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateZ" 
		"chainRN.placeHolderList[45]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateX" 
		"chainRN.placeHolderList[46]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateY" 
		"chainRN.placeHolderList[47]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateZ" 
		"chainRN.placeHolderList[48]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.parentInverseMatrix" 
		"chainRN.placeHolderList[49]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.parentInverseMatrix" 
		"chainRN.placeHolderList[50]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateX" 
		"chainRN.placeHolderList[51]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateY" 
		"chainRN.placeHolderList[52]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateZ" 
		"chainRN.placeHolderList[53]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateX" 
		"chainRN.placeHolderList[54]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateY" 
		"chainRN.placeHolderList[55]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateZ" 
		"chainRN.placeHolderList[56]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.parentInverseMatrix" 
		"chainRN.placeHolderList[57]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.parentInverseMatrix" 
		"chainRN.placeHolderList[58]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateX" 
		"chainRN.placeHolderList[59]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateY" 
		"chainRN.placeHolderList[60]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateZ" 
		"chainRN.placeHolderList[61]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateX" 
		"chainRN.placeHolderList[62]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateY" 
		"chainRN.placeHolderList[63]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateZ" 
		"chainRN.placeHolderList[64]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode multMatrix -n "chain:joint1_ctrl_matrixSum";
	rename -uid "45D961A1-4634-5593-0EE5-7FB3066926E1";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_ctrl_matrixSum";
	rename -uid "421F1D0F-4B2B-4E6E-E045-639D42637298";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint5_ctrl_matrixSum";
	rename -uid "0E20AECD-468A-8564-D951-EF837823D7C5";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_ctrl_matrixSum";
	rename -uid "1A218D0D-49D7-6540-EE6B-34BCB2A64318";
	setAttr -s 3 ".i";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation1";
	rename -uid "3A4FA37C-4673-12E3-0932-E9AB15A5B8FC";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 0;
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "854371B1-4F55-FFF8-EB01-41A635496976";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "91D11898-41A5-026E-68D1-C5BFCDA94C33";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "34D983EB-4CD5-6F8D-7273-56B913FF9E27";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "F995B0B1-4F31-AEF7-354D-1A9C819534CA";
createNode eulerToQuat -n "eulerToQuat1";
	rename -uid "7150B806-42AC-4205-C0F6-B98492E3334B";
createNode eulerToQuat -n "eulerToQuat2";
	rename -uid "C87B314F-4BCB-0B43-B731-ADAF732290C8";
	setAttr ".irt" -type "double3" 30.466229004828904 -35.058862703206209 -68.44320403752036 ;
createNode quatInvert -n "quatInvert1";
	rename -uid "26A88982-481B-BC13-9B07-E08E8C7ED427";
createNode quatProd -n "quatProd1";
	rename -uid "771F1AE2-4A4B-9218-2666-8C945F8DD626";
createNode quatToEuler -n "quatToEuler1";
	rename -uid "3B3ABF1B-4100-7A71-0F25-48A1D65FD3EA";
createNode decomposeRotate -n "decomposeRotate1";
	rename -uid "C6BD7C1C-4560-15F7-5EC3-07AD4A15BFDD";
createNode composeRotate -n "composeRotate1";
	rename -uid "FFF22284-4089-8F6D-29A9-2BBB291D4708";
createNode eulerToQuat -n "eulerToQuat3";
	rename -uid "4E9CB1DF-4B9A-5F26-E897-949EB03D8BFE";
createNode quatProd -n "quatProd2";
	rename -uid "B5E9729B-4968-455F-AAB5-F5A20607102B";
createNode quatToEuler -n "quatToEuler2";
	rename -uid "0559D64F-4056-2A83-8BA0-1BA7FB55C354";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation2";
	rename -uid "143A9405-4A0D-4647-B8DA-36AC7312124D";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 0.57587474031067243;
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "581A0CE6-4F42-4974-5C26-EF8A9C651A96";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "B50F51AF-4BD7-7E3F-1105-4099E965897B";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "2C9F281B-4043-BE3E-B1A4-508E6901D565";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "19F72411-4622-6B09-8E8D-C5B5DE9DD6EB";
createNode eulerToQuat -n "eulerToQuat4";
	rename -uid "AE4A99F5-4993-2CE4-AF8E-378C0BD0A30D";
createNode eulerToQuat -n "eulerToQuat5";
	rename -uid "9D40D643-4278-965C-D746-14BE0680D865";
	setAttr ".irt" -type "double3" 36.952076108041524 -11.124460241202915 -73.291121819757933 ;
createNode quatInvert -n "quatInvert2";
	rename -uid "60203E05-4AE6-17CE-F3E6-F2BA21CD9719";
createNode quatProd -n "quatProd3";
	rename -uid "19E393BD-41D1-13BD-905A-2C9AEEE5372C";
createNode quatToEuler -n "quatToEuler3";
	rename -uid "A5892449-4854-B336-D0A4-46A400BDEAAB";
createNode decomposeRotate -n "decomposeRotate2";
	rename -uid "3D512EC2-45FF-81AB-5B71-DEB231C5C920";
createNode composeRotate -n "composeRotate2";
	rename -uid "CEF06ADD-4C47-A9A8-768A-769D589A6DE7";
createNode eulerToQuat -n "eulerToQuat6";
	rename -uid "1B955A75-4E1C-4174-456C-B9B4043CDC3D";
createNode quatProd -n "quatProd4";
	rename -uid "B9977720-4072-005A-D92F-E38F37305AA1";
createNode quatToEuler -n "quatToEuler4";
	rename -uid "7F37DA47-4EFA-3DF5-333D-45B6460FC76B";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation3";
	rename -uid "6706EC15-4CE3-7E2E-DECD-5CA011683994";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "0AC3820F-4DA6-5081-C445-A78136E7FB4E";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "9B1C9B47-46F9-C7BB-13AE-36A5B37B5241";
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "246E7BC6-45A3-FB8C-FB2C-2FAF442B00FE";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "20803BC7-45CE-8A73-28DC-B2B1A4CF5D7E";
createNode eulerToQuat -n "eulerToQuat7";
	rename -uid "ED61C60D-4340-9367-68FE-7587651F43C8";
createNode eulerToQuat -n "eulerToQuat8";
	rename -uid "078D6034-4424-AA73-C179-D78E0118020A";
	setAttr ".irt" -type "double3" 39.485891226538826 13.440916190268704 -77.500484407910506 ;
createNode quatInvert -n "quatInvert3";
	rename -uid "84C24270-4F9A-2191-2B34-1EB81BD288D7";
createNode quatProd -n "quatProd5";
	rename -uid "F8B5E22C-4288-17F8-B0DF-38AFE0F4211C";
createNode quatToEuler -n "quatToEuler5";
	rename -uid "3E7C9225-46E8-AC83-D634-CB8700739D48";
createNode decomposeRotate -n "decomposeRotate3";
	rename -uid "6ACB3FB1-4073-2BED-1C22-BA8A7ED04670";
createNode composeRotate -n "composeRotate3";
	rename -uid "40039748-4D1A-CF43-8AB0-418F2EBEB538";
createNode eulerToQuat -n "eulerToQuat9";
	rename -uid "15C072AE-4EB6-5862-937A-FBBE0729EA57";
createNode quatProd -n "quatProd6";
	rename -uid "126C92E8-4FE0-54EE-BC6B-E491F98DDE52";
createNode quatToEuler -n "quatToEuler6";
	rename -uid "F6F19BDB-419E-9E09-6725-08A011EC8729";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation4";
	rename -uid "524A819B-47C9-1C6E-332F-7A8CB016A47E";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 1.5166179338812347;
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "CC3B96D3-4C6E-2CAD-BAFC-1F9116B3A970";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "185ED96C-4DF2-FCD4-9E5C-81A8D4834F8C";
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "87179112-4BE4-902B-608B-44898236DBB2";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "27A16330-443C-DEA2-D2F8-E183BC4CABCA";
createNode eulerToQuat -n "eulerToQuat10";
	rename -uid "F1183EC1-4FB9-A7AE-A8DE-909FCD342937";
createNode eulerToQuat -n "eulerToQuat11";
	rename -uid "8232EE50-4C9C-FC06-A661-A0AF67DB8BBC";
	setAttr ".irt" -type "double3" 60.059800043741419 39.680173707268736 -75.094927578375732 ;
createNode quatInvert -n "quatInvert4";
	rename -uid "AD469488-40D9-0458-B442-F1B8B4618806";
createNode quatProd -n "quatProd7";
	rename -uid "F26ACF97-49D3-C80E-B627-6C9E4A9A60BD";
createNode quatToEuler -n "quatToEuler7";
	rename -uid "6420EF92-4CD9-0DC4-0C72-0383754955B6";
createNode decomposeRotate -n "decomposeRotate4";
	rename -uid "ADDD7939-47DA-EBC5-648B-47BE3147FF4E";
createNode composeRotate -n "composeRotate4";
	rename -uid "D109085E-4B89-5EA7-7442-90BD9878134A";
createNode eulerToQuat -n "eulerToQuat12";
	rename -uid "C3715BF4-49D5-831D-393E-55AF52E22EEA";
createNode quatProd -n "quatProd8";
	rename -uid "D2816088-4649-85C5-7FED-D894BF44B621";
createNode quatToEuler -n "quatToEuler8";
	rename -uid "01E0B0AA-4AC5-EBC4-383C-E6A275656853";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation5";
	rename -uid "7527F22F-47CA-FC79-D5F6-D88A7EA1A63F";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2;
createNode decomposeMatrix -n "decomposeMatrix17";
	rename -uid "6CF3CD95-46DB-9952-B869-BDBB0ACD685C";
createNode decomposeMatrix -n "decomposeMatrix18";
	rename -uid "A7335EC9-42B3-01BF-6363-069D8233E157";
createNode decomposeMatrix -n "decomposeMatrix19";
	rename -uid "08EA5AB8-4F39-9505-8EAF-29A4C72F0ACC";
createNode decomposeMatrix -n "decomposeMatrix20";
	rename -uid "1620B835-41CF-D453-8359-77B9D08DC81D";
createNode eulerToQuat -n "eulerToQuat13";
	rename -uid "3EB44292-48B9-C631-5F44-9F873266A991";
createNode eulerToQuat -n "eulerToQuat14";
	rename -uid "7A644413-4737-E346-5C39-8C9AFF3437ED";
	setAttr ".irt" -type "double3" 73.73375667311916 64.656657172875569 -79.99714904875384 ;
createNode quatInvert -n "quatInvert5";
	rename -uid "09FEB219-441C-6B31-C7A3-158E95C9C58B";
createNode quatProd -n "quatProd9";
	rename -uid "37F58F73-4F4D-F620-735B-948741B86E0A";
createNode quatToEuler -n "quatToEuler9";
	rename -uid "A4232742-4ACA-9BA0-5D88-A18AD5514714";
createNode decomposeRotate -n "decomposeRotate5";
	rename -uid "442ED488-4F35-A0C0-3E57-1CA0A2AD919C";
createNode composeRotate -n "composeRotate5";
	rename -uid "A34B3F38-4F8D-29F8-AEBD-6CA0B3DFCC0C";
createNode eulerToQuat -n "eulerToQuat15";
	rename -uid "6D1B7735-491C-58FF-50B8-38BD7034B75C";
createNode quatProd -n "quatProd10";
	rename -uid "5CDE622F-43C6-4EB2-4549-83BC3047DF21";
createNode quatToEuler -n "quatToEuler10";
	rename -uid "921334F2-49AB-F76F-2847-FBBDA25F0847";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation6";
	rename -uid "2486DECA-4BC0-FD0A-F30A-FFBA2A930325";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2.3129252416926223;
createNode decomposeMatrix -n "decomposeMatrix21";
	rename -uid "1D240F2B-4032-CB4F-C392-808CC8D76992";
createNode decomposeMatrix -n "decomposeMatrix22";
	rename -uid "D3838764-4199-AC89-B710-A38808FE54E0";
createNode decomposeMatrix -n "decomposeMatrix23";
	rename -uid "257A661A-43C1-17D8-D5DF-FE8BDC3FA6F3";
createNode decomposeMatrix -n "decomposeMatrix24";
	rename -uid "058EED5A-444B-BCB2-005F-69A1461F99E2";
createNode eulerToQuat -n "eulerToQuat16";
	rename -uid "A9918B9F-417C-FBF5-B06D-A784EDD9B790";
createNode eulerToQuat -n "eulerToQuat17";
	rename -uid "8F99749D-4295-EDBA-3615-9E91BFC17952";
	setAttr ".irt" -type "double3" 41.832065456730511 80.218180734666106 -134.67778356468781 ;
createNode quatInvert -n "quatInvert6";
	rename -uid "D3B20B4E-4EA0-7A21-5359-5E9BDD4EDC55";
createNode quatProd -n "quatProd11";
	rename -uid "575EBEAB-4948-D6BF-6DD8-5F90E2B1E573";
createNode quatToEuler -n "quatToEuler11";
	rename -uid "C6E6660F-49DA-51DD-6122-ECBC4550D1FD";
createNode decomposeRotate -n "decomposeRotate6";
	rename -uid "EED6DF03-4564-B0DD-FF6B-FFBCDF0EE380";
createNode composeRotate -n "composeRotate6";
	rename -uid "53679DA8-4818-42B5-8A8C-18B262F027BC";
createNode eulerToQuat -n "eulerToQuat18";
	rename -uid "A8F4494C-4E05-3E57-924F-45A80ED3764B";
createNode quatProd -n "quatProd12";
	rename -uid "5C3A0DF0-4F45-3E98-DB22-388B59CFC29E";
createNode quatToEuler -n "quatToEuler12";
	rename -uid "29E79BB0-4CE0-849D-DCB4-E5926AA9349F";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation7";
	rename -uid "F637B656-4171-FD9D-6925-C783B49EA130";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2.7052085335844254;
createNode decomposeMatrix -n "decomposeMatrix25";
	rename -uid "09D73A25-4AF1-667B-74AD-10BEA2386E1A";
createNode decomposeMatrix -n "decomposeMatrix26";
	rename -uid "104E2B88-4DD2-7923-0631-43A45233824E";
createNode decomposeMatrix -n "decomposeMatrix27";
	rename -uid "D18625C3-44FA-241E-2924-38AC679C834D";
createNode decomposeMatrix -n "decomposeMatrix28";
	rename -uid "C2B24BF8-4246-4466-A622-C785EEFC35B1";
createNode eulerToQuat -n "eulerToQuat19";
	rename -uid "54A10062-4509-2837-9703-BCB5238FDAED";
createNode eulerToQuat -n "eulerToQuat20";
	rename -uid "AB543461-403F-25FB-849C-4C81FA29EC6C";
	setAttr ".irt" -type "double3" -33.883190454023925 64.023435319179171 131.51244050532301 ;
createNode quatInvert -n "quatInvert7";
	rename -uid "B4CB7CEA-4679-FAAC-B12B-89AE37E67BE0";
createNode quatProd -n "quatProd13";
	rename -uid "96608619-4C27-ADC6-2F37-029BA5A02057";
createNode quatToEuler -n "quatToEuler13";
	rename -uid "23FD5A4E-4E4E-D6B8-EE38-32A0BD1C81D8";
createNode decomposeRotate -n "decomposeRotate7";
	rename -uid "1D4EC34F-47B5-8972-6D23-4D83D4D1CF7B";
createNode composeRotate -n "composeRotate7";
	rename -uid "450FB110-4FD7-52D8-7A7F-D3A7BD415919";
createNode eulerToQuat -n "eulerToQuat21";
	rename -uid "3586F1D9-428E-32C7-8D14-0187E7BBC2C6";
createNode quatProd -n "quatProd14";
	rename -uid "282A1C15-4C74-BD48-CD9A-3F911803891D";
createNode quatToEuler -n "quatToEuler14";
	rename -uid "B297ADF5-4851-3B4C-F189-6EA3CFF12407";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation8";
	rename -uid "E964E480-4FCC-11A2-7471-D8926761210A";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2.999;
createNode decomposeMatrix -n "decomposeMatrix29";
	rename -uid "65B168D2-4AA4-404C-B979-888805A0BBDB";
createNode decomposeMatrix -n "decomposeMatrix30";
	rename -uid "5932B9B0-4BA8-AAE5-E22A-49A9DDE69254";
createNode decomposeMatrix -n "decomposeMatrix31";
	rename -uid "0F1AF1C2-44D5-A819-679B-59BF826A2C32";
createNode decomposeMatrix -n "decomposeMatrix32";
	rename -uid "B9BB40A3-493B-8A66-C58F-718A38FB71FE";
createNode eulerToQuat -n "eulerToQuat22";
	rename -uid "F26DD566-458C-8D81-145C-E5ADFF113195";
createNode eulerToQuat -n "eulerToQuat23";
	rename -uid "88F542FE-4763-6093-A110-2CA19E9F620D";
	setAttr ".irt" -type "double3" -33.883190454023925 64.023435319179171 131.51244050532301 ;
createNode quatInvert -n "quatInvert8";
	rename -uid "A853C383-4418-FBB4-5010-D6A40131087F";
createNode quatProd -n "quatProd15";
	rename -uid "E0E833F9-4ED0-68E6-F469-DBA47A68B3E8";
createNode quatToEuler -n "quatToEuler15";
	rename -uid "7AA2182C-46BD-4069-1E65-9FA72EEDCBBD";
createNode decomposeRotate -n "decomposeRotate8";
	rename -uid "65BC4730-489B-9CBD-9D7E-3B894AF643C7";
createNode composeRotate -n "composeRotate8";
	rename -uid "3EF5474B-4BE1-6F9F-2854-3597DF51118A";
createNode eulerToQuat -n "eulerToQuat24";
	rename -uid "C6E9BF11-4A69-B099-04CB-0B82D605F334";
createNode quatProd -n "quatProd16";
	rename -uid "0047641C-460D-AB33-A238-C2AFE3CE3A5B";
createNode quatToEuler -n "quatToEuler16";
	rename -uid "802D3BFB-4284-E995-7013-24971FADD640";
createNode math_Multiply -n "math_Multiply1";
	rename -uid "79B8FF86-40BC-07A5-6F01-5A97B9638959";
	setAttr ".input2" 1;
createNode axisAngleToQuat -n "axisAngleToQuat1";
	rename -uid "7BD928E7-4396-4AC8-D81A-DCB21382E83F";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion1";
	rename -uid "8EC38E16-4AAD-3746-9DD3-83AE464ECD9E";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply2";
	rename -uid "6CE962D3-4466-3765-A1AB-56BADEB2296E";
createNode axisAngleToQuat -n "axisAngleToQuat2";
	rename -uid "4CCF560F-44D9-7646-17EC-9E8927B822C8";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion2";
	rename -uid "CFADCE77-495C-CA15-E6F7-E5A9649A069B";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd17";
	rename -uid "0C0B4488-46EB-1CC1-BA68-9A949B255350";
createNode math_Multiply -n "math_Multiply3";
	rename -uid "2D6D85BC-47E0-64CA-30FA-229E0F323F22";
	setAttr ".input2" 0.8449958318136872;
createNode axisAngleToQuat -n "axisAngleToQuat3";
	rename -uid "E1B579B2-4911-F221-F16B-729F524DA1B1";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion3";
	rename -uid "DF0B3F12-414D-7D80-616B-9CB0DC096201";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply4";
	rename -uid "E3C5C1FC-4FDA-05BE-0A00-FC93D435D7A9";
	setAttr ".input2" 0.1550041681863128;
createNode axisAngleToQuat -n "axisAngleToQuat4";
	rename -uid "6A288556-46DB-A914-62E3-AB9A8CBD566D";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion4";
	rename -uid "53225803-479E-B8C8-2D94-C8A36EC3F78B";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd18";
	rename -uid "3C3B88B8-4A27-4366-BB7E-4CB4A6C86444";
createNode math_Multiply -n "math_Multiply5";
	rename -uid "13D019C9-4B6C-C522-81C1-2C9C6DA61400";
	setAttr ".input2" 0.73083700788353489;
createNode axisAngleToQuat -n "axisAngleToQuat5";
	rename -uid "A76E1341-4D5A-0784-409E-2B8FD890216C";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion5";
	rename -uid "4783DB97-4BE2-CAC0-C052-EE8450529766";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply6";
	rename -uid "B3E5DF60-4A69-30F5-3F83-75B9206CCABD";
	setAttr ".input2" 0.26916299211646511;
createNode axisAngleToQuat -n "axisAngleToQuat6";
	rename -uid "544F2BFC-4249-97A0-BDF9-CA8AC58752F5";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion6";
	rename -uid "688CA62F-48C2-7B65-74F7-FCA3BB401CC7";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd19";
	rename -uid "DA3C170C-4AFC-4AFB-BDA8-6CA8F049E36C";
createNode math_Multiply -n "math_Multiply7";
	rename -uid "D748B81E-44B9-C456-9F73-51900C1B5590";
	setAttr ".input2" 0.57219079719598498;
createNode axisAngleToQuat -n "axisAngleToQuat7";
	rename -uid "DC3B3957-4D9F-13AB-A726-139948F1012B";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion7";
	rename -uid "D12BF6D5-4A2B-08B8-19EB-74891B50966E";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply8";
	rename -uid "F9E68F1F-4E0B-3FC7-57DB-67BC4B6DECC0";
	setAttr ".input2" 0.42780920280401502;
createNode axisAngleToQuat -n "axisAngleToQuat8";
	rename -uid "93332FBB-46DF-83EE-9CD1-CB891A09330E";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion8";
	rename -uid "73C9D483-405C-5BBF-529D-8A865425524C";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd20";
	rename -uid "5381E1F6-4ECC-A3B4-2572-14AE080F46FA";
createNode math_Multiply -n "math_Multiply9";
	rename -uid "621849AE-4946-FA6D-05D3-C1A2E6D3AEB9";
	setAttr ".input2" 0.42375086107543514;
createNode axisAngleToQuat -n "axisAngleToQuat9";
	rename -uid "C24019E0-49E0-DB14-DE33-14BB6101FF13";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion9";
	rename -uid "4A560379-4DED-9F89-6211-7687BB87E4AC";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply10";
	rename -uid "FE4A05FE-4689-134F-4669-56B7132E3740";
	setAttr ".input2" 0.57624913892456486;
createNode axisAngleToQuat -n "axisAngleToQuat10";
	rename -uid "5CFB5FA8-41DB-1DA4-C070-B19A732AA21D";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion10";
	rename -uid "300225BC-4DD8-70E2-0E5C-D1A0BAA45FCF";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd21";
	rename -uid "35C52085-4459-93DC-75C0-E1B3CA61282D";
createNode math_Multiply -n "math_Multiply11";
	rename -uid "1DC9C3CD-447C-BEC8-3AE7-169B4C73517A";
	setAttr ".input2" 0.29114852045594786;
createNode axisAngleToQuat -n "axisAngleToQuat11";
	rename -uid "A4845EDE-486F-1747-B1B6-A7924349F9FF";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion11";
	rename -uid "5577D551-453D-43F9-00C9-AC9E7C857242";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply12";
	rename -uid "2EA4C428-4D96-AEFA-0691-1D9BAE8E4F1D";
	setAttr ".input2" 0.70885147954405214;
createNode axisAngleToQuat -n "axisAngleToQuat12";
	rename -uid "DE92A027-4097-BF51-F007-0D924E3A591E";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion12";
	rename -uid "C3E26187-412A-6A1F-8712-7AB9E5BAB1B1";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd22";
	rename -uid "070F973D-4C5A-8BD9-75D8-85B2E792B62F";
createNode math_Multiply -n "math_Multiply13";
	rename -uid "E9933509-4AAD-ED9C-0F2D-E89414E25AB0";
	setAttr ".input2" 0.12491813773129;
createNode axisAngleToQuat -n "axisAngleToQuat13";
	rename -uid "FDABB4AD-4B99-7143-D322-6C87FA8C7503";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion13";
	rename -uid "AD483098-4DCE-794C-17D9-C8957CB3C582";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply14";
	rename -uid "457E2356-426C-D6D9-B8F7-FEB8054DD15C";
	setAttr ".input2" 0.87508186226870999;
createNode axisAngleToQuat -n "axisAngleToQuat14";
	rename -uid "2927C4F1-4725-FFDA-C6B1-C79935AB54F5";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion14";
	rename -uid "58246B8E-4024-400A-F40F-75BEA1D10AE6";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd23";
	rename -uid "CE425E66-4B07-F950-37FF-66A38C0C038B";
createNode math_Multiply -n "math_Multiply15";
	rename -uid "47620D97-418D-6A25-9CC8-6ABE3C7567C7";
createNode axisAngleToQuat -n "axisAngleToQuat15";
	rename -uid "A93AE3CC-408A-59A3-2584-1980C29D310C";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion15";
	rename -uid "07DF207F-4BFA-B8EE-A122-99B578EC00EA";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply16";
	rename -uid "57A15192-4216-005D-D7C4-C89B737BB871";
	setAttr ".input2" 1;
createNode axisAngleToQuat -n "axisAngleToQuat16";
	rename -uid "53549085-4663-5136-455D-D182B643C3F6";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion16";
	rename -uid "991181DB-474A-A2AF-0C1B-28A355AB8351";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd24";
	rename -uid "46E5BBC4-43EA-6A8C-0A42-C2AE7271C60C";
createNode multMatrix -n "multMatrix1";
	rename -uid "3BD44C7C-45F0-133C-E3D8-71A140A4D5C5";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.98390269083006965 0.15701209086312165 0.085338726848596475 0
		 -0.11974964409781697 0.93374152710697778 -0.33732296585672267 0 -0.13264809729428712 0.32167369161732878 0.93751294306024657 0
		 1.4210854715202004e-14 0 3.5527136788005009e-15 1;
	setAttr ".i[3]" -type "matrix" 0.71726231521214734 0.69421499440691636 -0.060002605919373508 0
		 -0.69538655836036001 0.70765690344669852 -0.12513689086741617 0 -0.044410647689985774 0.1314809816849388 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix33";
	rename -uid "26EE0A96-46F3-4B2F-0788-068F3D197BF6";
createNode quatProd -n "quatProd25";
	rename -uid "0152D13A-45AC-C1D1-347E-ECB718CFD86E";
createNode quatToEuler -n "quatToEuler17";
	rename -uid "F4D9F742-4988-DD72-04D6-7D80DBF156A2";
createNode multMatrix -n "multMatrix2";
	rename -uid "8646727A-4383-8F03-F73A-CE8F87CBEB30";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.95144123875028552 -0.28969086278598666 -0.10410942908129218 0
		 0.22057036196696708 0.87748076779972717 -0.42588286836096423 0 0.21472839734670204 0.38223906937924568 0.89876860715815221 0
		 -0.21977378934090375 0.66991887919522597 0.16225332857307961 1;
	setAttr ".i[3]" -type "matrix" 0.91113716892427332 0.29950174227226678 0.28306848249237621 0
		 -0.27614895720743082 0.95358419362431579 -0.12007888699980503 0 -0.30589346648450755 0.031239270890020539 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix34";
	rename -uid "917BE778-4564-B71E-8AEB-10A64307EF87";
createNode quatProd -n "quatProd26";
	rename -uid "BDDA1550-4B8F-6E56-8336-C3A2FB1FC530";
createNode quatToEuler -n "quatToEuler18";
	rename -uid "8D62A916-4421-ED20-BF82-9EAE22F2AF35";
createNode multMatrix -n "multMatrix3";
	rename -uid "6029E358-495C-F10B-67A3-4D9D934D1A6B";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.97918581121378767 -0.20248477657021155 0.013966473245155313 0
		 0.17247502609349608 0.79383976361254927 -0.58315589260644507 0 0.10699304880058337 0.57342684360333485 0.81224020002919861 0
		 5.3290705182007514e-15 7.1054273576010019e-15 -3.5527136788005009e-15 1;
	setAttr ".i[3]" -type "matrix" 0.90691317680357608 0.31955259969759819 0.27458081827861169 0
		 -0.30666230209077977 0.94756473286442933 -0.089884979323276729 0 -0.28890607853838707 -0.0026857136982925025 0.95735367797147042 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix35";
	rename -uid "7DED64B6-40EC-1FF1-056E-3E80311B8336";
createNode quatProd -n "quatProd27";
	rename -uid "3D4E3A71-4C56-D123-C22C-F8AC1D613603";
createNode quatToEuler -n "quatToEuler19";
	rename -uid "D13108A1-4820-2F94-BACE-12B0D7C3EA64";
createNode multMatrix -n "multMatrix4";
	rename -uid "18D0CA43-431B-9A8D-62F6-DB8CE625F11A";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.96203938706143133 -0.27210259779585655 0.020985566830854313 0
		 0.22975609312912126 0.76601836975599236 -0.60035655644493002 0 0.14728324892026387 0.58238821542774954 0.79945707271771216 0
		 0.097170802853842608 0.059579035126119173 0.44913702945526524 1;
	setAttr ".i[3]" -type "matrix" 0.89629601024570915 0.36226934005782319 0.25576236484614551 0
		 -0.25630866688615656 0.89385473891707357 -0.36787168006593229 0 -0.36188303261781263 0.26416780835211479 0.89401120783454113 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix36";
	rename -uid "CD59E77E-44D7-BEE8-E514-CE83C899868E";
createNode quatProd -n "quatProd28";
	rename -uid "91598FB5-4F0C-C96F-B205-4FBC7D89AECD";
createNode quatToEuler -n "quatToEuler20";
	rename -uid "3EDD570D-435A-CCCA-4950-75917FF16C8C";
createNode multMatrix -n "multMatrix5";
	rename -uid "E5F0572A-4E3D-4DD2-69FC-35A2185FBF3F";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.99609429001853089 -0.080226211355607702 -0.03687709863864666 0
		 0.047565559067575869 0.83943073940758051 -0.54138115161892342 0 0.074388728871167487 0.53751259403772922 0.83996817098492704 0
		 -8.8817841970012523e-16 -8.8817841970012523e-15 3.5527136788005009e-15 1;
	setAttr ".i[3]" -type "matrix" 0.90527611148124687 0.42132322983090387 0.054423322080226773 0
		 -0.38501865280165998 0.86783571860084041 -0.3140410841201477 0 -0.17954330668723784 0.26333989732932278 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix37";
	rename -uid "D14C8917-43AF-7BB9-3D0D-16949BF5B4BC";
createNode quatProd -n "quatProd29";
	rename -uid "A40420CF-4551-6A43-0DE1-EBBD7FE9A601";
createNode quatToEuler -n "quatToEuler21";
	rename -uid "2EA77DCC-42A9-2418-4994-5584B3F5AF9A";
createNode multMatrix -n "multMatrix6";
	rename -uid "4526091A-4C5C-D3A0-3027-569323DE65DA";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.9997597488695491 0.021908314684445401 0.0006857754614549294 0
		 -0.01975082874539337 0.91399074460227336 -0.40525402347817796 0 -0.0095052250981430275 0.4051431161072207 0.91420386466409365 0
		 0.96649748587251061 1.1045650899362744 -1.553996207852002 1;
	setAttr ".i[3]" -type "matrix" 0.93266357584955195 0.32047263371828238 -0.16563799479948668 0
		 -0.35854630175353464 0.8741268071287146 -0.32763832888998534 0 0.039789493366847541 0.36496522587313246 0.93017051131552375 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix38";
	rename -uid "DC6AE814-4CCF-C04B-AF47-9D96F3325AAD";
createNode quatProd -n "quatProd30";
	rename -uid "23F73093-470C-75F0-17CF-EF8E6D22D2A3";
createNode quatToEuler -n "quatToEuler22";
	rename -uid "7CE283EE-43B8-1CEB-BAB4-B99C76C9C542";
createNode multMatrix -n "multMatrix7";
	rename -uid "9C7CDCDE-480E-C39F-EC5B-C9BAAF262226";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.93308057562204261 -0.21761102203726074 0.28636704154761938 0
		 0.27896027411068458 0.94043979221548202 -0.19430430434190754 0 -0.22702820279632416 0.26118660054757747 0.93821093301531688 0
		 0.55619388715195939 1.7889558143028985 -2.2920450188858013 1;
	setAttr ".i[3]" -type "matrix" 0.88095940739608247 0.38702777487591417 -0.27224992928363045 0
		 -0.44662933755348 0.87015196053599231 -0.20822535967530165 0 0.15630981209406739 0.30503289502931952 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix39";
	rename -uid "B5A27C58-4B91-69EB-AB00-96B7EBDD0CA6";
createNode quatProd -n "quatProd31";
	rename -uid "EBC1FE19-4108-7831-B0EA-E38D06B7CF3B";
createNode quatToEuler -n "quatToEuler23";
	rename -uid "61D7309E-4AD1-5100-12AF-3A988F3BD5AF";
createNode multMatrix -n "multMatrix8";
	rename -uid "B8899167-49D8-DB79-6E62-EDAFD7A80C18";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.89463322784464572 -0.27131616351507432 0.35499144644868752 0
		 0.35552829199229002 0.91349306272047193 -0.19781318953653421 0 -0.27061230797824964 0.30317975489308868 0.91370181951972251 0
		 0.023714635014616903 5.3945130993326984e-06 -5.5114281920509711e-06 1;
createNode decomposeMatrix -n "decomposeMatrix40";
	rename -uid "9AE02A20-449D-6131-23E9-8484A56A8759";
createNode quatProd -n "quatProd32";
	rename -uid "12C3E80A-4AD2-5623-EAC2-F3A5FFA77114";
createNode quatToEuler -n "quatToEuler24";
	rename -uid "7EE7AC1C-4165-A002-84AE-6E8710021FA7";
createNode multMatrix -n "multMatrix9";
	rename -uid "92DB6131-45E0-9926-30EB-C9B086090713";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.98390269083006965 0.15701209086312165 0.085338726848596475 0
		 -0.11974964409781697 0.93374152710697778 -0.33732296585672267 0 -0.13264809729428712 0.32167369161732878 0.93751294306024657 0
		 1.4210854715202004e-14 0 3.5527136788005009e-15 1;
createNode decomposeMatrix -n "decomposeMatrix41";
	rename -uid "4BAE76C3-4333-5471-B117-EE935A6F15C2";
createNode multMatrix -n "multMatrix10";
	rename -uid "ECA3FFD1-4F52-2E05-6C1C-168F49E480E2";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.95144123875028552 -0.28969086278598666 -0.10410942908129218 0
		 0.22057036196696708 0.87748076779972717 -0.42588286836096423 0 0.21472839734670204 0.38223906937924568 0.89876860715815221 0
		 -0.21977378934089309 0.66991887919521886 0.16225332857307606 1;
createNode decomposeMatrix -n "decomposeMatrix42";
	rename -uid "17CCD797-4FAA-3118-FB58-FE9ED67D27E5";
createNode multMatrix -n "multMatrix11";
	rename -uid "B6C8428A-431C-6D48-3DD9-BDB97F4D3ED1";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.97918581121378767 -0.20248477657021155 0.013966473245155313 0
		 0.17247502609349608 0.79383976361254927 -0.58315589260644507 0 0.10699304880058337 0.57342684360333485 0.81224020002919861 0
		 1.9539925233402755e-14 1.7763568394002505e-15 3.5527136788005009e-15 1;
createNode decomposeMatrix -n "decomposeMatrix43";
	rename -uid "F2764A73-4D9C-3721-A96F-869B1B36E4D7";
createNode multMatrix -n "multMatrix12";
	rename -uid "34A728A6-405D-0529-9081-D4BE9A074F48";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.96203938706143133 -0.27210259779585655 0.020985566830854313 0
		 0.22975609312912126 0.76601836975599236 -0.60035655644493002 0 0.14728324892026387 0.58238821542774954 0.79945707271771216 0
		 0.097170802853861149 0.059579035126119173 0.44913702945527234 1;
createNode decomposeMatrix -n "decomposeMatrix44";
	rename -uid "63D1C96E-426B-10A3-99AE-28B58F9A687A";
createNode multMatrix -n "multMatrix13";
	rename -uid "0E45FADD-4E5A-C622-309C-259A31163BC9";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.99609429001853089 -0.080226211355607702 -0.03687709863864666 0
		 0.047565559067575869 0.83943073940758051 -0.54138115161892342 0 0.074388728871167487 0.53751259403772922 0.83996817098492704 0
		 1.6875389974302379e-14 1.7763568394002505e-15 0 1;
createNode decomposeMatrix -n "decomposeMatrix45";
	rename -uid "9220FEA2-444E-A160-0DCA-F1BDC84BE901";
createNode multMatrix -n "multMatrix14";
	rename -uid "A6720FD0-4717-5040-66C7-658B96424B0C";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.9997597488695491 0.021908314684445401 0.0006857754614549294 0
		 -0.01975082874539337 0.91399074460227336 -0.40525402347817796 0 -0.0095052250981430275 0.4051431161072207 0.91420386466409365 0
		 0.96649748587252304 1.1045650899362887 -1.5539962078520091 1;
createNode decomposeMatrix -n "decomposeMatrix46";
	rename -uid "CBD438E1-4D62-305A-37FB-F49A6A1B20B6";
createNode multMatrix -n "multMatrix15";
	rename -uid "7F74BCEB-45A9-035F-2584-16A0A1F5C1F8";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.93308057562204261 -0.21761102203726074 0.28636704154761938 0
		 0.27896027411068458 0.94043979221548202 -0.19430430434190754 0 -0.22702820279632416 0.26118660054757747 0.93821093301531688 0
		 0.5561938871519736 1.7889558143029074 -2.2920450188858155 1;
createNode decomposeMatrix -n "decomposeMatrix47";
	rename -uid "EBE65BF6-423E-31B2-FE3A-2B938096A05E";
createNode multMatrix -n "multMatrix16";
	rename -uid "93F9B2DE-4C7F-906A-8934-F7A3D802B7B5";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.89463322784464572 -0.27131616351507432 0.35499144644868752 0
		 0.35552829199229002 0.91349306272047193 -0.19781318953653421 0 -0.27061230797824964 0.30317975489308868 0.91370181951972251 0
		 0.023714635014631114 5.3945131064381258e-06 -5.5114282098145395e-06 1;
createNode decomposeMatrix -n "decomposeMatrix48";
	rename -uid "C6D00DE8-4827-E25C-6AA8-64A650C3B32A";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "ED703F5B-4F0F-312C-6599-C58DCFA92642";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 743.41299682699344 -745.23806562499533 ;
	setAttr ".tgi[0].vh" -type "double2" 2505.396397886444 -61.90475944488778 ;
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
	setAttr -s 5 ".st";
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
	setAttr -s 2 ".r";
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
	setAttr -s 8 ".dsm";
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
connectAttr "chainRN.phl[1]" "multMatrix9.i[2]";
connectAttr "chainRN.phl[2]" "multMatrix1.i[2]";
connectAttr "quatToEuler17.orx" "chainRN.phl[3]";
connectAttr "quatToEuler17.ory" "chainRN.phl[4]";
connectAttr "quatToEuler17.orz" "chainRN.phl[5]";
connectAttr "decomposeMatrix41.otx" "chainRN.phl[6]";
connectAttr "decomposeMatrix41.oty" "chainRN.phl[7]";
connectAttr "decomposeMatrix41.otz" "chainRN.phl[8]";
connectAttr "chainRN.phl[9]" "multMatrix10.i[2]";
connectAttr "chainRN.phl[10]" "multMatrix2.i[2]";
connectAttr "quatToEuler18.orx" "chainRN.phl[11]";
connectAttr "quatToEuler18.ory" "chainRN.phl[12]";
connectAttr "quatToEuler18.orz" "chainRN.phl[13]";
connectAttr "decomposeMatrix42.otx" "chainRN.phl[14]";
connectAttr "decomposeMatrix42.oty" "chainRN.phl[15]";
connectAttr "decomposeMatrix42.otz" "chainRN.phl[16]";
connectAttr "chainRN.phl[17]" "multMatrix11.i[2]";
connectAttr "chainRN.phl[18]" "multMatrix3.i[2]";
connectAttr "quatToEuler19.orx" "chainRN.phl[19]";
connectAttr "quatToEuler19.ory" "chainRN.phl[20]";
connectAttr "quatToEuler19.orz" "chainRN.phl[21]";
connectAttr "decomposeMatrix43.otx" "chainRN.phl[22]";
connectAttr "decomposeMatrix43.oty" "chainRN.phl[23]";
connectAttr "decomposeMatrix43.otz" "chainRN.phl[24]";
connectAttr "chainRN.phl[25]" "multMatrix12.i[2]";
connectAttr "chainRN.phl[26]" "multMatrix4.i[2]";
connectAttr "quatToEuler20.orx" "chainRN.phl[27]";
connectAttr "quatToEuler20.ory" "chainRN.phl[28]";
connectAttr "quatToEuler20.orz" "chainRN.phl[29]";
connectAttr "decomposeMatrix44.otx" "chainRN.phl[30]";
connectAttr "decomposeMatrix44.oty" "chainRN.phl[31]";
connectAttr "decomposeMatrix44.otz" "chainRN.phl[32]";
connectAttr "chainRN.phl[33]" "multMatrix13.i[2]";
connectAttr "chainRN.phl[34]" "multMatrix5.i[2]";
connectAttr "quatToEuler21.orx" "chainRN.phl[35]";
connectAttr "quatToEuler21.ory" "chainRN.phl[36]";
connectAttr "quatToEuler21.orz" "chainRN.phl[37]";
connectAttr "decomposeMatrix45.otx" "chainRN.phl[38]";
connectAttr "decomposeMatrix45.oty" "chainRN.phl[39]";
connectAttr "decomposeMatrix45.otz" "chainRN.phl[40]";
connectAttr "chainRN.phl[41]" "multMatrix14.i[2]";
connectAttr "chainRN.phl[42]" "multMatrix6.i[2]";
connectAttr "quatToEuler22.orx" "chainRN.phl[43]";
connectAttr "quatToEuler22.ory" "chainRN.phl[44]";
connectAttr "quatToEuler22.orz" "chainRN.phl[45]";
connectAttr "decomposeMatrix46.otx" "chainRN.phl[46]";
connectAttr "decomposeMatrix46.oty" "chainRN.phl[47]";
connectAttr "decomposeMatrix46.otz" "chainRN.phl[48]";
connectAttr "chainRN.phl[49]" "multMatrix15.i[2]";
connectAttr "chainRN.phl[50]" "multMatrix7.i[2]";
connectAttr "quatToEuler23.orx" "chainRN.phl[51]";
connectAttr "quatToEuler23.ory" "chainRN.phl[52]";
connectAttr "quatToEuler23.orz" "chainRN.phl[53]";
connectAttr "decomposeMatrix47.otx" "chainRN.phl[54]";
connectAttr "decomposeMatrix47.oty" "chainRN.phl[55]";
connectAttr "decomposeMatrix47.otz" "chainRN.phl[56]";
connectAttr "chainRN.phl[57]" "multMatrix16.i[2]";
connectAttr "chainRN.phl[58]" "multMatrix8.i[2]";
connectAttr "quatToEuler24.orx" "chainRN.phl[59]";
connectAttr "quatToEuler24.ory" "chainRN.phl[60]";
connectAttr "quatToEuler24.orz" "chainRN.phl[61]";
connectAttr "decomposeMatrix48.otx" "chainRN.phl[62]";
connectAttr "decomposeMatrix48.oty" "chainRN.phl[63]";
connectAttr "decomposeMatrix48.otz" "chainRN.phl[64]";
connectAttr "chain:joint1_ctrl_offset.s" "chain:joint1_ctrl_dst.is";
connectAttr "chain:joint1_ctrl_matrixSum.o" "chain:joint1_ctrl.matrixSum";
connectAttr "chain:joint3_ctrl_offset.s" "chain:joint3_ctrl_dst.is";
connectAttr "chain:joint3_ctrl_matrixSum.o" "chain:joint3_ctrl.matrixSum";
connectAttr "chain:joint5_ctrl_offset.s" "chain:joint5_ctrl_dst.is";
connectAttr "chain:joint5_ctrl_matrixSum.o" "chain:joint5_ctrl.matrixSum";
connectAttr "chain:joint8_ctrl_offset.s" "chain:joint8_ctrl_dst.is";
connectAttr "chain:joint8_ctrl_matrixSum.o" "chain:joint8_ctrl.matrixSum";
connectAttr "wm_catmullRomSplineInterpolation1.outt" "chain:joint1_point.t";
connectAttr "quatToEuler2.ort" "chain:joint1_point.r";
connectAttr "wm_catmullRomSplineInterpolation2.outt" "chain:joint2_point.t";
connectAttr "quatToEuler4.ort" "chain:joint2_point.r";
connectAttr "wm_catmullRomSplineInterpolation3.outt" "chain:joint3_point.t";
connectAttr "quatToEuler6.ort" "chain:joint3_point.r";
connectAttr "wm_catmullRomSplineInterpolation4.outt" "chain:joint4_point.t";
connectAttr "quatToEuler8.ort" "chain:joint4_point.r";
connectAttr "wm_catmullRomSplineInterpolation5.outt" "chain:joint5_point.t";
connectAttr "quatToEuler10.ort" "chain:joint5_point.r";
connectAttr "wm_catmullRomSplineInterpolation6.outt" "chain:joint6_point.t";
connectAttr "quatToEuler12.ort" "chain:joint6_point.r";
connectAttr "wm_catmullRomSplineInterpolation7.outt" "chain:joint7_point.t";
connectAttr "quatToEuler14.ort" "chain:joint7_point.r";
connectAttr "wm_catmullRomSplineInterpolation8.outt" "chain:joint8_point.t";
connectAttr "quatToEuler16.ort" "chain:joint8_point.r";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "chainRNfosterParent1.msg" "chainRN.fp";
connectAttr "chain:joint1_ctrl.m" "chain:joint1_ctrl_matrixSum.i[0]";
connectAttr "chain:joint1_ctrl_dst.m" "chain:joint1_ctrl_matrixSum.i[1]";
connectAttr "chain:joint1_ctrl_offset.m" "chain:joint1_ctrl_matrixSum.i[2]";
connectAttr "chain:joint3_ctrl.m" "chain:joint3_ctrl_matrixSum.i[0]";
connectAttr "chain:joint3_ctrl_dst.m" "chain:joint3_ctrl_matrixSum.i[1]";
connectAttr "chain:joint3_ctrl_offset.m" "chain:joint3_ctrl_matrixSum.i[2]";
connectAttr "chain:joint5_ctrl.m" "chain:joint5_ctrl_matrixSum.i[0]";
connectAttr "chain:joint5_ctrl_dst.m" "chain:joint5_ctrl_matrixSum.i[1]";
connectAttr "chain:joint5_ctrl_offset.m" "chain:joint5_ctrl_matrixSum.i[2]";
connectAttr "chain:joint8_ctrl.m" "chain:joint8_ctrl_matrixSum.i[0]";
connectAttr "chain:joint8_ctrl_dst.m" "chain:joint8_ctrl_matrixSum.i[1]";
connectAttr "chain:joint8_ctrl_offset.m" "chain:joint8_ctrl_matrixSum.i[2]";
connectAttr "decomposeMatrix1.ot" "wm_catmullRomSplineInterpolation1.p1t[0]";
connectAttr "decomposeMatrix2.ot" "wm_catmullRomSplineInterpolation1.p1t[1]";
connectAttr "decomposeMatrix3.ot" "wm_catmullRomSplineInterpolation1.p1t[2]";
connectAttr "decomposeMatrix4.ot" "wm_catmullRomSplineInterpolation1.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "wm_catmullRomSplineInterpolation1.outr" "eulerToQuat1.irt";
connectAttr "eulerToQuat2.oq" "quatInvert1.iq";
connectAttr "eulerToQuat1.oq" "quatProd1.iq1";
connectAttr "quatInvert1.oq" "quatProd1.iq2";
connectAttr "quatProd1.oq" "quatToEuler1.iq";
connectAttr "quatToEuler1.ort" "decomposeRotate1.r";
connectAttr "decomposeRotate1.obv" "composeRotate1.bv";
connectAttr "decomposeRotate1.obh" "composeRotate1.bh";
connectAttr "composeRotate1.or" "eulerToQuat3.irt";
connectAttr "eulerToQuat3.oq" "quatProd2.iq1";
connectAttr "eulerToQuat2.oq" "quatProd2.iq2";
connectAttr "quatProd2.oq" "quatToEuler2.iq";
connectAttr "decomposeMatrix5.ot" "wm_catmullRomSplineInterpolation2.p1t[0]";
connectAttr "decomposeMatrix6.ot" "wm_catmullRomSplineInterpolation2.p1t[1]";
connectAttr "decomposeMatrix7.ot" "wm_catmullRomSplineInterpolation2.p1t[2]";
connectAttr "decomposeMatrix8.ot" "wm_catmullRomSplineInterpolation2.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix7.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix8.imat";
connectAttr "wm_catmullRomSplineInterpolation2.outr" "eulerToQuat4.irt";
connectAttr "eulerToQuat5.oq" "quatInvert2.iq";
connectAttr "eulerToQuat4.oq" "quatProd3.iq1";
connectAttr "quatInvert2.oq" "quatProd3.iq2";
connectAttr "quatProd3.oq" "quatToEuler3.iq";
connectAttr "quatToEuler3.ort" "decomposeRotate2.r";
connectAttr "decomposeRotate2.obv" "composeRotate2.bv";
connectAttr "decomposeRotate2.obh" "composeRotate2.bh";
connectAttr "composeRotate2.or" "eulerToQuat6.irt";
connectAttr "eulerToQuat6.oq" "quatProd4.iq1";
connectAttr "eulerToQuat5.oq" "quatProd4.iq2";
connectAttr "quatProd4.oq" "quatToEuler4.iq";
connectAttr "decomposeMatrix9.ot" "wm_catmullRomSplineInterpolation3.p1t[0]";
connectAttr "decomposeMatrix10.ot" "wm_catmullRomSplineInterpolation3.p1t[1]";
connectAttr "decomposeMatrix11.ot" "wm_catmullRomSplineInterpolation3.p1t[2]";
connectAttr "decomposeMatrix12.ot" "wm_catmullRomSplineInterpolation3.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix9.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix10.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix11.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix12.imat";
connectAttr "wm_catmullRomSplineInterpolation3.outr" "eulerToQuat7.irt";
connectAttr "eulerToQuat8.oq" "quatInvert3.iq";
connectAttr "eulerToQuat7.oq" "quatProd5.iq1";
connectAttr "quatInvert3.oq" "quatProd5.iq2";
connectAttr "quatProd5.oq" "quatToEuler5.iq";
connectAttr "quatToEuler5.ort" "decomposeRotate3.r";
connectAttr "decomposeRotate3.obv" "composeRotate3.bv";
connectAttr "decomposeRotate3.obh" "composeRotate3.bh";
connectAttr "composeRotate3.or" "eulerToQuat9.irt";
connectAttr "eulerToQuat9.oq" "quatProd6.iq1";
connectAttr "eulerToQuat8.oq" "quatProd6.iq2";
connectAttr "quatProd6.oq" "quatToEuler6.iq";
connectAttr "decomposeMatrix13.ot" "wm_catmullRomSplineInterpolation4.p1t[0]";
connectAttr "decomposeMatrix14.ot" "wm_catmullRomSplineInterpolation4.p1t[1]";
connectAttr "decomposeMatrix15.ot" "wm_catmullRomSplineInterpolation4.p1t[2]";
connectAttr "decomposeMatrix16.ot" "wm_catmullRomSplineInterpolation4.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix13.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix14.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix15.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix16.imat";
connectAttr "wm_catmullRomSplineInterpolation4.outr" "eulerToQuat10.irt";
connectAttr "eulerToQuat11.oq" "quatInvert4.iq";
connectAttr "eulerToQuat10.oq" "quatProd7.iq1";
connectAttr "quatInvert4.oq" "quatProd7.iq2";
connectAttr "quatProd7.oq" "quatToEuler7.iq";
connectAttr "quatToEuler7.ort" "decomposeRotate4.r";
connectAttr "decomposeRotate4.obv" "composeRotate4.bv";
connectAttr "decomposeRotate4.obh" "composeRotate4.bh";
connectAttr "composeRotate4.or" "eulerToQuat12.irt";
connectAttr "eulerToQuat12.oq" "quatProd8.iq1";
connectAttr "eulerToQuat11.oq" "quatProd8.iq2";
connectAttr "quatProd8.oq" "quatToEuler8.iq";
connectAttr "decomposeMatrix17.ot" "wm_catmullRomSplineInterpolation5.p1t[0]";
connectAttr "decomposeMatrix18.ot" "wm_catmullRomSplineInterpolation5.p1t[1]";
connectAttr "decomposeMatrix19.ot" "wm_catmullRomSplineInterpolation5.p1t[2]";
connectAttr "decomposeMatrix20.ot" "wm_catmullRomSplineInterpolation5.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix17.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix18.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix19.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix20.imat";
connectAttr "wm_catmullRomSplineInterpolation5.outr" "eulerToQuat13.irt";
connectAttr "eulerToQuat14.oq" "quatInvert5.iq";
connectAttr "eulerToQuat13.oq" "quatProd9.iq1";
connectAttr "quatInvert5.oq" "quatProd9.iq2";
connectAttr "quatProd9.oq" "quatToEuler9.iq";
connectAttr "quatToEuler9.ort" "decomposeRotate5.r";
connectAttr "decomposeRotate5.obv" "composeRotate5.bv";
connectAttr "decomposeRotate5.obh" "composeRotate5.bh";
connectAttr "composeRotate5.or" "eulerToQuat15.irt";
connectAttr "eulerToQuat15.oq" "quatProd10.iq1";
connectAttr "eulerToQuat14.oq" "quatProd10.iq2";
connectAttr "quatProd10.oq" "quatToEuler10.iq";
connectAttr "decomposeMatrix21.ot" "wm_catmullRomSplineInterpolation6.p1t[0]";
connectAttr "decomposeMatrix22.ot" "wm_catmullRomSplineInterpolation6.p1t[1]";
connectAttr "decomposeMatrix23.ot" "wm_catmullRomSplineInterpolation6.p1t[2]";
connectAttr "decomposeMatrix24.ot" "wm_catmullRomSplineInterpolation6.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix21.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix22.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix23.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix24.imat";
connectAttr "wm_catmullRomSplineInterpolation6.outr" "eulerToQuat16.irt";
connectAttr "eulerToQuat17.oq" "quatInvert6.iq";
connectAttr "eulerToQuat16.oq" "quatProd11.iq1";
connectAttr "quatInvert6.oq" "quatProd11.iq2";
connectAttr "quatProd11.oq" "quatToEuler11.iq";
connectAttr "quatToEuler11.ort" "decomposeRotate6.r";
connectAttr "decomposeRotate6.obv" "composeRotate6.bv";
connectAttr "decomposeRotate6.obh" "composeRotate6.bh";
connectAttr "composeRotate6.or" "eulerToQuat18.irt";
connectAttr "eulerToQuat18.oq" "quatProd12.iq1";
connectAttr "eulerToQuat17.oq" "quatProd12.iq2";
connectAttr "quatProd12.oq" "quatToEuler12.iq";
connectAttr "decomposeMatrix25.ot" "wm_catmullRomSplineInterpolation7.p1t[0]";
connectAttr "decomposeMatrix26.ot" "wm_catmullRomSplineInterpolation7.p1t[1]";
connectAttr "decomposeMatrix27.ot" "wm_catmullRomSplineInterpolation7.p1t[2]";
connectAttr "decomposeMatrix28.ot" "wm_catmullRomSplineInterpolation7.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix25.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix26.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix27.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix28.imat";
connectAttr "wm_catmullRomSplineInterpolation7.outr" "eulerToQuat19.irt";
connectAttr "eulerToQuat20.oq" "quatInvert7.iq";
connectAttr "eulerToQuat19.oq" "quatProd13.iq1";
connectAttr "quatInvert7.oq" "quatProd13.iq2";
connectAttr "quatProd13.oq" "quatToEuler13.iq";
connectAttr "quatToEuler13.ort" "decomposeRotate7.r";
connectAttr "decomposeRotate7.obv" "composeRotate7.bv";
connectAttr "decomposeRotate7.obh" "composeRotate7.bh";
connectAttr "composeRotate7.or" "eulerToQuat21.irt";
connectAttr "eulerToQuat21.oq" "quatProd14.iq1";
connectAttr "eulerToQuat20.oq" "quatProd14.iq2";
connectAttr "quatProd14.oq" "quatToEuler14.iq";
connectAttr "decomposeMatrix29.ot" "wm_catmullRomSplineInterpolation8.p1t[0]";
connectAttr "decomposeMatrix30.ot" "wm_catmullRomSplineInterpolation8.p1t[1]";
connectAttr "decomposeMatrix31.ot" "wm_catmullRomSplineInterpolation8.p1t[2]";
connectAttr "decomposeMatrix32.ot" "wm_catmullRomSplineInterpolation8.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix29.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix30.imat";
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix31.imat";
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix32.imat";
connectAttr "wm_catmullRomSplineInterpolation8.outr" "eulerToQuat22.irt";
connectAttr "eulerToQuat23.oq" "quatInvert8.iq";
connectAttr "eulerToQuat22.oq" "quatProd15.iq1";
connectAttr "quatInvert8.oq" "quatProd15.iq2";
connectAttr "quatProd15.oq" "quatToEuler15.iq";
connectAttr "quatToEuler15.ort" "decomposeRotate8.r";
connectAttr "decomposeRotate8.obv" "composeRotate8.bv";
connectAttr "decomposeRotate8.obh" "composeRotate8.bh";
connectAttr "composeRotate8.or" "eulerToQuat24.irt";
connectAttr "eulerToQuat24.oq" "quatProd16.iq1";
connectAttr "eulerToQuat23.oq" "quatProd16.iq2";
connectAttr "quatProd16.oq" "quatToEuler16.iq";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply1.input1";
connectAttr "unitConversion1.o" "axisAngleToQuat1.iang";
connectAttr "math_Multiply1.output" "unitConversion1.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply2.input1";
connectAttr "unitConversion2.o" "axisAngleToQuat2.iang";
connectAttr "math_Multiply2.output" "unitConversion2.i";
connectAttr "axisAngleToQuat1.oq" "quatProd17.iq1";
connectAttr "axisAngleToQuat2.oq" "quatProd17.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply3.input1";
connectAttr "unitConversion3.o" "axisAngleToQuat3.iang";
connectAttr "math_Multiply3.output" "unitConversion3.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply4.input1";
connectAttr "unitConversion4.o" "axisAngleToQuat4.iang";
connectAttr "math_Multiply4.output" "unitConversion4.i";
connectAttr "axisAngleToQuat3.oq" "quatProd18.iq1";
connectAttr "axisAngleToQuat4.oq" "quatProd18.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply5.input1";
connectAttr "unitConversion5.o" "axisAngleToQuat5.iang";
connectAttr "math_Multiply5.output" "unitConversion5.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply6.input1";
connectAttr "unitConversion6.o" "axisAngleToQuat6.iang";
connectAttr "math_Multiply6.output" "unitConversion6.i";
connectAttr "axisAngleToQuat5.oq" "quatProd19.iq1";
connectAttr "axisAngleToQuat6.oq" "quatProd19.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply7.input1";
connectAttr "unitConversion7.o" "axisAngleToQuat7.iang";
connectAttr "math_Multiply7.output" "unitConversion7.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply8.input1";
connectAttr "unitConversion8.o" "axisAngleToQuat8.iang";
connectAttr "math_Multiply8.output" "unitConversion8.i";
connectAttr "axisAngleToQuat7.oq" "quatProd20.iq1";
connectAttr "axisAngleToQuat8.oq" "quatProd20.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply9.input1";
connectAttr "unitConversion9.o" "axisAngleToQuat9.iang";
connectAttr "math_Multiply9.output" "unitConversion9.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply10.input1";
connectAttr "unitConversion10.o" "axisAngleToQuat10.iang";
connectAttr "math_Multiply10.output" "unitConversion10.i";
connectAttr "axisAngleToQuat9.oq" "quatProd21.iq1";
connectAttr "axisAngleToQuat10.oq" "quatProd21.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply11.input1";
connectAttr "unitConversion11.o" "axisAngleToQuat11.iang";
connectAttr "math_Multiply11.output" "unitConversion11.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply12.input1";
connectAttr "unitConversion12.o" "axisAngleToQuat12.iang";
connectAttr "math_Multiply12.output" "unitConversion12.i";
connectAttr "axisAngleToQuat11.oq" "quatProd22.iq1";
connectAttr "axisAngleToQuat12.oq" "quatProd22.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply13.input1";
connectAttr "unitConversion13.o" "axisAngleToQuat13.iang";
connectAttr "math_Multiply13.output" "unitConversion13.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply14.input1";
connectAttr "unitConversion14.o" "axisAngleToQuat14.iang";
connectAttr "math_Multiply14.output" "unitConversion14.i";
connectAttr "axisAngleToQuat13.oq" "quatProd23.iq1";
connectAttr "axisAngleToQuat14.oq" "quatProd23.iq2";
connectAttr "chain:joint1_ctrl.rootTwist" "math_Multiply15.input1";
connectAttr "unitConversion15.o" "axisAngleToQuat15.iang";
connectAttr "math_Multiply15.output" "unitConversion15.i";
connectAttr "chain:joint8_ctrl.endTwist" "math_Multiply16.input1";
connectAttr "unitConversion16.o" "axisAngleToQuat16.iang";
connectAttr "math_Multiply16.output" "unitConversion16.i";
connectAttr "axisAngleToQuat15.oq" "quatProd24.iq1";
connectAttr "axisAngleToQuat16.oq" "quatProd24.iq2";
connectAttr "chain:joint1_point.wm" "multMatrix1.i[1]";
connectAttr "multMatrix1.o" "decomposeMatrix33.imat";
connectAttr "quatProd17.oq" "quatProd25.iq1";
connectAttr "decomposeMatrix33.oq" "quatProd25.iq2";
connectAttr "quatProd25.oq" "quatToEuler17.iq";
connectAttr "chain:joint2_point.wm" "multMatrix2.i[1]";
connectAttr "multMatrix2.o" "decomposeMatrix34.imat";
connectAttr "quatProd18.oq" "quatProd26.iq1";
connectAttr "decomposeMatrix34.oq" "quatProd26.iq2";
connectAttr "quatProd26.oq" "quatToEuler18.iq";
connectAttr "chain:joint3_point.wm" "multMatrix3.i[1]";
connectAttr "multMatrix3.o" "decomposeMatrix35.imat";
connectAttr "quatProd19.oq" "quatProd27.iq1";
connectAttr "decomposeMatrix35.oq" "quatProd27.iq2";
connectAttr "quatProd27.oq" "quatToEuler19.iq";
connectAttr "chain:joint4_point.wm" "multMatrix4.i[1]";
connectAttr "multMatrix4.o" "decomposeMatrix36.imat";
connectAttr "quatProd20.oq" "quatProd28.iq1";
connectAttr "decomposeMatrix36.oq" "quatProd28.iq2";
connectAttr "quatProd28.oq" "quatToEuler20.iq";
connectAttr "chain:joint5_point.wm" "multMatrix5.i[1]";
connectAttr "multMatrix5.o" "decomposeMatrix37.imat";
connectAttr "quatProd21.oq" "quatProd29.iq1";
connectAttr "decomposeMatrix37.oq" "quatProd29.iq2";
connectAttr "quatProd29.oq" "quatToEuler21.iq";
connectAttr "chain:joint6_point.wm" "multMatrix6.i[1]";
connectAttr "multMatrix6.o" "decomposeMatrix38.imat";
connectAttr "quatProd22.oq" "quatProd30.iq1";
connectAttr "decomposeMatrix38.oq" "quatProd30.iq2";
connectAttr "quatProd30.oq" "quatToEuler22.iq";
connectAttr "chain:joint7_point.wm" "multMatrix7.i[1]";
connectAttr "multMatrix7.o" "decomposeMatrix39.imat";
connectAttr "quatProd23.oq" "quatProd31.iq1";
connectAttr "decomposeMatrix39.oq" "quatProd31.iq2";
connectAttr "quatProd31.oq" "quatToEuler23.iq";
connectAttr "chain:joint8_point.wm" "multMatrix8.i[1]";
connectAttr "multMatrix8.o" "decomposeMatrix40.imat";
connectAttr "quatProd24.oq" "quatProd32.iq1";
connectAttr "decomposeMatrix40.oq" "quatProd32.iq2";
connectAttr "quatProd32.oq" "quatToEuler24.iq";
connectAttr "chain:joint1_point.wm" "multMatrix9.i[1]";
connectAttr "multMatrix9.o" "decomposeMatrix41.imat";
connectAttr "chain:joint2_point.wm" "multMatrix10.i[1]";
connectAttr "multMatrix10.o" "decomposeMatrix42.imat";
connectAttr "chain:joint3_point.wm" "multMatrix11.i[1]";
connectAttr "multMatrix11.o" "decomposeMatrix43.imat";
connectAttr "chain:joint4_point.wm" "multMatrix12.i[1]";
connectAttr "multMatrix12.o" "decomposeMatrix44.imat";
connectAttr "chain:joint5_point.wm" "multMatrix13.i[1]";
connectAttr "multMatrix13.o" "decomposeMatrix45.imat";
connectAttr "chain:joint6_point.wm" "multMatrix14.i[1]";
connectAttr "multMatrix14.o" "decomposeMatrix46.imat";
connectAttr "chain:joint7_point.wm" "multMatrix15.i[1]";
connectAttr "multMatrix15.o" "decomposeMatrix47.imat";
connectAttr "chain:joint8_point.wm" "multMatrix16.i[1]";
connectAttr "multMatrix16.o" "decomposeMatrix48.imat";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pConeShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape2.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape3.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape4.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape5.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape6.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape7.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pConeShape8.iog" ":initialShadingGroup.dsm" -na;
// End of catmullRomSpline4Points.ma
