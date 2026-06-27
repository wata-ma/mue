//Maya ASCII 2023 scene
//Name: biped.ma
//Last modified: Sun, Jun 28, 2026 02:36:58 AM
//Codeset: 932
file -rdi 1 -ns "biped" -rfn "bipedRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/biped.ma";
file -r -ns "biped" -dr 1 -rfn "bipedRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/biped.ma";
requires maya "2023";
requires -nodeType "math_Multiply" "mayaMathNodes" "1.6.0";
requires -nodeType "mue_choiceTransform" -nodeType "mue_ikTwoBone" "mue_maya_plugins" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "48970014-42D2-4C8E-4A79-7784B86FAB54";
createNode transform -s -n "persp";
	rename -uid "4E61ED67-4C42-3079-4B62-6DBD6320A28F";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -16.911597317396541 121.28997535960409 141.84433942078684 ;
	setAttr ".r" -type "double3" -26.138352729603564 -15.799999999999711 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "C257FCE1-40A3-69FC-6450-16839540429A";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 202.26707567504306;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "BF93B688-4D97-A77E-88A6-038755911AE2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "71991970-4863-490C-2589-5CABA50E79DC";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "5341DA61-4E7F-770E-6BF7-299F1888B6E1";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "79276F54-413B-265D-C067-9DB9B1281E90";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "D39F2A8B-4FB4-B023-9BA4-83BC7AAF83F3";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "8AB62E16-4A9A-E126-8883-82BD49254D04";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "biped:leg_l_setup_grp";
	rename -uid "6BF41A9F-4E0B-D5A6-3040-B1A1ACC25061";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
createNode joint -n "biped:thigh_l_fk" -p "biped:leg_l_setup_grp";
	rename -uid "F5650A9C-46BF-88B6-BC13-3C98AB82EB72";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780558 -90.654913453094636 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "biped:calf_l_fk" -p "biped:thigh_l_fk";
	rename -uid "94CCC260-437F-F740-1527-98B3B84DA948";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -4.095333571760987e-16 6.4072535740119569 -1.1553713329691946e-16 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "biped:foot_l_fk" -p "biped:calf_l_fk";
	rename -uid "B0793E66-4FDF-ED7F-3FAA-0889DC6F0F6C";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr -k on ".ro";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 5.9806217289512429e-18 -53.239972567763822 1.2047404957387373e-16 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "biped:ball_l_fk" -p "biped:foot_l_fk";
	rename -uid "5EC0D905-471E-CF0B-F1C0-E9B84D565B8B";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.4653154829384683e-17 -40.215127656077684 -1.4972513367818551e-16 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "biped:ball_l_fk_ctrl_offset" -p "biped:foot_l_fk";
	rename -uid "8527E3C2-4BFC-C4D4-7EBF-96AF0791518B";
	setAttr ".t" -type "double3" 13.879675278090925 0 -3.1974423109204508e-14 ;
	setAttr ".s" -type "double3" 0.99999999999998601 1.0000000000000016 1.0000000000000102 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077655 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:ball_l_fk_ctrl_dst" -p "biped:ball_l_fk_ctrl_offset";
	rename -uid "6DCE7D8D-4421-19E2-49B9-0BAB5711336D";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 0 1.3322676295501878e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:ball_l_fk_ctrl" -p "biped:ball_l_fk_ctrl_dst";
	rename -uid "AB049E11-4626-F1C9-4E41-18AFB0F92167";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape4" -p "biped:ball_l_fk_ctrl";
	rename -uid "549108DE-4A3E-98AE-44E9-F0966B66461D";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		1.1180559101675775e-15 9.9205940746564103 0
		1.5621451200176402e-15 4.9602970373282051 -6.7565884362837405
		8.9601130524254623e-16 -4.960297037328206 -6.7565884362837405
		2.2987749046745226e-16 -9.9205940746564103 0
		8.9601130524254623e-16 -4.960297037328206 6.7565884362837405
		1.5621451200176402e-15 4.9602970373282051 6.7565884362837405
		1.1180559101675775e-15 9.9205940746564103 0
		;
createNode joint -n "biped:foot_l_fk_ctrl_offset" -p "biped:calf_l_fk";
	rename -uid "D8B09931-4194-E085-5AB5-1684DC7FDAB1";
	setAttr ".t" -type "double3" 41.140485276070869 -3.2862601528904634e-14 1.4854784069484595e-13 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999978 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763829 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:foot_l_fk_ctrl_dst" -p "biped:foot_l_fk_ctrl_offset";
	rename -uid "E9099D27-4722-66D9-0C25-63980C9AAEC3";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:foot_l_fk_ctrl" -p "biped:foot_l_fk_ctrl_dst";
	rename -uid "33ED24D8-4164-A2C2-F634-3B981D800B60";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape3" -p "biped:foot_l_fk_ctrl";
	rename -uid "244CF7CA-470F-B6A2-E8A8-B582590075DD";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		1.1180559101675775e-15 9.9205940746564103 0
		1.5621451200176402e-15 4.9602970373282051 -6.7565884362837405
		8.9601130524254623e-16 -4.960297037328206 -6.7565884362837405
		2.2987749046745226e-16 -9.9205940746564103 0
		8.9601130524254623e-16 -4.960297037328206 6.7565884362837405
		1.5621451200176402e-15 4.9602970373282051 6.7565884362837405
		1.1180559101675775e-15 9.9205940746564103 0
		;
createNode joint -n "biped:calf_l_fk_ctrl_offset" -p "biped:thigh_l_fk";
	rename -uid "08508EBF-4B3B-F036-EE00-9C885B4834B8";
	setAttr ".t" -type "double3" 38.016924972778675 4.9737991503207013e-14 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119614 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:calf_l_fk_ctrl_dst" -p "biped:calf_l_fk_ctrl_offset";
	rename -uid "3BB3B938-4FC3-1576-A792-EEAACE32A952";
	setAttr ".t" -type "double3" -3.5527136788005009e-14 0 -6.6613381477509392e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:calf_l_fk_ctrl" -p "biped:calf_l_fk_ctrl_dst";
	rename -uid "F376BE5E-4981-7D95-23BD-40B5C8FE6C90";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -8.8817841970012523e-16 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -8.8817841970012523e-16 2.2204460492503131e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape2" -p "biped:calf_l_fk_ctrl";
	rename -uid "9845B198-4B81-FE9C-A26D-93ADE4CC4429";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		1.1180559101675775e-15 9.9205940746564103 0
		1.5621451200176402e-15 4.9602970373282051 -6.7565884362837405
		8.9601130524254623e-16 -4.960297037328206 -6.7565884362837405
		2.2987749046745226e-16 -9.9205940746564103 0
		8.9601130524254623e-16 -4.960297037328206 6.7565884362837405
		1.5621451200176402e-15 4.9602970373282051 6.7565884362837405
		1.1180559101675775e-15 9.9205940746564103 0
		;
createNode joint -n "biped:thigh_l_ik" -p "biped:leg_l_setup_grp";
	rename -uid "92D25AB4-4324-03FD-DBD2-189931A862BA";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780558 -90.654913453094636 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "biped:calf_l_ik" -p "biped:thigh_l_ik";
	rename -uid "62C91241-404F-ADEF-4381-72A8033CC465";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 38.016924972778646 4.7073456244106637e-14 8.8817841970012523e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -4.095333571760987e-16 6.4072535740119569 -1.1553713329691946e-16 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "biped:foot_l_ik" -p "biped:calf_l_ik";
	rename -uid "BC05680A-4741-04E6-151E-759E8222EF65";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 41.140485276070883 -3.3750779948604759e-14 1.4854784069484595e-13 ;
	setAttr -k on ".ro";
	setAttr ".s" -type "double3" 0.99999999999999845 0.99999999999999967 1.0000000000000004 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 5.9806217289512429e-18 -53.239972567763822 1.2047404957387373e-16 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "biped:ball_l_ik" -p "biped:foot_l_ik";
	rename -uid "CE36B686-4502-E981-30EA-A998CAFD4A3A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.87967527809092 0 -3.1974423109204508e-14 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.4653154829384683e-17 -40.215127656077684 -1.4972513367818551e-16 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "biped:calf_l_ik_ctrl_offset" -p "biped:thigh_l_ik";
	rename -uid "40DB6D7D-4777-0F1E-6548-3FA2A2D0212B";
	setAttr ".t" -type "double3" 38.016924972778675 4.9737991503207013e-14 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119614 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:calf_l_ik_ctrl_dst" -p "biped:calf_l_ik_ctrl_offset";
	rename -uid "B174CEDA-4F2B-9186-60E4-76916B19139E";
	setAttr ".t" -type "double3" -3.5527136788005009e-14 0 -6.6613381477509392e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:calf_l_ik_ctrl" -p "biped:calf_l_ik_ctrl_dst";
	rename -uid "D7A56AC6-43DA-E897-1472-85B4701F067C";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -8.8817841970012523e-16 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -8.8817841970012523e-16 2.2204460492503131e-16 ;
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape6" -p "biped:calf_l_ik_ctrl";
	rename -uid "4C0AC214-4428-E7A0-F0DA-ED8D1D95C7A2";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		4.180654345341015 4.1806543453410026 4.1806543453409954
		4.180654345341015 4.1806543453410026 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 -4.180654345340999
		4.180654345341015 -4.1806543453409954 -4.180654345340999
		4.180654345341015 4.1806543453410026 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 4.1806543453409954
		4.180654345341015 4.1806543453410026 4.1806543453409954
		4.180654345341015 -4.1806543453409954 4.1806543453409954
		4.180654345341015 -4.1806543453409954 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 4.1806543453409954
		4.180654345341015 -4.1806543453409954 4.1806543453409954
		-4.1806543453409857 -4.1806543453410026 4.1806543453409954
		-4.1806543453409857 4.1806543453409954 4.1806543453409954
		;
createNode fosterParent -n "bipedRNfosterParent1";
	rename -uid "FD83C52B-490F-B81D-7318-07A76C029EDF";
createNode joint -n "biped:thigh_r" -p "bipedRNfosterParent1";
	rename -uid "9539229F-4A2F-6D86-58D5-EF8E10B2AD04";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" -7.33495 -2.919825459522059 -1.2776070900255032 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -2.3491657213596061e-05 -2.9411620027780558 -89.345086546905364 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "biped:calf_r" -p "biped:thigh_r";
	rename -uid "D09E2EC4-4A87-6617-AB1C-19AC00B37E62";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 38.016957738064598 2.9711673263932425e-06 -5.0526771699921369e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119587 0 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "biped:calf_twist_r" -p "biped:calf_r";
	rename -uid "1DEB628C-4259-A8B2-6A64-3381720D879A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 21.762126943888248 1.6922058909685234e-06 6.7442565951925104e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.039510298503976922 -3.4604397060595797 -0.65565191990979943 ;
	setAttr ".bps" -type "matrix" -7.9555601011905465e-06 -0.99999999217182145 0.00012487220012666334 0
		 0.99999999996834521 -7.9555429778360341e-06 1.3762403940932848e-07 0 -1.3663061217150402e-07 0.00012487220121759623 0.99999999220345737 0
		 6.6526896987125497 31.614956544063105 0.90818587115800353 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_twist_inf";
createNode transform -n "pCube39" -p "biped:calf_twist_r";
	rename -uid "19830230-4A3B-9E60-C74C-F3846D581133";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 8.8817841970012523e-16 -9.9920072216264089e-16 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 8.8817841970012523e-16 -9.9920072216264089e-16 ;
createNode mesh -n "pCubeShape39" -p "pCube39";
	rename -uid "633A247C-4983-8E43-9531-4EB967B07517";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  -0.72364587 -5.5321608 5.3237305 
		-2.414994 -5.5322046 5.3237305 -0.72344178 5.5320616 5.3237982 -2.4147899 5.5320177 
		5.3237982 -0.72344178 5.5321231 -5.3237305 -2.4147899 5.5320792 -5.3237305 -0.72364587 
		-5.5320992 -5.3237982 -2.414994 -5.5321431 -5.3237982;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode joint -n "biped:foot_r" -p "biped:calf_r";
	rename -uid "19011FDF-4C06-1FE1-7961-E1AB5D3C917E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 41.140538445996086 -3.4163152839994382e-07 6.2385130601416705e-06 ;
	setAttr -k on ".ro";
	setAttr ".s" -type "double3" 0.99999999999999845 0.99999999999999967 1.0000000000000004 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763836 0 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "biped:ball_r" -p "biped:foot_r";
	rename -uid "780114C9-497A-4DC2-8B63-E08EFA2D6B22";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.879653886639533 1.318486556378673e-06 3.3343845876387945e-05 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077641 0 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "biped:toe_r" -p "biped:ball_r";
	rename -uid "22E5DBFA-4461-8622-52C9-95ABEBA92DB2";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 11.789800216649173 -6.6157516354081736e-07 1.5034161506832788e-06 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "pCube42" -p "biped:toe_r";
	rename -uid "BB323C03-4F13-56EC-72AD-25A8E59468D3";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 -8.8817841970012523e-16 ;
createNode mesh -n "pCubeShape42" -p "pCube42";
	rename -uid "9EF84B47-4761-6927-1E21-ACB15C0CBB63";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2521913 -0.81516892 1.5549045 
		-1.2521913 -0.81519204 1.5549048 -1.2521732 0.90731043 1.4752614 -1.2521732 0.9072873 
		1.4752617 -1.2521733 0.83927864 -0.50015533 -1.2521733 0.83925545 -0.50015509 -1.2521915 
		-0.88320076 -0.42051229 -1.2521915 -0.88322389 -0.42051202;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pCube41" -p "biped:ball_r";
	rename -uid "F1F88CF1-44D8-323E-A217-7B978B1DFBA0";
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 3.1086244689504383e-15 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 3.1086244689504383e-15 ;
createNode mesh -n "pCubeShape41" -p "pCube41";
	rename -uid "98666B5D-4835-307C-65BD-058E0E6743E6";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.255839 -1.2847983 3.0138977 
		5.1991186 -1.284855 3.0138981 -1.2558156 1.4431334 2.9112649 5.199142 1.4430766 2.9112656 
		-1.2558159 1.3414485 -0.53597206 5.1991415 1.3413918 -0.5359714 -1.2558392 -1.386483 
		-0.43333945 5.1991181 -1.3865397 -0.43333879;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode joint -n "biped:heel_r" -p "biped:foot_r";
	rename -uid "A8772858-4132-91CC-F269-9DB8C6AC7422";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 0.14689566282200595 -0.10978179602285554 -11.610431583100038 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -40.215402977121741 0.00040035465412453227 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "pCube43" -p "biped:heel_r";
	rename -uid "BA17EBB9-46AD-E90D-1018-7AA0FE68F074";
	setAttr ".rp" -type "double3" -2.6645352591003757e-15 -2.6645352591003757e-15 6.2172489379008766e-15 ;
	setAttr ".sp" -type "double3" -2.6645352591003757e-15 -2.6645352591003757e-15 6.2172489379008766e-15 ;
createNode mesh -n "pCubeShape43" -p "pCube43";
	rename -uid "40740023-4CE8-23A7-CAEB-BDB907C01B42";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  -4.0120463 -1.9047667 0.063823506 
		-4.0120463 -1.9048367 0.063824303 -4.0119581 1.9276958 -0.064085647 -4.0119581 1.9276257 
		-0.06408485 -4.0119586 1.9048332 -0.063824266 -4.0119586 1.9047631 -0.063823462 -4.0120468 
		-1.9276292 0.064084888 -4.0120468 -1.9276993 0.064085692;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pCube40" -p "biped:foot_r";
	rename -uid "252AFBD7-4DC2-BCED-03BB-8790E5714EE2";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 1.4210854715202004e-14 ;
createNode mesh -n "pCubeShape40" -p "pCube40";
	rename -uid "74FB1E2E-4B8E-0E75-7092-6493DC49C75B";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  0.37432492 -1.9675074 2.6748693 
		4.9197712 -2.1002514 2.6760278 0.45903328 2.008136 2.5747304 5.0044799 1.8753921 
		2.5758889 0.45822802 1.899061 -2.6742718 5.0036745 1.7663169 -2.6731133 0.37351966 
		-2.0765824 -2.5741332 4.9189658 -2.2093265 -2.5729747;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pCube38" -p "biped:calf_r";
	rename -uid "E35EE0C6-46BD-B9E1-E869-5884473071EE";
	setAttr ".rp" -type "double3" -4.2632564145606011e-14 3.5527136788005009e-15 -4.6629367034256575e-15 ;
	setAttr ".sp" -type "double3" -4.2632564145606011e-14 3.5527136788005009e-15 -4.6629367034256575e-15 ;
createNode mesh -n "pCubeShape38" -p "pCube38";
	rename -uid "D751E3D8-4F59-B249-AE1E-458F81755E11";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.8822689 -2.7425561 2.6898668 
		28.620663 -3.4542561 2.6893747 2.0434127 2.5573206 2.6996329 28.781805 1.8456206 
		2.6991408 2.0435135 2.5661564 -2.6899889 28.781906 1.8544564 -2.6904809 1.8823696 
		-2.7337203 -2.699755 28.620762 -3.4454203 -2.700247;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pCube37" -p "biped:thigh_r";
	rename -uid "3E1C85C6-49CA-40CA-AE5B-5798EC6043C9";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -3.5527136788005009e-15 1.7763568394002505e-15 ;
createNode mesh -n "pCubeShape37" -p "pCube37";
	rename -uid "4337E672-4A69-2FEB-A207-BDB48AEED835";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[2]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "f[5]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "f[4]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 1 "f[1]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.33000001 0 0.66333336
		 0 0.33000001 0.25 0.66333336 0.25 0.33000001 0.5 0.66333336 0.5 0.33000001 0.75 0.66333336
		 0.75 0.33000001 1 0.66333336 1 1 0 1 0.25 0 0 0 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.4404795 -2.451345 4.0427136 
		28.973539 -3.1815588 4.0431418 1.5893172 2.3059561 4.0350718 29.122375 1.5757421 
		4.0355 1.5891957 2.2953162 -4.0426221 29.122255 1.5651023 -4.0421944 1.440358 -2.4619846 
		-4.0349808 28.973417 -3.1921988 -4.0345526;
	setAttr -s 8 ".vt[0:7]"  1.90165234 -0.88038093 0.5 6.34693384 -0.88038093 0.5
		 1.90165234 0.88038093 0.5 6.34693384 0.88038093 0.5 1.90165234 0.88038093 -0.5 6.34693384 0.88038093 -0.5
		 1.90165234 -0.88038093 -0.5 6.34693384 -0.88038093 -0.5;
	setAttr -s 12 ".ed[0:11]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0;
	setAttr -s 6 -ch 24 ".fc[0:5]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 0 4 0 1 3 2
		f 4 1 7 -3 -7
		mu 0 4 2 3 5 4
		f 4 2 9 -4 -9
		mu 0 4 4 5 7 6
		f 4 3 11 -1 -11
		mu 0 4 6 7 9 8
		f 4 -12 -10 -8 -6
		mu 0 4 1 10 11 3
		f 4 10 4 6 8
		mu 0 4 12 0 2 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode joint -n "biped:thigh_l_fk_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "E0AD5208-4D03-BB23-FD82-19BCB51F610D";
	setAttr ".t" -type "double3" 7.3349472623841985 -2.9198742324872597 -1.2776071890486995 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780567 -90.654913453094636 ;
	setAttr ".ds" 2;
createNode joint -n "biped:thigh_l_fk_ctrl_dst" -p "biped:thigh_l_fk_ctrl_offset";
	rename -uid "AFB59AAF-45C1-6CB8-8FF4-2FB2E71175A7";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 1.7763568394002505e-15 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:thigh_l_fk_ctrl" -p "biped:thigh_l_fk_ctrl_dst";
	rename -uid "502B0AA1-4983-23FC-772A-2EA37E632F10";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape1" -p "biped:thigh_l_fk_ctrl";
	rename -uid "3B1F4A94-4DCB-DB1E-1F7E-85B05CAF0855";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		1.1180559101675775e-15 9.9205940746564103 0
		1.5621451200176402e-15 4.9602970373282051 -6.7565884362837405
		8.9601130524254623e-16 -4.960297037328206 -6.7565884362837405
		2.2987749046745226e-16 -9.9205940746564103 0
		8.9601130524254623e-16 -4.960297037328206 6.7565884362837405
		1.5621451200176402e-15 4.9602970373282051 6.7565884362837405
		1.1180559101675775e-15 9.9205940746564103 0
		;
createNode joint -n "biped:thigh_l_ik_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "7DDDD2A3-4FDA-2CB7-0D5D-A49B23F52F94";
	setAttr ".t" -type "double3" 7.3349472623841985 -2.9198742324872597 -1.2776071890486995 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780567 -90.654913453094636 ;
	setAttr ".ds" 2;
createNode joint -n "biped:thigh_l_ik_ctrl_dst" -p "biped:thigh_l_ik_ctrl_offset";
	rename -uid "016A3A37-4BB9-0ECD-B045-CE8FD8A92C0E";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 1.7763568394002505e-15 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:thigh_l_ik_ctrl" -p "biped:thigh_l_ik_ctrl_dst";
	rename -uid "1B771CFD-4759-816D-4D17-81A9AAA0BF8D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape5" -p "biped:thigh_l_ik_ctrl";
	rename -uid "CA6BDB81-41B2-1C60-0635-5099F5CDC764";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		4.180654345341015 4.1806543453410026 4.1806543453409954
		4.180654345341015 4.1806543453410026 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 -4.180654345340999
		4.180654345341015 -4.1806543453409954 -4.180654345340999
		4.180654345341015 4.1806543453410026 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 4.1806543453409954
		4.180654345341015 4.1806543453410026 4.1806543453409954
		4.180654345341015 -4.1806543453409954 4.1806543453409954
		4.180654345341015 -4.1806543453409954 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 4.1806543453409954
		4.180654345341015 -4.1806543453409954 4.1806543453409954
		-4.1806543453409857 -4.1806543453410026 4.1806543453409954
		-4.1806543453409857 4.1806543453409954 4.1806543453409954
		;
createNode joint -n "biped:leg_l_ik_eff_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "FA7644DB-463A-1A7F-286A-589DA91163E1";
	setAttr ".t" -type "double3" 6.43160087966774 -81.946787836977308 -1.814206836790047 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999956 1.0000000000000004 ;
	setAttr ".jo" -type "double3" 3.6327813493608196e-05 -49.77388099652449 -90.654939984075611 ;
	setAttr ".ds" 2;
createNode joint -n "biped:leg_l_ik_eff_ctrl_dst" -p "biped:leg_l_ik_eff_ctrl_offset";
	rename -uid "EC032993-44A3-22A2-7797-24825907DFD6";
	setAttr ".ds" 2;
createNode transform -n "biped:leg_l_ik_eff_ctrl" -p "biped:leg_l_ik_eff_ctrl_dst";
	rename -uid "29780540-49DC-52F3-00B0-6BA548632A67";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr -k on ".stretch";
	setAttr -av -k on ".fk";
createNode joint -n "biped:foot_l_ik_ctrl_offset" -p "biped:leg_l_ik_eff_ctrl";
	rename -uid "45DC713C-4466-155C-BA89-CBB6DDA2B05D";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 -1.7763568394002505e-15 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.999999999999998 0.99999999999999933 1.0000000000000002 ;
	setAttr ".ds" 2;
createNode joint -n "biped:foot_l_ik_ctrl_dst" -p "biped:foot_l_ik_ctrl_offset";
	rename -uid "F56DE3E4-4F18-6445-CC3B-1CB62AC3E413";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:foot_l_ik_ctrl" -p "biped:foot_l_ik_ctrl_dst";
	rename -uid "C8AB1CB5-42AF-8C0D-452C-DAB2CDE740A4";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 0 -1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 0 -1.7763568394002505e-15 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape7" -p "biped:foot_l_ik_ctrl";
	rename -uid "45892C14-4628-16B5-4F50-68934BC776B7";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		4.180654345341015 4.1806543453410026 4.1806543453409954
		4.180654345341015 4.1806543453410026 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 -4.180654345340999
		4.180654345341015 -4.1806543453409954 -4.180654345340999
		4.180654345341015 4.1806543453410026 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 -4.180654345340999
		-4.1806543453409857 4.1806543453409954 4.1806543453409954
		4.180654345341015 4.1806543453410026 4.1806543453409954
		4.180654345341015 -4.1806543453409954 4.1806543453409954
		4.180654345341015 -4.1806543453409954 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 -4.180654345340999
		-4.1806543453409857 -4.1806543453410026 4.1806543453409954
		4.180654345341015 -4.1806543453409954 4.1806543453409954
		-4.1806543453409857 -4.1806543453410026 4.1806543453409954
		-4.1806543453409857 4.1806543453409954 4.1806543453409954
		;
createNode joint -n "biped:heel_l_ctrl_offset" -p "biped:foot_l_ik_ctrl";
	rename -uid "CFDA8381-40AB-AD3E-131A-FD9DEBF9476C";
	setAttr ".t" -type "double3" 0.14691662081908419 0.10977909325660917 -11.610463904351533 ;
	setAttr ".s" -type "double3" 0.99999999999998523 1.0000000000000007 1.0000000000000093 ;
	setAttr ".jo" -type "double3" 0 -40.215402977121705 -0.00040035465413423512 ;
	setAttr ".ds" 2;
createNode joint -n "biped:heel_l_ctrl_dst" -p "biped:heel_l_ctrl_offset";
	rename -uid "F09AE9B8-43E2-8C8A-674F-D6B42A79A4DB";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:heel_l_ctrl" -p "biped:heel_l_ctrl_dst";
	rename -uid "ACF820BE-4D41-AEC0-3A2E-0F9438CEAF45";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 0 8.8817841970012523e-16 0 ;
createNode joint -n "biped:toe_l_ctrl_offset" -p "biped:heel_l_ctrl";
	rename -uid "9D30146C-487C-B9B9-DEAF-E29509376BCA";
	setAttr ".t" -type "double3" 29.772860315852494 -0.10962022719562547 -0.00078001808421523933 ;
	setAttr ".s" -type "double3" 0.99999999999997391 1.0000000000000024 1.000000000000018 ;
	setAttr ".jo" -type "double3" 0.00025849413710146555 0.00027532035439818009 0.00030572105636984066 ;
	setAttr ".ds" 2;
createNode joint -n "biped:toe_l_ctrl_dst" -p "biped:toe_l_ctrl_offset";
	rename -uid "C2DE73C9-4DC7-49D5-AD13-4C97F6EAE2A7";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:toe_l_ctrl" -p "biped:toe_l_ctrl_dst";
	rename -uid "8770E4D9-44DA-39B2-BCE1-DA877AC3DFA9";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 0 4.4408920985006262e-16 ;
createNode joint -n "biped:ball_l_ctrl_offset" -p "biped:toe_l_ctrl";
	rename -uid "90C74E7D-4D39-55D9-E0DD-0F9F66763D91";
	setAttr ".t" -type "double3" -11.789769565427102 3.5527136788005009e-15 9.7699626167013776e-15 ;
	setAttr ".s" -type "double3" 0.99999999999998523 1.0000000000000007 1.0000000000000093 ;
	setAttr ".ds" 2;
createNode joint -n "biped:ball_l_ctrl_dst" -p "biped:ball_l_ctrl_offset";
	rename -uid "C3E44176-4F26-0434-58C1-12BD13CA9DF5";
	setAttr ".t" -type "double3" -5.3290705182007514e-15 1.7763568394002505e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:ball_l_ctrl" -p "biped:ball_l_ctrl_dst";
	rename -uid "CF3159C6-45E8-7130-F142-758EF53E1833";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -8.8817841970012523e-16 0 ;
createNode transform -n "biped:leg_l_ik_eff" -p "biped:ball_l_ctrl";
	rename -uid "72380A53-4CEE-387E-2BBC-18B1343AFFA1";
	setAttr ".t" -type "double3" -10.598875132952301 -7.6791906167272828e-12 8.9615418171948935 ;
	setAttr ".r" -type "double3" 0 40.215127656077676 0 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999944 1.0000000000000002 ;
createNode locator -n "biped:leg_l_ik_effShape" -p "biped:leg_l_ik_eff";
	rename -uid "545B2F73-4987-865E-41AA-BDAA13927D5E";
	setAttr -k off ".v";
createNode nurbsCurve -n "curveShape8" -p "biped:leg_l_ik_eff_ctrl";
	rename -uid "8B4D0000-41DC-2B09-9A26-B697590C2664";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		1.2602293005228606 8.6541193831844616 8.6541193831844492
		1.2602293005228606 8.6541193831844616 -8.6541193831844598
		-1.2602293005228435 8.6541193831844456 -8.6541193831844598
		-1.2602293005228435 -8.6541193831844616 -8.6541193831844598
		1.2602293005228606 -8.6541193831844456 -8.6541193831844598
		1.2602293005228606 8.6541193831844616 -8.6541193831844598
		-1.2602293005228435 8.6541193831844456 -8.6541193831844598
		-1.2602293005228435 8.6541193831844456 8.6541193831844492
		1.2602293005228606 8.6541193831844616 8.6541193831844492
		1.2602293005228606 -8.6541193831844456 8.6541193831844492
		1.2602293005228606 -8.6541193831844456 -8.6541193831844598
		-1.2602293005228435 -8.6541193831844616 -8.6541193831844598
		-1.2602293005228435 -8.6541193831844616 8.6541193831844492
		1.2602293005228606 -8.6541193831844456 8.6541193831844492
		-1.2602293005228435 -8.6541193831844616 8.6541193831844492
		-1.2602293005228435 8.6541193831844456 8.6541193831844492
		;
createNode joint -n "biped:leg_l_ik_pv_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "203C6201-470B-F11D-5DA8-C58051FB2310";
	setAttr ".t" -type "double3" 6.8462472833032066 -45.669612669345533 79.685668968466032 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 2.3503706980285619e-05 3.4660915712333664 -90.654910826745009 ;
	setAttr ".ds" 2;
createNode joint -n "biped:leg_l_ik_pv_ctrl_dst" -p "biped:leg_l_ik_pv_ctrl_offset";
	rename -uid "2FEF188F-4819-E677-2278-459CEEF0C4A0";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 1.7763568394002505e-15 1.4210854715202004e-14 ;
	setAttr ".ds" 2;
createNode transform -n "biped:leg_l_ik_pv_ctrl" -p "biped:leg_l_ik_pv_ctrl_dst";
	rename -uid "74C8A253-4776-28F1-FBE7-078A3E575D43";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr -k on ".lock";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape9" -p "biped:leg_l_ik_pv_ctrl";
	rename -uid "A2FD58F3-4E0A-90E0-2DD6-E9891D51501F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 16 0 no 3
		17 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
		17
		2.0179123361935254 5.4951250619039982 8.0716493447741016
		-2.0179123361935254 5.4951250619039982 8.0716493447741016
		0 2 0
		2.0179123361935254 5.4951250619039982 8.0716493447741016
		4.0358246723870508 1.9999999999999996 8.0716493447741016
		0 2 0
		2.0179123361935254 -1.4951250619039953 8.0716493447741016
		4.0358246723870508 1.9999999999999996 8.0716493447741016
		0 2 0
		-2.0179123361935254 -1.4951290977286691 8.0716493447741033
		2.0179123361935254 -1.4951250619039953 8.0716493447741016
		0 2 0
		-4.0358246723870508 1.9999993589092484 8.0716493447741016
		-2.0179123361935254 -1.4951290977286691 8.0716493447741033
		0 2 0
		-2.0179123361935254 5.4951250619039982 8.0716493447741016
		-4.0358246723870508 1.9999993589092484 8.0716493447741016
		;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "E24A95A7-482B-67AC-87EC-2EBEBEA9BB5A";
	setAttr -s 93 ".lnk";
	setAttr -s 93 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "9FAC5167-4537-15FB-DC87-A2900D6058E8";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 1 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "95026034-424A-9CFE-87E3-799B287073B0";
createNode displayLayerManager -n "layerManager";
	rename -uid "25EADDE3-47AB-E572-DECD-45A73204EF78";
createNode displayLayer -n "defaultLayer";
	rename -uid "AF409AE3-40CF-3118-8B49-AAA24FD4BFB9";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "62C2AB35-443C-44B4-A109-22BB41A2C888";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "4197B749-4702-C1E1-462F-1981A6667ADD";
	setAttr ".g" yes;
createNode reference -n "bipedRN";
	rename -uid "87D6185C-444E-8561-234D-65B1DD2CA24C";
	setAttr -s 43 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"bipedRN"
		"bipedRN" 0
		"bipedRN" 48
		0 "|bipedRNfosterParent1|biped:leg_l_ik_pv_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:leg_l_ik_eff_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:thigh_l_ik_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:thigh_l_fk_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:thigh_r" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[1]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[2]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[3]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[4]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[5]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[6]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[7]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.scaleX" 
		"bipedRN.placeHolderList[8]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.scaleY" 
		"bipedRN.placeHolderList[9]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.scaleZ" 
		"bipedRN.placeHolderList[10]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.translateX" 
		"bipedRN.placeHolderList[11]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.translateY" 
		"bipedRN.placeHolderList[12]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.translateZ" 
		"bipedRN.placeHolderList[13]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.rotateX" 
		"bipedRN.placeHolderList[14]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.rotateY" 
		"bipedRN.placeHolderList[15]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.rotateZ" 
		"bipedRN.placeHolderList[16]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.scaleX" 
		"bipedRN.placeHolderList[17]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.scaleY" 
		"bipedRN.placeHolderList[18]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.scaleZ" 
		"bipedRN.placeHolderList[19]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.translateX" 
		"bipedRN.placeHolderList[20]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.translateY" 
		"bipedRN.placeHolderList[21]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.translateZ" 
		"bipedRN.placeHolderList[22]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.rotateX" 
		"bipedRN.placeHolderList[23]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.rotateY" 
		"bipedRN.placeHolderList[24]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.rotateZ" 
		"bipedRN.placeHolderList[25]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.scaleX" 
		"bipedRN.placeHolderList[26]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.scaleY" 
		"bipedRN.placeHolderList[27]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.scaleZ" 
		"bipedRN.placeHolderList[28]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.translateX" 
		"bipedRN.placeHolderList[29]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.translateY" 
		"bipedRN.placeHolderList[30]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.translateZ" 
		"bipedRN.placeHolderList[31]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.rotateX" 
		"bipedRN.placeHolderList[32]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.rotateY" 
		"bipedRN.placeHolderList[33]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.rotateZ" 
		"bipedRN.placeHolderList[34]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.scaleX" 
		"bipedRN.placeHolderList[35]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.scaleY" 
		"bipedRN.placeHolderList[36]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.scaleZ" 
		"bipedRN.placeHolderList[37]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.translateX" 
		"bipedRN.placeHolderList[38]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.translateY" 
		"bipedRN.placeHolderList[39]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.translateZ" 
		"bipedRN.placeHolderList[40]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.rotateX" 
		"bipedRN.placeHolderList[41]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.rotateY" 
		"bipedRN.placeHolderList[42]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.rotateZ" 
		"bipedRN.placeHolderList[43]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "C7E219DE-4102-D136-9553-2F9BA571B4FD";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n"
		+ "            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n"
		+ "            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n"
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 935\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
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
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 935\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 935\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "ABB02F30-4683-33A1-88B7-47B553649727";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "2FD6589B-4FE9-F4BC-6031-5EA2B5A8E611";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "73183026-4807-44AA-B22B-C7A85AD75AF8";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "F49F4E38-4D60-1B0A-8845-9A8BA54EA095";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "9C101F5E-40AC-05C1-2928-D1BE1DA32FB3";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode multMatrix -n "biped:thigh_l_fk_ctrl_matrixSum";
	rename -uid "3566C0CE-4595-B3D1-584B-70A29E75C337";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:calf_l_fk_ctrl_matrixSum";
	rename -uid "594EE831-4352-CB1A-EDCA-F89775573BD2";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:foot_l_fk_ctrl_matrixSum";
	rename -uid "BDC5F4D2-4F5D-05AD-6DB1-659BFE8205BC";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:ball_l_fk_ctrl_matrixSum";
	rename -uid "5B409567-4033-BB75-2748-13B486C7F589";
	setAttr -s 3 ".i";
createNode composeMatrix -n "biped:lowerbody_composeScaleMatrix_cm";
	rename -uid "08C565ED-485E-F010-7321-DC98E9ED947F";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "2D77D14A-4411-7FF9-675B-B6B2885F262C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:thigh_l_fk_ctrl_constrainR_mm";
	rename -uid "8125AC9C-4678-ECE6-49EE-00AF4ABAEFD3";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" -0.01141509084065943 0.99993467397446245 0.00058607566513212313 0
		 -0.99861751264517451 -0.011430126133079333 0.051307072172818442 0 0.051310419404487398 4.0946668488478977e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:thigh_l_fk_ctrl_constrainR_dm";
	rename -uid "F5FD07D2-4F91-81D6-E2AE-44AC68BC531C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "84BE891B-4190-C935-3636-47BCF3C68B3C";
createNode composeMatrix -n "biped:thigh_l_fk_composeScaleMatrix_cm";
	rename -uid "14189CFF-4AFD-2550-68B7-EAB45A043128";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "D55DBF4F-4B45-B985-A61E-6CAAEE844B3D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:calf_l_fk_ctrl_constrainR_mm";
	rename -uid "CED8B6B4-4BFC-0ACC-0272-E996C0329EF3";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.9937537993695793 0 0.1115947410881271 0 0 1 0 0
		 -0.1115947410881271 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "biped:calf_l_fk_ctrl_constrainR_dm";
	rename -uid "54D9B9D7-45F0-509A-20D3-99898B4F70FF";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "9638F7B1-40FF-6634-3301-AE9CF170AA67";
createNode composeMatrix -n "biped:calf_l_fk_composeScaleMatrix_cm";
	rename -uid "716BD213-4BAD-9EC1-5063-5785F832BDA1";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "E399496F-4B98-5CE7-8CFB-1BA3BE4BE01F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:foot_l_fk_ctrl_constrainR_mm";
	rename -uid "3E55B99C-4500-7041-FA74-B4B91D125E9F";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.59846482020520597 0 -0.80114908661044515 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520597 0 0 0 0 1;
createNode decomposeMatrix -n "biped:foot_l_fk_ctrl_constrainR_dm";
	rename -uid "625F0DB7-48DD-D4B7-8294-279111786B8A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "F3FBB5E5-42AB-AC7D-D2AC-BE8CE4AE9AD3";
createNode composeMatrix -n "biped:foot_l_fk_composeScaleMatrix_cm";
	rename -uid "7A2416B1-46F3-32C4-CC17-A6BC33F9D404";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "607E509A-4381-23F2-352A-B99126759463";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:ball_l_fk_ctrl_constrainR_mm";
	rename -uid "DA79B0C6-48D0-D770-4D61-85A6CE1FAE82";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.76362558349493004 0 -0.64565932830868911 0 0 1 0 0
		 0.64565932830868911 0 0.76362558349492982 0 0 0 0 1;
createNode decomposeMatrix -n "biped:ball_l_fk_ctrl_constrainR_dm";
	rename -uid "7F6FB1C4-4206-D9E8-C838-06BE31B61914";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "4C421E32-4C51-07EC-8803-7C808A616B52";
createNode multMatrix -n "biped:thigh_l_ik_ctrl_matrixSum";
	rename -uid "FC0825B0-4165-1B30-7A1E-CE809FA91468";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:calf_l_ik_ctrl_matrixSum";
	rename -uid "A67C522F-4E29-2978-7FCD-0A80B63B7C4B";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:leg_l_ik_eff_ctrl_matrixSum";
	rename -uid "3F0E0845-417E-C06F-DCDA-8F8FB9BD0B8B";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:foot_l_ik_ctrl_matrixSum";
	rename -uid "6160A712-4AC0-D9D7-0799-0EBEEE9277DE";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:leg_l_ik_pv_ctrl_matrixSum";
	rename -uid "E073BF27-4DE7-4BE1-1ACB-7180DA8DA8C3";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:heel_l_ctrl_matrixSum";
	rename -uid "6CFB7622-4676-6E29-4975-7BBB23E9E1A3";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:toe_l_ctrl_matrixSum";
	rename -uid "B29DA516-4AD5-8B3F-221C-2AB6416744E9";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:ball_l_ctrl_matrixSum";
	rename -uid "D10B7890-4A3E-E677-4DF3-A0BC68FF8556";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "90573F70-499E-BA59-98D2-23A2F4BC5DFD";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "3719EF6D-4964-A9B7-C512-C8BA47606F79";
createNode multMatrix -n "multMatrix1";
	rename -uid "C8CF46DA-46E5-8383-AEE8-0699796E0B69";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.76362558349492882 0 -0.64565932830868789 0 0 0.99999999999999944 0 0
		 0.64565932830868911 0 0.76362558349493037 0 -10.598875132952301 -7.6791906167272828e-12 8.9615418171948935 1;
createNode mue_ikTwoBone -n "mue_ikTwoBone1";
	rename -uid "787D10A9-416C-99FE-209B-3A8E9868FC2A";
	setAttr ".uv" 1;
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "BB1C403F-4B3C-90C1-20DB-418D973D95C4";
createNode math_Multiply -n "len_up";
	rename -uid "F51372BF-45EA-33B1-FD93-B79A924550F7";
	setAttr ".input2" 38.016924972778646;
createNode math_Multiply -n "len_low";
	rename -uid "F4C46400-4B70-DAA9-A455-83AAAEC89ED4";
	setAttr ".input2" 41.140485276070883;
createNode composeMatrix -n "composeMatrix1";
	rename -uid "CB4D8D1F-4987-3202-D4A5-959CAE53475A";
createNode multMatrix -n "multMatrix2";
	rename -uid "68D7ECEE-40B0-A4E2-3D3D-2A937CC66BDC";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" -0.01141509084065943 0.99993467397446245 0.00058607566513212313 0
		 -0.99861751264517451 -0.011430126133079333 0.051307072172818442 0 0.051310419404487398 4.0946668488478977e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "A2570A79-4492-3DD7-E7AA-C5AEC9743A64";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "436D1FD9-4ABD-B285-FAC5-CA9732E8F581";
createNode multMatrix -n "multMatrix3";
	rename -uid "697D769E-482D-3658-594A-ADA663BE0FF1";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.9937537993695793 0 0.1115947410881271 0 0 1 0 0
		 -0.1115947410881271 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "A741B1EF-48D8-59D2-A701-73B6FA8DBF82";
createNode multMatrix -n "multMatrix4";
	rename -uid "0735F25F-4FA2-9D3D-4A45-2B80DE09C3B5";
	setAttr -s 5 ".i";
	setAttr ".i[5]" -type "matrix" 0.59846482020520597 0 -0.80114908661044515 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520597 0 0 0 0 1;
createNode composeMatrix -n "composeMatrix3";
	rename -uid "E806F783-4B61-186A-70B2-B1982101ADAB";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "4C95C79A-486B-37C8-B474-E3A17C63690D";
createNode multMatrix -n "multMatrix5";
	rename -uid "7373B2A4-4F85-009C-3CBD-24B1BB9515E9";
	setAttr -s 8 ".i";
	setAttr ".i[7]" -type "matrix" 0.76362558349493004 0 -0.64565932830868911 0 0 1 0 0
		 0.64565932830868911 0 0.76362558349492982 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "EFCAD622-4D3A-F845-38BD-69A5E990CBB1";
createNode multMatrix -n "biped:thigh_l_ik_ctrl_constrainT_mm";
	rename -uid "71BB93DB-42F4-7490-A929-4CBE56903B92";
createNode decomposeMatrix -n "biped:thigh_l_ik_ctrl_constrainT_dm";
	rename -uid "CA0B68EC-4AEA-A956-6A6F-9B921F69438F";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode distanceBetween -n "distanceBetween1";
	rename -uid "1616E640-4C03-F554-C0EB-D5B496512AA3";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "3A7F8566-4584-85A2-AC8F-D68E3356D973";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 79.15741 1 1 ;
createNode condition -n "condition1";
	rename -uid "AF20D436-4053-47E7-1566-E9B7EFF2B5D5";
	setAttr ".op" 2;
	setAttr ".st" 79.15740966796875;
createNode mue_choiceTransform -n "mue_choiceTransform1";
	rename -uid "A734927A-4D0A-B17B-EC41-F088CD7D57E6";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "DD8A49EB-47B4-7211-EA35-A6AE83F28ACE";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "DB5F7F70-421E-AE59-393F-4E9ED949BBDB";
createNode distanceBetween -n "distanceBetween2";
	rename -uid "EA18A535-40F5-C01A-C814-0E926B2AFDF6";
createNode distanceBetween -n "distanceBetween3";
	rename -uid "AC90C3FA-40EA-526D-D430-CC949356E5D3";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "13618DD8-42FD-6C67-5451-4F8627885161";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 38.016926 41.140484 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform2";
	rename -uid "C6E69A35-4766-DEA9-0DDC-0980F66B64C8";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform3";
	rename -uid "3EF4A67D-48F0-CCC0-FB6B-10A306956022";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform4";
	rename -uid "2E696C6B-4E08-8CA8-75C7-57B3CBEBC9AF";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform5";
	rename -uid "6B6A9D9A-4F45-4F52-58B3-768A9C3F3D90";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform6";
	rename -uid "1A12A8A0-4CE3-6E81-B12C-D382B52CF7E4";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform7";
	rename -uid "745E77A8-4AAD-EB95-726D-FDA517E547B6";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse1";
	rename -uid "C80FC146-4403-78E9-426A-8E83538B26F3";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "9636463C-46B5-263A-CB2F-74A4C7D1C2D9";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" -483.33331412739307 -299.99998807907156 ;
	setAttr ".tgi[0].vh" -type "double2" 483.33331412739307 298.80951193590062 ;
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
	setAttr -s 93 ".st";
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
	setAttr -s 52 ".dsm";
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
connectAttr "bipedRN.phl[1]" "biped:thigh_l_fk_ctrl_offset.is";
connectAttr "bipedRN.phl[2]" "biped:lowerbody_composeScaleMatrix_cm.is";
connectAttr "bipedRN.phl[3]" "multiplyDivide1.i1";
connectAttr "bipedRN.phl[4]" "biped:thigh_l_ik_ctrl_offset.is";
connectAttr "bipedRN.phl[5]" "biped:leg_l_ik_eff_ctrl_offset.is";
connectAttr "bipedRN.phl[6]" "biped:leg_l_ik_pv_ctrl_offset.is";
connectAttr "bipedRN.phl[7]" "biped:thigh_r.is";
connectAttr "mue_choiceTransform4.osx" "bipedRN.phl[8]";
connectAttr "mue_choiceTransform4.osy" "bipedRN.phl[9]";
connectAttr "mue_choiceTransform4.osz" "bipedRN.phl[10]";
connectAttr "mue_choiceTransform4.otx" "bipedRN.phl[11]";
connectAttr "mue_choiceTransform4.oty" "bipedRN.phl[12]";
connectAttr "mue_choiceTransform4.otz" "bipedRN.phl[13]";
connectAttr "mue_choiceTransform4.orx" "bipedRN.phl[14]";
connectAttr "mue_choiceTransform4.ory" "bipedRN.phl[15]";
connectAttr "mue_choiceTransform4.orz" "bipedRN.phl[16]";
connectAttr "mue_choiceTransform5.osx" "bipedRN.phl[17]";
connectAttr "mue_choiceTransform5.osy" "bipedRN.phl[18]";
connectAttr "mue_choiceTransform5.osz" "bipedRN.phl[19]";
connectAttr "mue_choiceTransform5.otx" "bipedRN.phl[20]";
connectAttr "mue_choiceTransform5.oty" "bipedRN.phl[21]";
connectAttr "mue_choiceTransform5.otz" "bipedRN.phl[22]";
connectAttr "mue_choiceTransform5.orx" "bipedRN.phl[23]";
connectAttr "mue_choiceTransform5.ory" "bipedRN.phl[24]";
connectAttr "mue_choiceTransform5.orz" "bipedRN.phl[25]";
connectAttr "mue_choiceTransform6.osx" "bipedRN.phl[26]";
connectAttr "mue_choiceTransform6.osy" "bipedRN.phl[27]";
connectAttr "mue_choiceTransform6.osz" "bipedRN.phl[28]";
connectAttr "mue_choiceTransform6.otx" "bipedRN.phl[29]";
connectAttr "mue_choiceTransform6.oty" "bipedRN.phl[30]";
connectAttr "mue_choiceTransform6.otz" "bipedRN.phl[31]";
connectAttr "mue_choiceTransform6.orx" "bipedRN.phl[32]";
connectAttr "mue_choiceTransform6.ory" "bipedRN.phl[33]";
connectAttr "mue_choiceTransform6.orz" "bipedRN.phl[34]";
connectAttr "mue_choiceTransform7.osx" "bipedRN.phl[35]";
connectAttr "mue_choiceTransform7.osy" "bipedRN.phl[36]";
connectAttr "mue_choiceTransform7.osz" "bipedRN.phl[37]";
connectAttr "mue_choiceTransform7.otx" "bipedRN.phl[38]";
connectAttr "mue_choiceTransform7.oty" "bipedRN.phl[39]";
connectAttr "mue_choiceTransform7.otz" "bipedRN.phl[40]";
connectAttr "mue_choiceTransform7.orx" "bipedRN.phl[41]";
connectAttr "mue_choiceTransform7.ory" "bipedRN.phl[42]";
connectAttr "mue_choiceTransform7.orz" "bipedRN.phl[43]";
connectAttr "multiplyDivide1.ox" "biped:thigh_l_fk.sx";
connectAttr "multiplyDivide1.oy" "biped:thigh_l_fk.sy";
connectAttr "multiplyDivide1.oz" "biped:thigh_l_fk.sz";
connectAttr "decomposeMatrix1.otx" "biped:thigh_l_fk.tx";
connectAttr "decomposeMatrix1.oty" "biped:thigh_l_fk.ty";
connectAttr "decomposeMatrix1.otz" "biped:thigh_l_fk.tz";
connectAttr "biped:thigh_l_fk_ctrl_constrainR_dm.orx" "biped:thigh_l_fk.rx";
connectAttr "biped:thigh_l_fk_ctrl_constrainR_dm.ory" "biped:thigh_l_fk.ry";
connectAttr "biped:thigh_l_fk_ctrl_constrainR_dm.orz" "biped:thigh_l_fk.rz";
connectAttr "biped:thigh_l_fk.s" "biped:calf_l_fk.is";
connectAttr "multiplyDivide2.ox" "biped:calf_l_fk.sx";
connectAttr "multiplyDivide2.oy" "biped:calf_l_fk.sy";
connectAttr "multiplyDivide2.oz" "biped:calf_l_fk.sz";
connectAttr "biped:calf_l_fk_ctrl_constrainR_dm.orx" "biped:calf_l_fk.rx";
connectAttr "biped:calf_l_fk_ctrl_constrainR_dm.ory" "biped:calf_l_fk.ry";
connectAttr "biped:calf_l_fk_ctrl_constrainR_dm.orz" "biped:calf_l_fk.rz";
connectAttr "decomposeMatrix2.otx" "biped:calf_l_fk.tx";
connectAttr "decomposeMatrix2.oty" "biped:calf_l_fk.ty";
connectAttr "decomposeMatrix2.otz" "biped:calf_l_fk.tz";
connectAttr "biped:calf_l_fk.s" "biped:foot_l_fk.is";
connectAttr "multiplyDivide3.ox" "biped:foot_l_fk.sx";
connectAttr "multiplyDivide3.oy" "biped:foot_l_fk.sy";
connectAttr "multiplyDivide3.oz" "biped:foot_l_fk.sz";
connectAttr "biped:foot_l_fk_ctrl_constrainR_dm.orx" "biped:foot_l_fk.rx";
connectAttr "biped:foot_l_fk_ctrl_constrainR_dm.ory" "biped:foot_l_fk.ry";
connectAttr "biped:foot_l_fk_ctrl_constrainR_dm.orz" "biped:foot_l_fk.rz";
connectAttr "decomposeMatrix3.otx" "biped:foot_l_fk.tx";
connectAttr "decomposeMatrix3.oty" "biped:foot_l_fk.ty";
connectAttr "decomposeMatrix3.otz" "biped:foot_l_fk.tz";
connectAttr "biped:foot_l_fk.s" "biped:ball_l_fk.is";
connectAttr "multiplyDivide4.ox" "biped:ball_l_fk.sx";
connectAttr "multiplyDivide4.oy" "biped:ball_l_fk.sy";
connectAttr "multiplyDivide4.oz" "biped:ball_l_fk.sz";
connectAttr "biped:ball_l_fk_ctrl_constrainR_dm.orx" "biped:ball_l_fk.rx";
connectAttr "biped:ball_l_fk_ctrl_constrainR_dm.ory" "biped:ball_l_fk.ry";
connectAttr "biped:ball_l_fk_ctrl_constrainR_dm.orz" "biped:ball_l_fk.rz";
connectAttr "decomposeMatrix4.otx" "biped:ball_l_fk.tx";
connectAttr "decomposeMatrix4.oty" "biped:ball_l_fk.ty";
connectAttr "decomposeMatrix4.otz" "biped:ball_l_fk.tz";
connectAttr "biped:foot_l_fk.s" "biped:ball_l_fk_ctrl_offset.is";
connectAttr "biped:ball_l_fk_ctrl_offset.s" "biped:ball_l_fk_ctrl_dst.is";
connectAttr "biped:ball_l_fk_ctrl_matrixSum.o" "biped:ball_l_fk_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:ball_l_fk_ctrl.fk";
connectAttr "biped:calf_l_fk.s" "biped:foot_l_fk_ctrl_offset.is";
connectAttr "biped:foot_l_fk_ctrl_offset.s" "biped:foot_l_fk_ctrl_dst.is";
connectAttr "biped:foot_l_fk_ctrl_matrixSum.o" "biped:foot_l_fk_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:foot_l_fk_ctrl.fk";
connectAttr "biped:thigh_l_fk.s" "biped:calf_l_fk_ctrl_offset.is";
connectAttr "biped:calf_l_fk_ctrl_offset.s" "biped:calf_l_fk_ctrl_dst.is";
connectAttr "biped:calf_l_fk_ctrl_matrixSum.o" "biped:calf_l_fk_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:calf_l_fk_ctrl.fk";
connectAttr "mue_choiceTransform2.osx" "biped:thigh_l_ik.sx";
connectAttr "biped:thigh_l_ik_ctrl_constrainT_dm.otx" "biped:thigh_l_ik.tx";
connectAttr "biped:thigh_l_ik_ctrl_constrainT_dm.oty" "biped:thigh_l_ik.ty";
connectAttr "biped:thigh_l_ik_ctrl_constrainT_dm.otz" "biped:thigh_l_ik.tz";
connectAttr "decomposeMatrix8.orx" "biped:thigh_l_ik.rx";
connectAttr "decomposeMatrix8.ory" "biped:thigh_l_ik.ry";
connectAttr "decomposeMatrix8.orz" "biped:thigh_l_ik.rz";
connectAttr "biped:thigh_l_ik.s" "biped:calf_l_ik.is";
connectAttr "mue_choiceTransform3.osx" "biped:calf_l_ik.sx";
connectAttr "decomposeMatrix9.orx" "biped:calf_l_ik.rx";
connectAttr "decomposeMatrix9.ory" "biped:calf_l_ik.ry";
connectAttr "decomposeMatrix9.orz" "biped:calf_l_ik.rz";
connectAttr "biped:calf_l_ik.s" "biped:foot_l_ik.is";
connectAttr "decomposeMatrix10.orx" "biped:foot_l_ik.rx";
connectAttr "decomposeMatrix10.ory" "biped:foot_l_ik.ry";
connectAttr "decomposeMatrix10.orz" "biped:foot_l_ik.rz";
connectAttr "biped:foot_l_ik.s" "biped:ball_l_ik.is";
connectAttr "decomposeMatrix11.orx" "biped:ball_l_ik.rx";
connectAttr "decomposeMatrix11.ory" "biped:ball_l_ik.ry";
connectAttr "decomposeMatrix11.orz" "biped:ball_l_ik.rz";
connectAttr "biped:thigh_l_ik.s" "biped:calf_l_ik_ctrl_offset.is";
connectAttr "biped:calf_l_ik_ctrl_offset.s" "biped:calf_l_ik_ctrl_dst.is";
connectAttr "biped:calf_l_ik_ctrl_matrixSum.o" "biped:calf_l_ik_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:calf_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "biped:calf_l_ik_ctrl.v";
connectAttr "biped:thigh_r.s" "biped:calf_r.is";
connectAttr "biped:calf_r.s" "biped:calf_twist_r.is";
connectAttr "biped:calf_r.s" "biped:foot_r.is";
connectAttr "biped:foot_r.s" "biped:ball_r.is";
connectAttr "biped:ball_r.s" "biped:toe_r.is";
connectAttr "biped:foot_r.s" "biped:heel_r.is";
connectAttr "biped:thigh_l_fk_ctrl_offset.s" "biped:thigh_l_fk_ctrl_dst.is";
connectAttr "biped:thigh_l_fk_ctrl_matrixSum.o" "biped:thigh_l_fk_ctrl.matrixSum"
		;
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:thigh_l_fk_ctrl.v";
connectAttr "biped:thigh_l_ik_ctrl_offset.s" "biped:thigh_l_ik_ctrl_dst.is";
connectAttr "biped:thigh_l_ik_ctrl_matrixSum.o" "biped:thigh_l_ik_ctrl.matrixSum"
		;
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:thigh_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "biped:thigh_l_ik_ctrl.v";
connectAttr "biped:leg_l_ik_eff_ctrl_offset.s" "biped:leg_l_ik_eff_ctrl_dst.is";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:leg_l_ik_eff_ctrl.fk";
connectAttr "biped:leg_l_ik_eff_ctrl_matrixSum.o" "biped:leg_l_ik_eff_ctrl.matrixSum"
		;
connectAttr "reverse1.ox" "biped:leg_l_ik_eff_ctrl.v";
connectAttr "biped:foot_l_ik_ctrl_offset.s" "biped:foot_l_ik_ctrl_dst.is";
connectAttr "biped:foot_l_ik_ctrl_matrixSum.o" "biped:foot_l_ik_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:foot_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "biped:foot_l_ik_ctrl.v";
connectAttr "biped:heel_l_ctrl_offset.s" "biped:heel_l_ctrl_dst.is";
connectAttr "biped:heel_l_ctrl_matrixSum.o" "biped:heel_l_ctrl.matrixSum";
connectAttr "biped:toe_l_ctrl_offset.s" "biped:toe_l_ctrl_dst.is";
connectAttr "biped:toe_l_ctrl_matrixSum.o" "biped:toe_l_ctrl.matrixSum";
connectAttr "biped:ball_l_ctrl_offset.s" "biped:ball_l_ctrl_dst.is";
connectAttr "biped:ball_l_ctrl_matrixSum.o" "biped:ball_l_ctrl.matrixSum";
connectAttr "biped:leg_l_ik_pv_ctrl_offset.s" "biped:leg_l_ik_pv_ctrl_dst.is";
connectAttr "biped:leg_l_ik_pv_ctrl_matrixSum.o" "biped:leg_l_ik_pv_ctrl.matrixSum"
		;
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:leg_l_ik_pv_ctrl.fk";
connectAttr "reverse1.ox" "biped:leg_l_ik_pv_ctrl.v";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "bipedRNfosterParent1.msg" "bipedRN.fp";
connectAttr "biped:thigh_l_fk_ctrl.m" "biped:thigh_l_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:thigh_l_fk_ctrl_dst.m" "biped:thigh_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:thigh_l_fk_ctrl_offset.m" "biped:thigh_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:calf_l_fk_ctrl.m" "biped:calf_l_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:calf_l_fk_ctrl_dst.m" "biped:calf_l_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:calf_l_fk_ctrl_offset.m" "biped:calf_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:foot_l_fk_ctrl.m" "biped:foot_l_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:foot_l_fk_ctrl_dst.m" "biped:foot_l_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:foot_l_fk_ctrl_offset.m" "biped:foot_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:ball_l_fk_ctrl.m" "biped:ball_l_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:ball_l_fk_ctrl_dst.m" "biped:ball_l_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:ball_l_fk_ctrl_offset.m" "biped:ball_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:thigh_l_fk_ctrl.s" "multiplyDivide1.i2";
connectAttr "biped:thigh_l_fk_ctrl.matrixSum" "biped:thigh_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:lowerbody_composeScaleMatrix_cm.omat" "biped:thigh_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:thigh_l_fk_ctrl_constrainR_mm.o" "biped:thigh_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:thigh_l_fk_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "biped:thigh_l_fk.s" "biped:thigh_l_fk_composeScaleMatrix_cm.is";
connectAttr "biped:thigh_l_fk.s" "multiplyDivide2.i1";
connectAttr "biped:calf_l_fk_ctrl.s" "multiplyDivide2.i2";
connectAttr "biped:calf_l_fk_ctrl.matrixSum" "biped:calf_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:thigh_l_fk_composeScaleMatrix_cm.omat" "biped:calf_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:calf_l_fk_ctrl_constrainR_mm.o" "biped:calf_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:calf_l_fk_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "biped:calf_l_fk.s" "biped:calf_l_fk_composeScaleMatrix_cm.is";
connectAttr "biped:calf_l_fk.s" "multiplyDivide3.i1";
connectAttr "biped:foot_l_fk_ctrl.s" "multiplyDivide3.i2";
connectAttr "biped:foot_l_fk_ctrl.matrixSum" "biped:foot_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:calf_l_fk_composeScaleMatrix_cm.omat" "biped:foot_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:foot_l_fk_ctrl_constrainR_mm.o" "biped:foot_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:foot_l_fk_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "biped:foot_l_fk.s" "biped:foot_l_fk_composeScaleMatrix_cm.is";
connectAttr "biped:foot_l_fk.s" "multiplyDivide4.i1";
connectAttr "biped:ball_l_fk_ctrl.s" "multiplyDivide4.i2";
connectAttr "biped:ball_l_fk_ctrl.matrixSum" "biped:ball_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:foot_l_fk_composeScaleMatrix_cm.omat" "biped:ball_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:ball_l_fk_ctrl_constrainR_mm.o" "biped:ball_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:ball_l_fk_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "biped:thigh_l_ik_ctrl.m" "biped:thigh_l_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:thigh_l_ik_ctrl_dst.m" "biped:thigh_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:thigh_l_ik_ctrl_offset.m" "biped:thigh_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:calf_l_ik_ctrl.m" "biped:calf_l_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:calf_l_ik_ctrl_dst.m" "biped:calf_l_ik_ctrl_matrixSum.i[1]";
connectAttr "biped:calf_l_ik_ctrl_offset.m" "biped:calf_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:leg_l_ik_eff_ctrl.m" "biped:leg_l_ik_eff_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:leg_l_ik_eff_ctrl_dst.m" "biped:leg_l_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:leg_l_ik_eff_ctrl_offset.m" "biped:leg_l_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:foot_l_ik_ctrl.m" "biped:foot_l_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:foot_l_ik_ctrl_dst.m" "biped:foot_l_ik_ctrl_matrixSum.i[1]";
connectAttr "biped:foot_l_ik_ctrl_offset.m" "biped:foot_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:leg_l_ik_pv_ctrl.m" "biped:leg_l_ik_pv_ctrl_matrixSum.i[0]";
connectAttr "biped:leg_l_ik_pv_ctrl_dst.m" "biped:leg_l_ik_pv_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:leg_l_ik_pv_ctrl_offset.m" "biped:leg_l_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:heel_l_ctrl.m" "biped:heel_l_ctrl_matrixSum.i[0]";
connectAttr "biped:heel_l_ctrl_dst.m" "biped:heel_l_ctrl_matrixSum.i[1]";
connectAttr "biped:heel_l_ctrl_offset.m" "biped:heel_l_ctrl_matrixSum.i[2]";
connectAttr "biped:toe_l_ctrl.m" "biped:toe_l_ctrl_matrixSum.i[0]";
connectAttr "biped:toe_l_ctrl_dst.m" "biped:toe_l_ctrl_matrixSum.i[1]";
connectAttr "biped:toe_l_ctrl_offset.m" "biped:toe_l_ctrl_matrixSum.i[2]";
connectAttr "biped:ball_l_ctrl.m" "biped:ball_l_ctrl_matrixSum.i[0]";
connectAttr "biped:ball_l_ctrl_dst.m" "biped:ball_l_ctrl_matrixSum.i[1]";
connectAttr "biped:ball_l_ctrl_offset.m" "biped:ball_l_ctrl_matrixSum.i[2]";
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "biped:leg_l_ik_pv_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "biped:ball_l_ctrl.matrixSum" "multMatrix1.i[1]";
connectAttr "biped:toe_l_ctrl.matrixSum" "multMatrix1.i[2]";
connectAttr "biped:heel_l_ctrl.matrixSum" "multMatrix1.i[3]";
connectAttr "biped:foot_l_ik_ctrl.matrixSum" "multMatrix1.i[4]";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "multMatrix1.i[5]";
connectAttr "decomposeMatrix5.ot" "mue_ikTwoBone1.tup";
connectAttr "decomposeMatrix7.ot" "mue_ikTwoBone1.teff";
connectAttr "decomposeMatrix6.ot" "mue_ikTwoBone1.tpv";
connectAttr "len_up.output" "mue_ikTwoBone1.lenup";
connectAttr "len_low.output" "mue_ikTwoBone1.lenlow";
connectAttr "multMatrix1.o" "decomposeMatrix7.imat";
connectAttr "biped:thigh_l_ik.sx" "len_up.input1";
connectAttr "biped:calf_l_ik.sx" "len_low.input1";
connectAttr "mue_ikTwoBone1.rroot" "composeMatrix1.ir";
connectAttr "composeMatrix1.omat" "multMatrix2.i[0]";
connectAttr "multMatrix2.o" "decomposeMatrix8.imat";
connectAttr "mue_ikTwoBone1.rmid" "composeMatrix2.ir";
connectAttr "composeMatrix2.omat" "multMatrix3.i[0]";
connectAttr "multMatrix3.o" "decomposeMatrix9.imat";
connectAttr "multMatrix1.o" "multMatrix4.i[0]";
connectAttr "biped:thigh_l_ik.im" "multMatrix4.i[1]";
connectAttr "biped:calf_l_ik.im" "multMatrix4.i[2]";
connectAttr "composeMatrix3.omat" "multMatrix4.i[3]";
connectAttr "biped:calf_l_ik.s" "composeMatrix3.is";
connectAttr "multMatrix4.o" "decomposeMatrix10.imat";
connectAttr "biped:toe_l_ctrl.matrixSum" "multMatrix5.i[0]";
connectAttr "biped:heel_l_ctrl.matrixSum" "multMatrix5.i[1]";
connectAttr "biped:foot_l_ik_ctrl.matrixSum" "multMatrix5.i[2]";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "multMatrix5.i[3]";
connectAttr "biped:thigh_l_ik.im" "multMatrix5.i[4]";
connectAttr "biped:calf_l_ik.im" "multMatrix5.i[5]";
connectAttr "biped:foot_l_ik.im" "multMatrix5.i[6]";
connectAttr "multMatrix5.o" "decomposeMatrix11.imat";
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "biped:thigh_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "biped:thigh_l_ik_ctrl_constrainT_mm.o" "biped:thigh_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "distanceBetween1.im1";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "distanceBetween1.im2";
connectAttr "distanceBetween1.d" "multiplyDivide5.i1x";
connectAttr "distanceBetween1.d" "condition1.ft";
connectAttr "multiplyDivide5.ox" "condition1.ctr";
connectAttr "biped:leg_l_ik_eff_ctrl.stretch" "mue_choiceTransform1.sel";
connectAttr "condition1.ocr" "mue_choiceTransform1.s[1].sx";
connectAttr "biped:thigh_l_ik_ctrl.stretchUp" "multiplyDivide6.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide6.i2x";
connectAttr "biped:calf_l_ik_ctrl.stretchLow" "multiplyDivide7.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide7.i2x";
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "distanceBetween2.im1";
connectAttr "biped:leg_l_ik_pv_ctrl.matrixSum" "distanceBetween2.im2";
connectAttr "biped:leg_l_ik_pv_ctrl.matrixSum" "distanceBetween3.im1";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "distanceBetween3.im2";
connectAttr "distanceBetween2.d" "multiplyDivide8.i1x";
connectAttr "distanceBetween3.d" "multiplyDivide8.i1y";
connectAttr "multiplyDivide6.ox" "mue_choiceTransform2.s[0].sx";
connectAttr "multiplyDivide8.ox" "mue_choiceTransform2.s[1].sx";
connectAttr "biped:leg_l_ik_pv_ctrl.lock" "mue_choiceTransform2.sel";
connectAttr "multiplyDivide7.ox" "mue_choiceTransform3.s[0].sx";
connectAttr "multiplyDivide8.oy" "mue_choiceTransform3.s[1].sx";
connectAttr "biped:leg_l_ik_pv_ctrl.lock" "mue_choiceTransform3.sel";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform4.sel";
connectAttr "biped:thigh_l_ik.t" "mue_choiceTransform4.t[0]";
connectAttr "biped:thigh_l_fk.t" "mue_choiceTransform4.t[1]";
connectAttr "biped:thigh_l_ik.r" "mue_choiceTransform4.r[0]";
connectAttr "biped:thigh_l_fk.r" "mue_choiceTransform4.r[1]";
connectAttr "biped:thigh_l_ik.s" "mue_choiceTransform4.s[0]";
connectAttr "biped:thigh_l_fk.s" "mue_choiceTransform4.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform5.sel";
connectAttr "biped:calf_l_ik.t" "mue_choiceTransform5.t[0]";
connectAttr "biped:calf_l_fk.t" "mue_choiceTransform5.t[1]";
connectAttr "biped:calf_l_ik.r" "mue_choiceTransform5.r[0]";
connectAttr "biped:calf_l_fk.r" "mue_choiceTransform5.r[1]";
connectAttr "biped:calf_l_ik.s" "mue_choiceTransform5.s[0]";
connectAttr "biped:calf_l_fk.s" "mue_choiceTransform5.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform6.sel";
connectAttr "biped:foot_l_ik.t" "mue_choiceTransform6.t[0]";
connectAttr "biped:foot_l_fk.t" "mue_choiceTransform6.t[1]";
connectAttr "biped:foot_l_ik.r" "mue_choiceTransform6.r[0]";
connectAttr "biped:foot_l_fk.r" "mue_choiceTransform6.r[1]";
connectAttr "biped:foot_l_ik.s" "mue_choiceTransform6.s[0]";
connectAttr "biped:foot_l_fk.s" "mue_choiceTransform6.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform7.sel";
connectAttr "biped:ball_l_ik.t" "mue_choiceTransform7.t[0]";
connectAttr "biped:ball_l_fk.t" "mue_choiceTransform7.t[1]";
connectAttr "biped:ball_l_ik.r" "mue_choiceTransform7.r[0]";
connectAttr "biped:ball_l_fk.r" "mue_choiceTransform7.r[1]";
connectAttr "biped:ball_l_ik.s" "mue_choiceTransform7.s[0]";
connectAttr "biped:ball_l_fk.s" "mue_choiceTransform7.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "reverse1.ix";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pCubeShape39.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape42.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape41.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape43.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape40.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape38.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape37.iog" ":initialShadingGroup.dsm" -na;
// End of biped.ma
