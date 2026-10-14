//Maya ASCII 2023 scene
//Name: biped.ma
//Last modified: Wed, Jul 01, 2026 04:06:24 PM
//Codeset: 932
file -rdi 1 -ns "biped" -rfn "bipedRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/biped.ma";
file -r -ns "biped" -dr 1 -rfn "bipedRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/biped.ma";
requires maya "2023";
requires -nodeType "math_Multiply" -nodeType "math_SubtractVector" "mayaMathNodes" "1.6.0";
requires -nodeType "decomposeRotate" -nodeType "composeRotate" "rotationDriver.py" "1.1.20160920";
requires -nodeType "mue_choiceTransform" -nodeType "mue_ikTwoBone" "mue_maya_plugins" "1.0";
requires -nodeType "wm_catmullRomSplineInterpolation" "WMNodes" "1.0";
requires -nodeType "exprespy" "exprespy" "3.0.1.20260417";
requires "stereoCamera" "10.0";
requires -nodeType "quatToEuler" -nodeType "eulerToQuat" -nodeType "axisAngleToQuat"
		 -nodeType "quatInvert" -nodeType "quatProd" "quatNodes" "1.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
requires "stereoCamera" "10.0";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "D5735BB2-48E6-4250-8360-A0AF151CC7A3";
createNode transform -s -n "persp";
	rename -uid "7BEC52D1-4687-192C-2DC1-DA808FE25D72";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -40.7866688066281 166.60596340762652 61.153577471533929 ;
	setAttr ".r" -type "double3" -41.738352729612984 -5.4000000000005235 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "CE89FF86-4B4F-C1DF-BE84-4B8107AB3775";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 34.818586884108072;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 30.747280898188858 128.27706172014396 -50.846319207727539 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "5341C820-465E-2C7B-0B67-088DA55CC496";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "1EEC5DF2-4107-1347-ABEE-61AA17AA7255";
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
	rename -uid "A2F7BACF-4B10-9E63-D06B-6B8A3B732FFD";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "477306F9-4BA9-AE12-69A4-2EBC3C94EB03";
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
	rename -uid "7A66FACD-443A-4DDD-7853-0388F321AEE8";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "71294F67-4A4D-520D-9B2A-FC8B51ED04DF";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode transform -n "root_ctrl";
	rename -uid "141DF158-4203-F4F0-A32E-7895BA974F21";
	addAttr -s false -ci true -h true -sn "ControlsRoot" -ln "ControlsRoot" -at "message";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
createNode transform -n "global_ctrl" -p "root_ctrl";
	rename -uid "B00ACE82-42EA-E741-3EB9-C79FB2C00C53";
	addAttr -s false -ci true -h true -sn "ControlsRoot" -ln "ControlsRoot" -at "message";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
createNode transform -n "local_ctrl" -p "global_ctrl";
	rename -uid "C360C44B-4BF6-6035-1A0D-05A0117A6394";
	addAttr -s false -ci true -h true -sn "ControlsRoot" -ln "ControlsRoot" -at "message";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
createNode nurbsCurve -n "curveShape1" -p "local_ctrl";
	rename -uid "841968D0-43A4-DF97-BDC3-B99607CD00A4";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 2.2360679774997898 4.2360679774997898 6.4721359549995796 8.7082039324993694
		 10.708203932499369 12.944271909999159
		7
		0 0 -34.815884067284287
		-34.815884067284287 0 -17.407942033642144
		-34.815884067284287 0 17.407942033642144
		0 0 34.815884067284287
		34.815884067284287 0 17.407942033642144
		34.815884067284287 0 -17.407942033642144
		0 0 -34.815884067284287
		;
createNode nurbsCurve -n "curveShape2" -p "global_ctrl";
	rename -uid "44ED35F5-4A37-F6D1-F53B-C0AFA3E6C609";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 2.2360679774997898 4.2360679774997898 6.4721359549995796 8.7082039324993694
		 10.708203932499369 12.944271909999159
		7
		0 0 -68.496360147771185
		-68.496360147771185 0 -34.248180073885592
		-68.496360147771185 0 34.248180073885592
		0 0 68.496360147771185
		68.496360147771185 0 34.248180073885592
		68.496360147771185 0 -34.248180073885592
		0 0 -68.496360147771185
		;
createNode nurbsCurve -n "curveShape3" -p "root_ctrl";
	rename -uid "1B58A225-41AA-5350-2F09-D788C78773C8";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 2.2360679774997898 4.2360679774997898 6.4721359549995796 8.7082039324993694
		 10.708203932499369 12.944271909999159
		7
		0 0 -5.900712206591459
		-5.900712206591459 0 -2.9503561032957295
		-5.900712206591459 0 2.9503561032957295
		0 0 5.900712206591459
		5.900712206591459 0 2.9503561032957295
		5.900712206591459 0 -2.9503561032957295
		0 0 -5.900712206591459
		;
createNode transform -n "spine_setup_grp";
	rename -uid "6F491E69-434E-F012-2AAF-01AA7802DAFE";
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
createNode transform -n "biped:spine_01_point" -p "spine_setup_grp";
	rename -uid "C7E2A84F-4B5E-DD89-05D2-A8AFBC45462B";
createNode transform -n "biped:spine_02_point" -p "spine_setup_grp";
	rename -uid "1AE0974C-4909-283C-D2F5-30AF26DE7C90";
createNode transform -n "biped:spine_03_point" -p "spine_setup_grp";
	rename -uid "725CCF78-4575-D281-70DA-A6B04FEB6C97";
createNode transform -n "biped:spine_04_point" -p "spine_setup_grp";
	rename -uid "B170A0A4-43DE-F2CB-6B5A-918A7848701D";
createNode transform -n "biped:arm_l_setup_grp";
	rename -uid "EBB37D4C-4690-1EAB-5A21-34B4A6B37DE8";
	setAttr ".t" -type "double3" 1.2690000000000277 128.27633900542227 -0.2424880168539123 ;
	setAttr ".r" -type "double3" -0.00018557490423228563 5.9280478100964693 -0.0035750536685798637 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000016 0.99999999999997902 ;
createNode joint -n "biped:upperarm_l_fk" -p "biped:arm_l_setup_grp";
	rename -uid "C8B0D0AD-4263-A77D-B530-1D9C7731B17E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0010687366966703217 -4.8032644764633119 0.0043035429590280632 ;
	setAttr ".is" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "biped:forearm_l_fk" -p "biped:upperarm_l_fk";
	rename -uid "7581439F-426D-047D-97B8-8EA17CBD83CF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.7497327303657572e-06 -3.0545350655088304 4.2525403556850997e-20 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "biped:hand_l_fk" -p "biped:forearm_l_fk";
	rename -uid "595BCD71-440F-8D1C-85FA-769DEADC0A9B";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0013123775517940369 1.9296188613996841 -0.004888141670178996 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "biped:hand_l_fk_ctrl_offset" -p "biped:forearm_l_fk";
	rename -uid "931E3FE2-476C-EFF5-7A18-A6BC9318F93C";
	setAttr ".t" -type "double3" 22.83911383452574 -1.0394984428785392e-08 1.021405182655144e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" -0.0013123775517940369 1.9296188613996856 -0.004888141670178996 ;
	setAttr ".ds" 2;
createNode joint -n "biped:hand_l_fk_ctrl_dst" -p "biped:hand_l_fk_ctrl_offset";
	rename -uid "28383113-4BB9-27A7-9D53-DE9D42F5DFD7";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:hand_l_fk_ctrl" -p "biped:hand_l_fk_ctrl_dst";
	rename -uid "D12CFB23-43C9-D7BD-EC07-13AA5FEE1879";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 0 0 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 0 0 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape15" -p "biped:hand_l_fk_ctrl";
	rename -uid "C0EBFC6B-483F-F62F-E9B1-809E6E997A05";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		8.22455971873244 6.434053020832855 0
		8.22455971873244 3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -6.4340530208328541 0
		8.2245597187324417 -3.2170265104164271 5.5720507673667674
		8.22455971873244 3.2170265104164271 5.5720507673667674
		8.22455971873244 6.434053020832855 0
		;
createNode joint -n "biped:forearm_l_fk_ctrl_offset" -p "biped:upperarm_l_fk";
	rename -uid "3340865A-46EB-EA2B-784E-EDA253B7C54C";
	setAttr ".t" -type "double3" 22.797626087634619 -6.0922897944237775e-06 -1.6452839091130045e-11 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 1.749732730365643e-06 -3.0545350655088299 5.9326734872839011e-24 ;
	setAttr ".ds" 2;
createNode joint -n "biped:forearm_l_fk_ctrl_dst" -p "biped:forearm_l_fk_ctrl_offset";
	rename -uid "C764BE18-4842-5A90-E60B-3BB22DFE8CA2";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:forearm_l_fk_ctrl" -p "biped:forearm_l_fk_ctrl_dst";
	rename -uid "DE62ED8E-45A2-8B42-A9BA-E08DDBDFD5BE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 0 -4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 0 -4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape14" -p "biped:forearm_l_fk_ctrl";
	rename -uid "B93076BD-4CED-C3CF-9354-1BBC26E1D044";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		8.22455971873244 6.434053020832855 0
		8.22455971873244 3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -6.4340530208328541 0
		8.2245597187324417 -3.2170265104164271 5.5720507673667674
		8.22455971873244 3.2170265104164271 5.5720507673667674
		8.22455971873244 6.434053020832855 0
		;
createNode joint -n "biped:upperarm_l_ik" -p "biped:arm_l_setup_grp";
	rename -uid "AD8B4379-4816-3D61-714D-40BCF4990DC5";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0010687366966703217 -4.8032644764633119 0.0043035429590280632 ;
	setAttr ".is" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "biped:forearm_l_ik" -p "biped:upperarm_l_ik";
	rename -uid "D2210F0C-47AC-6D73-6505-64A0DB821AC5";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".t" -type "double3" 22.797626087634626 -6.0922897375803586e-06 -1.6452728068827582e-11 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.7497327303657572e-06 -3.0545350655088304 4.2525403556850997e-20 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "biped:hand_l_ik" -p "biped:forearm_l_ik";
	rename -uid "B2318866-427D-EA5C-1F3C-87ACE715FBD6";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 22.839113834525737 -1.0394984428785392e-08 1.021405182655144e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0013123775517940369 1.9296188613996841 -0.004888141670178996 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "biped:forearm_l_ik_ctrl_offset" -p "biped:upperarm_l_ik";
	rename -uid "211632D5-4282-AB4A-3543-079F385B6AD5";
	setAttr ".t" -type "double3" 22.797626087634619 -6.0922897944237775e-06 -1.6452839091130045e-11 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 1.749732730365643e-06 -3.0545350655088299 5.9326734872839011e-24 ;
	setAttr ".ds" 2;
createNode joint -n "biped:forearm_l_ik_ctrl_dst" -p "biped:forearm_l_ik_ctrl_offset";
	rename -uid "809B1494-4974-897B-2DAC-5FBE62855637";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:forearm_l_ik_ctrl" -p "biped:forearm_l_ik_ctrl_dst";
	rename -uid "AC13ECD5-4081-8616-2817-7E914B695A09";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 0 -4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 0 -4.4408920985006262e-16 ;
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape17" -p "biped:forearm_l_ik_ctrl";
	rename -uid "FA391F21-4708-2128-5F2B-7DB6EA599B77";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		;
createNode transform -n "transform1";
	rename -uid "39B051CB-470B-4353-D0FD-FBB4BDC98C42";
createNode transform -n "biped:leg_l_setup_grp";
	rename -uid "F832463B-46C8-EF30-86E1-A18DBB573630";
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
createNode joint -n "biped:thigh_l_fk" -p "biped:leg_l_setup_grp";
	rename -uid "BB13ED7C-4FCC-5939-B4F6-C794A3C00132";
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
	rename -uid "7354E04C-4B8F-15D5-DCDA-3C815B5FB36D";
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
	rename -uid "73055C36-4E6B-7B5A-0C9F-27B19E360F20";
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
	rename -uid "BACB25D0-40CD-65BE-AC05-0DB9AAE886F6";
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
	rename -uid "2CA41AC0-4EE9-D2DE-CBC7-E88FA7E21E64";
	setAttr ".t" -type "double3" 13.879675278090925 0 -3.1974423109204508e-14 ;
	setAttr ".s" -type "double3" 0.99999999999998601 1.0000000000000016 1.0000000000000102 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077655 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:ball_l_fk_ctrl_dst" -p "biped:ball_l_fk_ctrl_offset";
	rename -uid "D4EC78A1-4A34-E4D2-277D-EC8F833C4DCD";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 0 1.3322676295501878e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:ball_l_fk_ctrl" -p "biped:ball_l_fk_ctrl_dst";
	rename -uid "1B05B9B3-49B3-2AA4-E8A4-4F89627C671D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape24" -p "biped:ball_l_fk_ctrl";
	rename -uid "75B8F00E-4D86-DDDC-B689-A4B12FD6B70C";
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
	rename -uid "A45CE358-4F82-545B-B357-BBA9E7D8CBAA";
	setAttr ".t" -type "double3" 41.140485276070869 -3.2862601528904634e-14 1.4854784069484595e-13 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999978 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763829 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:foot_l_fk_ctrl_dst" -p "biped:foot_l_fk_ctrl_offset";
	rename -uid "31BBCDC0-4D3E-0F92-67BE-01B36BF0F3FA";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:foot_l_fk_ctrl" -p "biped:foot_l_fk_ctrl_dst";
	rename -uid "B2F8AC54-425E-924D-2355-64A0602C9343";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape23" -p "biped:foot_l_fk_ctrl";
	rename -uid "78331D57-4A65-82CB-B0BC-27BF58068E69";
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
	rename -uid "26C803C1-45EA-B0CD-4DCF-0D96398EBA47";
	setAttr ".t" -type "double3" 38.016924972778675 4.9737991503207013e-14 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119614 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:calf_l_fk_ctrl_dst" -p "biped:calf_l_fk_ctrl_offset";
	rename -uid "ECD4AB27-46BD-F66C-F837-C8ABCE74303B";
	setAttr ".t" -type "double3" -3.5527136788005009e-14 0 -6.6613381477509392e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:calf_l_fk_ctrl" -p "biped:calf_l_fk_ctrl_dst";
	rename -uid "07E9BFC3-4CDC-7DC4-19F3-A8B2410181E0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -8.8817841970012523e-16 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -8.8817841970012523e-16 2.2204460492503131e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape22" -p "biped:calf_l_fk_ctrl";
	rename -uid "7932951C-47C7-F0D0-D836-F7B6A7E8FCD0";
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
	rename -uid "5432EFD9-431C-4345-20B8-48AF85AA5DCD";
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
	rename -uid "6D2E742A-46C4-EE4C-0273-68B1DCAD3CA7";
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
	rename -uid "9635A09A-4409-0929-09F2-698E9E55B40C";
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
	rename -uid "D54E3B6B-4119-1F32-614E-43B8CAB55052";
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
	rename -uid "9DFDB4C2-4951-872A-0BEF-4C874464084A";
	setAttr ".t" -type "double3" 38.016924972778675 4.9737991503207013e-14 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119614 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:calf_l_ik_ctrl_dst" -p "biped:calf_l_ik_ctrl_offset";
	rename -uid "997FBF84-492E-CA75-4057-4597EA6713BB";
	setAttr ".t" -type "double3" -3.5527136788005009e-14 0 -6.6613381477509392e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:calf_l_ik_ctrl" -p "biped:calf_l_ik_ctrl_dst";
	rename -uid "90413E62-44E5-A680-60F5-88813EA69717";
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
createNode nurbsCurve -n "curveShape26" -p "biped:calf_l_ik_ctrl";
	rename -uid "5DC9F1EC-4EF1-B4CE-ACF1-18BAD563A0C0";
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
createNode transform -n "biped:leg_r_setup_grp";
	rename -uid "1407A36C-4EA3-14DA-4B75-3A9E95F927A8";
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
createNode joint -n "biped:thigh_r_fk" -p "biped:leg_r_setup_grp";
	rename -uid "0BDB0F0D-4883-40C4-AE0E-948859A67136";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -2.3491657213596061e-05 -2.9411620027780567 -89.345086546905364 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "biped:calf_r_fk" -p "biped:thigh_r_fk";
	rename -uid "6AA1EDD3-491F-BFC8-A0D4-A88608B4E0D4";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 3.4765451605283951e-18 6.4072535740119614 4.1839106925323084e-18 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "biped:foot_r_fk" -p "biped:calf_r_fk";
	rename -uid "57A335F2-49BB-617E-9025-A09524FD545F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr -k on ".ro";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -2.6137344284916573e-17 -53.239972567763836 -1.408132317758071e-16 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "biped:ball_r_fk" -p "biped:foot_r_fk";
	rename -uid "A69CA295-41C7-F3F3-C08B-B9B0F2193239";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 7.7559637082831446e-17 -40.215127656077655 1.7190943016018964e-16 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "biped:ball_r_fk_ctrl_offset" -p "biped:foot_r_fk";
	rename -uid "D34DBF52-4157-5675-5C64-30AC63A954AF";
	setAttr ".t" -type "double3" 13.879653886639538 1.3184865572668514e-06 3.3343845885269729e-05 ;
	setAttr ".s" -type "double3" 0.99999999999998612 1.0000000000000013 1.0000000000000104 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077641 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:ball_r_fk_ctrl_dst" -p "biped:ball_r_fk_ctrl_offset";
	rename -uid "928E6DFA-417A-9103-9748-EA85E61CCF71";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 -8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:ball_r_fk_ctrl" -p "biped:ball_r_fk_ctrl_dst";
	rename -uid "C1A50AAE-4A1C-ADA3-B412-9FA592ADFE0F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 0 -4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 0 -4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape33" -p "biped:ball_r_fk_ctrl";
	rename -uid "3F80777C-463F-1154-C318-81A1A0070BC8";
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
createNode joint -n "biped:foot_r_fk_ctrl_offset" -p "biped:calf_r_fk";
	rename -uid "81424665-4E64-1950-0A94-04BC4386A817";
	setAttr ".t" -type "double3" 41.140538445996107 -3.4163152662358698e-07 6.2385130628062058e-06 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999978 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763829 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:foot_r_fk_ctrl_dst" -p "biped:foot_r_fk_ctrl_offset";
	rename -uid "68BDB152-4396-A9B0-FCD2-A28EDB569116";
	setAttr ".t" -type "double3" -5.3290705182007514e-15 8.8817841970012523e-16 8.8817841970012523e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:foot_r_fk_ctrl" -p "biped:foot_r_fk_ctrl_dst";
	rename -uid "82050E55-4842-36C0-228C-7E92ECB92984";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 0 -1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 0 -1.7763568394002505e-15 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape32" -p "biped:foot_r_fk_ctrl";
	rename -uid "8550ECC4-4799-29AB-8E1C-A6B371ACB489";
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
createNode joint -n "biped:calf_r_fk_ctrl_offset" -p "biped:thigh_r_fk";
	rename -uid "11256200-4950-2954-8B00-FE80201798A0";
	setAttr ".t" -type "double3" 38.016957738064619 2.9711673237287073e-06 -5.0526771682157801e-06 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119658 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:calf_r_fk_ctrl_dst" -p "biped:calf_r_fk_ctrl_offset";
	rename -uid "FE7E558D-47EE-CD4C-4729-AAB2CCF38206";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 8.8817841970012523e-16 -1.5543122344752192e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:calf_r_fk_ctrl" -p "biped:calf_r_fk_ctrl_dst";
	rename -uid "8E528AE3-4085-0219-7EE2-7AA2FA182A9B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape31" -p "biped:calf_r_fk_ctrl";
	rename -uid "835EBB96-4998-0EC9-7251-C2A7563996D2";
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
createNode joint -n "biped:thigh_r_ik" -p "biped:leg_r_setup_grp";
	rename -uid "CF0EE6A0-45EC-594E-A3AA-B29AF6B139E8";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -2.3491657213596061e-05 -2.9411620027780567 -89.345086546905364 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "biped:calf_r_ik" -p "biped:thigh_r_ik";
	rename -uid "D353B7E6-40F2-8450-5660-39A1D1B5C7D1";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 38.016957738064605 2.9711673255050641e-06 -5.0526771699921369e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 3.4765451605283951e-18 6.4072535740119614 4.1839106925323084e-18 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "biped:foot_r_ik" -p "biped:calf_r_ik";
	rename -uid "CEAFDF78-4291-2C75-9F30-12A8057BE08F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 41.140538445996093 -3.416315275117654e-07 6.2385130616959827e-06 ;
	setAttr -k on ".ro";
	setAttr ".s" -type "double3" 0.99999999999999845 0.99999999999999967 1.0000000000000004 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -2.6137344284916573e-17 -53.239972567763836 -1.408132317758071e-16 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "biped:ball_r_ik" -p "biped:foot_r_ik";
	rename -uid "450943B3-4CA4-C5E5-15E9-5FA4AA98148D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.879653886639531 1.3184865554904945e-06 3.3343845883493373e-05 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 7.7559637082831446e-17 -40.215127656077655 1.7190943016018964e-16 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "biped:calf_r_ik_ctrl_offset" -p "biped:thigh_r_ik";
	rename -uid "EF496BCE-40B2-D791-A6A6-B99B3D0712AA";
	setAttr ".t" -type "double3" 38.016957738064619 2.9711673237287073e-06 -5.0526771682157801e-06 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119658 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:calf_r_ik_ctrl_dst" -p "biped:calf_r_ik_ctrl_offset";
	rename -uid "6C1BACB5-4514-5D15-3D1E-1BAD19344ABF";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 8.8817841970012523e-16 -1.5543122344752192e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:calf_r_ik_ctrl" -p "biped:calf_r_ik_ctrl_dst";
	rename -uid "4DC0AFF6-4E8E-009F-8D3C-758209401385";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape35" -p "biped:calf_r_ik_ctrl";
	rename -uid "03E4198D-4030-1946-ABE2-34A10F126399";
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
createNode transform -n "biped:arm_r_setup_grp";
	rename -uid "479B0718-4829-378F-4A91-6F8FF02C293F";
	setAttr ".t" -type "double3" -1.269 128.276 -0.24248799999998161 ;
	setAttr ".r" -type "double3" 0.00018557490423382682 174.0719521899035 0.0035750536685154833 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000016 0.99999999999997902 ;
createNode joint -n "biped:upperarm_r_fk" -p "biped:arm_r_setup_grp";
	rename -uid "8389D8E3-4BD1-B006-C1FC-CAAEC950867E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0010687366966747503 4.803264476463343 0.0043035429589184035 ;
	setAttr ".is" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "biped:forearm_r_fk" -p "biped:upperarm_r_fk";
	rename -uid "B2F0A7EC-427F-B714-D7F7-938EC1B30055";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -1.7497327308756733e-06 3.0545350655088273 -1.5855900469054446e-18 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "biped:hand_r_fk" -p "biped:forearm_r_fk";
	rename -uid "23E9FCF4-4121-A205-18B1-5BB02BD62DEC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0013123775517720842 -1.9296188613996856 -0.0048881416701248744 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "biped:hand_r_fk_ctrl_offset" -p "biped:forearm_r_fk";
	rename -uid "6BAB3137-4E8A-F82A-B411-41B0694E8878";
	setAttr ".t" -type "double3" 22.839152812323334 -0.00026250227057289521 2.1470119881961125e-06 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999967 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0.0013123775517282106 -1.9296188613996805 -0.0048881416701204786 ;
	setAttr ".ds" 2;
createNode joint -n "biped:hand_r_fk_ctrl_dst" -p "biped:hand_r_fk_ctrl_offset";
	rename -uid "E45DB5FA-40CF-8942-F16A-B384DDF8770A";
	setAttr ".t" -type "double3" 0 2.8421709430404007e-14 -4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:hand_r_fk_ctrl" -p "biped:hand_r_fk_ctrl_dst";
	rename -uid "F20DAABF-4651-FDB1-9CCA-67B95C54B056";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 0 -2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 0 0 -2.2204460492503131e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape41" -p "biped:hand_r_fk_ctrl";
	rename -uid "DBD843B9-47F5-6209-473D-04A76A14960D";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		8.22455971873244 6.434053020832855 0
		8.22455971873244 3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -6.4340530208328541 0
		8.2245597187324417 -3.2170265104164271 5.5720507673667674
		8.22455971873244 3.2170265104164271 5.5720507673667674
		8.22455971873244 6.434053020832855 0
		;
createNode joint -n "biped:forearm_r_fk_ctrl_offset" -p "biped:upperarm_r_fk";
	rename -uid "3B75C0A7-4E15-73EF-AE1B-5EBB1F6D2A7F";
	setAttr ".t" -type "double3" 22.797632736613608 -0.00029030465549340079 -1.5223146837550772e-06 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.99999999999999967 ;
	setAttr ".jo" -type "double3" -1.7497327264818943e-06 3.0545350655088161 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:forearm_r_fk_ctrl_dst" -p "biped:forearm_r_fk_ctrl_offset";
	rename -uid "94235508-499D-86FE-5034-5EBD72069DFB";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:forearm_r_fk_ctrl" -p "biped:forearm_r_fk_ctrl_dst";
	rename -uid "9E26C03B-41F8-2437-F688-309054B5016E";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape40" -p "biped:forearm_r_fk_ctrl";
	rename -uid "BECD9762-4ADE-020C-23F5-67AE6367597B";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		8.22455971873244 6.434053020832855 0
		8.22455971873244 3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -6.4340530208328541 0
		8.2245597187324417 -3.2170265104164271 5.5720507673667674
		8.22455971873244 3.2170265104164271 5.5720507673667674
		8.22455971873244 6.434053020832855 0
		;
createNode joint -n "biped:upperarm_r_ik" -p "biped:arm_r_setup_grp";
	rename -uid "69C21CA6-44E0-4EA5-5B29-C3BA2FCE3EA6";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0010687366966747503 4.803264476463343 0.0043035429589184035 ;
	setAttr ".is" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "biped:forearm_r_ik" -p "biped:upperarm_r_ik";
	rename -uid "11455DAA-4200-DB2C-EBB8-C6A77555E803";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".t" -type "double3" 22.797632736613611 -0.00029030465549340079 -1.5223146835330326e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -1.7497327308756733e-06 3.0545350655088273 -1.5855900469054446e-18 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "biped:hand_r_ik" -p "biped:forearm_r_ik";
	rename -uid "F9A0A4EB-48AF-B094-410E-D89FA0F5E732";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 22.839152812323331 -0.00026250227057289521 2.1470119873079341e-06 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0013123775517720842 -1.9296188613996856 -0.0048881416701248744 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "biped:forearm_r_ik_ctrl_offset" -p "biped:upperarm_r_ik";
	rename -uid "8753C957-4EA6-CD16-520C-A294A3252BC6";
	setAttr ".t" -type "double3" 22.797632736613608 -0.00029030465549340079 -1.5223146837550772e-06 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.99999999999999967 ;
	setAttr ".jo" -type "double3" -1.7497327264818943e-06 3.0545350655088161 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:forearm_r_ik_ctrl_dst" -p "biped:forearm_r_ik_ctrl_offset";
	rename -uid "BB5B39FF-40AD-75CB-F182-F392EEC61B7E";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:forearm_r_ik_ctrl" -p "biped:forearm_r_ik_ctrl_dst";
	rename -uid "B872CBFA-4C4B-B478-05C1-1E8276193EDD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape43" -p "biped:forearm_r_ik_ctrl";
	rename -uid "4F9ABD0D-4E91-DD54-D9BA-37A4CF55BA33";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		;
createNode transform -n "transform2";
	rename -uid "FD8BA28C-4E80-27F4-BC1D-39B34C216773";
createNode fosterParent -n "bipedRNfosterParent1";
	rename -uid "7F326C15-41AF-457A-651E-44B737E780DA";
createNode joint -n "biped:pelvis_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "6F940B3D-422A-50E8-B990-55A511019C7B";
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
	setAttr ".ds" 2;
createNode joint -n "biped:pelvis_ctrl_dst" -p "biped:pelvis_ctrl_offset";
	rename -uid "C2005836-4499-6A15-79D9-10ABD9763BD1";
	setAttr ".ds" 2;
createNode transform -n "biped:pelvis_ctrl" -p "biped:pelvis_ctrl_dst";
	rename -uid "30EFD1B8-4532-1216-A6E0-06974DDAC2CF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
createNode nurbsCurve -n "curveShape4" -p "biped:pelvis_ctrl";
	rename -uid "F9666020-40CE-408A-102F-D8879BE51C9E";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		30.216605332302322 -5.6075520273423791 30.216605332302187
		30.216605332302322 -5.6075520273423791 -30.216605332302141
		-30.216605332302031 -5.6075520273423791 -30.216605332302141
		-30.216605332302031 -8.8507815023993466 -30.216605332302141
		30.216605332302322 -8.8507815023993466 -30.216605332302141
		30.216605332302322 -5.6075520273423791 -30.216605332302141
		-30.216605332302031 -5.6075520273423791 -30.216605332302141
		-30.216605332302031 -5.6075520273423791 30.216605332302187
		30.216605332302322 -5.6075520273423791 30.216605332302187
		30.216605332302322 -8.8507815023993466 30.216605332302187
		30.216605332302322 -8.8507815023993466 -30.216605332302141
		-30.216605332302031 -8.8507815023993466 -30.216605332302141
		-30.216605332302031 -8.8507815023993466 30.216605332302187
		30.216605332302322 -8.8507815023993466 30.216605332302187
		-30.216605332302031 -8.8507815023993466 30.216605332302187
		-30.216605332302031 -5.6075520273423791 30.216605332302187
		;
createNode joint -n "biped:spine_01_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "720B5E71-4E7B-A156-E3CC-8F805B67E577";
	setAttr ".t" -type "double3" 2.2698651918628319e-14 0 -2.3092638912203256e-14 ;
	setAttr ".jo" -type "double3" 0 0.611 90 ;
	setAttr ".ds" 2;
createNode joint -n "biped:spine_01_ctrl_dst" -p "biped:spine_01_ctrl_offset";
	rename -uid "0CB5FD4F-4A61-6478-AA25-6EB55D87706F";
	setAttr ".ds" 2;
createNode transform -n "biped:spine_01_ctrl" -p "biped:spine_01_ctrl_dst";
	rename -uid "84501715-42B3-DB96-593B-9FA325FCB1AC";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "rootTwist" -ln "rootTwist" -at "float";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr -k on ".rootTwist";
createNode nurbsCurve -n "curveShape5" -p "biped:spine_01_ctrl";
	rename -uid "5966C233-4BBC-2E2E-CBE1-0D8EBB08F25C";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		1.3285646331566903 20.951627126549077 12.08729749986952
		1.3285646331566903 20.951627126549077 -12.087297499869504
		-1.4094487602894197 20.951627126549077 -12.087297499869504
		-1.4094487602894197 -20.951627126550516 -12.087297499869504
		1.3285646331566903 -20.951627126550516 -12.087297499869504
		1.3285646331566903 20.951627126549077 -12.087297499869504
		-1.4094487602894197 20.951627126549077 -12.087297499869504
		-1.4094487602894197 20.951627126549077 12.08729749986952
		1.3285646331566903 20.951627126549077 12.08729749986952
		1.3285646331566903 -20.951627126550516 12.08729749986952
		1.3285646331566903 -20.951627126550516 -12.087297499869504
		-1.4094487602894197 -20.951627126550516 -12.087297499869504
		-1.4094487602894197 -20.951627126550516 12.08729749986952
		1.3285646331566903 -20.951627126550516 12.08729749986952
		-1.4094487602894197 -20.951627126550516 12.08729749986952
		-1.4094487602894197 20.951627126549077 12.08729749986952
		;
createNode joint -n "biped:spine_02_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "1ECD17AF-4E36-D23E-B921-179DB8AEAA0D";
	setAttr ".t" -type "double3" 2.3420967128348669e-14 2.9179574781278035 -0.031118166471349573 ;
	setAttr ".s" -type "double3" 1 1 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0 -10.587000000000003 90 ;
	setAttr ".ds" 2;
createNode joint -n "biped:spine_02_ctrl_dst" -p "biped:spine_02_ctrl_offset";
	rename -uid "CFA01C30-4F3E-E35E-B0D2-E1AF0B1EA272";
	setAttr ".t" -type "double3" 0 -3.1554436208840472e-30 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:spine_02_ctrl" -p "biped:spine_02_ctrl_dst";
	rename -uid "C294A286-4931-3DFF-BE27-B396F87E4DFF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".rp" -type "double3" -1.4210854715202004e-14 -3.1554436208840472e-30 0 ;
	setAttr ".sp" -type "double3" -1.4210854715202004e-14 -3.1554436208840472e-30 0 ;
createNode nurbsCurve -n "curveShape6" -p "biped:spine_02_ctrl";
	rename -uid "DC78E508-4524-0DD1-F775-AD92A6B38CE7";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		7.7796110351016194 20.951627126549077 11.542407699597327
		3.9923241412893247 20.951627126549077 -12.224495262418889
		1.3160350301262087 20.951627126549077 -11.542407699597312
		1.3160350301262087 -20.951627126550516 -11.542407699597312
		3.9923241412893247 -20.951627126550516 -12.224495262418889
		3.9923241412893247 20.951627126549077 -12.224495262418889
		1.3160350301262087 20.951627126549077 -11.542407699597312
		5.103321923938517 20.951627126549077 12.224495262418918
		7.7796110351016194 20.951627126549077 11.542407699597327
		7.7796110351016194 -20.951627126550516 11.542407699597327
		3.9923241412893247 -20.951627126550516 -12.224495262418889
		1.3160350301262087 -20.951627126550516 -11.542407699597312
		5.103321923938517 -20.951627126550516 12.224495262418918
		7.7796110351016194 -20.951627126550516 11.542407699597327
		5.103321923938517 -20.951627126550516 12.224495262418918
		5.103321923938517 20.951627126549077 12.224495262418918
		;
createNode joint -n "biped:spine_03_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "DE6D986A-4843-8384-7222-CC96196F24C1";
	setAttr ".t" -type "double3" 2.5322806874555565e-14 12.467762330678994 1.7538366593985932 ;
	setAttr ".jo" -type "double3" 0 -0.61200000000000099 90 ;
	setAttr ".ds" 2;
createNode joint -n "biped:spine_03_ctrl_dst" -p "biped:spine_03_ctrl_offset";
	rename -uid "F7D503A9-4A21-1EA9-CB22-1ABF74AB69D7";
	setAttr ".t" -type "double3" 0 6.3108872417680944e-30 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:spine_03_ctrl" -p "biped:spine_03_ctrl_dst";
	rename -uid "14DD374C-4E7C-5862-10C4-379664151A44";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
createNode nurbsCurve -n "curveShape7" -p "biped:spine_03_ctrl";
	rename -uid "EFF9332B-4ACA-B5D9-0550-7A8F24FAE800";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		3.5963594633474671 20.951627126549077 12.08729749986952
		3.5963594633474671 20.951627126549077 -12.087297499869504
		0.85834606990135665 20.951627126549077 -12.087297499869504
		0.85834606990135665 -20.951627126550516 -12.087297499869504
		3.5963594633474671 -20.951627126550516 -12.087297499869504
		3.5963594633474671 20.951627126549077 -12.087297499869504
		0.85834606990135665 20.951627126549077 -12.087297499869504
		0.85834606990135665 20.951627126549077 12.08729749986952
		3.5963594633474671 20.951627126549077 12.08729749986952
		3.5963594633474671 -20.951627126550516 12.08729749986952
		3.5963594633474671 -20.951627126550516 -12.087297499869504
		0.85834606990135665 -20.951627126550516 -12.087297499869504
		0.85834606990135665 -20.951627126550516 12.08729749986952
		3.5963594633474671 -20.951627126550516 12.08729749986952
		0.85834606990135665 -20.951627126550516 12.08729749986952
		0.85834606990135665 20.951627126549077 12.08729749986952
		;
createNode joint -n "biped:spine_04_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "A54A5B19-46ED-368F-F7BB-EF8EB39B9D28";
	setAttr ".t" -type "double3" 2.738683103938064e-14 20.985768314763703 1.844824476848911 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".jo" -type "double3" 0 19.208000000000016 90 ;
	setAttr ".ds" 2;
createNode joint -n "biped:spine_04_ctrl_dst" -p "biped:spine_04_ctrl_offset";
	rename -uid "5AC63363-4685-F49D-40F3-488497F956A1";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 -3.1554436208840472e-30 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:spine_04_ctrl" -p "biped:spine_04_ctrl_dst";
	rename -uid "60B78049-4714-00D6-30C6-77A401853BA0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "endTwist" -ln "endTwist" -at "float";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".rp" -type "double3" -2.8421709430404007e-14 3.1554436208840472e-30 0 ;
	setAttr ".sp" -type "double3" -2.8421709430404007e-14 3.1554436208840472e-30 0 ;
	setAttr -k on ".endTwist";
createNode nurbsCurve -n "curveShape8" -p "biped:spine_04_ctrl";
	rename -uid "33475FBB-4901-00F6-41CA-789D6937E6C4";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		0.20644220734491725 20.951627126549077 12.200933641917317
		8.1278749868141364 20.951627126549077 -10.638986369364632
		5.5410268143089452 20.951627126549077 -11.536167440886368
		5.5410268143089452 -20.951627126550516 -11.536167440886368
		8.1278749868141364 -20.951627126550516 -10.638986369364632
		8.1278749868141364 20.951627126549077 -10.638986369364632
		5.5410268143089452 20.951627126549077 -11.536167440886368
		-2.3804059651602625 20.951627126549077 11.303752570395575
		0.20644220734491725 20.951627126549077 12.200933641917317
		0.20644220734491725 -20.951627126550516 12.200933641917317
		8.1278749868141364 -20.951627126550516 -10.638986369364632
		5.5410268143089452 -20.951627126550516 -11.536167440886368
		-2.3804059651602625 -20.951627126550516 11.303752570395575
		0.20644220734491725 -20.951627126550516 12.200933641917317
		-2.3804059651602625 -20.951627126550516 11.303752570395575
		-2.3804059651602625 20.951627126549077 11.303752570395575
		;
createNode joint -n "biped:thigh_r" -p "bipedRNfosterParent1";
	rename -uid "69ED607E-4300-102F-FE6D-1EACEAA3199D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -2.3491657213596061e-05 -2.9411620027780558 -89.345086546905364 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "biped:calf_r" -p "biped:thigh_r";
	rename -uid "62459B75-463B-6DDB-E467-30839590229D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119587 0 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "biped:calf_twist_r" -p "biped:calf_r";
	rename -uid "DF8BB893-4235-B8ED-6DA6-8E9326255320";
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
	rename -uid "1E472BDB-4EA4-E0A9-086C-908C27253BBE";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 8.8817841970012523e-16 -9.9920072216264089e-16 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 8.8817841970012523e-16 -9.9920072216264089e-16 ;
createNode mesh -n "pCubeShape39" -p "pCube39";
	rename -uid "037C2F2E-4B99-92DE-1F40-809BBDFBFDF5";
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
	rename -uid "5D915591-4176-C10D-DC37-398FED4C3043";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr -k on ".ro";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763836 0 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "biped:ball_r" -p "biped:foot_r";
	rename -uid "A779CDF7-4799-5191-E32F-8A846B4FBBFF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077641 0 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "biped:toe_r" -p "biped:ball_r";
	rename -uid "3E9D8787-452B-53A0-B1D9-27AD21027461";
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
	rename -uid "4710FAA9-4854-6BB6-2D3C-0285B0CC0634";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 -8.8817841970012523e-16 ;
createNode mesh -n "pCubeShape42" -p "pCube42";
	rename -uid "4C41EA11-4594-C4D9-A82F-8A8DB4AB983B";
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
	rename -uid "A95A47A0-4944-2227-EA45-9A89373F4A05";
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 3.1086244689504383e-15 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 3.1086244689504383e-15 ;
createNode mesh -n "pCubeShape41" -p "pCube41";
	rename -uid "3D1795F6-4DAB-82D0-D875-AD9ED77EFAE1";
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
	rename -uid "824D9CA2-4D66-26F1-2C9C-03858D9B926C";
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
	rename -uid "44E10CEF-41F7-103A-9357-47927E2CA5BE";
	setAttr ".rp" -type "double3" -2.6645352591003757e-15 -2.6645352591003757e-15 6.2172489379008766e-15 ;
	setAttr ".sp" -type "double3" -2.6645352591003757e-15 -2.6645352591003757e-15 6.2172489379008766e-15 ;
createNode mesh -n "pCubeShape43" -p "pCube43";
	rename -uid "795FDB28-47C1-4C97-3A8F-9D9E4536DD29";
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
	rename -uid "360594D1-4FB2-D74B-9B0B-928F98E6330F";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 1.4210854715202004e-14 ;
createNode mesh -n "pCubeShape40" -p "pCube40";
	rename -uid "7B4B6704-4B42-4405-A9B6-C8A0F0FD068A";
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
	rename -uid "A30DC864-4B7B-186F-44D2-90B09008C731";
	setAttr ".rp" -type "double3" -4.2632564145606011e-14 3.5527136788005009e-15 -4.6629367034256575e-15 ;
	setAttr ".sp" -type "double3" -4.2632564145606011e-14 3.5527136788005009e-15 -4.6629367034256575e-15 ;
createNode mesh -n "pCubeShape38" -p "pCube38";
	rename -uid "6EDF2361-413D-469F-CA6A-7B9F8032BC1E";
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
	rename -uid "B3CB016F-40E1-7834-FAD6-6892A528FD11";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -3.5527136788005009e-15 1.7763568394002505e-15 ;
createNode mesh -n "pCubeShape37" -p "pCube37";
	rename -uid "3CAD9A07-4BEA-7295-33AB-E48AC7E33236";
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
	rename -uid "2CD19912-49C1-F3D4-1549-24870EAF1612";
	setAttr ".t" -type "double3" 7.3349472623841985 -2.9198742324872597 -1.2776071890486995 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780567 -90.654913453094636 ;
	setAttr ".ds" 2;
createNode joint -n "biped:thigh_l_fk_ctrl_dst" -p "biped:thigh_l_fk_ctrl_offset";
	rename -uid "3C86DCC0-4F7B-E8BE-7AEB-5F94C20B7E04";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 1.7763568394002505e-15 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:thigh_l_fk_ctrl" -p "biped:thigh_l_fk_ctrl_dst";
	rename -uid "17A8E27F-4438-DFE3-0531-0B96659A333B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape21" -p "biped:thigh_l_fk_ctrl";
	rename -uid "A0DD62D3-4B2F-846A-4291-B888CAA8F050";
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
	rename -uid "C395696E-4869-DCC7-B141-FAB86BA0564B";
	setAttr ".t" -type "double3" 7.3349472623841985 -2.9198742324872597 -1.2776071890486995 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780567 -90.654913453094636 ;
	setAttr ".ds" 2;
createNode joint -n "biped:thigh_l_ik_ctrl_dst" -p "biped:thigh_l_ik_ctrl_offset";
	rename -uid "2EF9AE72-4862-F291-9C2F-0CA084709E19";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 1.7763568394002505e-15 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:thigh_l_ik_ctrl" -p "biped:thigh_l_ik_ctrl_dst";
	rename -uid "C82B587F-4624-EA6A-4A70-7A8D78CD58C6";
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
createNode nurbsCurve -n "curveShape25" -p "biped:thigh_l_ik_ctrl";
	rename -uid "D07CD645-4DBC-2657-52A9-7791CE0145EA";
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
	rename -uid "69E4EC47-4DF6-52F8-6D56-D38C2C040C1F";
	setAttr ".t" -type "double3" 6.43160087966774 -81.946787836977308 -1.814206836790047 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999956 1.0000000000000004 ;
	setAttr ".jo" -type "double3" 3.6327813493608196e-05 -49.77388099652449 -90.654939984075611 ;
	setAttr ".ds" 2;
createNode joint -n "biped:leg_l_ik_eff_ctrl_dst" -p "biped:leg_l_ik_eff_ctrl_offset";
	rename -uid "6F9FAF0C-458B-DCB0-BCE4-E29BF6E0D71C";
	setAttr ".ds" 2;
createNode transform -n "biped:leg_l_ik_eff_ctrl" -p "biped:leg_l_ik_eff_ctrl_dst";
	rename -uid "6EED37F4-450E-F391-731C-DBA3206657C5";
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
	setAttr -k on ".fk";
createNode joint -n "biped:foot_l_ik_ctrl_offset" -p "biped:leg_l_ik_eff_ctrl";
	rename -uid "5ABAA934-434B-ED66-D4CE-74B5972038B2";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 -1.7763568394002505e-15 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.999999999999998 0.99999999999999933 1.0000000000000002 ;
	setAttr ".ds" 2;
createNode joint -n "biped:foot_l_ik_ctrl_dst" -p "biped:foot_l_ik_ctrl_offset";
	rename -uid "A5453F82-4EB3-4CD2-69EA-F887A713E6AD";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:foot_l_ik_ctrl" -p "biped:foot_l_ik_ctrl_dst";
	rename -uid "A5272CA9-4D12-3D8B-86B2-CAA7A213684F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 0 -1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 0 -1.7763568394002505e-15 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape27" -p "biped:foot_l_ik_ctrl";
	rename -uid "8DE66F85-4184-3268-4214-5FA2DB10F5CD";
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
	rename -uid "712F5D9D-4532-A4FD-9CFC-15B3CA854E2F";
	setAttr ".t" -type "double3" 0.14691662081908419 0.10977909325660917 -11.610463904351533 ;
	setAttr ".s" -type "double3" 0.99999999999998523 1.0000000000000007 1.0000000000000093 ;
	setAttr ".jo" -type "double3" 0 -40.215402977121705 -0.00040035465413423512 ;
	setAttr ".ds" 2;
createNode joint -n "biped:heel_l_ctrl_dst" -p "biped:heel_l_ctrl_offset";
	rename -uid "DF78A6C2-4EB3-F814-572E-3589CD3C2489";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:heel_l_ctrl" -p "biped:heel_l_ctrl_dst";
	rename -uid "698B7E6A-4602-5630-604A-858BF098745F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 0 8.8817841970012523e-16 0 ;
createNode joint -n "biped:toe_l_ctrl_offset" -p "biped:heel_l_ctrl";
	rename -uid "6CB7BC62-46B3-212E-C9B0-AABB73C47343";
	setAttr ".t" -type "double3" 29.772860315852494 -0.10962022719562547 -0.00078001808421523933 ;
	setAttr ".s" -type "double3" 0.99999999999997391 1.0000000000000024 1.000000000000018 ;
	setAttr ".jo" -type "double3" 0.00025849413710146555 0.00027532035439818009 0.00030572105636984066 ;
	setAttr ".ds" 2;
createNode joint -n "biped:toe_l_ctrl_dst" -p "biped:toe_l_ctrl_offset";
	rename -uid "1BE94633-482C-E197-E3E2-E3AC868A4229";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:toe_l_ctrl" -p "biped:toe_l_ctrl_dst";
	rename -uid "BCC88CC2-40A3-738D-46D7-098863BBEB13";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 0 4.4408920985006262e-16 ;
createNode joint -n "biped:ball_l_ctrl_offset" -p "biped:toe_l_ctrl";
	rename -uid "FC57103C-4D34-6196-90DD-1E8F1A8E8489";
	setAttr ".t" -type "double3" -11.789769565427102 3.5527136788005009e-15 9.7699626167013776e-15 ;
	setAttr ".s" -type "double3" 0.99999999999998523 1.0000000000000007 1.0000000000000093 ;
	setAttr ".ds" 2;
createNode joint -n "biped:ball_l_ctrl_dst" -p "biped:ball_l_ctrl_offset";
	rename -uid "9875E203-4C3B-0B85-05B4-E88656C98282";
	setAttr ".t" -type "double3" -5.3290705182007514e-15 1.7763568394002505e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:ball_l_ctrl" -p "biped:ball_l_ctrl_dst";
	rename -uid "F72D30E4-4380-C800-F682-02B46193A066";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -8.8817841970012523e-16 0 ;
createNode transform -n "biped:leg_l_ik_eff" -p "biped:ball_l_ctrl";
	rename -uid "2D8B85AD-486C-C2D2-2F72-AAA6C62FB21B";
	setAttr ".t" -type "double3" -10.598875132952301 -7.6791906167272828e-12 8.9615418171948935 ;
	setAttr ".r" -type "double3" 0 40.215127656077676 0 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999944 1.0000000000000002 ;
createNode locator -n "biped:leg_l_ik_effShape" -p "biped:leg_l_ik_eff";
	rename -uid "57EBB004-416E-F608-53BB-37B57E17B1A0";
	setAttr -k off ".v";
createNode nurbsCurve -n "curveShape28" -p "biped:leg_l_ik_eff_ctrl";
	rename -uid "AB19A838-4E34-02BD-07F9-58BB23CF734B";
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
	rename -uid "505BD0F1-4A4F-FFBB-6056-1682C66DA636";
	setAttr ".t" -type "double3" 6.8948052141009279 -41.421644040007507 79.828642938563803 ;
	setAttr ".ds" 2;
createNode joint -n "biped:leg_l_ik_pv_ctrl_dst" -p "biped:leg_l_ik_pv_ctrl_offset";
	rename -uid "D0EEF331-42BB-5AA2-8117-A2BCD9EC60F3";
createNode transform -n "biped:leg_l_ik_pv_ctrl" -p "biped:leg_l_ik_pv_ctrl_dst";
	rename -uid "59C07C9C-48E9-CCBE-97A3-A899F37CFDE6";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr -k on ".lock";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape29" -p "biped:leg_l_ik_pv_ctrl";
	rename -uid "380AA63C-4566-5F31-3821-E9912C5B3AFF";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 16 0 no 3
		17 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
		17
		2.0179123361935272 3.4951268088933531 8.0716493447741158
		-2.0179123361935236 3.4951268088933531 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		2.0179123361935272 3.4951268088933531 8.0716493447741158
		4.0358246723870526 1.7469893545118964e-06 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		2.0179123361935272 -3.4951233149146406 8.0716493447741158
		4.0358246723870526 1.7469893545118964e-06 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		-2.0179123361935236 -3.4951273507393141 8.0716493447741176
		2.0179123361935272 -3.4951233149146406 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		-4.035824672387049 1.1058986033596341e-06 8.0716493447741158
		-2.0179123361935236 -3.4951273507393141 8.0716493447741176
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		-2.0179123361935236 3.4951268088933531 8.0716493447741158
		-4.035824672387049 1.1058986033596341e-06 8.0716493447741158
		;
createNode joint -n "biped:thigh_r_fk_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "978C258E-4087-9DE6-AC73-C99D15BA7108";
	setAttr ".t" -type "double3" -7.33495 -2.919825459522059 -1.2776070900255032 ;
	setAttr ".jo" -type "double3" -2.3491657213596061e-05 -2.9411620027780585 -89.345086546905364 ;
	setAttr ".ds" 2;
createNode joint -n "biped:thigh_r_fk_ctrl_dst" -p "biped:thigh_r_fk_ctrl_offset";
	rename -uid "B7010F01-4046-C8FA-456F-97936AF5BDE6";
	setAttr ".t" -type "double3" 0 -8.8817841970012523e-16 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:thigh_r_fk_ctrl" -p "biped:thigh_r_fk_ctrl_dst";
	rename -uid "92B8434E-44F2-528E-4AAC-6D9C318A5773";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape30" -p "biped:thigh_r_fk_ctrl";
	rename -uid "28D207AA-4E35-DD24-7232-309E5A83DBF4";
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
createNode joint -n "biped:thigh_r_ik_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "FCB24D0E-419A-2F54-1DC2-71989F3F47C5";
	setAttr ".t" -type "double3" -7.33495 -2.919825459522059 -1.2776070900255032 ;
	setAttr ".jo" -type "double3" -2.3491657213596061e-05 -2.9411620027780585 -89.345086546905364 ;
	setAttr ".ds" 2;
createNode joint -n "biped:thigh_r_ik_ctrl_dst" -p "biped:thigh_r_ik_ctrl_offset";
	rename -uid "EABBA9E1-4DE4-5889-76FB-E58C77C8F574";
	setAttr ".t" -type "double3" 0 -8.8817841970012523e-16 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:thigh_r_ik_ctrl" -p "biped:thigh_r_ik_ctrl_dst";
	rename -uid "841BF873-4669-7165-B52D-ABA0725771B4";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape34" -p "biped:thigh_r_ik_ctrl";
	rename -uid "B0771F39-4CBD-ABEA-2292-53872C6747BA";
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
createNode joint -n "biped:leg_r_ik_eff_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "2BFCBF44-4794-0AE5-7915-BFB859CA213E";
	setAttr ".t" -type "double3" -6.4315999999999951 -81.946825459522103 -1.8142070900255014 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999956 1.0000000000000004 ;
	setAttr ".jo" -type "double3" -3.6327813503458098e-05 -49.773880996524539 -89.345060015924489 ;
	setAttr ".ds" 2;
createNode joint -n "biped:leg_r_ik_eff_ctrl_dst" -p "biped:leg_r_ik_eff_ctrl_offset";
	rename -uid "76CA670C-462C-DC6C-D8CA-C4B152A27F46";
	setAttr ".t" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:leg_r_ik_eff_ctrl" -p "biped:leg_r_ik_eff_ctrl_dst";
	rename -uid "3A872F0D-4929-5FF5-9C84-37AE8D11433A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 -1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 -1.7763568394002505e-15 ;
	setAttr -k on ".stretch";
	setAttr -k on ".fk";
createNode joint -n "biped:foot_r_ik_ctrl_offset" -p "biped:leg_r_ik_eff_ctrl";
	rename -uid "9FBB5ACC-45F5-EEB2-A097-D48578489206";
	setAttr ".t" -type "double3" 0 -8.8817841970012523e-16 -5.3290705182007514e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999822 0.99999999999999944 1.0000000000000002 ;
	setAttr ".ds" 2;
createNode joint -n "biped:foot_r_ik_ctrl_dst" -p "biped:foot_r_ik_ctrl_offset";
	rename -uid "38CE64AF-43E4-63DE-CD85-40BD84D5824B";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 8.8817841970012523e-16 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:foot_r_ik_ctrl" -p "biped:foot_r_ik_ctrl_dst";
	rename -uid "C8524FE4-42BC-8AF2-C40F-54972479D362";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 0 -8.8817841970012523e-16 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 -8.8817841970012523e-16 -3.5527136788005009e-15 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape36" -p "biped:foot_r_ik_ctrl";
	rename -uid "42642121-4D93-22AF-B745-26968D650A85";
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
createNode joint -n "biped:heel_r_ctrl_offset" -p "biped:foot_r_ik_ctrl";
	rename -uid "156B64E8-4737-8E81-9368-F684B9EE352D";
	setAttr ".t" -type "double3" 0.14689566282198818 -0.10978179602285021 -11.610431583100038 ;
	setAttr ".s" -type "double3" 0.99999999999998568 1.0000000000000009 1.0000000000000095 ;
	setAttr ".jo" -type "double3" 0 -40.215402977121741 0.00040035465411566334 ;
	setAttr ".ds" 2;
createNode joint -n "biped:heel_r_ctrl_dst" -p "biped:heel_r_ctrl_offset";
	rename -uid "40AC993E-4E22-C101-2379-B68292D44F1C";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:heel_r_ctrl" -p "biped:heel_r_ctrl_dst";
	rename -uid "62B42110-49C9-A1E3-C884-D39B57E2DD7C";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 -8.8817841970012523e-16 -8.8817841970012523e-16 ;
createNode joint -n "biped:toe_r_ctrl_offset" -p "biped:heel_r_ctrl";
	rename -uid "267F7894-4106-3795-9555-4EB9991AC3C1";
	setAttr ".t" -type "double3" 29.772891296355489 0.10962358671953698 -0.00077745408905816049 ;
	setAttr ".s" -type "double3" 0.99999999999997424 1.0000000000000024 1.0000000000000182 ;
	setAttr ".jo" -type "double3" -0.00025849417199533118 0.00027532035449032301 -0.00030572105636674413 ;
	setAttr ".ds" 2;
createNode joint -n "biped:toe_r_ctrl_dst" -p "biped:toe_r_ctrl_offset";
	rename -uid "D8BC8F49-4B4A-D3ED-5E08-E3B71C81859A";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:toe_r_ctrl" -p "biped:toe_r_ctrl_dst";
	rename -uid "D3417CF1-4F3A-B013-18B8-F4AF1188EDBE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 -1.7763568394002505e-15 0 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 -1.7763568394002505e-15 0 ;
createNode joint -n "biped:ball_r_ctrl_offset" -p "biped:toe_r_ctrl";
	rename -uid "EFD30743-4209-C08F-D37C-FA8222FAF003";
	setAttr ".t" -type "double3" -11.789800216649024 6.6157515732356842e-07 -1.5034161493510112e-06 ;
	setAttr ".s" -type "double3" 0.99999999999998546 1.0000000000000007 1.0000000000000095 ;
	setAttr ".ds" 2;
createNode joint -n "biped:ball_r_ctrl_dst" -p "biped:ball_r_ctrl_offset";
	rename -uid "8F84DD21-4876-F065-1F54-AE80E4DEDEE1";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 8.8817841970012523e-16 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:ball_r_ctrl" -p "biped:ball_r_ctrl_dst";
	rename -uid "B5790FFF-4E47-EB8F-9DEF-6D829F93A667";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 0 -8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 0 0 -8.8817841970012523e-16 ;
createNode transform -n "biped:leg_r_ik_eff" -p "biped:ball_r_ctrl";
	rename -uid "E51CEAC6-4387-92CE-F8CE-6BA08F67BD14";
	setAttr ".t" -type "double3" -10.598880326657909 -1.3184843492553e-06 8.9615025433909672 ;
	setAttr ".r" -type "double3" 0 40.215127656077627 0 ;
	setAttr ".s" -type "double3" 0.99999999999999833 0.99999999999999967 1.0000000000000004 ;
createNode locator -n "biped:leg_r_ik_effShape" -p "biped:leg_r_ik_eff";
	rename -uid "43EF57EE-4711-A188-DC8F-C9ABDF4A12CF";
	setAttr -k off ".v";
createNode nurbsCurve -n "curveShape37" -p "biped:leg_r_ik_eff_ctrl";
	rename -uid "FA20F22F-45B5-CD5D-6565-81A64E150329";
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
createNode joint -n "biped:leg_r_ik_pv_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "8D757CFD-4493-F280-1A77-E29924D6744B";
	setAttr ".t" -type "double3" -6.8947433663878011 -41.421627860852126 79.828725607542566 ;
	setAttr ".ds" 2;
createNode joint -n "biped:leg_r_ik_pv_ctrl_dst" -p "biped:leg_r_ik_pv_ctrl_offset";
	rename -uid "6414F65D-4686-E611-FE3C-BBAA03082869";
	setAttr ".ds" 2;
createNode transform -n "biped:leg_r_ik_pv_ctrl" -p "biped:leg_r_ik_pv_ctrl_dst";
	rename -uid "E5679BF9-4789-AABA-FAA5-16A0C52B8249";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr -k on ".lock";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape38" -p "biped:leg_r_ik_pv_ctrl";
	rename -uid "8B739096-4068-45BE-D9B1-CA9367D94ACE";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 16 0 no 3
		17 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
		17
		2.0179123361935272 3.4951268088933531 8.0716493447741158
		-2.0179123361935236 3.4951268088933531 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		2.0179123361935272 3.4951268088933531 8.0716493447741158
		4.0358246723870526 1.7469893545118964e-06 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		2.0179123361935272 -3.4951233149146406 8.0716493447741158
		4.0358246723870526 1.7469893545118964e-06 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		-2.0179123361935236 -3.4951273507393141 8.0716493447741176
		2.0179123361935272 -3.4951233149146406 8.0716493447741158
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		-4.035824672387049 1.1058986033596341e-06 8.0716493447741158
		-2.0179123361935236 -3.4951273507393141 8.0716493447741176
		1.7763568394002505e-15 1.7469893549559856e-06 1.4210854715202004e-14
		-2.0179123361935236 3.4951268088933531 8.0716493447741158
		-4.035824672387049 1.1058986033596341e-06 8.0716493447741158
		;
createNode joint -n "biped:clavicle_r" -p "bipedRNfosterParent1";
	rename -uid "1136BE35-418D-C185-23E9-408AE3736863";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.537679861314601 1.2690000000000272 0.86888848363913951 ;
	setAttr ".s" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 160.69649705237049 5.598126373339519 88.046824926964732 ;
	setAttr ".bps" -type "matrix" 0.99465259533973449 -6.2061571690259776e-05 -0.10327734859247586 0
		 6.2060732929136814e-05 0.9999999980690456 -3.2214468938529528e-06 0 0.10327734859297773 -3.2052474348565063e-06 0.99465259727066957 0
		 1.2690000000000279 128.2763390054223 -0.24248801685393095 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "clavicle_inf";
createNode joint -n "biped:upperarm_r" -p "biped:clavicle_r";
	rename -uid "C327264D-406E-4704-875D-1088F62F8F33";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0010687366966712097 4.8032644764633448 0.0043035429589372929 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "biped:forearm_r" -p "biped:upperarm_r";
	rename -uid "FADAAE6C-493D-C66B-17AB-E39FCBEEBFE5";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -1.749732730876204e-06 3.0545350655088299 0 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "biped:hand_r" -p "biped:forearm_r";
	rename -uid "1BA16154-451E-86B0-4F4A-BB828A37B275";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0013123775517720829 -1.9296188613996845 -0.0048881416701248744 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "biped:index_metacarpal_r" -p "biped:hand_r";
	rename -uid "EBD7A2E6-43DF-9D24-787D-00971EF666C5";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.80832070599168304 -0.22493511700739077 -1.8501918432019266 ;
	setAttr ".s" -type "double3" 0.99999999999999445 1.0000000000000016 1.0000000000000124 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999822347462128 -0.00013824272168676854 5.3671337302036477 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99562260768275368 0.093464555158336557 1.9177948246061304e-07 0
		 -2.0477042182956828e-07 1.2940284039127513e-07 0.99999999999997236 0 0.093464555158310578 -0.99562260768278199 1.4797516965081748e-07 0
		 54.060106838083662 128.05131221053412 1.2685392727668807 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index01_inf";
createNode joint -n "biped:index_01_r" -p "biped:index_metacarpal_r";
	rename -uid "9DF30E55-48BC-DCB7-DF65-F7BD1511BBAF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 4.5370554148117037 -8.701215501449866e-07 -5.410290511065341e-05 ;
	setAttr ".s" -type "double3" 0.99999999999998368 1.0000000000000155 1.0000000000000255 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 7.767260049926147 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99911967871645579 -0.041950775933818268 2.1001870762989575e-07 0
		 -2.0477042182957114e-07 1.2940284039127693e-07 0.99999999999998634 0 -0.041950775933846024 -0.99911967871651164 1.2069864610473613e-07 0
		 58.577305003009329 128.47536637804012 1.268540142879814 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index02_inf";
createNode joint -n "biped:index_02_r" -p "biped:index_01_r";
	rename -uid "A923815E-4259-DE60-7D60-A48911AFC391";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 3.5331011807074688 -7.4199140787101214e-07 0.00021652659521009809 ;
	setAttr ".s" -type "double3" 0.99999999999996225 1.0000000000000437 1.0000000000000524 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.031271808176956968 -2.2055700959405775 0.028770368795549978 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833844789 -0.003468617960924264 0.00050197086567888569 0
		 -0.00050379345791761636 -0.00052459824183976114 0.99999973549442711 0 -0.0034683537104221243 -0.99999384672418423 -0.00052634248697179021 0
		 62.107280565471363 128.32715068596391 1.2685408780633933 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index03_inf";
createNode joint -n "biped:index_03_r" -p "biped:index_02_r";
	rename -uid "65504421-45E3-B3D5-324D-B49B70CF6C25";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.8094101557789273 1.583465991217281e-06 0.00027615509421252682 ;
	setAttr ".s" -type "double3" 0.99999999999991873 1.0000000000000995 1.0000000000001061 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833840437 -0.0034686179609241131 0.0005019708656788639 0
		 -0.00050379345791764444 -0.00052459824183979042 0.99999973549448284 0 -0.0034683537104223108 -0.99999384672423797 -0.00052634248697181851 0
		 63.91671621931625 128.32087440601265 1.2694491658146525 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index04_inf";
createNode transform -n "pCube16" -p "biped:index_03_r";
	rename -uid "C7616066-4C40-C612-A68A-2EAE8CD15ABE";
	setAttr ".rp" -type "double3" -3.5527136788005009e-14 -4.4408920985006262e-16 0 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-14 -4.4408920985006262e-16 0 ;
createNode mesh -n "pCubeShape16" -p "pCube16";
	rename -uid "59BD9CF2-4CAE-4E0B-DE8B-9290DC5EF7BF";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3561194 0.57580477 -1.0031635 
		-7.8711472 0.57688266 -1.0105841 -2.3555048 -0.57488632 -1.0031614 -7.8705325 -0.57380843 
		-1.0105821 -2.3624415 -0.57488257 0.99681443 -7.8774691 -0.57380468 0.98939383 -2.3630562 
		0.57580858 0.99681252 -7.8780842 0.57688642 0.98939186;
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
createNode transform -n "pCube15" -p "biped:index_02_r";
	rename -uid "742A7C14-4A5A-197A-FA37-919B62CC5E5B";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 4.4408920985006262e-16 -2.2737367544323206e-13 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 4.4408920985006262e-16 -2.2737367544323206e-13 ;
createNode mesh -n "pCubeShape15" -p "pCube15";
	rename -uid "2DBF1153-4139-9B63-C750-28B61EB798DE";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.2289567 0.53767425 -1.0022813 
		-8.1026783 0.53911358 -1.0121901 -2.2282655 -0.53701186 -1.0022789 -8.1019878 -0.53557259 
		-1.0121877 -2.2352023 -0.5370084 0.99769706 -8.1089239 -0.53556907 0.9877882 -2.2358935 
		0.53767776 0.99769467 -8.1096153 0.5391171 0.98778582;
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
createNode transform -n "pCube14" -p "biped:index_01_r";
	rename -uid "DBA751D8-4E67-FC17-5AC1-3FB78E088BF2";
	setAttr ".rp" -type "double3" 4.9737991503207013e-14 -8.8817841970012523e-16 1.1368683772161603e-13 ;
	setAttr ".sp" -type "double3" 4.9737991503207013e-14 -8.8817841970012523e-16 1.1368683772161603e-13 ;
createNode mesh -n "pCubeShape14" -p "pCube14";
	rename -uid "8E277B8D-4002-D864-D99A-60957A052BBA";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4496822 0.44347534 -1.0478684 
		-9.8050404 0.44347653 -1.292675 -2.449682 -0.44347492 -1.0478685 -9.8050404 -0.44347373 
		-1.2926751 -2.5335097 -0.44347486 0.9486118 -9.8888674 -0.44347367 0.70380515 -2.53351 
		0.4434754 0.94861186 -9.8888683 0.44347659 0.70380521;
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
createNode transform -n "pCube13" -p "biped:index_metacarpal_r";
	rename -uid "6A4EB809-49DF-902B-2D83-3BAEDEF364B5";
	setAttr ".rp" -type "double3" -5.6843418860808015e-14 -8.8817841970012523e-16 -5.6843418860808015e-14 ;
	setAttr ".sp" -type "double3" -5.6843418860808015e-14 -8.8817841970012523e-16 -5.6843418860808015e-14 ;
createNode mesh -n "pCubeShape13" -p "pCube13";
	rename -uid "506406BE-41DC-4B97-9E46-F9AF6ACE25F5";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.7305613 0.50721896 -0.85187882 
		-10.109484 0.50722021 -0.29618785 -2.7305608 -0.50721836 -0.85187888 -10.109484 -0.50721711 
		-0.29618788 -2.54445 -0.50721836 1.1306499 -9.9233723 -0.50721717 1.6863409 -2.5444503 
		0.50721896 1.1306499 -9.9233723 0.50722015 1.6863409;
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
createNode joint -n "biped:middle_metacarpal_r" -p "biped:hand_r";
	rename -uid "7932DCA1-4B0F-CBFD-682A-8BB973A3FF6A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.7951052079125418 -0.06094092911740745 -0.32716435176332492 ;
	setAttr ".s" -type "double3" 0.99999999999999456 1.0000000000000018 1.0000000000000122 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999824411129808 -0.0001426319465695045 6.8449732553179468 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99288095901687323 0.11911087784785591 1.9045636737635064e-07 0
		 -2.1055381803036753e-07 1.5614450821787611e-07 0.99999999999996714 0 0.11911087784782411 -0.99288095901689677 1.8011215909870299e-07 0
		 54.046884128923409 128.21511121111251 -0.25448663623810391 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle01_inf";
createNode joint -n "biped:middle_01_r" -p "biped:middle_metacarpal_r";
	rename -uid "38519475-40BC-7387-7B62-8BB5FB03CE17";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 4.2132132884392206 1.9759651226358699e-07 0.00016161721198670875 ;
	setAttr ".s" -type "double3" 0.9999999999999849 1.0000000000000167 1.0000000000000251 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 11.109323555113486 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99722616302186928 -0.074431040464318574 2.2159177431051557e-07 0
		 -2.1055381803037065e-07 1.5614450821787844e-07 0.99999999999998201 0 -0.07443104046435374 -0.99722616302192169 1.4003964898309542e-07 0
		 58.230080292062226 128.71694797386985 -0.2544858338113965 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle02_inf";
createNode joint -n "biped:middle_02_r" -p "biped:middle_01_r";
	rename -uid "B6D8A2D5-45A0-46B9-B7D3-52B6C1FDC5C0";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 4.2064612243098125 6.7895188970990006e-08 9.1539512538929557e-05 ;
	setAttr ".s" -type "double3" 0.99999999999996492 1.0000000000000464 1.0000000000000513 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.032212615452269652 -4.0697938396598659 0.028821728475189795 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833553678 -0.0034686179640692483 0.00050197664888282812 0
		 -0.00050379930033133118 -0.00052461530290322321 0.99999973548253573 0 -0.0034683537019278149 -0.99999384671522151 -0.00052635956819556764 0
		 62.424853320156608 128.40385819193935 -0.25448493112164244 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle03_inf";
createNode joint -n "biped:middle_03_r" -p "biped:middle_02_r";
	rename -uid "EC53783E-44DC-F527-1A92-8091C2253650";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.8979131024447042 5.1136293105491504e-07 -0.00041686681640840106 ;
	setAttr ".s" -type "double3" 0.99999999999992428 1.0000000000001059 1.000000000000105 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833549614 -0.0034686179640691073 0.00050197664888280774 0
		 -0.00050379930033136121 -0.00052461530290325443 0.99999973548259524 0 -0.0034683537019280014 -0.99999384671527525 -0.00052635956819559594 0
		 64.32279586305711 128.39727491349126 -0.25353220243304903 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle04_inf";
createNode transform -n "pCube20" -p "biped:middle_03_r";
	rename -uid "AFEA5979-466B-EAAA-C0D3-D4A88A211A45";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 2.2204460492503131e-16 3.4106051316484809e-13 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 2.2204460492503131e-16 3.4106051316484809e-13 ;
createNode mesh -n "pCubeShape20" -p "pCube20";
	rename -uid "3BE8380C-4790-E4D0-BE7A-A1832A6744CE";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3561194 0.57580477 -1.0031635 
		-7.8711472 0.57688266 -1.0105841 -2.3555048 -0.57488632 -1.0031614 -7.8705325 -0.57380843 
		-1.0105821 -2.3624415 -0.57488257 0.99681443 -7.8774691 -0.57380462 0.98939377 -2.3630562 
		0.57580858 0.99681252 -7.8780842 0.57688648 0.98939186;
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
createNode transform -n "pCube19" -p "biped:middle_02_r";
	rename -uid "B0B9F73F-4A61-0876-7D53-7B9CE417CB1D";
	setAttr ".rp" -type "double3" 9.2370555648813024e-14 -4.4408920985006262e-16 -1.4210854715202004e-13 ;
	setAttr ".sp" -type "double3" 9.2370555648813024e-14 -4.4408920985006262e-16 -1.4210854715202004e-13 ;
createNode mesh -n "pCubeShape19" -p "pCube19";
	rename -uid "BF83A67F-4E16-E4E7-ACDF-C8A64AC5D3E1";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.9710912 0.53741443 -1.0004926 
		-8.1172714 0.5391283 -1.0122913 -1.9703999 -0.53727174 -1.0004901 -8.11658 -0.53555787 
		-1.0122889 -1.9773365 -0.53726822 0.99948585 -8.123517 -0.53555435 0.98768699 -1.9780278 
		0.53741795 0.99948341 -8.1242085 0.53913182 0.98768455;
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
createNode transform -n "pCube18" -p "biped:middle_01_r";
	rename -uid "076FFD0C-4ED3-D5C9-B5DE-639D10234320";
	setAttr ".rp" -type "double3" -3.5527136788005009e-14 1.1102230246251565e-16 8.5265128291212022e-14 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-14 1.1102230246251565e-16 8.5265128291212022e-14 ;
createNode mesh -n "pCubeShape18" -p "pCube18";
	rename -uid "380C1CEE-4B12-FC6B-10DA-188C1648B247";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4128957 0.44347534 -1.082346 
		-9.7461748 0.44347656 -1.5158703 -2.4128952 -0.44347492 -1.082346 -9.7461748 -0.4434737 
		-1.5158703 -2.5613446 -0.44347483 0.90657401 -9.8946238 -0.44347361 0.47304973 -2.5613449 
		0.44347543 0.90657407 -9.8946247 0.44347665 0.47304976;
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
createNode transform -n "pCube17" -p "biped:middle_metacarpal_r";
	rename -uid "B73BD9B7-40E3-666D-B8FD-61ACCD3F92F0";
	setAttr ".rp" -type "double3" 0 -9.4368957093138306e-16 7.1054273576010019e-14 ;
	setAttr ".sp" -type "double3" 0 -9.4368957093138306e-16 7.1054273576010019e-14 ;
createNode mesh -n "pCubeShape17" -p "pCube17";
	rename -uid "DCAC4A9D-4E3D-1E2F-BB5D-2097CDD56B9B";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.7476027 0.50721902 -0.80866933 
		-10.093969 0.50722027 -0.10244891 -2.7476025 -0.5072183 -0.80866939 -10.093968 -0.50721705 
		-0.10244895 -2.5110765 -0.50721836 1.1629559 -9.8574429 -0.50721711 1.8691763 -2.5110769 
		0.50721896 1.1629559 -9.8574429 0.50722021 1.8691763;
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
createNode joint -n "biped:pinkey_metacarpal_r" -p "biped:hand_r";
	rename -uid "6D4EE1A8-49BE-C62E-C387-B9B9B8B73B53";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.78891507991385623 -0.27094887518325095 2.0270179653891773 ;
	setAttr ".s" -type "double3" 0.99999999999999456 1.000000000000002 1.0000000000000124 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999816097454016 -6.5355694586614357 1.3091636399916327 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99324396929390935 0.022626624395983855 -0.11381763189291749 0
		 0.11378810904758364 0.0025922131645759895 0.99350165911803501 0 0.022774628441404536 -0.99974062451186685 5.9288690399787967e-08 0
		 54.040731620965943 128.00467930756616 -2.6086686231422229 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky01_inf";
createNode joint -n "biped:pinkey_01_r" -p "biped:pinkey_metacarpal_r";
	rename -uid "C04AD580-4FC5-6F53-049B-FFB2FE5D4134";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.3548673024973539 3.0716513608197715e-06 9.0693208520065127e-05 ;
	setAttr ".s" -type "double3" 0.99999999999998423 1.0000000000000164 1.0000000000000269 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -0.95893860754887672 6.5354437553692826 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.9992194537432002 0.039502952561440541 1.9413881572116672e-07 0
		 -1.9645805397761062e-07 5.4828652479733259e-08 0.99999999999999534 0 0.039502952561430674 -0.99921945374326027 6.2546529311352963e-08 0
		 57.372910580951512 128.08058811079107 -2.9905090671743282 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky02_inf";
createNode joint -n "biped:pinkey_02_r" -p "biped:pinkey_01_r";
	rename -uid "3F182FF1-4519-7B7D-21DB-CEA784E6877F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 3.4207649134354341 -6.6653129637828101e-07 -0.00013041589579643187 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 2.2635329258203374 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997451561 7.1314492032029109e-06 1.9645766296278242e-07 0
		 -1.9645805397761629e-07 5.482865247973484e-08 1.0000000000000242 0 7.1314491923574197e-06 -0.99999999997462563 5.4830053453497214e-08 0
		 60.790997807861942 128.21571812284085 -2.990508403073127 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky03_inf";
createNode joint -n "biped:pinkey_03_r" -p "biped:pinkey_02_r";
	rename -uid "9DB104AC-400F-3724-C6B3-CCB6B0AF5AFF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.5943999999594993 -3.137974236011587e-07 -1.1370382992481609e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997447464 7.1314492032026186e-06 1.9645766296277438e-07 0
		 -1.9645805397762767e-07 5.4828652479738017e-08 1.0000000000000822 0 7.1314491923578314e-06 -0.99999999997468336 5.4830053453500377e-08 0
		 62.385375253525616 128.21572946249708 -2.9905080898454539 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky04_inf";
createNode transform -n "pCube24" -p "biped:pinkey_03_r";
	rename -uid "86CA4BD6-4789-D348-2E23-EDAADBCF832D";
	setAttr ".rp" -type "double3" -1.4210854715202004e-14 -1.3322676295501878e-15 2.8421709430404007e-14 ;
	setAttr ".sp" -type "double3" -1.4210854715202004e-14 -1.3322676295501878e-15 2.8421709430404007e-14 ;
createNode mesh -n "pCubeShape24" -p "pCube24";
	rename -uid "57961094-4DA8-5D24-AFA7-63B874FB82FF";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3592989 0.57534558 -0.9999935 
		-7.8743529 0.57534599 -0.99997824 -2.3592987 -0.57534522 -0.99999344 -7.8743525 -0.5753448 
		-0.99997818 -2.3592844 -0.57534522 1.0000066 -7.8743386 -0.5753448 1.0000218 -2.3592846 
		0.57534558 1.0000066 -7.8743391 0.57534599 1.0000218;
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
createNode transform -n "pCube23" -p "biped:pinkey_02_r";
	rename -uid "7F6123A0-45B4-1A83-F4B3-E5A71EBD768C";
	setAttr ".rp" -type "double3" 6.3948846218409017e-14 -8.8817841970012523e-16 1.4210854715202004e-13 ;
	setAttr ".sp" -type "double3" 6.3948846218409017e-14 -8.8817841970012523e-16 1.4210854715202004e-13 ;
createNode mesh -n "pCubeShape23" -p "pCube23";
	rename -uid "D7E0486B-4EE9-047C-78D6-7592E3435E46";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.2320948 0.53734297 -0.99999523 
		-8.1058521 0.5373435 -0.99997485 -2.2320945 -0.53734285 -0.99999535 -8.1058512 -0.53734231 
		-0.99997497 -2.2320805 -0.53734267 1.0000046 -8.1058369 -0.53734213 1.000025 -2.2320807 
		0.53734314 1.0000048 -8.1058378 0.53734368 1.0000252;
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
createNode transform -n "pCube22" -p "biped:pinkey_01_r";
	rename -uid "9C43662E-462D-5969-AED6-39A2C0DF5DDC";
	setAttr ".rp" -type "double3" -7.815970093361102e-14 -3.9968028886505635e-15 1.8474111129762605e-13 ;
	setAttr ".sp" -type "double3" -7.815970093361102e-14 -3.9968028886505635e-15 1.8474111129762605e-13 ;
createNode mesh -n "pCubeShape22" -p "pCube22";
	rename -uid "5BBEC98E-4E11-2B76-2459-8CBDAB289998";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.5313044 0.44347537 -0.95170236 
		-9.8878269 0.44347653 -0.72115713 -2.5313039 -0.44347489 -0.95170236 -9.8878269 -0.44347373 
		-0.72115713 -2.4523597 -0.44347492 1.0451766 -9.8088827 -0.44347376 1.2757219 -2.4523602 
		0.44347534 1.0451766 -9.8088827 0.4434765 1.2757219;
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
createNode transform -n "pCube21" -p "biped:pinkey_metacarpal_r";
	rename -uid "C18B2AE9-483D-1457-C5B7-2B8E65C5B6CE";
	setAttr ".rp" -type "double3" 7.1054273576010019e-14 1.0658141036401503e-14 -9.9475983006414026e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-14 1.0658141036401503e-14 -9.9475983006414026e-14 ;
createNode mesh -n "pCubeShape21" -p "pCube21";
	rename -uid "72CDCCE0-4557-DC0F-EB5B-C89B0B87D02B";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4648952 0.36911267 -0.97235817 
		-9.4017611 -0.20967013 -0.85651511 -2.6335933 -0.66465104 -0.96849 -9.5704594 -1.2434338 
		-0.85264695 -2.5883517 -0.65946811 1.0304726 -9.5252171 -1.238251 1.1463157 -2.4196534 
		0.37429565 1.0266044 -9.3565197 -0.20448714 1.1424475;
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
createNode joint -n "biped:ring_metacarpal_r" -p "biped:hand_r";
	rename -uid "8B48328A-4541-319E-2FF1-FAA9FC9D88E0";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.78749222521696538 0.073054115308337941 1.0552090571580353 ;
	setAttr ".s" -type "double3" 0.99999999999999456 1.0000000000000018 1.0000000000000122 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999818872703727 -0.00012996102696136969 2.6583797832237042 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99892721238350335 0.046307929770987681 1.9387283145851818e-07 0
		 -1.9777841218298291e-07 7.9757539012059937e-08 0.99999999999997902 0 0.046307929770971895 -0.99892721238353688 8.8830684913836982e-08 0
		 54.039255181307951 128.34863051565787 -1.6368633432434896 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring01_inf";
createNode joint -n "biped:ring_01_r" -p "biped:ring_metacarpal_r";
	rename -uid "79487601-40E5-1345-2BC7-2593C2B5C950";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.8306913744762312 -7.4270153738176248e-07 -0.00039180747106115632 ;
	setAttr ".s" -type "double3" 0.99999999999998335 1.0000000000000169 1.0000000000000262 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 6.2249571733924434 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99805864365950758 -0.062281167430211816 2.0236184646946348e-07 0
		 -1.977784121829859e-07 7.9757539012061141e-08 0.99999999999999412 0 -0.062281167430229267 -0.99805864365956787 6.7284830782820387e-08 0
		 57.865888966288757 128.52602430925634 -1.6368626005671936 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring02_inf";
createNode joint -n "biped:ring_02_r" -p "biped:ring_01_r";
	rename -uid "EE138BBB-4A45-E265-66D9-18947FC6B1BF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 4.2057686284918958 -8.510914928372415e-07 -5.9936235089708134e-05 ;
	setAttr ".s" -type "double3" 0.99999999999996103 1.0000000000000471 1.0000000000000555 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.5711676432714774 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997451283 7.1314491679741465e-06 1.9777784341238678e-07 0
		 -1.9777841218299188e-07 7.975753901206355e-08 1.0000000000000242 0 7.1314491521257128e-06 -0.99999999997462374 7.9758949436083299e-08 0
		 62.063498297088593 128.26408377981036 -1.6368617473973937 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring03_inf";
createNode joint -n "biped:ring_03_r" -p "biped:ring_02_r";
	rename -uid "C16FBBFC-4B0D-4AB8-73E4-7EB9685BD060";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.9257999999511881 -3.8088166065541884e-07 -1.3733745248600826e-05 ;
	setAttr ".s" -type "double3" 0.9999999999999164 1.0000000000001075 1.0000000000001139 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997446831 7.1314491679738289e-06 1.9777784341237796e-07 0
		 -1.9777841218300382e-07 7.9757539012068367e-08 1.0000000000000846 0 7.1314491521261296e-06 -0.99999999997468214 7.9758949436087958e-08 0
		 63.989333438213393 128.26409747688601 -1.6368613665098597 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring04_inf";
createNode transform -n "pCube28" -p "biped:ring_03_r";
	rename -uid "CED3225B-486B-6E6D-895F-2E84ACBE97C9";
	setAttr ".rp" -type "double3" 0 0 -8.5265128291212022e-14 ;
	setAttr ".sp" -type "double3" 0 0 -8.5265128291212022e-14 ;
createNode mesh -n "pCubeShape28" -p "pCube28";
	rename -uid "FF1DB783-4814-0B91-FA14-158D10617218";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3592989 0.57534528 -0.99999326 
		-7.8743529 0.5753457 -0.99997801 -2.3592987 -0.57534552 -0.99999368 -7.8743525 -0.5753451 
		-0.99997842 -2.3592844 -0.57534492 1.0000063 -7.8743386 -0.57534444 1.0000216 -2.3592846 
		0.57534587 1.0000067 -7.8743391 0.57534635 1.0000219;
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
createNode transform -n "pCube27" -p "biped:ring_02_r";
	rename -uid "74C92630-48FA-31AF-1123-B19D8C9F3EC8";
	setAttr ".rp" -type "double3" 1.2079226507921703e-13 1.7763568394002505e-15 1.4210854715202004e-13 ;
	setAttr ".sp" -type "double3" 1.2079226507921703e-13 1.7763568394002505e-15 1.4210854715202004e-13 ;
createNode mesh -n "pCubeShape27" -p "pCube27";
	rename -uid "1C135B6E-407E-3410-2BBD-76A18DE08FE9";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.9717429 0.53734279 -0.99999893 
		-8.1542034 0.5373435 -0.99997413 -1.9717426 -0.53734303 -0.99999911 -8.1542025 -0.53734231 
		-0.99997431 -1.9717283 -0.53734273 1.000001 -8.1541882 -0.53734207 1.0000257 -1.9717286 
		0.53734308 1.0000011 -8.1541891 0.53734374 1.0000259;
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
createNode transform -n "pCube26" -p "biped:ring_01_r";
	rename -uid "0786EE4F-400B-36D7-DF2B-E39937E4556D";
	setAttr ".rp" -type "double3" -9.2370555648813024e-14 0 -2.8421709430404007e-14 ;
	setAttr ".sp" -type "double3" -9.2370555648813024e-14 0 -2.8421709430404007e-14 ;
createNode mesh -n "pCubeShape26" -p "pCube26";
	rename -uid "711D1662-4BE2-98C3-472C-DEA1A2F0BC06";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4269269 0.44347531 -1.0697222 
		-9.769908 0.44347647 -1.4327823 -2.4269266 -0.44347495 -1.0697222 -9.769908 -0.44347379 
		-1.4327823 -2.5512471 -0.44347486 0.92251986 -9.894228 -0.4434737 0.55945981 -2.5512474 
		0.4434754 0.92251992 -9.894228 0.44347656 0.55945987;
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
createNode transform -n "pCube25" -p "biped:ring_metacarpal_r";
	rename -uid "CE0E8256-4DAB-A476-BC67-A3BB99553964";
	setAttr ".rp" -type "double3" 0 -1.3322676295501878e-15 -7.1054273576010019e-14 ;
	setAttr ".sp" -type "double3" 0 -1.3322676295501878e-15 -7.1054273576010019e-14 ;
createNode mesh -n "pCubeShape25" -p "pCube25";
	rename -uid "0FF4D98C-40C3-869E-A6F5-65A0C10F362F";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.6936369 0.50721896 -0.9285664 
		-10.111919 0.50722015 -0.65233004 -2.6936364 -0.50721836 -0.92856646 -10.111919 -0.50721717 
		-0.65233004 -2.60112 -0.50721836 1.0671448 -10.019403 -0.50721717 1.343381 -2.6011205 
		0.50721896 1.0671448 -10.019403 0.50722015 1.3433812;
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
createNode joint -n "biped:thumb_01_r" -p "biped:hand_r";
	rename -uid "23C569B5-402E-2274-ABF9-2F8191A77459";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.71087986023787408 -1.061944886835775 -1.0157957334364518 ;
	setAttr ".s" -type "double3" 0.99999999999999423 1.0000000000000016 1.000000000000012 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -15.63243678690691 52.250487569097345 -19.17249616725973 ;
	setAttr ".bps" -type "matrix" 0.5782372517782719 -0.20110279318370114 0.79069548324852168 0
		 0.11508963975614288 0.97956029540374512 0.16497273256308939 0 -0.8077103784629267 -0.004392521171751089 0.5895631011868494 0
		 53.962577331790442 127.21449270896295 0.43414143884831879 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb01_inf";
createNode joint -n "biped:thumb_02_r" -p "biped:thumb_01_r";
	rename -uid "79512EFA-46A4-8BAA-5835-2DB7C1D687F0";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.5591832554156024 0.00077782018919947404 -5.1829509054357459e-05 ;
	setAttr ".s" -type "double3" 0.99999999999999556 1.0000000000000047 1.0000000000000242 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.25869072031892265 -13.686862571867675 11.540599985425773 ;
	setAttr ".bps" -type "matrix" 0.76394707492413216 5.4678549051613047e-06 0.64527890612118721 0
		 -7.1314491968802775e-06 0.99999999997457567 -3.069238864060117e-08 0 -0.64527890610496441 -4.5783263763043286e-06 0.76394707494372116 0
		 56.020748605751699 126.49868965224695 3.2485341906026246 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb02_inf";
createNode joint -n "biped:thumb_03_r" -p "biped:thumb_02_r";
	rename -uid "DE571F56-46EC-2701-C090-0A81199F1710";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 2.6967593994564325 -1.474562390058054e-05 2.8739364879015739e-05 ;
	setAttr ".s" -type "double3" 0.99999999999999378 1.0000000000000111 1.0000000000000531 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 1.792271685806706 0 ;
	setAttr ".bps" -type "matrix" 0.74339163804218633 5.3219885006586912e-06 0.66885639150763809 0
		 -7.1314491968803232e-06 0.99999999997458211 -3.0692388640601369e-08 0 -0.66885639149083242 -4.7470989109895754e-06 0.74339163806128006 0
		 58.080897516189125 126.49870435801607 4.9886686567312299 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb03_inf";
createNode transform -n "pCube31" -p "biped:thumb_03_r";
	rename -uid "985E4117-4929-6ABE-F0B4-3BB4F9F845B4";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 1.2789769243681803e-13 2.1316282072803006e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 1.2789769243681803e-13 2.1316282072803006e-14 ;
createNode mesh -n "pCubeShape31" -p "pCube31";
	rename -uid "F2E39D54-4236-A8D4-6586-9FA8244F6C53";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.4476306 -4.6695311e-07 
		-0.96067894 -6.1373787 2.4157831e-05 -3.2702298 -1.4476118 -4.6713367e-07 -0.96066219 
		-6.1373596 2.4157651e-05 -3.2702129 -2.4420562 9.1681113e-06 0.14460008 -7.1318045 
		3.3792898e-05 -2.1649506 -2.442075 9.1682923e-06 0.1445833 -7.1318235 3.3793076e-05 
		-2.1649675;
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
createNode transform -n "pCube30" -p "biped:thumb_02_r";
	rename -uid "8FB31A33-468F-72CF-9529-09A6BAFC7C54";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -9.9475983006414026e-14 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -9.9475983006414026e-14 1.4210854715202004e-14 ;
createNode mesh -n "pCubeShape30" -p "pCube30";
	rename -uid "2E96831F-42E2-B4F9-F5C9-EFBE6BAF236A";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.4252257 -3.5251282e-06 
		-0.68103385 -6.2988029 2.4381017e-05 -3.2060812 -1.4252064 -3.5253074e-06 -0.68101764 
		-6.2987833 2.4380839e-05 -3.2060649 -2.4111242 5.6782405e-06 0.48621261 -7.2847013 
		3.3584387e-05 -2.0388346 -2.4111435 5.6784197e-06 0.4861964 -7.2847204 3.3584565e-05 
		-2.0388508;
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
createNode transform -n "pCube29" -p "biped:thumb_01_r";
	rename -uid "E29D158C-4151-9854-22B9-E8AC07188923";
	setAttr ".rp" -type "double3" 2.4868995751603507e-14 -2.8421709430404007e-14 7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" 2.4868995751603507e-14 -2.8421709430404007e-14 7.1054273576010019e-15 ;
createNode mesh -n "pCubeShape29" -p "pCube29";
	rename -uid "4B4C5F1C-4328-E952-2F5E-F4A7E0422A61";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2092898 0.072835729 -0.48883173 
		-4.7562714 -0.28807035 -3.0217061 -1.4436442 0.026190944 -0.81618941 -4.9906254 -0.33471513 
		-3.3490636 -2.3777406 -0.15972725 -0.12098149 -5.9247217 -0.52063334 -2.6538558 -2.1433864 
		-0.11308247 0.20637617 -5.6903677 -0.47398856 -2.326498;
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
createNode transform -n "pCube12" -p "biped:hand_r";
	rename -uid "714A0EBD-4AD7-6C73-1B00-F6B73632EF16";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 2.8421709430404007e-14 -7.7715611723760958e-16 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 2.8421709430404007e-14 -7.7715611723760958e-16 ;
createNode mesh -n "pCubeShape12" -p "pCube12";
	rename -uid "0B10B1A0-4F81-7641-8D76-BFB28403BDA9";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -0.82071018 -0.15944439 -1.6703014 
		-7.6865597 -0.15979771 -1.6703126 -0.82101369 0.15975991 -1.6703014 -7.6868634 0.15940659 
		-1.6703126 -0.82102466 0.15975991 1.6703115 -7.6868744 0.15940659 1.6703002 -0.82072091 
		-0.15944439 1.6703115 -7.6865706 -0.15979771 1.6703002;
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
createNode joint -n "biped:lowerarm_twist_01_r" -p "biped:forearm_r";
	rename -uid "24768760-4AF7-C8B0-98F7-A58D04927BDE";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 22.839152812323331 -0.00026250227057289521 2.1470119873079341e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0011460883572497686 0 0 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.1608504159795634e-05 0.99999999992742405 3.2240976008486389e-06 0 -0.033673959810968213 -3.613173425624885e-06 0.99943287139136761 0
		 53.251756517806101 128.27648865794072 -0.58165339027893714 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_twist02_inf";
createNode transform -n "pCube32" -p "biped:lowerarm_twist_01_r";
	rename -uid "79FFDAE5-40F7-4E35-2E8C-5A93F65CB397";
	setAttr ".rp" -type "double3" 0 -2.8421709430404007e-14 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 -2.8421709430404007e-14 1.7763568394002505e-15 ;
createNode mesh -n "pCubeShape32" -p "pCube32";
	rename -uid "76887965-479F-B32C-B093-17953DC2CE16";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.3022885 0.21974677 -2.4723384 
		-6.8425131 0.21977223 -2.546207 -1.3022579 -0.2197715 -2.4723375 -6.8424821 -0.21974604 
		-2.5462055 -1.5726035 -0.21976836 2.5349722 -7.1128278 -0.21974289 2.4611039 -1.5726342 
		0.21974991 2.5349712 -7.1128583 0.21977538 2.461103;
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
createNode joint -n "biped:lowerarm_twist_02_r" -p "biped:forearm_r";
	rename -uid "09282E62-49C6-F87C-847C-8DB9BD63C534";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 11.877135889757444 -0.0001365101136912017 1.5021990269481478e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.00057304417863119185 0 0 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.1945289902330537e-05 0.99999999984127375 1.3219795884319331e-05 0 -0.033673959693183105 -1.3614543771599504e-05 0.99943287130913683 0
		 42.29597722689801 128.27636266785458 -0.95078720862283461 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_twist01_inf";
createNode transform -n "pCube33" -p "biped:lowerarm_twist_02_r";
	rename -uid "E4E8EFF3-4950-7013-6F8F-A18664766E47";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 0 2.6645352591003757e-15 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 0 2.6645352591003757e-15 ;
createNode mesh -n "pCubeShape33" -p "pCube33";
	rename -uid "434CDA7F-43C2-97E0-1728-9293B40AF9DB";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -0.52736354 -1.1018217 -3.0316844 
		-6.8842525 -1.1017759 -3.1606474 -0.52726889 1.1017601 -3.0316811 -6.8841581 1.1018059 
		-3.1606441 -0.87976503 1.1017643 3.1933379 -7.2366538 1.1018101 3.0643749 -0.87985969 
		-1.1018175 3.1933346 -7.2367487 -1.1017717 3.0643716;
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
createNode transform -n "pCube11" -p "biped:forearm_r";
	rename -uid "F7EF82B0-4D95-67DA-D125-A2806664A028";
	setAttr ".rp" -type "double3" 1.0658141036401503e-14 5.6843418860808015e-14 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 1.0658141036401503e-14 5.6843418860808015e-14 4.4408920985006262e-16 ;
createNode mesh -n "pCubeShape11" -p "pCube11";
	rename -uid "E9F3D907-4663-F524-5A11-36A400854EB8";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -3.1277449 0.25241873 -2.4490294 
		-26.849203 0.25289303 -3.7494602 -3.1277142 -0.25235531 -2.449028 -26.849173 -0.251881 
		-3.7494593 -3.3783879 -0.25235221 2.2666879 -27.099848 -0.2518779 0.96625698 -3.3784187 
		0.25242183 2.2666869 -27.099878 0.25289613 0.96625602;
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
createNode transform -n "pCube10" -p "biped:upperarm_r";
	rename -uid "40503807-4374-A302-2F2C-A2A7715B3E01";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -2.8421709430404007e-14 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -2.8421709430404007e-14 0 ;
createNode mesh -n "pCubeShape10" -p "pCube10";
	rename -uid "CA1A50E1-48D5-26B1-D8BA-F5B407A4C41D";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -3.8215158 -1.1785403 -0.92496949 
		-12.708653 -1.1784312 -0.7504822 -3.8214147 1.1786343 -0.92497152 -12.708551 1.1787435 
		-0.75048417 -3.7821624 1.1786338 1.0742579 -12.6693 1.1787429 1.2487452 -3.7822635 
		-1.1785408 1.0742598 -12.669401 -1.1784317 1.2487471;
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
createNode joint -n "biped:upperarm_bend_r" -p "biped:clavicle_r";
	rename -uid "C780BD0D-4A37-F9D6-45BF-B0AC24D932AD";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".t" -type "double3" 6.3975718078497854 0.00039705112206434023 2.5140443438154136e-07 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.00035973685119077795 4.8030663146151751 0.0043035416872751961 ;
	setAttr ".bps" -type "matrix" 0.9998072389489786 1.2733802248103201e-05 -0.019633766400524388 0
		 -1.2770457960639896e-05 0.99999999991694133 -1.7415948657663512e-06 0 0.019633766376716516 1.9919913425818437e-06 0.99980723902855217 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_bend_inf";
createNode joint -n "biped:upperarm_twist_r" -p "biped:upperarm_bend_r";
	rename -uid "9FC36608-47A5-7F5A-FE3D-84B9FF3C6776";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".t" -type "double3" 14.767686606687999 -0.00018805136821242741 4.5532576122830903e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0009255362753630759 0 0 ;
	setAttr ".bps" -type "matrix" 0.9998072389489786 1.2733802248103201e-05 -0.019633766400524388 0
		 -1.2453304564784123e-05 0.99999999981865173 1.4408758220525999e-05 0 0.019633766580442122 -1.4161475500362594e-05 0.99980723892624301 0
		 22.397213856394799 128.27613001095625 -1.1931578968705763 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_twist_inf";
createNode transform -n "pCube35" -p "biped:upperarm_twist_r";
	rename -uid "190881B5-4EE8-1A65-219B-2A972DBB22F4";
	setAttr ".rp" -type "double3" 1.7763568394002505e-14 -2.8421709430404007e-14 -2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-14 -2.8421709430404007e-14 -2.2204460492503131e-16 ;
createNode mesh -n "pCubeShape35" -p "pCube35";
	rename -uid "8D65F490-4E4E-98E2-E89F-5E83156753CD";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2286899 -1.5718328 -4.0188179 
		-7.6708961 -1.5717831 -3.9403603 -1.2285677 1.5717958 -4.0188208 -7.670774 1.5718455 
		-3.9403627 -0.9545635 1.5717924 3.9551675 -7.3967695 1.5718422 4.0336256 -0.95468569 
		-1.5718362 3.9551699 -7.3968916 -1.5717864 4.0336275;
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
createNode transform -n "pCube34" -p "biped:upperarm_bend_r";
	rename -uid "F30BCA8C-461A-5F14-D417-2C930559678C";
	setAttr ".s" -type "double3" -1 1 1 ;
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -5.6843418860808015e-14 1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -5.6843418860808015e-14 1.1102230246251565e-16 ;
createNode mesh -n "pCubeShape34" -p "pCube34";
	rename -uid "B5D76369-4085-3654-89B8-5899C9ED861C";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.7314932 7.3098104e-06 
		-2.5185986 -27.339289 0.00052258384 -1.7264241 -2.7314487 7.3092069e-06 -2.5186105 
		-27.339247 0.00052258326 -1.726436 -2.5705154 3.099113e-05 2.5774817 -27.178312 0.00054626516 
		3.3696561 -2.57056 3.099173e-05 2.5774937 -27.178358 0.0005462658 3.369668;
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
createNode transform -n "pCube9" -p "biped:clavicle_r";
	rename -uid "4A6A835A-40DE-B6C2-300E-818BE3EF8D10";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -2.8421709430404007e-14 1.6514567491299204e-14 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -2.8421709430404007e-14 1.6514567491299204e-14 ;
createNode mesh -n "pCubeShape9" -p "pCube9";
	rename -uid "E6BE96CE-479E-A811-C843-1C84EE64A717";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -3.8653545 -0.00024118117 
		-0.59864193 -12.661085 -0.00078999618 0.31466031 -3.865572 -0.00024119474 -0.5986194 
		-12.661303 -0.00079000974 0.3146829 -3.6601176 -0.0002283753 1.3800473 -12.455848 
		-0.00077719032 2.2933495 -3.6599002 -0.00022836172 1.3800248 -12.455631 -0.00077717676 
		2.2933271;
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
createNode joint -n "biped:upperarm_r_fk_ctrl_offset" -p "biped:clavicle_r";
	rename -uid "292F5193-40EB-4163-CB61-70A898D8B4F1";
	setAttr ".t" -type "double3" 6.3975718078497863 0.00039705112209276194 2.5140443438154136e-07 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" -0.0010687366966966542 4.8032644764633448 0.0043035429588749929 ;
	setAttr ".ds" 2;
createNode joint -n "biped:upperarm_r_fk_ctrl_dst" -p "biped:upperarm_r_fk_ctrl_offset";
	rename -uid "93FF1C7D-4C14-CA56-500A-06A8467DCE69";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 0 -2.2204460492503131e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:upperarm_r_fk_ctrl" -p "biped:upperarm_r_fk_ctrl_dst";
	rename -uid "05EAC106-4A4C-AC27-6C68-3AA5BC9204D1";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" -8.8817841970012523e-16 0 1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" -8.8817841970012523e-16 0 1.1102230246251565e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape39" -p "biped:upperarm_r_fk_ctrl";
	rename -uid "93879057-48D4-366D-AF91-06AB0F45BE36";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		8.22455971873244 6.434053020832855 0
		8.22455971873244 3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -6.4340530208328541 0
		8.2245597187324417 -3.2170265104164271 5.5720507673667674
		8.22455971873244 3.2170265104164271 5.5720507673667674
		8.22455971873244 6.434053020832855 0
		;
createNode joint -n "biped:upperarm_r_ik_ctrl_offset" -p "biped:clavicle_r";
	rename -uid "C398AE6C-4982-5247-A0C9-C8866F70769C";
	setAttr ".t" -type "double3" 6.3975718078497863 0.00039705112209276194 2.5140443438154136e-07 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" -0.0010687366966966542 4.8032644764633448 0.0043035429588749929 ;
	setAttr ".ds" 2;
createNode joint -n "biped:upperarm_r_ik_ctrl_dst" -p "biped:upperarm_r_ik_ctrl_offset";
	rename -uid "7FDF50D3-4792-5C0A-A917-00A1DABF5DCF";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 0 -2.2204460492503131e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:upperarm_r_ik_ctrl" -p "biped:upperarm_r_ik_ctrl_dst";
	rename -uid "199C6A10-47A2-BB9F-5F76-A69DC257E0DF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" -8.8817841970012523e-16 0 1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" -8.8817841970012523e-16 0 1.1102230246251565e-16 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape42" -p "biped:upperarm_r_ik_ctrl";
	rename -uid "C689AE94-40CB-E542-EF3C-6299D4D31DE6";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		;
createNode joint -n "biped:arm_r_ik_eff_ctrl_offset" -p "biped:clavicle_r";
	rename -uid "8F2507A6-4E16-3E71-4CB8-A885166A74A9";
	setAttr ".t" -type "double3" 51.739844324866951 0.0032272463863023404 -5.0314041341002707 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999811 1.0000000000000211 ;
	setAttr ".jo" -type "double3" -0.00043194965905598133 5.9281805602904392 -0.00062912886667319226 ;
	setAttr ".ds" 2;
createNode joint -n "biped:arm_r_ik_eff_ctrl_dst" -p "biped:arm_r_ik_eff_ctrl_offset";
	rename -uid "7A11524B-4870-B75B-B46B-85A96C61E45B";
	setAttr ".t" -type "double3" 0 2.8421709430404007e-14 -8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:arm_r_ik_eff_ctrl" -p "biped:arm_r_ik_eff_ctrl_dst";
	rename -uid "CD170860-4663-1B52-D53E-1CBDF7F6609D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".t" -type "double3" 0 -7.2424480511669986e-15 -1.7673511851050427e-16 ;
	setAttr ".rp" -type "double3" 0 0 -1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" 0 0 -1.1102230246251565e-16 ;
	setAttr -k on ".stretch";
	setAttr -k on ".fk";
createNode joint -n "biped:hand_r_ik_ctrl_offset" -p "biped:arm_r_ik_eff_ctrl";
	rename -uid "018D9BEE-4C70-0CED-37EE-A683B602801F";
	setAttr ".t" -type "double3" 0 2.8421709430404007e-14 1.1102230246251565e-16 ;
	setAttr ".s" -type "double3" 1 0.99999999999999967 1 ;
	setAttr ".ds" 2;
createNode joint -n "biped:hand_r_ik_ctrl_dst" -p "biped:hand_r_ik_ctrl_offset";
	rename -uid "68CB3A3E-4EEB-051C-9966-F8965D01C02F";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:hand_r_ik_ctrl" -p "biped:hand_r_ik_ctrl_dst";
	rename -uid "DE720510-4E45-446A-FC90-8D8BB717F629";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape44" -p "biped:hand_r_ik_ctrl";
	rename -uid "E341020E-4119-419A-CB4E-25857433E724";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		;
createNode nurbsCurve -n "curveShape45" -p "biped:arm_r_ik_eff_ctrl";
	rename -uid "525F8981-4C32-1D00-63F2-19B65028AF55";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		7.0694657431452832 3.3907841168314294 3.3907841168316222
		7.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 -3.3907841168318176 -3.3907841168316222
		7.0694657431452832 -3.3907841168318176 -3.3907841168316222
		7.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 3.3907841168314294 3.3907841168316222
		7.0694657431452832 3.3907841168314294 3.3907841168316222
		7.0694657431452832 -3.3907841168318176 3.3907841168316222
		7.0694657431452832 -3.3907841168318176 -3.3907841168316222
		6.0694657431452832 -3.3907841168318176 -3.3907841168316222
		6.0694657431452832 -3.3907841168318176 3.3907841168316222
		7.0694657431452832 -3.3907841168318176 3.3907841168316222
		6.0694657431452832 -3.3907841168318176 3.3907841168316222
		6.0694657431452832 3.3907841168314294 3.3907841168316222
		;
createNode joint -n "biped:arm_r_ik_pv_ctrl_offset" -p "biped:clavicle_r";
	rename -uid "82E3677C-4CE8-00C3-AB69-5DBFBB7BE80B";
	setAttr ".t" -type "double3" 34.148333535458683 0.0019800687622932855 43.449433525347089 ;
	setAttr ".r" -type "double3" -2.9479041872475303e-20 1.2563191003996174e-13 7.765026077791789e-19 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999833 1.0000000000000211 ;
	setAttr ".jo" -type "double3" 179.99981535790292 -5.9280478101256495 -179.99642499463053 ;
	setAttr ".ds" 2;
createNode joint -n "biped:arm_r_ik_pv_ctrl_dst" -p "biped:arm_r_ik_pv_ctrl_offset";
	rename -uid "C5BB5DC7-4FD8-8526-7445-0F8B19836EE7";
	setAttr ".t" -type "double3" 1.0658141036401503e-14 2.8421709430404007e-14 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:arm_r_ik_pv_ctrl" -p "biped:arm_r_ik_pv_ctrl_dst";
	rename -uid "B2DA74D5-4DDB-A878-4BAF-6FA2AADFB5BB";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 0 -7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 0 -7.1054273576010019e-15 ;
	setAttr -k on ".lock";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape46" -p "biped:arm_r_ik_pv_ctrl";
	rename -uid "1A691F30-4518-4CEA-3EE9-BBB8825A0471";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 16 0 no 3
		17 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
		17
		1.9299859007241031 -3.3428320793491793 -7.7199436308058189
		-1.929985900724096 -3.3428320793491793 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		1.9299859007241031 -3.3428320793491793 -7.7199436308058189
		3.8599718014482027 -1.8269885096508027e-29 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		1.9299859007241031 3.3428320793491793 -7.7199436308058189
		3.8599718014482027 -1.8269885096508027e-29 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		-1.929985900724096 3.3428359393209788 -7.7199436308058189
		1.9299859007241031 3.3428320793491793 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		-3.8599718014481956 6.1315652066004666e-07 -7.7199436308058189
		-1.929985900724096 3.3428359393209788 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		-1.929985900724096 -3.3428320793491793 -7.7199436308058189
		-3.8599718014481956 6.1315652066004666e-07 -7.7199436308058189
		;
createNode joint -n "biped:neck_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "18333D77-466A-8058-B5DC-BFA96D2E9AE8";
	setAttr ".t" -type "double3" 14.277012657155254 -2.8487428100036344e-16 -8.5265128291212022e-14 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999956 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0 -25.855000000000015 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:neck_ctrl_dst" -p "biped:neck_ctrl_offset";
	rename -uid "1981EE3C-4915-CA5C-72D1-269A8A14A6B9";
	setAttr ".ds" 2;
createNode transform -n "biped:neck_ctrl" -p "biped:neck_ctrl_dst";
	rename -uid "A0D2A51B-452E-1F24-FD74-98A528E62324";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
createNode nurbsCurve -n "curveShape9" -p "biped:neck_ctrl";
	rename -uid "2D1F0B98-4CCC-290C-7F7F-12A30A925F4A";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		6.9244048307382613 5.2873434534551924 5.2873434534553541
		6.9244048307382613 5.2873434534551924 -5.2873434534553461
		4.1839021034327528 5.2873434534551924 -5.2873434534553461
		4.1839021034327528 -5.2873434534555219 -5.2873434534553461
		6.9244048307382613 -5.2873434534555219 -5.2873434534553461
		6.9244048307382613 5.2873434534551924 -5.2873434534553461
		4.1839021034327528 5.2873434534551924 -5.2873434534553461
		4.1839021034327528 5.2873434534551924 5.2873434534553541
		6.9244048307382613 5.2873434534551924 5.2873434534553541
		6.9244048307382613 -5.2873434534555219 5.2873434534553541
		6.9244048307382613 -5.2873434534555219 -5.2873434534553461
		4.1839021034327528 -5.2873434534555219 -5.2873434534553461
		4.1839021034327528 -5.2873434534555219 5.2873434534553541
		6.9244048307382613 -5.2873434534555219 5.2873434534553541
		4.1839021034327528 -5.2873434534555219 5.2873434534553541
		4.1839021034327528 5.2873434534551924 5.2873434534553541
		;
createNode joint -n "biped:clavicle_l_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "4E550EA7-46AB-D8B8-9CDB-408AD38228A4";
	setAttr ".t" -type "double3" 13.537999999999968 -1.2690000000000006 0.86900000000001398 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000011 0.99999999999997879 ;
	setAttr ".jo" -type "double3" 19.303502947629504 5.5981263733395039 -88.046824926964774 ;
	setAttr ".ds" 2;
createNode joint -n "biped:clavicle_l_ctrl_dst" -p "biped:clavicle_l_ctrl_offset";
	rename -uid "47E415F5-490A-AED8-DDBE-1EB54423CA5C";
	setAttr ".t" -type "double3" -2.2204460492503131e-16 0 -1.3877787807814457e-17 ;
	setAttr ".ds" 2;
createNode transform -n "biped:clavicle_l_ctrl" -p "biped:clavicle_l_ctrl_dst";
	rename -uid "7D786778-4581-6B7D-E43A-8E8AF10F08DC";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "twist" -ln "twist" -at "double";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 2.2204460492503131e-16 0 2.7755575615628914e-17 ;
	setAttr ".sp" -type "double3" 2.2204460492503131e-16 0 2.7755575615628914e-17 ;
createNode nurbsCurve -n "curveShape11" -p "biped:clavicle_l_ctrl";
	rename -uid "D608F87B-4E49-931A-C4A4-36A3A71AE868";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		5.5347363030475201 0.92001887741163391 7.1805696868865745
		5.5347363030475201 0.92001887741163391 -7.1805696868865745
		1.173245947078452 0.92001887741163391 -7.1805696868865745
		1.173245947078452 -0.92001887741163391 -7.1805696868865745
		5.5347363030475201 -0.92001887741163391 -7.1805696868865745
		5.5347363030475201 0.92001887741163391 -7.1805696868865745
		1.173245947078452 0.92001887741163391 -7.1805696868865745
		1.173245947078452 0.92001887741163391 7.1805696868865745
		5.5347363030475201 0.92001887741163391 7.1805696868865745
		5.5347363030475201 -0.92001887741163391 7.1805696868865745
		5.5347363030475201 -0.92001887741163391 -7.1805696868865745
		1.173245947078452 -0.92001887741163391 -7.1805696868865745
		1.173245947078452 -0.92001887741163391 7.1805696868865745
		5.5347363030475201 -0.92001887741163391 7.1805696868865745
		1.173245947078452 -0.92001887741163391 7.1805696868865745
		1.173245947078452 0.92001887741163391 7.1805696868865745
		;
createNode joint -n "biped:clavicle_l_ctrl_dummy" -p "bipedRNfosterParent1";
	rename -uid "379DA2F4-4BCF-E121-BA1C-2FB15F02C199";
	setAttr ".t" -type "double3" 13.537999999999968 -1.2690000000000006 0.86900000000001398 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" 19.303502947629504 5.5981263733395004 -88.046824926964774 ;
createNode joint -n "biped:spine_04_dummy" -p "biped:clavicle_l_ctrl_dummy";
	rename -uid "04B4AAFA-4C5F-AF6D-167C-5C900E7BD26E";
	setAttr ".t" -type "double3" -1.6366539948777066 -13.070335667636158 3.4829090192492602 ;
	setAttr ".r" -type "double3" 0 19.208000000000016 90 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".jo" -type "double3" -0.0001846420970914165 -5.9280478101254879 0.0035750053695315582 ;
createNode joint -n "biped:upperarm_l_ctrl_offset" -p "biped:spine_04_dummy";
	rename -uid "616308A7-43E6-99D5-68FA-0EB694947117";
	setAttr ".t" -type "double3" 13.755006812134951 -7.6323608570177255 0.24491451622700566 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1.0000000000000013 0.99999999999997868 ;
	setAttr ".jo" -type "double3" 19.212757669011435 1.0619196753954019 -89.629216479433268 ;
	setAttr ".ds" 2;
createNode joint -n "biped:upperarm_l_ctrl_dst" -p "biped:upperarm_l_ctrl_offset";
	rename -uid "31FB5D64-4A27-0969-8865-B8A0A5BD2949";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 0 -6.2172489379008766e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:upperarm_l_ctrl" -p "biped:upperarm_l_ctrl_dst";
	rename -uid "4AF8A11D-4424-59B9-F67A-02B119FF5778";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "twist" -ln "twist" -at "double";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 8.8817841970012523e-16 -2.8421709430404007e-14 1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" 8.8817841970012523e-16 -2.8421709430404007e-14 1.1102230246251565e-16 ;
	setAttr -k on ".twist";
createNode nurbsCurve -n "curveShape12" -p "biped:upperarm_l_ctrl";
	rename -uid "CAE0FD0C-4DE1-2070-F79E-5288D958CDE8";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		4.6998238222045101 2.9742249116129553 2.723991755432742
		4.6998238222045101 2.9742249116129553 -2.7679999636123878
		1.5143682233326377 4.1397161398268816 -3.8440616408356387
		1.5143682233326377 -4.1396875915671965 -3.8440616408356387
		4.6998238222045101 -2.9741963633532666 -2.7679999636123878
		4.6998238222045101 2.9742249116129553 -2.7679999636123878
		1.5143682233326377 4.1397161398268816 -3.8440616408356387
		1.5143682233326377 4.1397161398268816 3.8000534326559965
		4.6998238222045101 2.9742249116129553 2.723991755432742
		4.6998238222045101 -2.9741963633532666 2.723991755432742
		4.6998238222045101 -2.9741963633532666 -2.7679999636123878
		1.5143682233326377 -4.1396875915671965 -3.8440616408356387
		1.5143682233326377 -4.1396875915671965 3.8000534326559965
		4.6998238222045101 -2.9741963633532666 2.723991755432742
		1.5143682233326377 -4.1396875915671965 3.8000534326559965
		1.5143682233326377 4.1397161398268816 3.8000534326559965
		;
createNode joint -n "biped:upperarm_l_fk_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "25B46F6A-4DA1-A81A-DBD2-9D96FC88E4A6";
	setAttr ".t" -type "double3" 6.3975726681448926 5.6843418860808015e-14 4.1411318818518339e-14 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999978 0.99999999999999956 ;
	setAttr ".jo" -type "double3" 0.0010687366966703239 -4.8032644764633154 0.0043035429590280649 ;
	setAttr ".ds" 2;
createNode joint -n "biped:upperarm_l_fk_ctrl_dst" -p "biped:upperarm_l_fk_ctrl_offset";
	rename -uid "9A782B52-4532-7B54-DB09-97A9A14EF8F8";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 -2.8421709430404007e-14 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:upperarm_l_fk_ctrl" -p "biped:upperarm_l_fk_ctrl_dst";
	rename -uid "3D73581C-4849-F8A1-E3E5-9A81C45284BD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape13" -p "biped:upperarm_l_fk_ctrl";
	rename -uid "6B3C7CA0-49F5-1C63-44B1-33BFEDEAE602";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 1 2 3 4 5 6
		7
		8.22455971873244 6.434053020832855 0
		8.22455971873244 3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -3.2170265104164271 -5.5720507673667674
		8.2245597187324417 -6.4340530208328541 0
		8.2245597187324417 -3.2170265104164271 5.5720507673667674
		8.22455971873244 3.2170265104164271 5.5720507673667674
		8.22455971873244 6.434053020832855 0
		;
createNode joint -n "biped:upperarm_l_ik_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "0287EC5D-4155-FAEC-48A1-888E7CA4726D";
	setAttr ".t" -type "double3" 6.3975726681448926 5.6843418860808015e-14 4.1411318818518339e-14 ;
	setAttr ".s" -type "double3" 1.0000000000000004 0.99999999999999978 0.99999999999999956 ;
	setAttr ".jo" -type "double3" 0.0010687366966703239 -4.8032644764633154 0.0043035429590280649 ;
	setAttr ".ds" 2;
createNode joint -n "biped:upperarm_l_ik_ctrl_dst" -p "biped:upperarm_l_ik_ctrl_offset";
	rename -uid "431B9B7E-4AE6-2636-F057-46A53A2F327C";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 -2.8421709430404007e-14 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:upperarm_l_ik_ctrl" -p "biped:upperarm_l_ik_ctrl_dst";
	rename -uid "D674F0A3-428C-8785-7EEF-51996510BB17";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 0 0 2.2204460492503131e-16 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape16" -p "biped:upperarm_l_ik_ctrl";
	rename -uid "712E149D-4616-E275-F344-078725664E68";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		;
createNode joint -n "biped:arm_l_ik_eff_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "7A1DD4D9-407A-2C9A-6889-BDA4E3B1BAF6";
	setAttr ".t" -type "double3" 51.739799739745713 0.003376896120840911 5.0313991199442887 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.999999999999998 1.0000000000000207 ;
	setAttr ".jo" -type "double3" 0.00043194965905441672 -5.9281805602903876 -0.00062912886664063888 ;
	setAttr ".ds" 2;
createNode joint -n "biped:arm_l_ik_eff_ctrl_dst" -p "biped:arm_l_ik_eff_ctrl_offset";
	rename -uid "71E91C58-48CB-CF4C-2D6B-E4BB8B09A1B5";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 -2.8421709430404007e-14 0 ;
	setAttr ".ds" 2;
createNode transform -n "biped:arm_l_ik_eff_ctrl" -p "biped:arm_l_ik_eff_ctrl_dst";
	rename -uid "331A0A47-40E3-02BE-F25E-4797E9611BFB";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".stretch";
	setAttr -k on ".fk";
createNode joint -n "biped:hand_l_ik_ctrl_offset" -p "biped:arm_l_ik_eff_ctrl";
	rename -uid "C6592A33-436C-7F18-7908-4C813BD43197";
	setAttr ".t" -type "double3" 2.1316282072803006e-14 -2.8421709430404007e-14 -2.2204460492503131e-16 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999967 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "biped:hand_l_ik_ctrl_dst" -p "biped:hand_l_ik_ctrl_offset";
	rename -uid "19E3881B-4E15-4FFB-FCC2-4DA8656669C9";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 2.8421709430404007e-14 1.1102230246251565e-16 ;
	setAttr ".ds" 2;
createNode transform -n "biped:hand_l_ik_ctrl" -p "biped:hand_l_ik_ctrl_dst";
	rename -uid "7AFCDD5E-4796-158D-3986-2CAE793FF061";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape18" -p "biped:hand_l_ik_ctrl";
	rename -uid "58CB8AB5-4EA4-CD14-ED41-089862FB9EFC";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		17.66929470591424 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 -4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		17.66929470591424 4.4149974531345366 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 -4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		17.66929470591424 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 -4.4149974531350402 4.4149974531347862
		3.8005660854563077 4.4149974531345366 4.4149974531347862
		;
createNode nurbsCurve -n "curveShape19" -p "biped:arm_l_ik_eff_ctrl";
	rename -uid "E18FD980-4B8B-76A4-CACF-FF9CB831B2CE";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		7.0694657431452832 3.3907841168314294 3.3907841168316222
		7.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 -3.3907841168318176 -3.3907841168316222
		7.0694657431452832 -3.3907841168318176 -3.3907841168316222
		7.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 3.3907841168314294 -3.3907841168316222
		6.0694657431452832 3.3907841168314294 3.3907841168316222
		7.0694657431452832 3.3907841168314294 3.3907841168316222
		7.0694657431452832 -3.3907841168318176 3.3907841168316222
		7.0694657431452832 -3.3907841168318176 -3.3907841168316222
		6.0694657431452832 -3.3907841168318176 -3.3907841168316222
		6.0694657431452832 -3.3907841168318176 3.3907841168316222
		7.0694657431452832 -3.3907841168318176 3.3907841168316222
		6.0694657431452832 -3.3907841168318176 3.3907841168316222
		6.0694657431452832 3.3907841168314294 3.3907841168316222
		;
createNode joint -n "biped:arm_l_ik_pv_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "41B72559-4865-D24D-67FE-229012509BB8";
	setAttr ".t" -type "double3" 34.148322558772342 0.0027008529620502486 -43.449390011469148 ;
	setAttr ".r" -type "double3" -4.6590156466750688e-18 -1.232464938893869e-13 -4.6296550896975784e-18 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999822 1.0000000000000207 ;
	setAttr ".jo" -type "double3" -0.00018464209709778223 -5.9280478101256158 0.0035750053695327456 ;
createNode joint -n "biped:arm_l_ik_pv_ctrl_dst" -p "biped:arm_l_ik_pv_ctrl_offset";
	rename -uid "A549B5EA-4836-CF71-5D9C-BF950A0646E5";
	setAttr ".t" -type "double3" 0 -2.8421709430404007e-14 0 ;
createNode transform -n "biped:arm_l_ik_pv_ctrl" -p "biped:arm_l_ik_pv_ctrl_dst";
	rename -uid "B050507C-4CDF-BE9D-6BB5-A4AB8DBF5395";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".lock";
	setAttr -k on ".fk";
createNode nurbsCurve -n "curveShape20" -p "biped:arm_l_ik_pv_ctrl";
	rename -uid "7D7A31F8-4B66-1817-2146-DCBCEA2C5130";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 16 0 no 3
		17 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
		17
		1.9299859007241031 -3.3428320793491793 -7.7199436308058189
		-1.929985900724096 -3.3428320793491793 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		1.9299859007241031 -3.3428320793491793 -7.7199436308058189
		3.8599718014482027 -1.8269885096508027e-29 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		1.9299859007241031 3.3428320793491793 -7.7199436308058189
		3.8599718014482027 -1.8269885096508027e-29 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		-1.929985900724096 3.3428359393209788 -7.7199436308058189
		1.9299859007241031 3.3428320793491793 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		-3.8599718014481956 6.1315652066004666e-07 -7.7199436308058189
		-1.929985900724096 3.3428359393209788 -7.7199436308058189
		3.3384422003819194e-15 8.5708591367432678e-16 -2.7909421440597271e-08
		-1.929985900724096 -3.3428320793491793 -7.7199436308058189
		-3.8599718014481956 6.1315652066004666e-07 -7.7199436308058189
		;
createNode joint -n "biped:head_ctrl_offset" -p "bipedRNfosterParent1";
	rename -uid "94B77C37-47D4-6615-2D80-AE8A2B3CA71D";
	setAttr ".t" -type "double3" 10.106906521576931 -1.3854652458495394e-16 -1.4210854715202004e-13 ;
	setAttr ".s" -type "double3" 1.0000000000000129 0.99999999999999112 0.99999999999997147 ;
	setAttr ".jo" -type "double3" 0 6.6459999999999964 0 ;
	setAttr ".ds" 2;
createNode joint -n "biped:head_ctrl_dst" -p "biped:head_ctrl_offset";
	rename -uid "B9CB1245-4B29-1B6C-BDA4-A3AD11A5D7D1";
	setAttr ".t" -type "double3" 0 3.1554436208840472e-30 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "biped:head_ctrl" -p "biped:head_ctrl_dst";
	rename -uid "2C250FF4-4C12-9E2B-8A24-03B306366DC1";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".rp" -type "double3" 0 -3.1554436208840472e-30 2.7755575615628914e-17 ;
	setAttr ".sp" -type "double3" 0 -3.1554436208840472e-30 2.7755575615628914e-17 ;
createNode nurbsCurve -n "curveShape10" -p "biped:head_ctrl";
	rename -uid "0A3DEAE3-455A-01D1-DC87-5EAF765A6DBE";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
		16
		27.401401705233258 13.580155078380754 13.580155078380921
		27.401401705233258 13.580155078380754 -13.580155078380891
		0.74067677338191484 13.580155078380754 -13.580155078380891
		0.74067677338191484 -13.580155078381077 -13.580155078380891
		27.401401705233258 -13.580155078381077 -13.580155078380891
		27.401401705233258 13.580155078380754 -13.580155078380891
		0.74067677338191484 13.580155078380754 -13.580155078380891
		0.74067677338191484 13.580155078380754 13.580155078380921
		27.401401705233258 13.580155078380754 13.580155078380921
		27.401401705233258 -13.580155078381077 13.580155078380921
		27.401401705233258 -13.580155078381077 -13.580155078380891
		0.74067677338191484 -13.580155078381077 -13.580155078380891
		0.74067677338191484 -13.580155078381077 13.580155078380921
		27.401401705233258 -13.580155078381077 13.580155078380921
		0.74067677338191484 -13.580155078381077 13.580155078380921
		0.74067677338191484 13.580155078380754 13.580155078380921
		;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "42EBE02B-4219-1787-AD47-019BACBEED13";
	setAttr -s 93 ".lnk";
	setAttr -s 93 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "35995F51-4CE2-AD94-B228-9590E58F32C6";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 1 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "91ADA8D9-4F19-5268-24A9-B2880991447E";
createNode displayLayerManager -n "layerManager";
	rename -uid "96FCDE20-4E41-143D-AA53-C397B2A54B27";
createNode displayLayer -n "defaultLayer";
	rename -uid "0B977802-4CB3-4D8B-CEC4-B093812FA438";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F7055EAE-4620-EB85-2015-95954F1A5162";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "4CA2EB81-4370-FF6D-DAD6-D7BA78F5E3B1";
	setAttr ".g" yes;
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
createNode reference -n "bipedRN";
	rename -uid "4FD31BD8-4897-2BDB-C9F0-8EABB6101FD0";
	setAttr -s 172 ".phl";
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
	setAttr ".phl[65]" 0;
	setAttr ".phl[66]" 0;
	setAttr ".phl[67]" 0;
	setAttr ".phl[68]" 0;
	setAttr ".phl[69]" 0;
	setAttr ".phl[70]" 0;
	setAttr ".phl[71]" 0;
	setAttr ".phl[72]" 0;
	setAttr ".phl[73]" 0;
	setAttr ".phl[74]" 0;
	setAttr ".phl[75]" 0;
	setAttr ".phl[76]" 0;
	setAttr ".phl[77]" 0;
	setAttr ".phl[78]" 0;
	setAttr ".phl[79]" 0;
	setAttr ".phl[80]" 0;
	setAttr ".phl[81]" 0;
	setAttr ".phl[82]" 0;
	setAttr ".phl[83]" 0;
	setAttr ".phl[84]" 0;
	setAttr ".phl[85]" 0;
	setAttr ".phl[86]" 0;
	setAttr ".phl[87]" 0;
	setAttr ".phl[88]" 0;
	setAttr ".phl[89]" 0;
	setAttr ".phl[90]" 0;
	setAttr ".phl[91]" 0;
	setAttr ".phl[92]" 0;
	setAttr ".phl[93]" 0;
	setAttr ".phl[94]" 0;
	setAttr ".phl[95]" 0;
	setAttr ".phl[96]" 0;
	setAttr ".phl[97]" 0;
	setAttr ".phl[98]" 0;
	setAttr ".phl[99]" 0;
	setAttr ".phl[100]" 0;
	setAttr ".phl[101]" 0;
	setAttr ".phl[102]" 0;
	setAttr ".phl[103]" 0;
	setAttr ".phl[104]" 0;
	setAttr ".phl[105]" 0;
	setAttr ".phl[106]" 0;
	setAttr ".phl[107]" 0;
	setAttr ".phl[108]" 0;
	setAttr ".phl[109]" 0;
	setAttr ".phl[110]" 0;
	setAttr ".phl[111]" 0;
	setAttr ".phl[112]" 0;
	setAttr ".phl[113]" 0;
	setAttr ".phl[114]" 0;
	setAttr ".phl[115]" 0;
	setAttr ".phl[116]" 0;
	setAttr ".phl[117]" 0;
	setAttr ".phl[118]" 0;
	setAttr ".phl[119]" 0;
	setAttr ".phl[120]" 0;
	setAttr ".phl[121]" 0;
	setAttr ".phl[122]" 0;
	setAttr ".phl[123]" 0;
	setAttr ".phl[124]" 0;
	setAttr ".phl[125]" 0;
	setAttr ".phl[126]" 0;
	setAttr ".phl[127]" 0;
	setAttr ".phl[128]" 0;
	setAttr ".phl[129]" 0;
	setAttr ".phl[130]" 0;
	setAttr ".phl[131]" 0;
	setAttr ".phl[132]" 0;
	setAttr ".phl[133]" 0;
	setAttr ".phl[134]" 0;
	setAttr ".phl[135]" 0;
	setAttr ".phl[136]" 0;
	setAttr ".phl[137]" 0;
	setAttr ".phl[138]" 0;
	setAttr ".phl[139]" 0;
	setAttr ".phl[140]" 0;
	setAttr ".phl[141]" 0;
	setAttr ".phl[142]" 0;
	setAttr ".phl[143]" 0;
	setAttr ".phl[144]" 0;
	setAttr ".phl[145]" 0;
	setAttr ".phl[146]" 0;
	setAttr ".phl[147]" 0;
	setAttr ".phl[148]" 0;
	setAttr ".phl[149]" 0;
	setAttr ".phl[150]" 0;
	setAttr ".phl[151]" 0;
	setAttr ".phl[152]" 0;
	setAttr ".phl[153]" 0;
	setAttr ".phl[154]" 0;
	setAttr ".phl[155]" 0;
	setAttr ".phl[156]" 0;
	setAttr ".phl[157]" 0;
	setAttr ".phl[158]" 0;
	setAttr ".phl[159]" 0;
	setAttr ".phl[160]" 0;
	setAttr ".phl[161]" 0;
	setAttr ".phl[162]" 0;
	setAttr ".phl[163]" 0;
	setAttr ".phl[164]" 0;
	setAttr ".phl[165]" 0;
	setAttr ".phl[166]" 0;
	setAttr ".phl[167]" 0;
	setAttr ".phl[168]" 0;
	setAttr ".phl[169]" 0;
	setAttr ".phl[170]" 0;
	setAttr ".phl[171]" 0;
	setAttr ".phl[172]" 0;
	setAttr ".ed" -type "dataReferenceEdits" 
		"bipedRN"
		"bipedRN" 0
		"bipedRN" 195
		0 "|bipedRNfosterParent1|biped:head_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:arm_l_ik_pv_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:arm_l_ik_eff_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:upperarm_l_ik_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:upperarm_l_fk_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:clavicle_l_ctrl_dummy" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:clavicle_l_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:neck_ctrl_offset" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:clavicle_r" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:leg_r_ik_pv_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:leg_r_ik_eff_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:thigh_r_ik_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:thigh_r_fk_ctrl_offset" "|biped:root|biped:pelvis|biped:lowerbody" 
		"-s -r "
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
		0 "|bipedRNfosterParent1|biped:spine_04_ctrl_offset" "|biped:root|biped:pelvis" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:spine_03_ctrl_offset" "|biped:root|biped:pelvis" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:spine_02_ctrl_offset" "|biped:root|biped:pelvis" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:spine_01_ctrl_offset" "|biped:root|biped:pelvis" 
		"-s -r "
		0 "|bipedRNfosterParent1|biped:pelvis_ctrl_offset" "|biped:root" "-s -r "
		
		5 4 "bipedRN" "|biped:root.translateX" "bipedRN.placeHolderList[1]" 
		""
		5 4 "bipedRN" "|biped:root.translateY" "bipedRN.placeHolderList[2]" 
		""
		5 4 "bipedRN" "|biped:root.translateZ" "bipedRN.placeHolderList[3]" 
		""
		5 4 "bipedRN" "|biped:root.rotateX" "bipedRN.placeHolderList[4]" ""
		5 4 "bipedRN" "|biped:root.rotateY" "bipedRN.placeHolderList[5]" ""
		5 4 "bipedRN" "|biped:root.rotateZ" "bipedRN.placeHolderList[6]" ""
		5 3 "bipedRN" "|biped:root.scale" "bipedRN.placeHolderList[7]" ""
		5 4 "bipedRN" "|biped:root.scaleX" "bipedRN.placeHolderList[8]" ""
		5 4 "bipedRN" "|biped:root.scaleY" "bipedRN.placeHolderList[9]" ""
		5 4 "bipedRN" "|biped:root.scaleZ" "bipedRN.placeHolderList[10]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis.scale" "bipedRN.placeHolderList[11]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis.scale" "bipedRN.placeHolderList[12]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis.scale" "bipedRN.placeHolderList[13]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis.scale" "bipedRN.placeHolderList[14]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.scaleX" "bipedRN.placeHolderList[15]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.scaleY" "bipedRN.placeHolderList[16]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.scaleZ" "bipedRN.placeHolderList[17]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.rotateX" "bipedRN.placeHolderList[18]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.rotateY" "bipedRN.placeHolderList[19]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.rotateZ" "bipedRN.placeHolderList[20]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.translateX" "bipedRN.placeHolderList[21]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.translateY" "bipedRN.placeHolderList[22]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis.translateZ" "bipedRN.placeHolderList[23]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.translateX" "bipedRN.placeHolderList[24]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.translateY" "bipedRN.placeHolderList[25]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.translateZ" "bipedRN.placeHolderList[26]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.rotateX" "bipedRN.placeHolderList[27]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.rotateY" "bipedRN.placeHolderList[28]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.rotateZ" "bipedRN.placeHolderList[29]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.inverseMatrix" 
		"bipedRN.placeHolderList[30]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.inverseMatrix" 
		"bipedRN.placeHolderList[31]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.inverseMatrix" 
		"bipedRN.placeHolderList[32]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.inverseMatrix" 
		"bipedRN.placeHolderList[33]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.inverseMatrix" 
		"bipedRN.placeHolderList[34]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01.inverseMatrix" 
		"bipedRN.placeHolderList[35]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.translateX" 
		"bipedRN.placeHolderList[36]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.translateY" 
		"bipedRN.placeHolderList[37]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.translateZ" 
		"bipedRN.placeHolderList[38]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.rotateX" 
		"bipedRN.placeHolderList[39]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.rotateY" 
		"bipedRN.placeHolderList[40]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.rotateZ" 
		"bipedRN.placeHolderList[41]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.inverseMatrix" 
		"bipedRN.placeHolderList[42]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.inverseMatrix" 
		"bipedRN.placeHolderList[43]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.inverseMatrix" 
		"bipedRN.placeHolderList[44]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02.inverseMatrix" 
		"bipedRN.placeHolderList[45]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.translateX" 
		"bipedRN.placeHolderList[46]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.translateY" 
		"bipedRN.placeHolderList[47]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.translateZ" 
		"bipedRN.placeHolderList[48]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.rotateX" 
		"bipedRN.placeHolderList[49]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.rotateY" 
		"bipedRN.placeHolderList[50]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.rotateZ" 
		"bipedRN.placeHolderList[51]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.inverseMatrix" 
		"bipedRN.placeHolderList[52]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03.inverseMatrix" 
		"bipedRN.placeHolderList[53]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.scale" 
		"bipedRN.placeHolderList[54]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.scale" 
		"bipedRN.placeHolderList[55]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.scale" 
		"bipedRN.placeHolderList[56]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.scale" 
		"bipedRN.placeHolderList[57]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.scale" 
		"bipedRN.placeHolderList[58]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.translateX" 
		"bipedRN.placeHolderList[59]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.translateY" 
		"bipedRN.placeHolderList[60]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.translateZ" 
		"bipedRN.placeHolderList[61]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.rotateX" 
		"bipedRN.placeHolderList[62]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.rotateY" 
		"bipedRN.placeHolderList[63]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04.rotateZ" 
		"bipedRN.placeHolderList[64]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.scale" 
		"bipedRN.placeHolderList[65]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.scale" 
		"bipedRN.placeHolderList[66]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.scaleX" 
		"bipedRN.placeHolderList[67]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.scaleY" 
		"bipedRN.placeHolderList[68]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.scaleZ" 
		"bipedRN.placeHolderList[69]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.rotateX" 
		"bipedRN.placeHolderList[70]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.rotateY" 
		"bipedRN.placeHolderList[71]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.rotateZ" 
		"bipedRN.placeHolderList[72]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.translateX" 
		"bipedRN.placeHolderList[73]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.translateY" 
		"bipedRN.placeHolderList[74]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck.translateZ" 
		"bipedRN.placeHolderList[75]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.scaleX" 
		"bipedRN.placeHolderList[76]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.scaleY" 
		"bipedRN.placeHolderList[77]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.scaleZ" 
		"bipedRN.placeHolderList[78]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.rotateX" 
		"bipedRN.placeHolderList[79]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.rotateY" 
		"bipedRN.placeHolderList[80]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.rotateZ" 
		"bipedRN.placeHolderList[81]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.translateX" 
		"bipedRN.placeHolderList[82]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.translateY" 
		"bipedRN.placeHolderList[83]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head.translateZ" 
		"bipedRN.placeHolderList[84]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.scale" 
		"bipedRN.placeHolderList[85]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.scale" 
		"bipedRN.placeHolderList[86]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.scale" 
		"bipedRN.placeHolderList[87]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.scale" 
		"bipedRN.placeHolderList[88]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.scale" 
		"bipedRN.placeHolderList[89]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.scale" 
		"bipedRN.placeHolderList[90]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.rotateX" 
		"bipedRN.placeHolderList[91]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.rotateY" 
		"bipedRN.placeHolderList[92]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.rotateZ" 
		"bipedRN.placeHolderList[93]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.translateX" 
		"bipedRN.placeHolderList[94]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.translateY" 
		"bipedRN.placeHolderList[95]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l.translateZ" 
		"bipedRN.placeHolderList[96]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.scaleX" 
		"bipedRN.placeHolderList[97]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.scaleY" 
		"bipedRN.placeHolderList[98]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.scaleZ" 
		"bipedRN.placeHolderList[99]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.translateX" 
		"bipedRN.placeHolderList[100]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.translateY" 
		"bipedRN.placeHolderList[101]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.translateZ" 
		"bipedRN.placeHolderList[102]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.rotateX" 
		"bipedRN.placeHolderList[103]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.rotateY" 
		"bipedRN.placeHolderList[104]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l.rotateZ" 
		"bipedRN.placeHolderList[105]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.scaleX" 
		"bipedRN.placeHolderList[106]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.scaleY" 
		"bipedRN.placeHolderList[107]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.scaleZ" 
		"bipedRN.placeHolderList[108]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.translateX" 
		"bipedRN.placeHolderList[109]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.translateY" 
		"bipedRN.placeHolderList[110]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.translateZ" 
		"bipedRN.placeHolderList[111]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.rotateX" 
		"bipedRN.placeHolderList[112]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.rotateY" 
		"bipedRN.placeHolderList[113]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l.rotateZ" 
		"bipedRN.placeHolderList[114]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.scaleX" 
		"bipedRN.placeHolderList[115]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.scaleY" 
		"bipedRN.placeHolderList[116]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.scaleZ" 
		"bipedRN.placeHolderList[117]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.translateX" 
		"bipedRN.placeHolderList[118]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.translateY" 
		"bipedRN.placeHolderList[119]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.translateZ" 
		"bipedRN.placeHolderList[120]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.rotateX" 
		"bipedRN.placeHolderList[121]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.rotateY" 
		"bipedRN.placeHolderList[122]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l.rotateZ" 
		"bipedRN.placeHolderList[123]" ""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[124]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[125]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[126]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[127]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[128]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[129]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[130]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[131]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[132]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[133]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[134]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[135]" 
		""
		5 3 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody.scale" "bipedRN.placeHolderList[136]" 
		""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.scaleX" 
		"bipedRN.placeHolderList[137]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.scaleY" 
		"bipedRN.placeHolderList[138]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.scaleZ" 
		"bipedRN.placeHolderList[139]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.translateX" 
		"bipedRN.placeHolderList[140]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.translateY" 
		"bipedRN.placeHolderList[141]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.translateZ" 
		"bipedRN.placeHolderList[142]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.rotateX" 
		"bipedRN.placeHolderList[143]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.rotateY" 
		"bipedRN.placeHolderList[144]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l.rotateZ" 
		"bipedRN.placeHolderList[145]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.scaleX" 
		"bipedRN.placeHolderList[146]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.scaleY" 
		"bipedRN.placeHolderList[147]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.scaleZ" 
		"bipedRN.placeHolderList[148]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.translateX" 
		"bipedRN.placeHolderList[149]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.translateY" 
		"bipedRN.placeHolderList[150]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.translateZ" 
		"bipedRN.placeHolderList[151]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.rotateX" 
		"bipedRN.placeHolderList[152]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.rotateY" 
		"bipedRN.placeHolderList[153]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l.rotateZ" 
		"bipedRN.placeHolderList[154]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.scaleX" 
		"bipedRN.placeHolderList[155]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.scaleY" 
		"bipedRN.placeHolderList[156]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.scaleZ" 
		"bipedRN.placeHolderList[157]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.translateX" 
		"bipedRN.placeHolderList[158]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.translateY" 
		"bipedRN.placeHolderList[159]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.translateZ" 
		"bipedRN.placeHolderList[160]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.rotateX" 
		"bipedRN.placeHolderList[161]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.rotateY" 
		"bipedRN.placeHolderList[162]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l.rotateZ" 
		"bipedRN.placeHolderList[163]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.scaleX" 
		"bipedRN.placeHolderList[164]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.scaleY" 
		"bipedRN.placeHolderList[165]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.scaleZ" 
		"bipedRN.placeHolderList[166]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.translateX" 
		"bipedRN.placeHolderList[167]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.translateY" 
		"bipedRN.placeHolderList[168]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.translateZ" 
		"bipedRN.placeHolderList[169]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.rotateX" 
		"bipedRN.placeHolderList[170]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.rotateY" 
		"bipedRN.placeHolderList[171]" ""
		5 4 "bipedRN" "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l.rotateZ" 
		"bipedRN.placeHolderList[172]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "1E8192EE-4979-0C72-1C32-FDB69436B499";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "695EBE13-48E0-FF78-CAAE-F287035DC379";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "FE2502AA-43EE-0527-4FE1-8486E4CCA7F6";
createNode multMatrix -n "biped:pelvis_ctrl_matrixSum";
	rename -uid "D6D90FE3-4EFC-F905-8F78-81BFAEEF3639";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "biped:pelvis_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "BB6871B5-4B1E-6DF9-2368-3DA9181EE80D";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:pelvis_ctrl_constrainR_mm";
	rename -uid "A87D19F4-44C4-DFF8-21B9-B2B5A84ADF36";
createNode decomposeMatrix -n "biped:pelvis_ctrl_constrainR_dm";
	rename -uid "A39A6174-4FD9-735F-4884-A29213EB5BE6";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "26CB841D-45B4-3BDF-EAEB-BF9BFAFCE306";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:spine_01_ctrl_matrixSum";
	rename -uid "3A521987-4428-DEF4-685F-36BB969D36C9";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:spine_02_ctrl_matrixSum";
	rename -uid "88D118E6-47AA-E476-8CAF-14A4A836D5A8";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:spine_03_ctrl_matrixSum";
	rename -uid "A1039F2C-49C5-4D42-7006-7BA6E845DC7A";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:spine_04_ctrl_matrixSum";
	rename -uid "3BF2DB3C-4CF6-F0B0-069B-6099E8FFF9D3";
	setAttr -s 3 ".i";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation1";
	rename -uid "13FC9623-4BBC-654E-AAC2-5D9A49DB8EB2";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 0;
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "7F78D022-49D3-BCCD-7D7F-478992E9D731";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "E2CE1AA2-4E4B-177B-233F-E789213807F0";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "6036CA07-46EA-6523-5650-51867F4B17F2";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "436CD837-4FA1-5AE1-FBBB-7D9F5BE33BCB";
createNode eulerToQuat -n "eulerToQuat1";
	rename -uid "3D06A88A-436E-35FB-F43E-6F8367B5EBDC";
createNode eulerToQuat -n "eulerToQuat2";
	rename -uid "32D591C2-49FF-FA33-A01C-A88111E47AB3";
	setAttr ".irt" -type "double3" 0 0.61099999999977017 89.999999999999986 ;
createNode quatInvert -n "quatInvert1";
	rename -uid "D6098C81-4DEE-BAA4-6EB2-D3BE4409DB28";
createNode quatProd -n "quatProd1";
	rename -uid "7BD0E7AF-4EC0-ACCE-DE38-9D8F503B8E26";
createNode quatToEuler -n "quatToEuler1";
	rename -uid "99A4D7D7-46A4-251C-A4C2-1085EDF1DC49";
createNode decomposeRotate -n "decomposeRotate1";
	rename -uid "D04324C0-45E1-2AB7-BE76-B1A04007CD01";
createNode composeRotate -n "composeRotate1";
	rename -uid "4956D798-4697-F3F7-FFF0-1F9AFA797523";
createNode eulerToQuat -n "eulerToQuat3";
	rename -uid "C631B77A-4CA0-D9F2-EA36-70AEE3C39D31";
createNode quatProd -n "quatProd2";
	rename -uid "746204D1-4483-D5E0-D541-599D8A7E0D0A";
createNode quatToEuler -n "quatToEuler2";
	rename -uid "58045409-401D-D233-8457-B9A3CACB4F3C";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation2";
	rename -uid "1B5853E2-445C-5A9E-5376-83A79E96F802";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "97C9EB7E-4EC4-6156-DEDA-7BB93CD753AF";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "909D462D-419D-D40F-75E2-CD9609B081BD";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "732BA2C0-414D-EB53-24D6-CB86AC767BAC";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "A916DCCD-41DB-F171-4B5B-9D9C5F937E35";
createNode eulerToQuat -n "eulerToQuat4";
	rename -uid "179DFF01-4375-587A-EAE7-76B04D4115C9";
createNode eulerToQuat -n "eulerToQuat5";
	rename -uid "755498C2-4B37-CDDB-26FA-A680E1686ACD";
	setAttr ".irt" -type "double3" 0 -8.0072415268728783 89.999999999999986 ;
createNode quatInvert -n "quatInvert2";
	rename -uid "1C726687-4AE8-D946-3815-A5B8F97212EC";
createNode quatProd -n "quatProd3";
	rename -uid "1001DDAB-466D-AC0F-1AFE-66B704C1EEC0";
createNode quatToEuler -n "quatToEuler3";
	rename -uid "6DD286E5-4487-9751-E665-1082541BED6D";
createNode decomposeRotate -n "decomposeRotate2";
	rename -uid "BB2D792D-4EFF-79B1-BA22-D3BB77F0E54F";
createNode composeRotate -n "composeRotate2";
	rename -uid "FE24324A-4696-3F46-8DE9-5481C6D0B166";
createNode eulerToQuat -n "eulerToQuat6";
	rename -uid "C458A297-48D0-0615-AD0B-4F9EA1C54C06";
createNode quatProd -n "quatProd4";
	rename -uid "65A83897-4DF9-AA02-A79E-F784C10E004A";
createNode quatToEuler -n "quatToEuler4";
	rename -uid "6B8D32BD-49ED-5D4F-78A1-FA9063BE0977";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation3";
	rename -uid "47F7C84F-4FF5-80BD-0C16-4999CC0FF69A";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2;
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "7E11D50C-4D57-809A-6B63-7289F635E7FD";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "8FF121EC-4D8F-D756-E558-38A5C8F9BAFE";
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "8E7B9239-4D56-E45E-026E-05904C56FA3D";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "1F1B3DCB-401F-E8E7-8226-A8AC7DC6BC8D";
createNode eulerToQuat -n "eulerToQuat7";
	rename -uid "3040AEA8-4E43-6AAD-4ECD-6EBFD296F7F1";
createNode eulerToQuat -n "eulerToQuat8";
	rename -uid "37ACB29A-451D-F94D-F51A-008BC3735D73";
	setAttr ".irt" -type "double3" 0 -5.927660164620205 89.999999999999986 ;
createNode quatInvert -n "quatInvert3";
	rename -uid "163C37FF-4EDD-0AC7-5892-7784175D4536";
createNode quatProd -n "quatProd5";
	rename -uid "94C26EB9-4CA5-396D-F6A2-FBB0868C66BB";
createNode quatToEuler -n "quatToEuler5";
	rename -uid "C74F1B56-4CD0-AC6A-83A8-C59EC47FFAE7";
createNode decomposeRotate -n "decomposeRotate3";
	rename -uid "22E3FE09-4E39-CD8E-F749-27A1F5BC9FA3";
createNode composeRotate -n "composeRotate3";
	rename -uid "8B732C12-4C4F-E20D-1DAB-E185092DD007";
createNode eulerToQuat -n "eulerToQuat9";
	rename -uid "2DC67E83-426C-0084-228A-5586AA73C1BE";
createNode quatProd -n "quatProd6";
	rename -uid "623A32AF-447E-6D8B-3666-4190FBB8EB7E";
createNode quatToEuler -n "quatToEuler6";
	rename -uid "26D68059-4119-967F-1B69-09849B7F1A00";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation4";
	rename -uid "7E139305-448C-F77B-CA18-3885A2764254";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2.999;
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "F9848321-4236-FCF0-81F6-EA95236FC8EB";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "5B4FA3A9-49FE-A948-C7F5-DB97BD5DB742";
createNode decomposeMatrix -n "decomposeMatrix17";
	rename -uid "D30FB346-4D8F-DA8B-C0F8-6980A5886AEE";
createNode decomposeMatrix -n "decomposeMatrix18";
	rename -uid "B8383277-4DAE-55FE-6BE5-9899E7375F28";
createNode eulerToQuat -n "eulerToQuat10";
	rename -uid "E7BC2D3F-408C-3027-DDE1-87B72C5916F3";
createNode eulerToQuat -n "eulerToQuat11";
	rename -uid "67780A95-472B-AF22-CBED-74A7FADBE34F";
	setAttr ".irt" -type "double3" 0 -0.60069666218575912 89.999999999999986 ;
createNode quatInvert -n "quatInvert4";
	rename -uid "9794A884-462B-9691-9600-99867BFD3FF7";
createNode quatProd -n "quatProd7";
	rename -uid "17517F48-410B-2966-FBB6-898F248CAB2C";
createNode quatToEuler -n "quatToEuler7";
	rename -uid "0A0F0F9C-4AE1-957A-9F7A-1A95051B4FB0";
createNode decomposeRotate -n "decomposeRotate4";
	rename -uid "6CF33B49-4A04-4733-5187-968300503952";
createNode composeRotate -n "composeRotate4";
	rename -uid "2E44969B-4011-921D-EC98-E29DE7D1F9F0";
createNode eulerToQuat -n "eulerToQuat12";
	rename -uid "592413D3-448D-7873-044C-0E954E96A366";
createNode quatProd -n "quatProd8";
	rename -uid "8643C6E2-49B7-7AD1-EEC6-D1BA13187D37";
createNode quatToEuler -n "quatToEuler8";
	rename -uid "16ACF256-49E0-A963-648B-A1925C81F176";
createNode math_Multiply -n "math_Multiply1";
	rename -uid "5C633A5F-4314-5906-4C3C-3B98391EB6B4";
	setAttr ".input2" 1;
createNode axisAngleToQuat -n "axisAngleToQuat1";
	rename -uid "D0C3EC91-4766-9B68-AECA-33A8434533EF";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion1";
	rename -uid "CB2F962A-4496-EF5D-D9DD-4A82E76F6DBB";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply2";
	rename -uid "FCF9B214-4622-7A86-97DB-21A5A61A1822";
createNode axisAngleToQuat -n "axisAngleToQuat2";
	rename -uid "A824B8BF-4EC4-B0AF-FD58-479813E6F6F1";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion2";
	rename -uid "563EE01D-42F2-5D6F-9057-07B5344D6097";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd9";
	rename -uid "D2530C3E-49D4-975A-5B64-CA98BE34D61E";
createNode math_Multiply -n "math_Multiply3";
	rename -uid "42782E63-47E2-7E01-AC80-45B15600979B";
	setAttr ".input2" 0.8620390115269051;
createNode axisAngleToQuat -n "axisAngleToQuat3";
	rename -uid "16ED3642-4C9D-EE8D-5FB8-A38ABBC9BC1E";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion3";
	rename -uid "0AA93B09-43DF-5BE1-0F38-6DAB3DE7432B";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply4";
	rename -uid "ADE266A4-4807-58B1-19EB-EEA82EF082D2";
	setAttr ".input2" 0.1379609884730949;
createNode axisAngleToQuat -n "axisAngleToQuat4";
	rename -uid "D15AA0B1-4872-FCD1-67F3-21A35F148103";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion4";
	rename -uid "36E2FF0A-4856-32CD-07DE-C691851581BD";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd10";
	rename -uid "1E3F874D-43FC-4B8A-4D88-D6B574EFD267";
createNode math_Multiply -n "math_Multiply5";
	rename -uid "36576A5A-4587-57B2-7E82-52BE3E85862F";
	setAttr ".input2" 0.40273127799183223;
createNode axisAngleToQuat -n "axisAngleToQuat5";
	rename -uid "247BA1C5-4C54-13F5-D231-B69D03292EB8";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion5";
	rename -uid "04A2E058-41B2-43F0-448B-0E8727A9D2A1";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply6";
	rename -uid "154918A7-438B-C55C-6AA6-448EDF31953B";
	setAttr ".input2" 0.59726872200816783;
createNode axisAngleToQuat -n "axisAngleToQuat6";
	rename -uid "9EB0B263-4B7F-629C-5CC3-7497473794ED";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion6";
	rename -uid "9D23F905-4226-2A5D-ED94-8E936D79F069";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd11";
	rename -uid "69184B7B-438E-75E9-60D6-9DA4F07FEB33";
createNode math_Multiply -n "math_Multiply7";
	rename -uid "6C698114-43EB-882E-8FE7-79BD4C1434BB";
createNode axisAngleToQuat -n "axisAngleToQuat7";
	rename -uid "905BB92B-468E-47F1-9AEA-38A4B816EAE1";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion7";
	rename -uid "78060C48-4A3D-7A54-3CE6-33827F3A1107";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply8";
	rename -uid "E4A3834F-401D-03AB-A2B0-0985C35DF8F5";
	setAttr ".input2" 1;
createNode axisAngleToQuat -n "axisAngleToQuat8";
	rename -uid "998D6D3B-4006-BD00-B786-2EBD6BCDF052";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion8";
	rename -uid "7755DBC8-4970-C034-F890-F2861B7A17AA";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd12";
	rename -uid "59671BAA-4CE0-61F7-DE3A-EE9A63996B89";
createNode multMatrix -n "multMatrix1";
	rename -uid "D19D70CE-4F94-49C5-D502-7DBA8082B429";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 -4.0054765060304476e-15 0 0 1 0 0 4.0072112295064244e-15 0 1 0
		 0 3.1554436208840472e-30 0 1;
createNode decomposeMatrix -n "decomposeMatrix19";
	rename -uid "75927FB2-42A7-6A40-D6D8-9098645CF0F5";
createNode multMatrix -n "multMatrix2";
	rename -uid "98AD76D4-4179-A1FC-F415-DB9E32E6AF90";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 -4.0054765060304476e-15 0 0 1 0 0 4.0072112295064244e-15 0 1 0
		 0 6.3108872417680944e-30 0 1;
createNode multMatrix -n "multMatrix3";
	rename -uid "E79C5C3A-4267-CED9-99D2-44BB327E38EE";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0 -1 0 0 0.99994314049895583 0 0.010663759613071496 0
		 -0.010663759613071496 0 0.99994314049895594 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix20";
	rename -uid "B1D06294-45D8-6C89-D78C-059E263AD77C";
createNode quatProd -n "quatProd13";
	rename -uid "6E69255C-4BEB-3E60-86AF-34B6D71F5F0E";
createNode quatToEuler -n "quatToEuler9";
	rename -uid "78543D69-4C2F-6CED-3B34-FFABEED2AFB1";
createNode multMatrix -n "multMatrix4";
	rename -uid "A7EB0FCF-46B6-7122-3659-C6B008C11A43";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.99898653334573251 5.5205036463072327e-16 0.045010067694639805 0
		 -5.4969943649989954e-16 1.0000000000000002 7.7326066844569219e-17 0 -0.045010067694639805 -8.0440499277807964e-17 0.9989865333457324 0
		 0 0 1.7763568394002505e-15 1;
createNode decomposeMatrix -n "decomposeMatrix21";
	rename -uid "613A3026-4324-64B7-8DB2-EC9FB19D8A69";
createNode multMatrix -n "multMatrix5";
	rename -uid "24DE8FD9-421F-9C01-36F1-35ABD030C39E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.99898653334573251 5.5205036463072327e-16 0.045010067694639805 0
		 -5.4969943649989954e-16 1.0000000000000002 7.7326066844569219e-17 0 -0.045010067694639805 -8.0440499277807964e-17 0.9989865333457324 0
		 0 -6.3108872417680944e-30 3.5527136788005009e-15 1;
createNode multMatrix -n "multMatrix6";
	rename -uid "EB8137DE-44F3-5E39-6F57-1BA2DF9CBB72";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.98096193480945659 0 -0.19420010930709417 0 0 1 0 0
		 0.19420010930709417 0 0.9809619348094567 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix22";
	rename -uid "5A392F4E-40EC-3260-C987-80B525119F35";
createNode quatProd -n "quatProd14";
	rename -uid "D53B7BCF-49A0-EE1B-DD87-C4B5FE92C0D5";
createNode quatToEuler -n "quatToEuler10";
	rename -uid "A7389DFB-4B42-0F6D-38E7-A787F366B14F";
createNode multMatrix -n "multMatrix7";
	rename -uid "1F712179-421E-7531-FBEF-E991B1F9F4EA";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.99569941413086338 3.3484871516358021e-16 -0.092642736895322722 0
		 -3.3128602427496566e-16 1 3.4396728286156387e-17 0 0.092642736895322708 -3.6890331045398928e-18 0.99569941413086305 0
		 0 -1.2621774483536189e-29 1.7763568394002505e-15 1;
createNode decomposeMatrix -n "decomposeMatrix23";
	rename -uid "CD2A4CBF-4452-AA5A-5A82-17915E95F642";
createNode multMatrix -n "multMatrix8";
	rename -uid "74BDB351-42AB-6B28-E72D-AD976F5B99BC";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.99569941413086338 3.3484871516358021e-16 -0.092642736895322722 0
		 -3.3128602427496566e-16 1 3.4396728286156387e-17 0 0.092642736895322708 -3.6890331045398928e-18 0.99569941413086305 0
		 0 -1.5777218104420236e-29 1.7763568394002505e-15 1;
createNode multMatrix -n "multMatrix9";
	rename -uid "DCC4D1E9-45D5-E1AD-38E4-9E889810C862";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.98488342757406566 0 0.17321845770575359 0 0 1 0 0
		 -0.17321845770575359 0 0.98488342757406588 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix24";
	rename -uid "AB52529E-4918-562D-938B-EB99983D8A3D";
createNode quatProd -n "quatProd15";
	rename -uid "56D3AEC2-447D-C797-CCF4-4984498FFAA4";
createNode quatToEuler -n "quatToEuler11";
	rename -uid "BEC39BE1-49E4-B468-F333-DD86B5040D0D";
createNode multMatrix -n "multMatrix10";
	rename -uid "C3CFAA53-4331-0F01-CC95-68A01F16CF1B";
	setAttr -s 5 ".i";
	setAttr ".i[0]" -type "matrix" 0.94082934264902029 3.1453484824543132e-16 -0.33888072829627403 0
		 -3.3304860268468009e-16 1 3.4918543049373738e-18 0 0.33888072829627414 1.0960579865171745e-16 0.94082934264902007 0
		 0.0085179675361786167 7.7294501476320937e-19 8.3984524712477082e-07 1;
createNode decomposeMatrix -n "decomposeMatrix25";
	rename -uid "24125691-4D00-8117-5E7A-648E16CEAEF4";
createNode multMatrix -n "multMatrix11";
	rename -uid "917601C8-465B-50C2-11CA-8092DCF2A8E2";
	setAttr -s 5 ".i";
	setAttr ".i[0]" -type "matrix" 0.94082934264902029 3.1453484824543132e-16 -0.33888072829627403 0
		 -3.3304860268468009e-16 1 3.4918543049373738e-18 0 0.33888072829627414 1.0960579865171745e-16 0.94082934264902007 0
		 0.0085179675361644058 7.7294501476636482e-19 8.398452462365924e-07 1;
createNode multMatrix -n "multMatrix12";
	rename -uid "D5C10745-4892-B59F-282A-30B987E63CCA";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.94076246979469991 0 0.33906632894726685 0 0 1 0 0
		 -0.33906632894726685 0 0.94076246979470013 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix26";
	rename -uid "A1EF96ED-44F6-26D6-E5A5-5EA23D61A348";
createNode quatProd -n "quatProd16";
	rename -uid "77799828-488B-E97D-7208-88845C1AF23B";
createNode quatToEuler -n "quatToEuler12";
	rename -uid "71BC78A8-4539-D35E-B630-FC84F92751F8";
createNode multMatrix -n "biped:neck_ctrl_matrixSum";
	rename -uid "8813872F-4157-284A-633C-7298F04AD25A";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "biped:neck_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "0F7188AE-498B-6B4C-7808-638BBCFB3B5F";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:neck_ctrl_constrainR_mm";
	rename -uid "0340C881-4463-EC2D-013B-5498CFCC08ED";
	setAttr -s 2 ".i";
	setAttr ".i[3]" -type "matrix" 0.89990056479604563 0 -0.4360951426922316 0 0 1 0 0
		 0.4360951426922316 0 0.89990056479604563 0 0 0 0 1;
createNode decomposeMatrix -n "biped:neck_ctrl_constrainR_dm";
	rename -uid "CD809325-4804-1390-D8FF-D1B3A41F431B";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix27";
	rename -uid "3C59A868-4F5D-3CC8-17E3-CEA41C30A858";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:head_ctrl_matrixSum";
	rename -uid "F2DCD0BE-47A6-0760-02DB-53AC61B1F05D";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "biped:head_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "2FE7B278-46E7-AB34-176D-3F9C3190C9F7";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:head_ctrl_constrainR_mm";
	rename -uid "30E27F2F-435F-E485-7D4C-3F92C18DC3F3";
	setAttr -s 2 ".i";
	setAttr ".i[3]" -type "matrix" 0.99328016800234431 0 0.11573464413577607 0 0 1 0 0
		 -0.11573464413577607 0 0.9932801680023442 0 0 0 0 1;
createNode decomposeMatrix -n "biped:head_ctrl_constrainR_dm";
	rename -uid "59106D79-4F01-F17A-CC7B-E18A135F327B";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix28";
	rename -uid "0A9182D5-4EF9-1A72-EB0C-55891A298711";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:clavicle_l_ctrl_matrixSum";
	rename -uid "B7EEF8A6-4E50-0A8A-ADBE-548C9AFA659B";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:upperarm_l_ctrl_matrixSum";
	rename -uid "EFE55E80-4E64-406A-F640-AABD609E2E1E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix29";
	rename -uid "BE61D4B3-454F-43A8-D6B6-7A8BE0A74B7C";
createNode decomposeMatrix -n "decomposeMatrix30";
	rename -uid "03260139-43BC-62BD-DE69-4B816E051CE4";
createNode math_SubtractVector -n "math_SubtractVector1";
	rename -uid "3A1E43F9-4D84-B78E-F66C-AC8F8827AA60";
createNode aimMatrix -n "aimMatrix1";
	rename -uid "2DF53A0E-4356-C9A8-8279-5C92B21B1571";
createNode multMatrix -n "multMatrix13";
	rename -uid "97B6C68F-4949-B3BD-DE9F-BD99CB98766E";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.033920179322931468 0.9443315006548626 -0.32724217073237294 0
		 -0.99465237631492343 -6.2061946289562742e-05 -0.10327945797394052 0 -0.097550354821375695 0.32899546048425976 0.93927946600304935 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix31";
	rename -uid "7EF9BDF5-4A8B-D1E0-C859-6F9A23B66B7E";
createNode decomposeRotate -n "decomposeRotate5";
	rename -uid "77992DC6-4C8D-1932-FEDA-77AD7AA34948";
createNode composeRotate -n "composeRotate5";
	rename -uid "BD9B9943-4E71-B1C1-A816-B880002A684B";
createNode eulerToQuat -n "eulerToQuat13";
	rename -uid "161E81A7-42A8-50D7-C4EB-CFBE6B68956E";
createNode axisAngleToQuat -n "axisAngleToQuat9";
	rename -uid "79B4859E-48C8-DE30-6427-2CB4423A17A7";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion9";
	rename -uid "C54C2078-4B63-4A24-8CB6-DD8598CB2664";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd17";
	rename -uid "A7E93705-4014-BC6D-BF63-1793070F6DDE";
createNode quatToEuler -n "quatToEuler13";
	rename -uid "F3CE90B4-4A0A-69E4-1E2A-73AC648A96E7";
createNode decomposeMatrix -n "decomposeMatrix32";
	rename -uid "959C9C10-480B-2678-E157-979A2C30AFF5";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "biped:upperarm_l_fk_ctrl_matrixSum";
	rename -uid "A2A2D7E0-4445-CFE4-0185-8C93E6136744";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:forearm_l_fk_ctrl_matrixSum";
	rename -uid "B4C823A1-4AC0-6C6A-426B-238EC6F3C490";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:hand_l_fk_ctrl_matrixSum";
	rename -uid "4538A1B5-439F-DA11-DBE7-1FB1D146D56A";
	setAttr -s 3 ".i";
createNode composeMatrix -n "biped:clavicle_l_composeScaleMatrix_cm";
	rename -uid "62F35527-4203-94D4-0E20-6EBC3236D8AD";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "66977DF5-44AF-0B09-402E-72BF9C86EBBA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:upperarm_l_fk_ctrl_constrainR_mm";
	rename -uid "F93B1D2F-45F7-45D7-7F70-FB9BD5B86441";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99648808720384319 -7.6672893739619964e-05 -0.08373461758492258 0
		 7.4847211015374821e-05 0.99999999688788666 -2.4942364627554065e-05 0 0.083734619236734226 1.858746662638173e-05 0.99648808984141168 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:upperarm_l_fk_ctrl_constrainR_dm";
	rename -uid "D8597AB2-4A21-3986-0F64-8EA276B72801";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix33";
	rename -uid "3FD51DEB-47BD-8A0B-52D6-6189311CBAED";
createNode composeMatrix -n "biped:upperarm_l_fk_composeScaleMatrix_cm";
	rename -uid "69866F67-4A70-31B4-12A8-AFBEF2FDAABD";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "17ACC23D-4282-737E-38F5-658E05104F76";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:forearm_l_fk_ctrl_constrainR_mm";
	rename -uid "F49AE692-404D-C134-383F-11A6F22C7F30";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99857926818151443 -1.6272932607744482e-09 -0.053286444411980355 0
		 -2.0679515313825692e-25 0.99999999999999956 -3.0538597174792621e-08 0 0.053286444411980376 3.049521001809448e-08 0.99857926818151399 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:forearm_l_fk_ctrl_constrainR_dm";
	rename -uid "EC4E041F-4040-3621-BB5C-6D8E58A41AD3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix34";
	rename -uid "C15D5210-48F6-658A-CD5A-87B566EF2441";
createNode composeMatrix -n "biped:forearm_l_fk_composeScaleMatrix_cm";
	rename -uid "300FFAB5-4245-0375-7380-A98564E2C11D";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "0BCBA13A-40AB-E80B-888D-40BCD152CED4";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:hand_l_fk_ctrl_constrainR_mm";
	rename -uid "A07B0DD4-4280-67C8-BF28-0E9615BFA65B";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99943293930340527 8.4542902498338559e-05 0.033671838201283971 0
		 -8.5265788344771683e-05 0.99999999616421953 2.0032624573520802e-05 0 -0.03367183637850997 -2.2892320688725602e-05 0.99943294267841709 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:hand_l_fk_ctrl_constrainR_dm";
	rename -uid "FCE536D7-4DD9-0176-CF93-BD99D5EDD926";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix35";
	rename -uid "E12C9A1D-4D7D-3F1D-A49F-92B8E34A367F";
createNode multMatrix -n "biped:upperarm_l_ik_ctrl_matrixSum";
	rename -uid "53F649A9-4545-B2E4-48CE-3A8A0F2D1409";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:forearm_l_ik_ctrl_matrixSum";
	rename -uid "F81DFCE7-4125-EF44-BD42-19B77BB5513D";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:arm_l_ik_eff_ctrl_matrixSum";
	rename -uid "2C7228EA-4194-5E64-2B95-BC95CB199843";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:hand_l_ik_ctrl_matrixSum";
	rename -uid "CD1BC372-4B87-766A-D319-D5B54E98227A";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:arm_l_ik_pv_ctrl_matrixSum";
	rename -uid "A5772E44-47C4-1561-4672-F99DCF6EC1B6";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:upperarm_l_ik_ctrl_constrainT_mm";
	rename -uid "1030E0CE-40D3-8CAD-C0CE-D59B13B3D13D";
createNode decomposeMatrix -n "biped:upperarm_l_ik_ctrl_constrainT_dm";
	rename -uid "7A25B8E8-42B9-D16F-9E95-B3A1DC3ED562";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode decomposeMatrix -n "decomposeMatrix36";
	rename -uid "1875A5D4-410A-FA98-9EAA-BD86C4E8D603";
createNode decomposeMatrix -n "decomposeMatrix37";
	rename -uid "AC154707-443D-518F-E96A-4C8440B5BCF6";
createNode decomposeMatrix -n "decomposeMatrix38";
	rename -uid "99552C64-4B33-2DED-5CB3-89B3C10F2842";
createNode mue_ikTwoBone -n "mue_ikTwoBone1";
	rename -uid "3E8F1EBF-40D3-3F9D-86D0-B0A08D35D199";
createNode math_Multiply -n "len_up";
	rename -uid "A82C82D0-4391-48D5-9A8E-8CA0E177D967";
	setAttr ".input2" 22.797626087634626;
createNode math_Multiply -n "len_low";
	rename -uid "75170A77-4028-321D-1575-048353E9EA67";
	setAttr ".input2" 22.839113834525737;
createNode composeMatrix -n "composeMatrix1";
	rename -uid "9023CC10-4D4E-577B-A088-C18DA5A6241B";
createNode multMatrix -n "multMatrix14";
	rename -uid "B4A11A50-45EA-245D-5DC5-30B24E9C2E8F";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.99648808720384319 -7.6672893739619964e-05 -0.08373461758492258 0
		 7.4847211015374821e-05 0.99999999688788666 -2.4942364627554065e-05 0 0.083734619236734226 1.858746662638173e-05 0.99648808984141168 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix39";
	rename -uid "6AC8AD66-4B27-D107-329E-24AD5D97F380";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "5BB1FCE2-4ABC-5AB4-1768-929DF08FB7A6";
createNode multMatrix -n "multMatrix15";
	rename -uid "82B87476-43AC-4537-E0CB-FC8179D3080C";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.99857926818151443 -1.6272932607744482e-09 -0.053286444411980355 0
		 -2.0679515313825692e-25 0.99999999999999956 -3.0538597174792621e-08 0 0.053286444411980376 3.049521001809448e-08 0.99857926818151399 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix40";
	rename -uid "89820BD9-4F8F-78C0-9563-3184710DE2D5";
createNode multMatrix -n "biped:hand_l_ik_ctrl_constrainR_mm";
	rename -uid "CD1FC7A0-4535-6697-4B79-17889DB42B07";
	setAttr -s 6 ".i";
	setAttr ".i[5]" -type "matrix" 0.99943293930340527 8.4542902498338559e-05 0.033671838201283971 0
		 -8.5265788344771683e-05 0.99999999616421953 2.0032624573520802e-05 0 -0.03367183637850997 -2.2892320688725602e-05 0.99943294267841709 0
		 0 0 0 1;
createNode composeMatrix -n "composeMatrix3";
	rename -uid "432E4B2C-4ECE-AF75-08D0-A8B43C7E1763";
createNode decomposeMatrix -n "biped:hand_l_ik_ctrl_constrainR_dm";
	rename -uid "CA4912FD-4B9C-10C9-607E-D3A6BB986B55";
createNode distanceBetween -n "distanceBetween1";
	rename -uid "44369634-4B33-7B40-31AC-A6AA9E44E740";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "881EF436-429A-652B-3762-5B8928DC030A";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 45.636742 1 1 ;
createNode condition -n "condition1";
	rename -uid "49F6AFB8-4D8A-2EDE-FA32-9E842D530933";
	setAttr ".op" 2;
	setAttr ".st" 45.636741638183594;
createNode mue_choiceTransform -n "mue_choiceTransform1";
	rename -uid "A897414B-4287-1161-1EAC-FFBD0E019251";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "E42ED804-424E-2AEB-56CF-17BFEA0C01F0";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "641D3882-43C9-C9B0-85A4-6DB1F27A08F8";
createNode distanceBetween -n "distanceBetween2";
	rename -uid "1592CFD3-465D-042D-D8BE-EDAA68E96206";
createNode distanceBetween -n "distanceBetween3";
	rename -uid "5DFFCAB6-4E22-2F9B-9305-2F9FC7BDD49E";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "37C753F8-4BD4-6585-4B60-27A6D105AC8E";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 22.797626 22.839113 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform2";
	rename -uid "D45B140B-401B-C7D6-E97F-ADBCD6D89B08";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform3";
	rename -uid "1D16256F-4C25-9AFF-87A1-2DB522D0E8DC";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform4";
	rename -uid "DE7F64D5-40E8-0EB2-B58A-5B9E3663DC85";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform5";
	rename -uid "8BACAA5D-44B3-EB48-1EE0-47B6CDC6EF8F";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform6";
	rename -uid "7E632D1D-4609-478F-61FF-4EA41C3FB5A2";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse1";
	rename -uid "8289908A-4532-84F9-7B7C-C3BA7D91A1D7";
createNode multMatrix -n "biped:thigh_l_fk_ctrl_matrixSum";
	rename -uid "40FD4F47-4D30-79D4-5C77-859960546A14";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:calf_l_fk_ctrl_matrixSum";
	rename -uid "57FBED88-4627-7DDF-2474-24B06CD90EB1";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:foot_l_fk_ctrl_matrixSum";
	rename -uid "9A8DAF31-459F-4507-6565-2AA5BEAE20EC";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:ball_l_fk_ctrl_matrixSum";
	rename -uid "91719443-4F92-3FB7-5A6E-4381D4076A9A";
	setAttr -s 3 ".i";
createNode composeMatrix -n "biped:lowerbody_composeScaleMatrix_cm";
	rename -uid "D06E757F-4AF7-CBBF-BD9B-1FBFE3039B77";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "BC6648FB-4FC0-9522-2D97-759D5D8EB694";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:thigh_l_fk_ctrl_constrainR_mm";
	rename -uid "EF1068AD-486D-7006-F4B5-478BE574E5DD";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" -0.01141509084065943 0.99993467397446245 0.00058607566513212313 0
		 -0.99861751264517451 -0.011430126133079333 0.051307072172818442 0 0.051310419404487398 4.0946668488478977e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:thigh_l_fk_ctrl_constrainR_dm";
	rename -uid "8D035BF7-4015-B2F3-3216-D9B263CF0663";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix41";
	rename -uid "3D667209-423F-0CA1-F2FE-D8A6865430BF";
createNode composeMatrix -n "biped:thigh_l_fk_composeScaleMatrix_cm";
	rename -uid "B7DA6E13-40F9-DD44-1297-DA8B4CC00A51";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "C35FB46C-47DF-99F0-D66D-6095FD901FDA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:calf_l_fk_ctrl_constrainR_mm";
	rename -uid "212926F9-44F9-A08E-5CC7-43930B22BA13";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.9937537993695793 0 0.1115947410881271 0 0 1 0 0
		 -0.1115947410881271 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "biped:calf_l_fk_ctrl_constrainR_dm";
	rename -uid "1D7BE68A-407F-3CD4-CEB5-6195A9894E7E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix42";
	rename -uid "0738EC0B-4435-1594-CB26-80B074566366";
createNode composeMatrix -n "biped:calf_l_fk_composeScaleMatrix_cm";
	rename -uid "9DFBD6C6-4BAF-285C-16AA-3BADC680B69E";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "F53A8F0D-434A-F973-1705-F69995F193FC";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:foot_l_fk_ctrl_constrainR_mm";
	rename -uid "31B74E9A-407D-E7AB-973A-1CAD6127B622";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.59846482020520597 0 -0.80114908661044515 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520597 0 0 0 0 1;
createNode decomposeMatrix -n "biped:foot_l_fk_ctrl_constrainR_dm";
	rename -uid "E41E2485-4B9C-D5C0-874E-93B2192D02CD";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix43";
	rename -uid "8515A6CB-4D7A-BA74-2100-A589D8ABE030";
createNode composeMatrix -n "biped:foot_l_fk_composeScaleMatrix_cm";
	rename -uid "90F04671-4A5C-E2A6-2BDC-24AB16A154AF";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "96DA6395-4C25-3E80-3ADA-049318BBC309";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:ball_l_fk_ctrl_constrainR_mm";
	rename -uid "D70A0E9E-42F5-128B-7D16-BC8574C8B630";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.76362558349493004 0 -0.64565932830868911 0 0 1 0 0
		 0.64565932830868911 0 0.76362558349492982 0 0 0 0 1;
createNode decomposeMatrix -n "biped:ball_l_fk_ctrl_constrainR_dm";
	rename -uid "D2CA91BD-4F29-30B5-75B6-8BAC3C7979A3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix44";
	rename -uid "67E36E5D-47E6-711A-492E-AF80CB618BC5";
createNode multMatrix -n "biped:thigh_l_ik_ctrl_matrixSum";
	rename -uid "0EFF74E7-4D0A-C419-A744-63A386D9FFC5";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:calf_l_ik_ctrl_matrixSum";
	rename -uid "34B81AD6-4731-F9F1-75AB-92820A59C2EE";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:leg_l_ik_eff_ctrl_matrixSum";
	rename -uid "3D95DE0A-4E33-FF37-4EBB-87B9FBA386DB";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:foot_l_ik_ctrl_matrixSum";
	rename -uid "C82CA00C-46FE-B57F-652D-5899AE2D7B40";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:leg_l_ik_pv_ctrl_matrixSum";
	rename -uid "BF2595AF-4EE6-500A-DD54-738399EBE737";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:heel_l_ctrl_matrixSum";
	rename -uid "A2AFB60F-43E1-CED7-6107-1DAD2D06AE7A";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:toe_l_ctrl_matrixSum";
	rename -uid "FAFA5AD6-46FF-C7D6-0E70-B39EB54F187C";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:ball_l_ctrl_matrixSum";
	rename -uid "E10CF272-4B1C-F879-ED97-1C80EB336009";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix45";
	rename -uid "4116391E-4500-BBB4-6439-13B8F1A8E5D4";
createNode decomposeMatrix -n "decomposeMatrix46";
	rename -uid "13728E91-4596-199D-B000-2DBDA51B2CF9";
createNode multMatrix -n "multMatrix16";
	rename -uid "0DCB9406-4698-F22F-4BFB-1DBF8ADF2F3A";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.76362558349492882 0 -0.64565932830868789 0 0 0.99999999999999944 0 0
		 0.64565932830868911 0 0.76362558349493037 0 -10.598875132952301 -7.6791906167272828e-12 8.9615418171948935 1;
createNode mue_ikTwoBone -n "mue_ikTwoBone2";
	rename -uid "0311617D-48E7-2E27-6E9F-6389D0076342";
	setAttr ".sa" 1;
createNode decomposeMatrix -n "decomposeMatrix47";
	rename -uid "EC273EAE-4FBD-8A94-6E66-62A8887D5E6C";
createNode math_Multiply -n "len_up1";
	rename -uid "749013B2-4DAD-D5E2-CB75-12A979A8B571";
	setAttr ".input2" 38.016924972778646;
createNode math_Multiply -n "len_low1";
	rename -uid "3BAB0C14-4715-ABEB-DB86-3E966CCBCF3B";
	setAttr ".input2" 41.140485276070883;
createNode composeMatrix -n "composeMatrix4";
	rename -uid "02B2542E-4946-3B6F-E141-888549A2C08E";
createNode multMatrix -n "multMatrix17";
	rename -uid "DCA9021D-4F38-960A-7270-19B9BD67CA50";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" -0.01141509084065943 0.99993467397446245 0.00058607566513212313 0
		 -0.99861751264517451 -0.011430126133079333 0.051307072172818442 0 0.051310419404487398 4.0946668488478977e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix48";
	rename -uid "4A6CB75C-4C38-D263-C78E-7892F4D99252";
createNode composeMatrix -n "composeMatrix5";
	rename -uid "DF4461BB-4B60-ACFD-DA82-74A5D7B436D7";
createNode multMatrix -n "multMatrix18";
	rename -uid "EA7EF796-40FD-A62A-28AD-4E8BC400AAB3";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.9937537993695793 0 0.1115947410881271 0 0 1 0 0
		 -0.1115947410881271 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix49";
	rename -uid "0C5762C1-4883-B5D8-1FBC-0B8DF0DFFA23";
createNode multMatrix -n "multMatrix19";
	rename -uid "38DAEFC8-4DF8-10ED-27B2-F0AB5E219FB3";
	setAttr -s 5 ".i";
	setAttr ".i[5]" -type "matrix" 0.59846482020520597 0 -0.80114908661044515 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520597 0 0 0 0 1;
createNode composeMatrix -n "composeMatrix6";
	rename -uid "62D75F21-4B16-946D-327E-A49E4F2964FE";
createNode decomposeMatrix -n "decomposeMatrix50";
	rename -uid "65C7A17B-47F1-85CA-6BF5-3DBBF4CDC6B6";
createNode multMatrix -n "multMatrix20";
	rename -uid "4D66D6C3-49CF-8C09-3E66-1D8F5E2E04FC";
	setAttr -s 8 ".i";
	setAttr ".i[7]" -type "matrix" 0.76362558349493004 0 -0.64565932830868911 0 0 1 0 0
		 0.64565932830868911 0 0.76362558349492982 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix51";
	rename -uid "4DB55D24-493D-0556-419B-8499740F216F";
createNode multMatrix -n "biped:thigh_l_ik_ctrl_constrainT_mm";
	rename -uid "1B14651E-4452-6C52-5459-1F9FEEB975B5";
createNode decomposeMatrix -n "biped:thigh_l_ik_ctrl_constrainT_dm";
	rename -uid "09781AB6-4A9E-F652-645C-BF8E1DDDFAF8";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode distanceBetween -n "distanceBetween4";
	rename -uid "DC8D2FAF-4EFC-EE05-78D2-28BA8ACC73A2";
createNode multiplyDivide -n "multiplyDivide14";
	rename -uid "70CDAEFB-4EC2-E932-B6AF-4284769942DD";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 79.15741 1 1 ;
createNode condition -n "condition2";
	rename -uid "95F8EF9F-4EDE-6A08-0BD4-95954B68D541";
	setAttr ".op" 2;
	setAttr ".st" 79.15740966796875;
createNode mue_choiceTransform -n "mue_choiceTransform7";
	rename -uid "1C1C4483-45E0-43E8-D72F-45BEFE14F9E1";
createNode multiplyDivide -n "multiplyDivide15";
	rename -uid "EEFD92FE-4F47-4D69-D0B6-5B8E44D43F17";
createNode multiplyDivide -n "multiplyDivide16";
	rename -uid "D85A8B71-4CBF-DA87-3EBF-E7B39DA3A7F7";
createNode distanceBetween -n "distanceBetween5";
	rename -uid "0D65CE08-478D-981E-EB15-D08105D16A39";
createNode distanceBetween -n "distanceBetween6";
	rename -uid "B53455C3-4D8E-BAF4-5E0C-4B866CB54EA6";
createNode multiplyDivide -n "multiplyDivide17";
	rename -uid "1D9C4C11-4F5E-964E-08E1-71AC2C20CF6F";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 38.016926 41.140484 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform8";
	rename -uid "49616490-44E2-A472-B07E-72BE84219DF5";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform9";
	rename -uid "78AB618E-4657-6864-11CE-7DBE03C16F2C";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform10";
	rename -uid "F3884966-449D-358C-4EF3-8A990C5D960E";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform11";
	rename -uid "8AED648A-409D-2009-F91D-349C95CF7012";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform12";
	rename -uid "55F52599-457B-B224-5BE7-54A39446B993";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform13";
	rename -uid "EAAF3A25-49F7-4610-7554-6C8DC8B50413";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse2";
	rename -uid "F8B420E8-43BF-1442-08CA-29BDE0729621";
createNode multMatrix -n "biped:thigh_r_fk_ctrl_matrixSum";
	rename -uid "5506F0FC-4993-CA19-86CD-85A341A767A4";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:calf_r_fk_ctrl_matrixSum";
	rename -uid "37801E9E-43E8-4FFB-5C48-609D500F6B07";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:foot_r_fk_ctrl_matrixSum";
	rename -uid "7698F8D8-42C8-E8DA-0D5B-1E8BE5044F63";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:ball_r_fk_ctrl_matrixSum";
	rename -uid "ADEE88FD-4313-A9DC-7AB1-58896F024416";
	setAttr -s 3 ".i";
createNode composeMatrix -n "biped:lowerbody_composeScaleMatrix_cm1";
	rename -uid "1FFC0AA9-48A0-79DD-941A-26A9BA2CEB49";
createNode multiplyDivide -n "multiplyDivide18";
	rename -uid "4D194892-43E8-253B-48A1-0EBD495A58C3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:thigh_r_fk_ctrl_constrainR_mm";
	rename -uid "4DC57780-4406-C82E-F892-67832A76FF6D";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.01141509084065943 0.99993467397446245 -0.00058607566513212334 0
		 -0.99861751264517451 0.011430126133079333 0.051307072172818463 0 0.051310419404487419 -4.0946668488500635e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:thigh_r_fk_ctrl_constrainR_dm";
	rename -uid "05F299E4-4FD2-C62E-2042-E8BAE8226B69";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix52";
	rename -uid "23CD7A95-407D-8C6A-86F4-4FAAE624EA24";
createNode composeMatrix -n "biped:thigh_r_fk_composeScaleMatrix_cm";
	rename -uid "78EF3ABD-4C81-288F-C479-76BE21DF8C72";
createNode multiplyDivide -n "multiplyDivide19";
	rename -uid "69C6EB24-4DA3-A95B-3C16-73847251E402";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:calf_r_fk_ctrl_constrainR_mm";
	rename -uid "DA22C466-458A-6682-592B-5FB1446B2E8B";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99375379936957919 0 0.11159474108812718 0 0 1 0 0
		 -0.11159474108812718 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "biped:calf_r_fk_ctrl_constrainR_dm";
	rename -uid "A25B010E-4788-2E9F-1F8C-F395F05C008E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix53";
	rename -uid "5D2321FD-489B-9E60-82CA-CE8F848FC78F";
createNode composeMatrix -n "biped:calf_r_fk_composeScaleMatrix_cm";
	rename -uid "A3244EF2-47A4-DBEC-ACCE-84A726A4ED71";
createNode multiplyDivide -n "multiplyDivide20";
	rename -uid "C1909F9A-4CDB-26F3-884D-B7876481F2FA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:foot_r_fk_ctrl_constrainR_mm";
	rename -uid "F2414D14-4D2C-5405-66C0-919664C781A2";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.59846482020520575 0 -0.80114908661044526 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520575 0 0 0 0 1;
createNode decomposeMatrix -n "biped:foot_r_fk_ctrl_constrainR_dm";
	rename -uid "C9ACE297-437E-3EED-AD20-21A7E5F7C312";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix54";
	rename -uid "6C3E01A8-4CA8-740E-F3F1-9786CDFC5DFC";
createNode composeMatrix -n "biped:foot_r_fk_composeScaleMatrix_cm";
	rename -uid "761DE28C-4D87-CFEE-DF4A-B191E4966BAC";
createNode multiplyDivide -n "multiplyDivide21";
	rename -uid "E3E596E1-426B-A7B3-7EE7-B4BA9765E162";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:ball_r_fk_ctrl_constrainR_mm";
	rename -uid "916DA33D-4B12-7DA9-706F-B7848A311991";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.76362558349493037 0 -0.64565932830868877 0 0 1 0 0
		 0.64565932830868877 0 0.76362558349493037 0 0 0 0 1;
createNode decomposeMatrix -n "biped:ball_r_fk_ctrl_constrainR_dm";
	rename -uid "CEF5325E-4A4E-7686-738B-649D5C61CEB0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix55";
	rename -uid "37D1C57B-40EB-6C73-FF82-81AE9BA98A65";
createNode multMatrix -n "biped:thigh_r_ik_ctrl_matrixSum";
	rename -uid "C8307A2A-4CD2-F0F1-1E95-7D894CDC087D";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:calf_r_ik_ctrl_matrixSum";
	rename -uid "AC8C3C88-4715-AC6A-E9CE-D587BEA17A32";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:leg_r_ik_eff_ctrl_matrixSum";
	rename -uid "728A476A-4042-AEBA-6A4D-55A8F6A236A1";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:foot_r_ik_ctrl_matrixSum";
	rename -uid "B836C5F2-4965-EE9B-6109-CEB51306370D";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:leg_r_ik_pv_ctrl_matrixSum";
	rename -uid "17F51CCF-4B83-EA50-2656-45ABD6B6C228";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:heel_r_ctrl_matrixSum";
	rename -uid "4E098B68-4FE4-CD1C-3BF1-1195E080FC02";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:toe_r_ctrl_matrixSum";
	rename -uid "D7BB3C56-4DAC-A6DC-0852-0CB50DBAC861";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:ball_r_ctrl_matrixSum";
	rename -uid "76D11CE1-4AA9-52CE-2905-759E7F038001";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix56";
	rename -uid "4802EECA-440B-51F0-2491-C2AC71D7E9FE";
createNode decomposeMatrix -n "decomposeMatrix57";
	rename -uid "9EDF43DE-4031-431C-2DD2-5DB4259E47F9";
createNode multMatrix -n "multMatrix21";
	rename -uid "B3DF699E-4334-2BF2-032E-F3AE1DCE33BA";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.76362558349492937 0 -0.64565932830868733 0 0 0.99999999999999967 0 0
		 0.64565932830868877 0 0.76362558349493093 0 -10.598880326657909 -1.3184843492553e-06 8.9615025433909672 1;
createNode mue_ikTwoBone -n "mue_ikTwoBone3";
	rename -uid "2553500E-4772-2D95-3BC3-9F94C2E52803";
	setAttr ".sa" 1;
createNode decomposeMatrix -n "decomposeMatrix58";
	rename -uid "73D9484C-4659-D7A5-9D6C-39B651D9C202";
createNode math_Multiply -n "len_up2";
	rename -uid "B035A4EE-4354-F4DA-950D-0FABC82A310D";
	setAttr ".input2" 38.016957738064605;
createNode math_Multiply -n "len_low2";
	rename -uid "41BA8C48-4F50-03E5-1636-779A4C5705EB";
	setAttr ".input2" 41.140538445996093;
createNode composeMatrix -n "composeMatrix7";
	rename -uid "D957DBF7-4786-44AD-8857-32B705460FD3";
createNode multMatrix -n "multMatrix22";
	rename -uid "71815060-4661-EB13-8E93-668FEDCCE762";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.01141509084065943 0.99993467397446245 -0.00058607566513212334 0
		 -0.99861751264517451 0.011430126133079333 0.051307072172818463 0 0.051310419404487419 -4.0946668488500635e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix59";
	rename -uid "838F2F3B-4AA4-D9FA-ECD2-CBA4B63D09DA";
createNode composeMatrix -n "composeMatrix8";
	rename -uid "2E030BC4-4391-D74B-863A-06BFBF5AD961";
createNode multMatrix -n "multMatrix23";
	rename -uid "5557E6FF-4551-EC1C-BC0C-8FBAA95E1D72";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.99375379936957919 0 0.11159474108812718 0 0 1 0 0
		 -0.11159474108812718 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix60";
	rename -uid "44E6A5C5-4B48-9C54-B456-3587D62AE99A";
createNode multMatrix -n "multMatrix24";
	rename -uid "A158C57F-48E7-29B5-4F28-A0BE617230FA";
	setAttr -s 5 ".i";
	setAttr ".i[5]" -type "matrix" 0.59846482020520575 0 -0.80114908661044526 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520575 0 0 0 0 1;
createNode composeMatrix -n "composeMatrix9";
	rename -uid "3862EB4F-445D-F4D3-5755-51836CA44D17";
createNode decomposeMatrix -n "decomposeMatrix61";
	rename -uid "51EA05C5-4D93-7EB5-65AD-3F961CD2B95F";
createNode multMatrix -n "multMatrix25";
	rename -uid "DEFAFA51-498F-983C-E202-2EAB557B5749";
	setAttr -s 8 ".i";
	setAttr ".i[7]" -type "matrix" 0.76362558349493037 0 -0.64565932830868877 0 0 1 0 0
		 0.64565932830868877 0 0.76362558349493037 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix62";
	rename -uid "123450DA-4759-8D96-D146-8F96EF25D426";
createNode multMatrix -n "biped:thigh_r_ik_ctrl_constrainT_mm";
	rename -uid "A842C7BF-4C4F-61FC-826E-899BD1117FFA";
createNode decomposeMatrix -n "biped:thigh_r_ik_ctrl_constrainT_dm";
	rename -uid "1A5483BE-4ABB-D28C-EA21-1AAB97CC7368";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode distanceBetween -n "distanceBetween7";
	rename -uid "BC5BD113-429C-DE9E-CEA8-8782E8D65EAA";
createNode multiplyDivide -n "multiplyDivide22";
	rename -uid "AE77ACF1-42E6-3A04-784C-968F87C26C4C";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 79.157494 1 1 ;
createNode condition -n "condition3";
	rename -uid "8B831A41-4437-1593-CD7D-AE8B46E86A65";
	setAttr ".op" 2;
	setAttr ".st" 79.157493591308594;
createNode mue_choiceTransform -n "mue_choiceTransform14";
	rename -uid "1916EBDA-4817-2409-5B52-14B9D6754E4D";
createNode multiplyDivide -n "multiplyDivide23";
	rename -uid "8A5ECAC0-448F-5D54-EFAF-54A1535219EC";
createNode multiplyDivide -n "multiplyDivide24";
	rename -uid "054547AB-4344-5950-8A70-929B0D48D0BC";
createNode distanceBetween -n "distanceBetween8";
	rename -uid "641521A8-4005-D067-A86F-B99E4C985E6C";
createNode distanceBetween -n "distanceBetween9";
	rename -uid "F76EA033-4B2A-5FF3-DA59-5196726A140B";
createNode multiplyDivide -n "multiplyDivide25";
	rename -uid "04B211E7-40AF-CEA5-EA6D-329EB8969A33";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 38.016956 41.140537 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform15";
	rename -uid "6EA218A7-49B8-56FC-33E5-91BAE8D21900";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform16";
	rename -uid "F8BD60A3-41EC-F9E9-2CCF-C19E59E8E7FC";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform17";
	rename -uid "87A65DFA-4383-60C4-3690-D291B9DA6F22";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform18";
	rename -uid "E547C069-4C00-A96B-A13C-7684E504C32F";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform19";
	rename -uid "CE24EE6D-4A59-9974-6628-7BB3402E9E74";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform20";
	rename -uid "3B67B7CC-4BB9-7A69-298D-AA9D4A34CB62";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse3";
	rename -uid "C537A5F4-4A2E-F067-7F98-C89BAF561EE9";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "4F8D9928-400A-BDA1-E973-41A4BA000188";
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
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 691\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 0\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
		+ "            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n"
		+ "            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n"
		+ "            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n"
		+ "                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n"
		+ "                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n"
		+ "                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 1\n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n"
		+ "                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n"
		+ "                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n"
		+ "                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n"
		+ "                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 1 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n"
		+ "                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n"
		+ "\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n"
		+ "                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n"
		+ "                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n"
		+ "                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"wireframe\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n                -bufferMode \"double\" \n                -twoSidedLighting 1\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n"
		+ "                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n"
		+ "                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n"
		+ "                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n"
		+ "\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 691\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 691\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "C105096B-42A8-CAD9-C6D9-BC94FB854945";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode multMatrix -n "biped:upperarm_r_fk_ctrl_matrixSum";
	rename -uid "9F286922-4F6F-AD4A-6DCE-EDADD6120452";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:forearm_r_fk_ctrl_matrixSum";
	rename -uid "A30E2083-4037-455B-516A-3EA86A3F049D";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:hand_r_fk_ctrl_matrixSum";
	rename -uid "6FAC93BF-4149-850F-843F-7D9603D78291";
	setAttr -s 3 ".i";
createNode composeMatrix -n "biped:clavicle_r_composeScaleMatrix_cm";
	rename -uid "3D78805F-4112-DBC1-D25D-68A79F2F36E8";
createNode multiplyDivide -n "multiplyDivide26";
	rename -uid "1C977694-411B-4322-8ECB-4BB3407CC44C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:upperarm_r_fk_ctrl_constrainR_mm";
	rename -uid "AEDEA76D-46CA-E438-37DC-6EAA6050E801";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.9964880872038433 -7.6672893737712527e-05 0.083734617584923093 0
		 7.4847211013467655e-05 0.99999999688788666 2.4942364627471123e-05 0 -0.083734619236734767 -1.8587466626458742e-05 0.99648808984141146 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:upperarm_r_fk_ctrl_constrainR_dm";
	rename -uid "84E47882-4191-4F5A-69F3-BBB1A18B11CD";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix63";
	rename -uid "0DCC6F40-48A8-239B-1091-31B52B6DE8A2";
createNode composeMatrix -n "biped:upperarm_r_fk_composeScaleMatrix_cm";
	rename -uid "DE52DC85-4F4F-CF0B-E775-EFAB318710EC";
createNode multiplyDivide -n "multiplyDivide27";
	rename -uid "B4E08DF6-49FC-900F-1B9C-31A244A042FB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:forearm_r_fk_ctrl_constrainR_mm";
	rename -uid "FFF61D62-4A7A-6EB5-7156-D8B72109C419";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99857926818151443 -1.6272932612486807e-09 0.053286444411980306 0
		 -6.2038545941477076e-25 0.99999999999999956 3.0538597183692343e-08 0 -0.053286444411980327 -3.049521002698155e-08 0.99857926818151399 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:forearm_r_fk_ctrl_constrainR_dm";
	rename -uid "59F6DCB8-4B9E-6106-52A0-2E94B48B200F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix64";
	rename -uid "C96075B6-4500-AE50-80F0-2D883B233410";
createNode composeMatrix -n "biped:forearm_r_fk_composeScaleMatrix_cm";
	rename -uid "8CE45D10-4978-2423-7129-C0B55408BFEA";
createNode multiplyDivide -n "multiplyDivide28";
	rename -uid "0315B985-4301-1F6E-CC3B-F7B5633326D0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "biped:hand_r_fk_ctrl_constrainR_mm";
	rename -uid "6614DBDB-4E91-E3D6-4F3B-BEA74ECEB481";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99943293930340527 8.4542902497406863e-05 -0.033671838201283999 0
		 -8.5265788343827614e-05 0.99999999616421953 -2.0032624573169466e-05 0 0.033671836378509998 2.2892320688342675e-05 0.99943294267841709 0
		 0 0 0 1;
createNode decomposeMatrix -n "biped:hand_r_fk_ctrl_constrainR_dm";
	rename -uid "FB6BE41B-4B24-DE49-4CEE-B29A80395349";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix65";
	rename -uid "A2F89CFA-49C8-186D-72FB-429B1DC9AD94";
createNode multMatrix -n "biped:upperarm_r_ik_ctrl_matrixSum";
	rename -uid "A99A5F35-45BE-1755-4541-9F89E9D1B9F8";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:forearm_r_ik_ctrl_matrixSum";
	rename -uid "96F5263C-4C92-433E-5F7B-6FB343374136";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:arm_r_ik_eff_ctrl_matrixSum";
	rename -uid "1711DB25-4673-CA92-C6AD-C6868B725F2A";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:hand_r_ik_ctrl_matrixSum";
	rename -uid "05DB735C-4694-DCBA-BB65-3FB40DD379C8";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:arm_r_ik_pv_ctrl_matrixSum";
	rename -uid "37C546F6-48AB-B01A-9080-C99F897496BB";
	setAttr -s 3 ".i";
createNode multMatrix -n "biped:upperarm_r_ik_ctrl_constrainT_mm";
	rename -uid "F0AB4828-4D85-AD43-51B3-1A8CFD214D42";
createNode decomposeMatrix -n "biped:upperarm_r_ik_ctrl_constrainT_dm";
	rename -uid "4C8217B0-4668-6511-16D4-15B91E497B19";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multMatrix -n "biped:hand_r_ik_ctrl_constrainR_mm";
	rename -uid "B70E5D13-4129-DF4D-170F-3AA6B81F58DB";
	setAttr -s 6 ".i";
	setAttr ".i[5]" -type "matrix" 0.99943293930340527 8.4542902497406863e-05 -0.033671838201283999 0
		 -8.5265788343827614e-05 0.99999999616421953 -2.0032624573169466e-05 0 0.033671836378509998 2.2892320688342675e-05 0.99943294267841709 0
		 0 0 0 1;
createNode composeMatrix -n "composeMatrix12";
	rename -uid "BC793E8B-4CCF-4344-C2F7-DE8CA352B16E";
createNode decomposeMatrix -n "biped:hand_r_ik_ctrl_constrainR_dm";
	rename -uid "C7A24946-4965-188F-654F-9AB35215F434";
createNode distanceBetween -n "distanceBetween10";
	rename -uid "F16934B9-4D5E-DC7B-4779-58BEFEDC45BA";
createNode multiplyDivide -n "multiplyDivide29";
	rename -uid "3C2226C2-445B-F4DE-C8A3-A095A53F2B21";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 45.636787 1 1 ;
createNode condition -n "condition4";
	rename -uid "2247343C-4DFA-BAAB-EA04-65854B3CA35F";
	setAttr ".op" 2;
	setAttr ".st" 45.636787414550781;
createNode mue_choiceTransform -n "mue_choiceTransform21";
	rename -uid "FD79E3A5-40CF-327B-A42C-BFAFD52A7CC0";
createNode multiplyDivide -n "multiplyDivide30";
	rename -uid "A0E3F2D8-4050-7250-8076-50950D5AA254";
createNode multiplyDivide -n "multiplyDivide31";
	rename -uid "6E01ACF5-4596-2FFA-3AFA-248F9EE4FD9F";
createNode distanceBetween -n "distanceBetween11";
	rename -uid "8694B269-43F5-764D-9CDB-128F4513C8C2";
createNode distanceBetween -n "distanceBetween12";
	rename -uid "AD5AEFE0-4C17-29E5-4FD7-068180E8A9D0";
createNode multiplyDivide -n "multiplyDivide32";
	rename -uid "96D939F2-4A93-431A-3710-CD9542435BC1";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 22.797632 22.839153 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform22";
	rename -uid "67901676-45F3-382E-0DBE-ED812EBAF679";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform23";
	rename -uid "DCF69A29-4096-EE09-5CFC-39B5062186AF";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform24";
	rename -uid "C9BFC01A-4D40-D9E9-6BE7-0FBB645318B6";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform25";
	rename -uid "BA09B890-4F6A-0C09-EFB4-5FBA4B269497";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform26";
	rename -uid "8BF21E80-45D4-0556-6F2A-DABDAA6B0041";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse4";
	rename -uid "55693A2D-4A1E-FDD5-9EEA-9F88482AAD35";
createNode exprespy -n "exprespy1";
	rename -uid "5DD10C9B-4630-2D08-56EC-9DA57575C556";
	setAttr ".cd" -type "string" (
		"import math\nfrom enum import Enum\n\nimport maya.api.OpenMaya as om2\n\n\nclass PrimaryAxis(Enum):\n    POSITIVE_X = 0    \n    NEGATIVE_X = 1\n\n\ndef get_vec_root_to_eff_for_rotate_plane(primary_axis: PrimaryAxis, root_pos_vec: om2.MVector, eff_pos_vec: om2.MVector):\n    if primary_axis == PrimaryAxis.POSITIVE_X:\n        return (eff_pos_vec - root_pos_vec).normal()\n    elif primary_axis == PrimaryAxis.NEGATIVE_X:\n        return -(eff_pos_vec - root_pos_vec).normal()\n\n\ndef get_vec_y(primary_axis: PrimaryAxis, vec_top_to_eff: om2.MVector, vec_top_to_pv: om2.MVector):\n    if primary_axis == PrimaryAxis.POSITIVE_X:\n        return (vec_top_to_eff ^ vec_top_to_pv).normal()\n    elif primary_axis == PrimaryAxis.NEGATIVE_X:\n        return (vec_top_to_pv ^ vec_top_to_eff).normal()\n\n\nclass SecondaryAxis(Enum):\n    POSITIVE_Y = 0    \n    NEGATIVE_Y = 1\n    POSITIVE_Z = 2\n    NEGATIVE_Z = 3\n\n\ndef get_vec_secondary_axis(secondary_axis: SecondaryAxis):\n    if secondary_axis == SecondaryAxis.POSITIVE_Y:\n        return om2.MVector(0, 1, 0)\n"
		+ "    elif secondary_axis == SecondaryAxis.NEGATIVE_Y:\n        return om2.MVector(0, -1, 0)\n    elif secondary_axis == SecondaryAxis.POSITIVE_Z:\n        return om2.MVector(0, 0, 1)\n    elif secondary_axis == SecondaryAxis.NEGATIVE_Z:\n        return om2.MVector(0, 0, -1)\n\n\ndef get_matrix_rotate_plane(secondary_axis: SecondaryAxis, vec_top_to_eff: om2.MVector, vec_y: om2.MVector, vec_z: om2.MVector):\n    if secondary_axis == SecondaryAxis.POSITIVE_Y:\n        return om2.MMatrix(\n            [\n                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,\n                vec_y.x,          vec_y.y,          vec_y.z,          0,    \n                vec_z.x,          vec_z.y,          vec_z.z,          0,\n                0,                0,                0,                1\n                ])\n    elif secondary_axis == SecondaryAxis.NEGATIVE_Y:\n        return om2.MMatrix(\n            [\n                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,\n                -vec_y.x,          -vec_y.y,        -vec_y.z,         0,\n"
		+ "                vec_z.x,          vec_z.y,          vec_z.z,          0,\n                0,                0,                0,                1\n                ])\n    elif secondary_axis == SecondaryAxis.POSITIVE_Z:\n        return om2.MMatrix(\n            [\n                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,\n                -vec_z.x,         -vec_z.y,         -vec_z.z,         0,\n                vec_y.x,          vec_y.y,          vec_y.z,          0,\n                0,                0,                0,                1\n                ])\n    elif secondary_axis == SecondaryAxis.NEGATIVE_Z:\n        return om2.MMatrix(\n            [\n                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,\n                vec_z.x,          vec_z.y,           vec_z.z,         0,\n                vec_y.x,          vec_y.y,          vec_y.z,          0,\n                0,                0,                0,                1\n                ])\n\n\n# --------------------------------------------\n# Input\n"
		+ "# --------------------------------------------\nprimary_axis = PrimaryAxis.POSITIVE_X\nsecondary_axis = SecondaryAxis.NEGATIVE_Y\nlen_up = 22.797632736613611\nlen_rw = 22.839152812323331\n\nroot_mat = IN[3]\nroot_offset_mat = IN[4]\n\neff_mat = IN[1]\neff_offset_mat = IN[2]\n\npv_mat = IN[5]\npv_offset_mat = IN[6]\n\nroot_joint_orient = IN[0]\nmid_joint_orient = IN[7]\n# --------------------------------------------\n# Compute vectors\n# --------------------------------------------\nroot_matrix_sum = root_mat * root_offset_mat\neff_matrix_sum = eff_mat * eff_offset_mat\npv_matrix_sum = pv_mat * pv_offset_mat\n\nroot_pos_vec = om2.MTransformationMatrix(root_matrix_sum).translation(om2.MSpace.kTransform)\neff_pos_vec = om2.MTransformationMatrix(eff_matrix_sum).translation(om2.MSpace.kTransform)\npv_pos_vec = om2.MTransformationMatrix(pv_matrix_sum).translation(om2.MSpace.kTransform)\n# --------------------------------------------\n# Compute rotate plane\n# --------------------------------------------\nvec_top_to_eff = get_vec_root_to_eff_for_rotate_plane(primary_axis, root_pos_vec, eff_pos_vec)\n"
		+ "vec_top_to_pv = (pv_pos_vec - root_pos_vec).normal()   \n### angle\nvec_y = get_vec_y(primary_axis, vec_top_to_eff, vec_top_to_pv)\nvec_z = (vec_top_to_eff ^ vec_y).normal()\n\nmat_rot_plane = get_matrix_rotate_plane(secondary_axis, vec_top_to_eff, vec_y, vec_z)\n\n### Ç±ÇÍÇcompute ik Ç≈åvéZÇµÇΩquat Ç∆çáëÃÇ≥ÇπÇÈÅB\nquat_rot_plane = om2.MTransformationMatrix(mat_rot_plane).rotation(asQuaternion=True)\n\n# --------------------------------------------\n# Compute ik\n# --------------------------------------------\nvec_top_to_eff = eff_pos_vec - root_pos_vec\nlen_top_to_eff = vec_top_to_eff.length()\nif (len_top_to_eff < len_up + len_rw):\n    angle_root = math.acos((len_top_to_eff * len_up/(len_up+len_rw))/ len_up)\n    angle_end = math.acos((len_top_to_eff * len_rw/(len_up+len_rw))/ len_rw)\n    angle_mid = (angle_root + angle_end) * -1\nelse:\n    angle_root = 0\n    angle_mid = 0\n\nquat_ik = om2.MQuaternion(angle_root, vec_y)\n# --------------------------------------------\n# Rotate plane Ç∆ik ÇçáëÃÇ≥ÇπÇÈÅB\n# --------------------------------------------\n"
		+ "jo5 = om2.MEulerRotation(root_joint_orient.x, root_joint_orient.y, root_joint_orient.z).asQuaternion()\njo5_inv = jo5.inverse()\nquat_root = quat_rot_plane *  quat_ik * jo5.inverse()\neuler_root = quat_root.asEulerRotation()\n\njo6 = om2.MEulerRotation(mid_joint_orient.x, mid_joint_orient.y, mid_joint_orient.z).asQuaternion()\njo6_inv = jo6.inverse()\nquat_mid = om2.MQuaternion(angle_mid, get_vec_secondary_axis(secondary_axis)) * jo6.inverse()\neuler_mid = quat_mid.asEulerRotation()\n# --------------------------------------------\n# Output\n# --------------------------------------------\nOUT[0] = euler_root\nOUT[1] = euler_mid");
	setAttr -s 8 ".i";
	setAttr -s 2 ".o";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "22158FBE-4BB4-F419-0427-95ABFC8445C2";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 288.44052755468567 -168.29594661014889 ;
	setAttr ".tgi[0].vh" -type "double2" 929.84607813807293 123.9701293945965 ;
	setAttr -s 9 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 483.6124267578125;
	setAttr ".tgi[0].ni[0].y" 149.67106628417969;
	setAttr ".tgi[0].ni[0].nvs" 18305;
	setAttr ".tgi[0].ni[1].x" 114.28571319580078;
	setAttr ".tgi[0].ni[1].y" -68.571426391601562;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 114.28571319580078;
	setAttr ".tgi[0].ni[2].y" -560;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 114.28571319580078;
	setAttr ".tgi[0].ni[3].y" -191.42857360839844;
	setAttr ".tgi[0].ni[3].nvs" 18304;
	setAttr ".tgi[0].ni[4].x" 114.28571319580078;
	setAttr ".tgi[0].ni[4].y" -314.28570556640625;
	setAttr ".tgi[0].ni[4].nvs" 18304;
	setAttr ".tgi[0].ni[5].x" 114.28571319580078;
	setAttr ".tgi[0].ni[5].y" 54.285713195800781;
	setAttr ".tgi[0].ni[5].nvs" 18304;
	setAttr ".tgi[0].ni[6].x" 114.28571319580078;
	setAttr ".tgi[0].ni[6].y" 442.85714721679688;
	setAttr ".tgi[0].ni[6].nvs" 18305;
	setAttr ".tgi[0].ni[7].x" 114.28571319580078;
	setAttr ".tgi[0].ni[7].y" -437.14285278320312;
	setAttr ".tgi[0].ni[7].nvs" 18304;
	setAttr ".tgi[0].ni[8].x" 114.28571319580078;
	setAttr ".tgi[0].ni[8].y" 177.14285278320312;
	setAttr ".tgi[0].ni[8].nvs" 18304;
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
	setAttr -s 93 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 5 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
	setAttr -s 2 ".r";
select -ne :initialShadingGroup;
	setAttr -s 79 ".dsm";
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
connectAttr "decomposeMatrix1.otx" "bipedRN.phl[1]";
connectAttr "decomposeMatrix1.oty" "bipedRN.phl[2]";
connectAttr "decomposeMatrix1.otz" "bipedRN.phl[3]";
connectAttr "decomposeMatrix1.orx" "bipedRN.phl[4]";
connectAttr "decomposeMatrix1.ory" "bipedRN.phl[5]";
connectAttr "decomposeMatrix1.orz" "bipedRN.phl[6]";
connectAttr "bipedRN.phl[7]" "biped:pelvis_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "multiplyDivide2.ox" "bipedRN.phl[8]";
connectAttr "multiplyDivide2.oy" "bipedRN.phl[9]";
connectAttr "multiplyDivide2.oz" "bipedRN.phl[10]";
connectAttr "bipedRN.phl[11]" "biped:spine_01_ctrl_offset.is";
connectAttr "bipedRN.phl[12]" "biped:spine_02_ctrl_offset.is";
connectAttr "bipedRN.phl[13]" "biped:spine_03_ctrl_offset.is";
connectAttr "bipedRN.phl[14]" "biped:spine_04_ctrl_offset.is";
connectAttr "biped:pelvis_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "bipedRN.phl[15]"
		;
connectAttr "biped:pelvis_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "bipedRN.phl[16]"
		;
connectAttr "biped:pelvis_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "bipedRN.phl[17]"
		;
connectAttr "biped:pelvis_ctrl_constrainR_dm.orx" "bipedRN.phl[18]";
connectAttr "biped:pelvis_ctrl_constrainR_dm.ory" "bipedRN.phl[19]";
connectAttr "biped:pelvis_ctrl_constrainR_dm.orz" "bipedRN.phl[20]";
connectAttr "decomposeMatrix2.otx" "bipedRN.phl[21]";
connectAttr "decomposeMatrix2.oty" "bipedRN.phl[22]";
connectAttr "decomposeMatrix2.otz" "bipedRN.phl[23]";
connectAttr "decomposeMatrix19.otx" "bipedRN.phl[24]";
connectAttr "decomposeMatrix19.oty" "bipedRN.phl[25]";
connectAttr "decomposeMatrix19.otz" "bipedRN.phl[26]";
connectAttr "quatToEuler9.orx" "bipedRN.phl[27]";
connectAttr "quatToEuler9.ory" "bipedRN.phl[28]";
connectAttr "quatToEuler9.orz" "bipedRN.phl[29]";
connectAttr "bipedRN.phl[30]" "multMatrix4.i[2]";
connectAttr "bipedRN.phl[31]" "multMatrix5.i[2]";
connectAttr "bipedRN.phl[32]" "multMatrix7.i[2]";
connectAttr "bipedRN.phl[33]" "multMatrix8.i[2]";
connectAttr "bipedRN.phl[34]" "multMatrix10.i[2]";
connectAttr "bipedRN.phl[35]" "multMatrix11.i[2]";
connectAttr "decomposeMatrix21.otx" "bipedRN.phl[36]";
connectAttr "decomposeMatrix21.oty" "bipedRN.phl[37]";
connectAttr "decomposeMatrix21.otz" "bipedRN.phl[38]";
connectAttr "quatToEuler10.orx" "bipedRN.phl[39]";
connectAttr "quatToEuler10.ory" "bipedRN.phl[40]";
connectAttr "quatToEuler10.orz" "bipedRN.phl[41]";
connectAttr "bipedRN.phl[42]" "multMatrix7.i[3]";
connectAttr "bipedRN.phl[43]" "multMatrix8.i[3]";
connectAttr "bipedRN.phl[44]" "multMatrix10.i[3]";
connectAttr "bipedRN.phl[45]" "multMatrix11.i[3]";
connectAttr "decomposeMatrix23.otx" "bipedRN.phl[46]";
connectAttr "decomposeMatrix23.oty" "bipedRN.phl[47]";
connectAttr "decomposeMatrix23.otz" "bipedRN.phl[48]";
connectAttr "quatToEuler11.orx" "bipedRN.phl[49]";
connectAttr "quatToEuler11.ory" "bipedRN.phl[50]";
connectAttr "quatToEuler11.orz" "bipedRN.phl[51]";
connectAttr "bipedRN.phl[52]" "multMatrix10.i[4]";
connectAttr "bipedRN.phl[53]" "multMatrix11.i[4]";
connectAttr "bipedRN.phl[54]" "biped:clavicle_r.is";
connectAttr "bipedRN.phl[55]" "biped:neck_ctrl_offset.is";
connectAttr "bipedRN.phl[56]" "biped:neck_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "bipedRN.phl[57]" "biped:clavicle_l_ctrl_offset.is";
connectAttr "bipedRN.phl[58]" "biped:clavicle_l_ctrl_dummy.is";
connectAttr "decomposeMatrix25.otx" "bipedRN.phl[59]";
connectAttr "decomposeMatrix25.oty" "bipedRN.phl[60]";
connectAttr "decomposeMatrix25.otz" "bipedRN.phl[61]";
connectAttr "quatToEuler12.orx" "bipedRN.phl[62]";
connectAttr "quatToEuler12.ory" "bipedRN.phl[63]";
connectAttr "quatToEuler12.orz" "bipedRN.phl[64]";
connectAttr "bipedRN.phl[65]" "biped:head_ctrl_offset.is";
connectAttr "bipedRN.phl[66]" "biped:head_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "biped:neck_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "bipedRN.phl[67]"
		;
connectAttr "biped:neck_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "bipedRN.phl[68]"
		;
connectAttr "biped:neck_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "bipedRN.phl[69]"
		;
connectAttr "biped:neck_ctrl_constrainR_dm.orx" "bipedRN.phl[70]";
connectAttr "biped:neck_ctrl_constrainR_dm.ory" "bipedRN.phl[71]";
connectAttr "biped:neck_ctrl_constrainR_dm.orz" "bipedRN.phl[72]";
connectAttr "decomposeMatrix27.otx" "bipedRN.phl[73]";
connectAttr "decomposeMatrix27.oty" "bipedRN.phl[74]";
connectAttr "decomposeMatrix27.otz" "bipedRN.phl[75]";
connectAttr "biped:head_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "bipedRN.phl[76]"
		;
connectAttr "biped:head_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "bipedRN.phl[77]"
		;
connectAttr "biped:head_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "bipedRN.phl[78]"
		;
connectAttr "biped:head_ctrl_constrainR_dm.orx" "bipedRN.phl[79]";
connectAttr "biped:head_ctrl_constrainR_dm.ory" "bipedRN.phl[80]";
connectAttr "biped:head_ctrl_constrainR_dm.orz" "bipedRN.phl[81]";
connectAttr "decomposeMatrix28.otx" "bipedRN.phl[82]";
connectAttr "decomposeMatrix28.oty" "bipedRN.phl[83]";
connectAttr "decomposeMatrix28.otz" "bipedRN.phl[84]";
connectAttr "bipedRN.phl[85]" "biped:upperarm_l_fk_ctrl_offset.is";
connectAttr "bipedRN.phl[86]" "biped:clavicle_l_composeScaleMatrix_cm.is";
connectAttr "bipedRN.phl[87]" "multiplyDivide3.i1";
connectAttr "bipedRN.phl[88]" "biped:upperarm_l_ik_ctrl_offset.is";
connectAttr "bipedRN.phl[89]" "biped:arm_l_ik_eff_ctrl_offset.is";
connectAttr "bipedRN.phl[90]" "biped:arm_l_ik_pv_ctrl_offset.is";
connectAttr "quatToEuler13.orx" "bipedRN.phl[91]";
connectAttr "quatToEuler13.ory" "bipedRN.phl[92]";
connectAttr "quatToEuler13.orz" "bipedRN.phl[93]";
connectAttr "decomposeMatrix32.otx" "bipedRN.phl[94]";
connectAttr "decomposeMatrix32.oty" "bipedRN.phl[95]";
connectAttr "decomposeMatrix32.otz" "bipedRN.phl[96]";
connectAttr "mue_choiceTransform4.osx" "bipedRN.phl[97]";
connectAttr "mue_choiceTransform4.osy" "bipedRN.phl[98]";
connectAttr "mue_choiceTransform4.osz" "bipedRN.phl[99]";
connectAttr "mue_choiceTransform4.otx" "bipedRN.phl[100]";
connectAttr "mue_choiceTransform4.oty" "bipedRN.phl[101]";
connectAttr "mue_choiceTransform4.otz" "bipedRN.phl[102]";
connectAttr "mue_choiceTransform4.orx" "bipedRN.phl[103]";
connectAttr "mue_choiceTransform4.ory" "bipedRN.phl[104]";
connectAttr "mue_choiceTransform4.orz" "bipedRN.phl[105]";
connectAttr "mue_choiceTransform5.osx" "bipedRN.phl[106]";
connectAttr "mue_choiceTransform5.osy" "bipedRN.phl[107]";
connectAttr "mue_choiceTransform5.osz" "bipedRN.phl[108]";
connectAttr "mue_choiceTransform5.otx" "bipedRN.phl[109]";
connectAttr "mue_choiceTransform5.oty" "bipedRN.phl[110]";
connectAttr "mue_choiceTransform5.otz" "bipedRN.phl[111]";
connectAttr "mue_choiceTransform5.orx" "bipedRN.phl[112]";
connectAttr "mue_choiceTransform5.ory" "bipedRN.phl[113]";
connectAttr "mue_choiceTransform5.orz" "bipedRN.phl[114]";
connectAttr "mue_choiceTransform6.osx" "bipedRN.phl[115]";
connectAttr "mue_choiceTransform6.osy" "bipedRN.phl[116]";
connectAttr "mue_choiceTransform6.osz" "bipedRN.phl[117]";
connectAttr "mue_choiceTransform6.otx" "bipedRN.phl[118]";
connectAttr "mue_choiceTransform6.oty" "bipedRN.phl[119]";
connectAttr "mue_choiceTransform6.otz" "bipedRN.phl[120]";
connectAttr "mue_choiceTransform6.orx" "bipedRN.phl[121]";
connectAttr "mue_choiceTransform6.ory" "bipedRN.phl[122]";
connectAttr "mue_choiceTransform6.orz" "bipedRN.phl[123]";
connectAttr "bipedRN.phl[124]" "biped:thigh_r.is";
connectAttr "bipedRN.phl[125]" "biped:thigh_l_fk_ctrl_offset.is";
connectAttr "bipedRN.phl[126]" "biped:lowerbody_composeScaleMatrix_cm.is";
connectAttr "bipedRN.phl[127]" "multiplyDivide10.i1";
connectAttr "bipedRN.phl[128]" "biped:thigh_l_ik_ctrl_offset.is";
connectAttr "bipedRN.phl[129]" "biped:leg_l_ik_eff_ctrl_offset.is";
connectAttr "bipedRN.phl[130]" "biped:leg_l_ik_pv_ctrl_offset.is";
connectAttr "bipedRN.phl[131]" "biped:thigh_r_fk_ctrl_offset.is";
connectAttr "bipedRN.phl[132]" "biped:lowerbody_composeScaleMatrix_cm1.is";
connectAttr "bipedRN.phl[133]" "multiplyDivide18.i1";
connectAttr "bipedRN.phl[134]" "biped:thigh_r_ik_ctrl_offset.is";
connectAttr "bipedRN.phl[135]" "biped:leg_r_ik_eff_ctrl_offset.is";
connectAttr "bipedRN.phl[136]" "biped:leg_r_ik_pv_ctrl_offset.is";
connectAttr "mue_choiceTransform10.osx" "bipedRN.phl[137]";
connectAttr "mue_choiceTransform10.osy" "bipedRN.phl[138]";
connectAttr "mue_choiceTransform10.osz" "bipedRN.phl[139]";
connectAttr "mue_choiceTransform10.otx" "bipedRN.phl[140]";
connectAttr "mue_choiceTransform10.oty" "bipedRN.phl[141]";
connectAttr "mue_choiceTransform10.otz" "bipedRN.phl[142]";
connectAttr "mue_choiceTransform10.orx" "bipedRN.phl[143]";
connectAttr "mue_choiceTransform10.ory" "bipedRN.phl[144]";
connectAttr "mue_choiceTransform10.orz" "bipedRN.phl[145]";
connectAttr "mue_choiceTransform11.osx" "bipedRN.phl[146]";
connectAttr "mue_choiceTransform11.osy" "bipedRN.phl[147]";
connectAttr "mue_choiceTransform11.osz" "bipedRN.phl[148]";
connectAttr "mue_choiceTransform11.otx" "bipedRN.phl[149]";
connectAttr "mue_choiceTransform11.oty" "bipedRN.phl[150]";
connectAttr "mue_choiceTransform11.otz" "bipedRN.phl[151]";
connectAttr "mue_choiceTransform11.orx" "bipedRN.phl[152]";
connectAttr "mue_choiceTransform11.ory" "bipedRN.phl[153]";
connectAttr "mue_choiceTransform11.orz" "bipedRN.phl[154]";
connectAttr "mue_choiceTransform12.osx" "bipedRN.phl[155]";
connectAttr "mue_choiceTransform12.osy" "bipedRN.phl[156]";
connectAttr "mue_choiceTransform12.osz" "bipedRN.phl[157]";
connectAttr "mue_choiceTransform12.otx" "bipedRN.phl[158]";
connectAttr "mue_choiceTransform12.oty" "bipedRN.phl[159]";
connectAttr "mue_choiceTransform12.otz" "bipedRN.phl[160]";
connectAttr "mue_choiceTransform12.orx" "bipedRN.phl[161]";
connectAttr "mue_choiceTransform12.ory" "bipedRN.phl[162]";
connectAttr "mue_choiceTransform12.orz" "bipedRN.phl[163]";
connectAttr "mue_choiceTransform13.osx" "bipedRN.phl[164]";
connectAttr "mue_choiceTransform13.osy" "bipedRN.phl[165]";
connectAttr "mue_choiceTransform13.osz" "bipedRN.phl[166]";
connectAttr "mue_choiceTransform13.otx" "bipedRN.phl[167]";
connectAttr "mue_choiceTransform13.oty" "bipedRN.phl[168]";
connectAttr "mue_choiceTransform13.otz" "bipedRN.phl[169]";
connectAttr "mue_choiceTransform13.orx" "bipedRN.phl[170]";
connectAttr "mue_choiceTransform13.ory" "bipedRN.phl[171]";
connectAttr "mue_choiceTransform13.orz" "bipedRN.phl[172]";
connectAttr "wm_catmullRomSplineInterpolation1.outt" "biped:spine_01_point.t";
connectAttr "quatToEuler2.ort" "biped:spine_01_point.r";
connectAttr "wm_catmullRomSplineInterpolation2.outt" "biped:spine_02_point.t";
connectAttr "quatToEuler4.ort" "biped:spine_02_point.r";
connectAttr "wm_catmullRomSplineInterpolation3.outt" "biped:spine_03_point.t";
connectAttr "quatToEuler6.ort" "biped:spine_03_point.r";
connectAttr "wm_catmullRomSplineInterpolation4.outt" "biped:spine_04_point.t";
connectAttr "quatToEuler8.ort" "biped:spine_04_point.r";
connectAttr "multiplyDivide3.ox" "biped:upperarm_l_fk.sx";
connectAttr "multiplyDivide3.oy" "biped:upperarm_l_fk.sy";
connectAttr "multiplyDivide3.oz" "biped:upperarm_l_fk.sz";
connectAttr "decomposeMatrix33.otx" "biped:upperarm_l_fk.tx";
connectAttr "decomposeMatrix33.oty" "biped:upperarm_l_fk.ty";
connectAttr "decomposeMatrix33.otz" "biped:upperarm_l_fk.tz";
connectAttr "biped:upperarm_l_fk_ctrl_constrainR_dm.orx" "biped:upperarm_l_fk.rx"
		;
connectAttr "biped:upperarm_l_fk_ctrl_constrainR_dm.ory" "biped:upperarm_l_fk.ry"
		;
connectAttr "biped:upperarm_l_fk_ctrl_constrainR_dm.orz" "biped:upperarm_l_fk.rz"
		;
connectAttr "biped:upperarm_l_fk.s" "biped:forearm_l_fk.is";
connectAttr "multiplyDivide4.ox" "biped:forearm_l_fk.sx";
connectAttr "multiplyDivide4.oy" "biped:forearm_l_fk.sy";
connectAttr "multiplyDivide4.oz" "biped:forearm_l_fk.sz";
connectAttr "biped:forearm_l_fk_ctrl_constrainR_dm.orx" "biped:forearm_l_fk.rx";
connectAttr "biped:forearm_l_fk_ctrl_constrainR_dm.ory" "biped:forearm_l_fk.ry";
connectAttr "biped:forearm_l_fk_ctrl_constrainR_dm.orz" "biped:forearm_l_fk.rz";
connectAttr "decomposeMatrix34.otx" "biped:forearm_l_fk.tx";
connectAttr "decomposeMatrix34.oty" "biped:forearm_l_fk.ty";
connectAttr "decomposeMatrix34.otz" "biped:forearm_l_fk.tz";
connectAttr "biped:forearm_l_fk.s" "biped:hand_l_fk.is";
connectAttr "multiplyDivide5.ox" "biped:hand_l_fk.sx";
connectAttr "multiplyDivide5.oy" "biped:hand_l_fk.sy";
connectAttr "multiplyDivide5.oz" "biped:hand_l_fk.sz";
connectAttr "biped:hand_l_fk_ctrl_constrainR_dm.orx" "biped:hand_l_fk.rx";
connectAttr "biped:hand_l_fk_ctrl_constrainR_dm.ory" "biped:hand_l_fk.ry";
connectAttr "biped:hand_l_fk_ctrl_constrainR_dm.orz" "biped:hand_l_fk.rz";
connectAttr "decomposeMatrix35.otx" "biped:hand_l_fk.tx";
connectAttr "decomposeMatrix35.oty" "biped:hand_l_fk.ty";
connectAttr "decomposeMatrix35.otz" "biped:hand_l_fk.tz";
connectAttr "biped:forearm_l_fk.s" "biped:hand_l_fk_ctrl_offset.is";
connectAttr "biped:hand_l_fk_ctrl_offset.s" "biped:hand_l_fk_ctrl_dst.is";
connectAttr "biped:hand_l_fk_ctrl_matrixSum.o" "biped:hand_l_fk_ctrl.matrixSum";
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:hand_l_fk_ctrl.fk";
connectAttr "biped:upperarm_l_fk.s" "biped:forearm_l_fk_ctrl_offset.is";
connectAttr "biped:forearm_l_fk_ctrl_offset.s" "biped:forearm_l_fk_ctrl_dst.is";
connectAttr "biped:forearm_l_fk_ctrl_matrixSum.o" "biped:forearm_l_fk_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:forearm_l_fk_ctrl.fk";
connectAttr "mue_choiceTransform2.osx" "biped:upperarm_l_ik.sx";
connectAttr "biped:upperarm_l_ik_ctrl_constrainT_dm.otx" "biped:upperarm_l_ik.tx"
		;
connectAttr "biped:upperarm_l_ik_ctrl_constrainT_dm.oty" "biped:upperarm_l_ik.ty"
		;
connectAttr "biped:upperarm_l_ik_ctrl_constrainT_dm.otz" "biped:upperarm_l_ik.tz"
		;
connectAttr "decomposeMatrix39.orx" "biped:upperarm_l_ik.rx";
connectAttr "decomposeMatrix39.ory" "biped:upperarm_l_ik.ry";
connectAttr "decomposeMatrix39.orz" "biped:upperarm_l_ik.rz";
connectAttr "biped:upperarm_l_ik.s" "biped:forearm_l_ik.is";
connectAttr "mue_choiceTransform3.osx" "biped:forearm_l_ik.sx";
connectAttr "decomposeMatrix40.orx" "biped:forearm_l_ik.rx";
connectAttr "decomposeMatrix40.ory" "biped:forearm_l_ik.ry";
connectAttr "decomposeMatrix40.orz" "biped:forearm_l_ik.rz";
connectAttr "biped:forearm_l_ik.s" "biped:hand_l_ik.is";
connectAttr "biped:hand_l_ik_ctrl_constrainR_dm.orx" "biped:hand_l_ik.rx";
connectAttr "biped:hand_l_ik_ctrl_constrainR_dm.ory" "biped:hand_l_ik.ry";
connectAttr "biped:hand_l_ik_ctrl_constrainR_dm.orz" "biped:hand_l_ik.rz";
connectAttr "biped:upperarm_l_ik.s" "biped:forearm_l_ik_ctrl_offset.is";
connectAttr "biped:forearm_l_ik_ctrl_offset.s" "biped:forearm_l_ik_ctrl_dst.is";
connectAttr "biped:forearm_l_ik_ctrl_matrixSum.o" "biped:forearm_l_ik_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:forearm_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "biped:forearm_l_ik_ctrl.v";
connectAttr "multiplyDivide10.ox" "biped:thigh_l_fk.sx";
connectAttr "multiplyDivide10.oy" "biped:thigh_l_fk.sy";
connectAttr "multiplyDivide10.oz" "biped:thigh_l_fk.sz";
connectAttr "decomposeMatrix41.otx" "biped:thigh_l_fk.tx";
connectAttr "decomposeMatrix41.oty" "biped:thigh_l_fk.ty";
connectAttr "decomposeMatrix41.otz" "biped:thigh_l_fk.tz";
connectAttr "biped:thigh_l_fk_ctrl_constrainR_dm.orx" "biped:thigh_l_fk.rx";
connectAttr "biped:thigh_l_fk_ctrl_constrainR_dm.ory" "biped:thigh_l_fk.ry";
connectAttr "biped:thigh_l_fk_ctrl_constrainR_dm.orz" "biped:thigh_l_fk.rz";
connectAttr "biped:thigh_l_fk.s" "biped:calf_l_fk.is";
connectAttr "multiplyDivide11.ox" "biped:calf_l_fk.sx";
connectAttr "multiplyDivide11.oy" "biped:calf_l_fk.sy";
connectAttr "multiplyDivide11.oz" "biped:calf_l_fk.sz";
connectAttr "biped:calf_l_fk_ctrl_constrainR_dm.orx" "biped:calf_l_fk.rx";
connectAttr "biped:calf_l_fk_ctrl_constrainR_dm.ory" "biped:calf_l_fk.ry";
connectAttr "biped:calf_l_fk_ctrl_constrainR_dm.orz" "biped:calf_l_fk.rz";
connectAttr "decomposeMatrix42.otx" "biped:calf_l_fk.tx";
connectAttr "decomposeMatrix42.oty" "biped:calf_l_fk.ty";
connectAttr "decomposeMatrix42.otz" "biped:calf_l_fk.tz";
connectAttr "biped:calf_l_fk.s" "biped:foot_l_fk.is";
connectAttr "multiplyDivide12.ox" "biped:foot_l_fk.sx";
connectAttr "multiplyDivide12.oy" "biped:foot_l_fk.sy";
connectAttr "multiplyDivide12.oz" "biped:foot_l_fk.sz";
connectAttr "biped:foot_l_fk_ctrl_constrainR_dm.orx" "biped:foot_l_fk.rx";
connectAttr "biped:foot_l_fk_ctrl_constrainR_dm.ory" "biped:foot_l_fk.ry";
connectAttr "biped:foot_l_fk_ctrl_constrainR_dm.orz" "biped:foot_l_fk.rz";
connectAttr "decomposeMatrix43.otx" "biped:foot_l_fk.tx";
connectAttr "decomposeMatrix43.oty" "biped:foot_l_fk.ty";
connectAttr "decomposeMatrix43.otz" "biped:foot_l_fk.tz";
connectAttr "biped:foot_l_fk.s" "biped:ball_l_fk.is";
connectAttr "multiplyDivide13.ox" "biped:ball_l_fk.sx";
connectAttr "multiplyDivide13.oy" "biped:ball_l_fk.sy";
connectAttr "multiplyDivide13.oz" "biped:ball_l_fk.sz";
connectAttr "biped:ball_l_fk_ctrl_constrainR_dm.orx" "biped:ball_l_fk.rx";
connectAttr "biped:ball_l_fk_ctrl_constrainR_dm.ory" "biped:ball_l_fk.ry";
connectAttr "biped:ball_l_fk_ctrl_constrainR_dm.orz" "biped:ball_l_fk.rz";
connectAttr "decomposeMatrix44.otx" "biped:ball_l_fk.tx";
connectAttr "decomposeMatrix44.oty" "biped:ball_l_fk.ty";
connectAttr "decomposeMatrix44.otz" "biped:ball_l_fk.tz";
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
connectAttr "mue_choiceTransform8.osx" "biped:thigh_l_ik.sx";
connectAttr "biped:thigh_l_ik_ctrl_constrainT_dm.otx" "biped:thigh_l_ik.tx";
connectAttr "biped:thigh_l_ik_ctrl_constrainT_dm.oty" "biped:thigh_l_ik.ty";
connectAttr "biped:thigh_l_ik_ctrl_constrainT_dm.otz" "biped:thigh_l_ik.tz";
connectAttr "decomposeMatrix48.orx" "biped:thigh_l_ik.rx";
connectAttr "decomposeMatrix48.ory" "biped:thigh_l_ik.ry";
connectAttr "decomposeMatrix48.orz" "biped:thigh_l_ik.rz";
connectAttr "biped:thigh_l_ik.s" "biped:calf_l_ik.is";
connectAttr "mue_choiceTransform9.osx" "biped:calf_l_ik.sx";
connectAttr "decomposeMatrix49.orx" "biped:calf_l_ik.rx";
connectAttr "decomposeMatrix49.ory" "biped:calf_l_ik.ry";
connectAttr "decomposeMatrix49.orz" "biped:calf_l_ik.rz";
connectAttr "biped:calf_l_ik.s" "biped:foot_l_ik.is";
connectAttr "decomposeMatrix50.orx" "biped:foot_l_ik.rx";
connectAttr "decomposeMatrix50.ory" "biped:foot_l_ik.ry";
connectAttr "decomposeMatrix50.orz" "biped:foot_l_ik.rz";
connectAttr "biped:foot_l_ik.s" "biped:ball_l_ik.is";
connectAttr "decomposeMatrix51.orx" "biped:ball_l_ik.rx";
connectAttr "decomposeMatrix51.ory" "biped:ball_l_ik.ry";
connectAttr "decomposeMatrix51.orz" "biped:ball_l_ik.rz";
connectAttr "biped:thigh_l_ik.s" "biped:calf_l_ik_ctrl_offset.is";
connectAttr "biped:calf_l_ik_ctrl_offset.s" "biped:calf_l_ik_ctrl_dst.is";
connectAttr "biped:calf_l_ik_ctrl_matrixSum.o" "biped:calf_l_ik_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:calf_l_ik_ctrl.fk";
connectAttr "reverse2.ox" "biped:calf_l_ik_ctrl.v";
connectAttr "multiplyDivide18.ox" "biped:thigh_r_fk.sx";
connectAttr "multiplyDivide18.oy" "biped:thigh_r_fk.sy";
connectAttr "multiplyDivide18.oz" "biped:thigh_r_fk.sz";
connectAttr "decomposeMatrix52.otx" "biped:thigh_r_fk.tx";
connectAttr "decomposeMatrix52.oty" "biped:thigh_r_fk.ty";
connectAttr "decomposeMatrix52.otz" "biped:thigh_r_fk.tz";
connectAttr "biped:thigh_r_fk_ctrl_constrainR_dm.orx" "biped:thigh_r_fk.rx";
connectAttr "biped:thigh_r_fk_ctrl_constrainR_dm.ory" "biped:thigh_r_fk.ry";
connectAttr "biped:thigh_r_fk_ctrl_constrainR_dm.orz" "biped:thigh_r_fk.rz";
connectAttr "biped:thigh_r_fk.s" "biped:calf_r_fk.is";
connectAttr "multiplyDivide19.ox" "biped:calf_r_fk.sx";
connectAttr "multiplyDivide19.oy" "biped:calf_r_fk.sy";
connectAttr "multiplyDivide19.oz" "biped:calf_r_fk.sz";
connectAttr "biped:calf_r_fk_ctrl_constrainR_dm.orx" "biped:calf_r_fk.rx";
connectAttr "biped:calf_r_fk_ctrl_constrainR_dm.ory" "biped:calf_r_fk.ry";
connectAttr "biped:calf_r_fk_ctrl_constrainR_dm.orz" "biped:calf_r_fk.rz";
connectAttr "decomposeMatrix53.otx" "biped:calf_r_fk.tx";
connectAttr "decomposeMatrix53.oty" "biped:calf_r_fk.ty";
connectAttr "decomposeMatrix53.otz" "biped:calf_r_fk.tz";
connectAttr "biped:calf_r_fk.s" "biped:foot_r_fk.is";
connectAttr "multiplyDivide20.ox" "biped:foot_r_fk.sx";
connectAttr "multiplyDivide20.oy" "biped:foot_r_fk.sy";
connectAttr "multiplyDivide20.oz" "biped:foot_r_fk.sz";
connectAttr "biped:foot_r_fk_ctrl_constrainR_dm.orx" "biped:foot_r_fk.rx";
connectAttr "biped:foot_r_fk_ctrl_constrainR_dm.ory" "biped:foot_r_fk.ry";
connectAttr "biped:foot_r_fk_ctrl_constrainR_dm.orz" "biped:foot_r_fk.rz";
connectAttr "decomposeMatrix54.otx" "biped:foot_r_fk.tx";
connectAttr "decomposeMatrix54.oty" "biped:foot_r_fk.ty";
connectAttr "decomposeMatrix54.otz" "biped:foot_r_fk.tz";
connectAttr "biped:foot_r_fk.s" "biped:ball_r_fk.is";
connectAttr "multiplyDivide21.ox" "biped:ball_r_fk.sx";
connectAttr "multiplyDivide21.oy" "biped:ball_r_fk.sy";
connectAttr "multiplyDivide21.oz" "biped:ball_r_fk.sz";
connectAttr "biped:ball_r_fk_ctrl_constrainR_dm.orx" "biped:ball_r_fk.rx";
connectAttr "biped:ball_r_fk_ctrl_constrainR_dm.ory" "biped:ball_r_fk.ry";
connectAttr "biped:ball_r_fk_ctrl_constrainR_dm.orz" "biped:ball_r_fk.rz";
connectAttr "decomposeMatrix55.otx" "biped:ball_r_fk.tx";
connectAttr "decomposeMatrix55.oty" "biped:ball_r_fk.ty";
connectAttr "decomposeMatrix55.otz" "biped:ball_r_fk.tz";
connectAttr "biped:foot_r_fk.s" "biped:ball_r_fk_ctrl_offset.is";
connectAttr "biped:ball_r_fk_ctrl_offset.s" "biped:ball_r_fk_ctrl_dst.is";
connectAttr "biped:ball_r_fk_ctrl_matrixSum.o" "biped:ball_r_fk_ctrl.matrixSum";
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:ball_r_fk_ctrl.fk";
connectAttr "biped:calf_r_fk.s" "biped:foot_r_fk_ctrl_offset.is";
connectAttr "biped:foot_r_fk_ctrl_offset.s" "biped:foot_r_fk_ctrl_dst.is";
connectAttr "biped:foot_r_fk_ctrl_matrixSum.o" "biped:foot_r_fk_ctrl.matrixSum";
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:foot_r_fk_ctrl.fk";
connectAttr "biped:thigh_r_fk.s" "biped:calf_r_fk_ctrl_offset.is";
connectAttr "biped:calf_r_fk_ctrl_offset.s" "biped:calf_r_fk_ctrl_dst.is";
connectAttr "biped:calf_r_fk_ctrl_matrixSum.o" "biped:calf_r_fk_ctrl.matrixSum";
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:calf_r_fk_ctrl.fk";
connectAttr "mue_choiceTransform15.osx" "biped:thigh_r_ik.sx";
connectAttr "biped:thigh_r_ik_ctrl_constrainT_dm.otx" "biped:thigh_r_ik.tx";
connectAttr "biped:thigh_r_ik_ctrl_constrainT_dm.oty" "biped:thigh_r_ik.ty";
connectAttr "biped:thigh_r_ik_ctrl_constrainT_dm.otz" "biped:thigh_r_ik.tz";
connectAttr "decomposeMatrix59.orx" "biped:thigh_r_ik.rx";
connectAttr "decomposeMatrix59.ory" "biped:thigh_r_ik.ry";
connectAttr "decomposeMatrix59.orz" "biped:thigh_r_ik.rz";
connectAttr "biped:thigh_r_ik.s" "biped:calf_r_ik.is";
connectAttr "mue_choiceTransform16.osx" "biped:calf_r_ik.sx";
connectAttr "decomposeMatrix60.orx" "biped:calf_r_ik.rx";
connectAttr "decomposeMatrix60.ory" "biped:calf_r_ik.ry";
connectAttr "decomposeMatrix60.orz" "biped:calf_r_ik.rz";
connectAttr "biped:calf_r_ik.s" "biped:foot_r_ik.is";
connectAttr "decomposeMatrix61.orx" "biped:foot_r_ik.rx";
connectAttr "decomposeMatrix61.ory" "biped:foot_r_ik.ry";
connectAttr "decomposeMatrix61.orz" "biped:foot_r_ik.rz";
connectAttr "biped:foot_r_ik.s" "biped:ball_r_ik.is";
connectAttr "decomposeMatrix62.orx" "biped:ball_r_ik.rx";
connectAttr "decomposeMatrix62.ory" "biped:ball_r_ik.ry";
connectAttr "decomposeMatrix62.orz" "biped:ball_r_ik.rz";
connectAttr "biped:thigh_r_ik.s" "biped:calf_r_ik_ctrl_offset.is";
connectAttr "biped:calf_r_ik_ctrl_offset.s" "biped:calf_r_ik_ctrl_dst.is";
connectAttr "biped:calf_r_ik_ctrl_matrixSum.o" "biped:calf_r_ik_ctrl.matrixSum";
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:calf_r_ik_ctrl.fk";
connectAttr "reverse3.ox" "biped:calf_r_ik_ctrl.v";
connectAttr "multiplyDivide26.ox" "biped:upperarm_r_fk.sx";
connectAttr "multiplyDivide26.oy" "biped:upperarm_r_fk.sy";
connectAttr "multiplyDivide26.oz" "biped:upperarm_r_fk.sz";
connectAttr "decomposeMatrix63.otx" "biped:upperarm_r_fk.tx";
connectAttr "decomposeMatrix63.oty" "biped:upperarm_r_fk.ty";
connectAttr "decomposeMatrix63.otz" "biped:upperarm_r_fk.tz";
connectAttr "biped:upperarm_r_fk_ctrl_constrainR_dm.orx" "biped:upperarm_r_fk.rx"
		;
connectAttr "biped:upperarm_r_fk_ctrl_constrainR_dm.ory" "biped:upperarm_r_fk.ry"
		;
connectAttr "biped:upperarm_r_fk_ctrl_constrainR_dm.orz" "biped:upperarm_r_fk.rz"
		;
connectAttr "biped:upperarm_r_fk.s" "biped:forearm_r_fk.is";
connectAttr "multiplyDivide27.ox" "biped:forearm_r_fk.sx";
connectAttr "multiplyDivide27.oy" "biped:forearm_r_fk.sy";
connectAttr "multiplyDivide27.oz" "biped:forearm_r_fk.sz";
connectAttr "biped:forearm_r_fk_ctrl_constrainR_dm.orx" "biped:forearm_r_fk.rx";
connectAttr "biped:forearm_r_fk_ctrl_constrainR_dm.ory" "biped:forearm_r_fk.ry";
connectAttr "biped:forearm_r_fk_ctrl_constrainR_dm.orz" "biped:forearm_r_fk.rz";
connectAttr "decomposeMatrix64.otx" "biped:forearm_r_fk.tx";
connectAttr "decomposeMatrix64.oty" "biped:forearm_r_fk.ty";
connectAttr "decomposeMatrix64.otz" "biped:forearm_r_fk.tz";
connectAttr "biped:forearm_r_fk.s" "biped:hand_r_fk.is";
connectAttr "multiplyDivide28.ox" "biped:hand_r_fk.sx";
connectAttr "multiplyDivide28.oy" "biped:hand_r_fk.sy";
connectAttr "multiplyDivide28.oz" "biped:hand_r_fk.sz";
connectAttr "biped:hand_r_fk_ctrl_constrainR_dm.orx" "biped:hand_r_fk.rx";
connectAttr "biped:hand_r_fk_ctrl_constrainR_dm.ory" "biped:hand_r_fk.ry";
connectAttr "biped:hand_r_fk_ctrl_constrainR_dm.orz" "biped:hand_r_fk.rz";
connectAttr "decomposeMatrix65.otx" "biped:hand_r_fk.tx";
connectAttr "decomposeMatrix65.oty" "biped:hand_r_fk.ty";
connectAttr "decomposeMatrix65.otz" "biped:hand_r_fk.tz";
connectAttr "biped:forearm_r_fk.s" "biped:hand_r_fk_ctrl_offset.is";
connectAttr "biped:hand_r_fk_ctrl_offset.s" "biped:hand_r_fk_ctrl_dst.is";
connectAttr "biped:hand_r_fk_ctrl_matrixSum.o" "biped:hand_r_fk_ctrl.matrixSum";
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:hand_r_fk_ctrl.fk";
connectAttr "biped:upperarm_r_fk.s" "biped:forearm_r_fk_ctrl_offset.is";
connectAttr "biped:forearm_r_fk_ctrl_offset.s" "biped:forearm_r_fk_ctrl_dst.is";
connectAttr "biped:forearm_r_fk_ctrl_matrixSum.o" "biped:forearm_r_fk_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:forearm_r_fk_ctrl.fk";
connectAttr "mue_choiceTransform22.osx" "biped:upperarm_r_ik.sx";
connectAttr "biped:upperarm_r_ik_ctrl_constrainT_dm.otx" "biped:upperarm_r_ik.tx"
		;
connectAttr "biped:upperarm_r_ik_ctrl_constrainT_dm.oty" "biped:upperarm_r_ik.ty"
		;
connectAttr "biped:upperarm_r_ik_ctrl_constrainT_dm.otz" "biped:upperarm_r_ik.tz"
		;
connectAttr "exprespy1.o[0]" "biped:upperarm_r_ik.r";
connectAttr "biped:upperarm_r_ik.s" "biped:forearm_r_ik.is";
connectAttr "mue_choiceTransform23.osx" "biped:forearm_r_ik.sx";
connectAttr "exprespy1.o[1]" "biped:forearm_r_ik.r";
connectAttr "biped:forearm_r_ik.s" "biped:hand_r_ik.is";
connectAttr "biped:hand_r_ik_ctrl_constrainR_dm.orx" "biped:hand_r_ik.rx";
connectAttr "biped:hand_r_ik_ctrl_constrainR_dm.ory" "biped:hand_r_ik.ry";
connectAttr "biped:hand_r_ik_ctrl_constrainR_dm.orz" "biped:hand_r_ik.rz";
connectAttr "biped:upperarm_r_ik.s" "biped:forearm_r_ik_ctrl_offset.is";
connectAttr "biped:forearm_r_ik_ctrl_offset.s" "biped:forearm_r_ik_ctrl_dst.is";
connectAttr "biped:forearm_r_ik_ctrl_matrixSum.o" "biped:forearm_r_ik_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:forearm_r_ik_ctrl.fk";
connectAttr "reverse4.ox" "biped:forearm_r_ik_ctrl.v";
connectAttr "biped:pelvis_ctrl_offset.s" "biped:pelvis_ctrl_dst.is";
connectAttr "biped:pelvis_ctrl_matrixSum.o" "biped:pelvis_ctrl.matrixSum";
connectAttr "biped:spine_01_ctrl_offset.s" "biped:spine_01_ctrl_dst.is";
connectAttr "biped:spine_01_ctrl_matrixSum.o" "biped:spine_01_ctrl.matrixSum";
connectAttr "biped:spine_02_ctrl_offset.s" "biped:spine_02_ctrl_dst.is";
connectAttr "biped:spine_02_ctrl_matrixSum.o" "biped:spine_02_ctrl.matrixSum";
connectAttr "biped:spine_03_ctrl_offset.s" "biped:spine_03_ctrl_dst.is";
connectAttr "biped:spine_03_ctrl_matrixSum.o" "biped:spine_03_ctrl.matrixSum";
connectAttr "biped:spine_04_ctrl_offset.s" "biped:spine_04_ctrl_dst.is";
connectAttr "biped:spine_04_ctrl_matrixSum.o" "biped:spine_04_ctrl.matrixSum";
connectAttr "mue_choiceTransform17.osx" "biped:thigh_r.sx";
connectAttr "mue_choiceTransform17.osy" "biped:thigh_r.sy";
connectAttr "mue_choiceTransform17.osz" "biped:thigh_r.sz";
connectAttr "mue_choiceTransform17.otx" "biped:thigh_r.tx";
connectAttr "mue_choiceTransform17.oty" "biped:thigh_r.ty";
connectAttr "mue_choiceTransform17.otz" "biped:thigh_r.tz";
connectAttr "mue_choiceTransform17.orx" "biped:thigh_r.rx";
connectAttr "mue_choiceTransform17.ory" "biped:thigh_r.ry";
connectAttr "mue_choiceTransform17.orz" "biped:thigh_r.rz";
connectAttr "biped:thigh_r.s" "biped:calf_r.is";
connectAttr "mue_choiceTransform18.osx" "biped:calf_r.sx";
connectAttr "mue_choiceTransform18.osy" "biped:calf_r.sy";
connectAttr "mue_choiceTransform18.osz" "biped:calf_r.sz";
connectAttr "mue_choiceTransform18.otx" "biped:calf_r.tx";
connectAttr "mue_choiceTransform18.oty" "biped:calf_r.ty";
connectAttr "mue_choiceTransform18.otz" "biped:calf_r.tz";
connectAttr "mue_choiceTransform18.orx" "biped:calf_r.rx";
connectAttr "mue_choiceTransform18.ory" "biped:calf_r.ry";
connectAttr "mue_choiceTransform18.orz" "biped:calf_r.rz";
connectAttr "biped:calf_r.s" "biped:calf_twist_r.is";
connectAttr "biped:calf_r.s" "biped:foot_r.is";
connectAttr "mue_choiceTransform19.osx" "biped:foot_r.sx";
connectAttr "mue_choiceTransform19.osy" "biped:foot_r.sy";
connectAttr "mue_choiceTransform19.osz" "biped:foot_r.sz";
connectAttr "mue_choiceTransform19.otx" "biped:foot_r.tx";
connectAttr "mue_choiceTransform19.oty" "biped:foot_r.ty";
connectAttr "mue_choiceTransform19.otz" "biped:foot_r.tz";
connectAttr "mue_choiceTransform19.orx" "biped:foot_r.rx";
connectAttr "mue_choiceTransform19.ory" "biped:foot_r.ry";
connectAttr "mue_choiceTransform19.orz" "biped:foot_r.rz";
connectAttr "biped:foot_r.s" "biped:ball_r.is";
connectAttr "mue_choiceTransform20.osx" "biped:ball_r.sx";
connectAttr "mue_choiceTransform20.osy" "biped:ball_r.sy";
connectAttr "mue_choiceTransform20.osz" "biped:ball_r.sz";
connectAttr "mue_choiceTransform20.otx" "biped:ball_r.tx";
connectAttr "mue_choiceTransform20.oty" "biped:ball_r.ty";
connectAttr "mue_choiceTransform20.otz" "biped:ball_r.tz";
connectAttr "mue_choiceTransform20.orx" "biped:ball_r.rx";
connectAttr "mue_choiceTransform20.ory" "biped:ball_r.ry";
connectAttr "mue_choiceTransform20.orz" "biped:ball_r.rz";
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
connectAttr "reverse2.ox" "biped:thigh_l_ik_ctrl.v";
connectAttr "biped:leg_l_ik_eff_ctrl_offset.s" "biped:leg_l_ik_eff_ctrl_dst.is";
connectAttr "biped:leg_l_ik_eff_ctrl_matrixSum.o" "biped:leg_l_ik_eff_ctrl.matrixSum"
		;
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:leg_l_ik_eff_ctrl.fk";
connectAttr "reverse2.ox" "biped:leg_l_ik_eff_ctrl.v";
connectAttr "biped:foot_l_ik_ctrl_offset.s" "biped:foot_l_ik_ctrl_dst.is";
connectAttr "biped:foot_l_ik_ctrl_matrixSum.o" "biped:foot_l_ik_ctrl.matrixSum";
connectAttr "biped:thigh_l_fk_ctrl.fk" "biped:foot_l_ik_ctrl.fk";
connectAttr "reverse2.ox" "biped:foot_l_ik_ctrl.v";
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
connectAttr "reverse2.ox" "biped:leg_l_ik_pv_ctrl.v";
connectAttr "biped:thigh_r_fk_ctrl_offset.s" "biped:thigh_r_fk_ctrl_dst.is";
connectAttr "biped:thigh_r_fk_ctrl_matrixSum.o" "biped:thigh_r_fk_ctrl.matrixSum"
		;
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:thigh_r_fk_ctrl.v";
connectAttr "biped:thigh_r_ik_ctrl_offset.s" "biped:thigh_r_ik_ctrl_dst.is";
connectAttr "biped:thigh_r_ik_ctrl_matrixSum.o" "biped:thigh_r_ik_ctrl.matrixSum"
		;
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:thigh_r_ik_ctrl.fk";
connectAttr "reverse3.ox" "biped:thigh_r_ik_ctrl.v";
connectAttr "biped:leg_r_ik_eff_ctrl_offset.s" "biped:leg_r_ik_eff_ctrl_dst.is";
connectAttr "biped:leg_r_ik_eff_ctrl_matrixSum.o" "biped:leg_r_ik_eff_ctrl.matrixSum"
		;
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:leg_r_ik_eff_ctrl.fk";
connectAttr "reverse3.ox" "biped:leg_r_ik_eff_ctrl.v";
connectAttr "biped:foot_r_ik_ctrl_offset.s" "biped:foot_r_ik_ctrl_dst.is";
connectAttr "biped:foot_r_ik_ctrl_matrixSum.o" "biped:foot_r_ik_ctrl.matrixSum";
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:foot_r_ik_ctrl.fk";
connectAttr "reverse3.ox" "biped:foot_r_ik_ctrl.v";
connectAttr "biped:heel_r_ctrl_offset.s" "biped:heel_r_ctrl_dst.is";
connectAttr "biped:heel_r_ctrl_matrixSum.o" "biped:heel_r_ctrl.matrixSum";
connectAttr "biped:toe_r_ctrl_offset.s" "biped:toe_r_ctrl_dst.is";
connectAttr "biped:toe_r_ctrl_matrixSum.o" "biped:toe_r_ctrl.matrixSum";
connectAttr "biped:ball_r_ctrl_offset.s" "biped:ball_r_ctrl_dst.is";
connectAttr "biped:ball_r_ctrl_matrixSum.o" "biped:ball_r_ctrl.matrixSum";
connectAttr "biped:leg_r_ik_pv_ctrl_offset.s" "biped:leg_r_ik_pv_ctrl_dst.is";
connectAttr "biped:leg_r_ik_pv_ctrl_matrixSum.o" "biped:leg_r_ik_pv_ctrl.matrixSum"
		;
connectAttr "biped:thigh_r_fk_ctrl.fk" "biped:leg_r_ik_pv_ctrl.fk";
connectAttr "reverse3.ox" "biped:leg_r_ik_pv_ctrl.v";
connectAttr "biped:clavicle_r.s" "biped:upperarm_r.is";
connectAttr "mue_choiceTransform24.osx" "biped:upperarm_r.sx";
connectAttr "mue_choiceTransform24.osy" "biped:upperarm_r.sy";
connectAttr "mue_choiceTransform24.osz" "biped:upperarm_r.sz";
connectAttr "mue_choiceTransform24.otx" "biped:upperarm_r.tx";
connectAttr "mue_choiceTransform24.oty" "biped:upperarm_r.ty";
connectAttr "mue_choiceTransform24.otz" "biped:upperarm_r.tz";
connectAttr "mue_choiceTransform24.orx" "biped:upperarm_r.rx";
connectAttr "mue_choiceTransform24.ory" "biped:upperarm_r.ry";
connectAttr "mue_choiceTransform24.orz" "biped:upperarm_r.rz";
connectAttr "biped:upperarm_r.s" "biped:forearm_r.is";
connectAttr "mue_choiceTransform25.osx" "biped:forearm_r.sx";
connectAttr "mue_choiceTransform25.osy" "biped:forearm_r.sy";
connectAttr "mue_choiceTransform25.osz" "biped:forearm_r.sz";
connectAttr "mue_choiceTransform25.otx" "biped:forearm_r.tx";
connectAttr "mue_choiceTransform25.oty" "biped:forearm_r.ty";
connectAttr "mue_choiceTransform25.otz" "biped:forearm_r.tz";
connectAttr "mue_choiceTransform25.orx" "biped:forearm_r.rx";
connectAttr "mue_choiceTransform25.ory" "biped:forearm_r.ry";
connectAttr "mue_choiceTransform25.orz" "biped:forearm_r.rz";
connectAttr "biped:forearm_r.s" "biped:hand_r.is";
connectAttr "mue_choiceTransform26.osx" "biped:hand_r.sx";
connectAttr "mue_choiceTransform26.osy" "biped:hand_r.sy";
connectAttr "mue_choiceTransform26.osz" "biped:hand_r.sz";
connectAttr "mue_choiceTransform26.otx" "biped:hand_r.tx";
connectAttr "mue_choiceTransform26.oty" "biped:hand_r.ty";
connectAttr "mue_choiceTransform26.otz" "biped:hand_r.tz";
connectAttr "mue_choiceTransform26.orx" "biped:hand_r.rx";
connectAttr "mue_choiceTransform26.ory" "biped:hand_r.ry";
connectAttr "mue_choiceTransform26.orz" "biped:hand_r.rz";
connectAttr "biped:hand_r.s" "biped:index_metacarpal_r.is";
connectAttr "biped:index_metacarpal_r.s" "biped:index_01_r.is";
connectAttr "biped:index_01_r.s" "biped:index_02_r.is";
connectAttr "biped:index_02_r.s" "biped:index_03_r.is";
connectAttr "biped:hand_r.s" "biped:middle_metacarpal_r.is";
connectAttr "biped:middle_metacarpal_r.s" "biped:middle_01_r.is";
connectAttr "biped:middle_01_r.s" "biped:middle_02_r.is";
connectAttr "biped:middle_02_r.s" "biped:middle_03_r.is";
connectAttr "biped:hand_r.s" "biped:pinkey_metacarpal_r.is";
connectAttr "biped:pinkey_metacarpal_r.s" "biped:pinkey_01_r.is";
connectAttr "biped:pinkey_01_r.s" "biped:pinkey_02_r.is";
connectAttr "biped:pinkey_02_r.s" "biped:pinkey_03_r.is";
connectAttr "biped:hand_r.s" "biped:ring_metacarpal_r.is";
connectAttr "biped:ring_metacarpal_r.s" "biped:ring_01_r.is";
connectAttr "biped:ring_01_r.s" "biped:ring_02_r.is";
connectAttr "biped:ring_02_r.s" "biped:ring_03_r.is";
connectAttr "biped:hand_r.s" "biped:thumb_01_r.is";
connectAttr "biped:thumb_01_r.s" "biped:thumb_02_r.is";
connectAttr "biped:thumb_02_r.s" "biped:thumb_03_r.is";
connectAttr "biped:forearm_r.s" "biped:lowerarm_twist_01_r.is";
connectAttr "biped:forearm_r.s" "biped:lowerarm_twist_02_r.is";
connectAttr "biped:clavicle_r.s" "biped:upperarm_bend_r.is";
connectAttr "biped:upperarm_bend_r.s" "biped:upperarm_twist_r.is";
connectAttr "biped:clavicle_r.s" "biped:upperarm_r_fk_ctrl_offset.is";
connectAttr "biped:upperarm_r_fk_ctrl_offset.s" "biped:upperarm_r_fk_ctrl_dst.is"
		;
connectAttr "biped:upperarm_r_fk_ctrl_matrixSum.o" "biped:upperarm_r_fk_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:upperarm_r_fk_ctrl.v";
connectAttr "biped:clavicle_r.s" "biped:upperarm_r_ik_ctrl_offset.is";
connectAttr "biped:upperarm_r_ik_ctrl_offset.s" "biped:upperarm_r_ik_ctrl_dst.is"
		;
connectAttr "biped:upperarm_r_ik_ctrl_matrixSum.o" "biped:upperarm_r_ik_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:upperarm_r_ik_ctrl.fk";
connectAttr "reverse4.ox" "biped:upperarm_r_ik_ctrl.v";
connectAttr "biped:clavicle_r.s" "biped:arm_r_ik_eff_ctrl_offset.is";
connectAttr "biped:arm_r_ik_eff_ctrl_offset.s" "biped:arm_r_ik_eff_ctrl_dst.is";
connectAttr "biped:arm_r_ik_eff_ctrl_matrixSum.o" "biped:arm_r_ik_eff_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:arm_r_ik_eff_ctrl.fk";
connectAttr "reverse4.ox" "biped:arm_r_ik_eff_ctrl.v";
connectAttr "biped:hand_r_ik_ctrl_offset.s" "biped:hand_r_ik_ctrl_dst.is";
connectAttr "biped:hand_r_ik_ctrl_matrixSum.o" "biped:hand_r_ik_ctrl.matrixSum";
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:hand_r_ik_ctrl.fk";
connectAttr "reverse4.ox" "biped:hand_r_ik_ctrl.v";
connectAttr "biped:clavicle_r.s" "biped:arm_r_ik_pv_ctrl_offset.is";
connectAttr "biped:arm_r_ik_pv_ctrl_offset.s" "biped:arm_r_ik_pv_ctrl_dst.is";
connectAttr "biped:arm_r_ik_pv_ctrl_matrixSum.o" "biped:arm_r_ik_pv_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_r_fk_ctrl.fk" "biped:arm_r_ik_pv_ctrl.fk";
connectAttr "reverse4.ox" "biped:arm_r_ik_pv_ctrl.v";
connectAttr "biped:neck_ctrl_offset.s" "biped:neck_ctrl_dst.is";
connectAttr "biped:neck_ctrl_matrixSum.o" "biped:neck_ctrl.matrixSum";
connectAttr "biped:clavicle_l_ctrl_offset.s" "biped:clavicle_l_ctrl_dst.is";
connectAttr "biped:clavicle_l_ctrl_matrixSum.o" "biped:clavicle_l_ctrl.matrixSum"
		;
connectAttr "biped:clavicle_l_ctrl_dummy.s" "biped:spine_04_dummy.is";
connectAttr "biped:spine_04_dummy.s" "biped:upperarm_l_ctrl_offset.is";
connectAttr "biped:upperarm_l_ctrl_offset.s" "biped:upperarm_l_ctrl_dst.is";
connectAttr "biped:upperarm_l_ctrl_matrixSum.o" "biped:upperarm_l_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl_offset.s" "biped:upperarm_l_fk_ctrl_dst.is"
		;
connectAttr "biped:upperarm_l_fk_ctrl_matrixSum.o" "biped:upperarm_l_fk_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:upperarm_l_fk_ctrl.v";
connectAttr "biped:upperarm_l_ik_ctrl_offset.s" "biped:upperarm_l_ik_ctrl_dst.is"
		;
connectAttr "biped:upperarm_l_ik_ctrl_matrixSum.o" "biped:upperarm_l_ik_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:upperarm_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "biped:upperarm_l_ik_ctrl.v";
connectAttr "biped:arm_l_ik_eff_ctrl_offset.s" "biped:arm_l_ik_eff_ctrl_dst.is";
connectAttr "biped:arm_l_ik_eff_ctrl_matrixSum.o" "biped:arm_l_ik_eff_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:arm_l_ik_eff_ctrl.fk";
connectAttr "reverse1.ox" "biped:arm_l_ik_eff_ctrl.v";
connectAttr "biped:hand_l_ik_ctrl_offset.s" "biped:hand_l_ik_ctrl_dst.is";
connectAttr "biped:hand_l_ik_ctrl_matrixSum.o" "biped:hand_l_ik_ctrl.matrixSum";
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:hand_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "biped:hand_l_ik_ctrl.v";
connectAttr "biped:arm_l_ik_pv_ctrl_offset.s" "biped:arm_l_ik_pv_ctrl_dst.is";
connectAttr "biped:arm_l_ik_pv_ctrl_matrixSum.o" "biped:arm_l_ik_pv_ctrl.matrixSum"
		;
connectAttr "biped:upperarm_l_fk_ctrl.fk" "biped:arm_l_ik_pv_ctrl.fk";
connectAttr "reverse1.ox" "biped:arm_l_ik_pv_ctrl.v";
connectAttr "biped:head_ctrl_offset.s" "biped:head_ctrl_dst.is";
connectAttr "biped:head_ctrl_matrixSum.o" "biped:head_ctrl.matrixSum";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "bipedRNfosterParent1.msg" "bipedRN.fp";
connectAttr "local_ctrl.wm" "decomposeMatrix1.imat";
connectAttr "root_ctrl.s" "multiplyDivide1.i1";
connectAttr "global_ctrl.s" "multiplyDivide1.i2";
connectAttr "multiplyDivide1.o" "multiplyDivide2.i1";
connectAttr "local_ctrl.s" "multiplyDivide2.i2";
connectAttr "biped:pelvis_ctrl.m" "biped:pelvis_ctrl_matrixSum.i[0]";
connectAttr "biped:pelvis_ctrl_dst.m" "biped:pelvis_ctrl_matrixSum.i[1]";
connectAttr "biped:pelvis_ctrl_offset.m" "biped:pelvis_ctrl_matrixSum.i[2]";
connectAttr "biped:pelvis_ctrl.s" "biped:pelvis_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "biped:pelvis_ctrl.matrixSum" "biped:pelvis_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:pelvis_ctrl_constrainR_mm.o" "biped:pelvis_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:pelvis_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "biped:spine_01_ctrl.m" "biped:spine_01_ctrl_matrixSum.i[0]";
connectAttr "biped:spine_01_ctrl_dst.m" "biped:spine_01_ctrl_matrixSum.i[1]";
connectAttr "biped:spine_01_ctrl_offset.m" "biped:spine_01_ctrl_matrixSum.i[2]";
connectAttr "biped:spine_02_ctrl.m" "biped:spine_02_ctrl_matrixSum.i[0]";
connectAttr "biped:spine_02_ctrl_dst.m" "biped:spine_02_ctrl_matrixSum.i[1]";
connectAttr "biped:spine_02_ctrl_offset.m" "biped:spine_02_ctrl_matrixSum.i[2]";
connectAttr "biped:spine_03_ctrl.m" "biped:spine_03_ctrl_matrixSum.i[0]";
connectAttr "biped:spine_03_ctrl_dst.m" "biped:spine_03_ctrl_matrixSum.i[1]";
connectAttr "biped:spine_03_ctrl_offset.m" "biped:spine_03_ctrl_matrixSum.i[2]";
connectAttr "biped:spine_04_ctrl.m" "biped:spine_04_ctrl_matrixSum.i[0]";
connectAttr "biped:spine_04_ctrl_dst.m" "biped:spine_04_ctrl_matrixSum.i[1]";
connectAttr "biped:spine_04_ctrl_offset.m" "biped:spine_04_ctrl_matrixSum.i[2]";
connectAttr "decomposeMatrix3.ot" "wm_catmullRomSplineInterpolation1.p1t[0]";
connectAttr "decomposeMatrix4.ot" "wm_catmullRomSplineInterpolation1.p1t[1]";
connectAttr "decomposeMatrix5.ot" "wm_catmullRomSplineInterpolation1.p1t[2]";
connectAttr "decomposeMatrix6.ot" "wm_catmullRomSplineInterpolation1.p1t[3]";
connectAttr "biped:spine_01_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "biped:spine_02_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "biped:spine_03_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "biped:spine_04_ctrl.matrixSum" "decomposeMatrix6.imat";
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
connectAttr "decomposeMatrix7.ot" "wm_catmullRomSplineInterpolation2.p1t[0]";
connectAttr "decomposeMatrix8.ot" "wm_catmullRomSplineInterpolation2.p1t[1]";
connectAttr "decomposeMatrix9.ot" "wm_catmullRomSplineInterpolation2.p1t[2]";
connectAttr "decomposeMatrix10.ot" "wm_catmullRomSplineInterpolation2.p1t[3]";
connectAttr "biped:spine_01_ctrl.matrixSum" "decomposeMatrix7.imat";
connectAttr "biped:spine_02_ctrl.matrixSum" "decomposeMatrix8.imat";
connectAttr "biped:spine_03_ctrl.matrixSum" "decomposeMatrix9.imat";
connectAttr "biped:spine_04_ctrl.matrixSum" "decomposeMatrix10.imat";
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
connectAttr "decomposeMatrix11.ot" "wm_catmullRomSplineInterpolation3.p1t[0]";
connectAttr "decomposeMatrix12.ot" "wm_catmullRomSplineInterpolation3.p1t[1]";
connectAttr "decomposeMatrix13.ot" "wm_catmullRomSplineInterpolation3.p1t[2]";
connectAttr "decomposeMatrix14.ot" "wm_catmullRomSplineInterpolation3.p1t[3]";
connectAttr "biped:spine_01_ctrl.matrixSum" "decomposeMatrix11.imat";
connectAttr "biped:spine_02_ctrl.matrixSum" "decomposeMatrix12.imat";
connectAttr "biped:spine_03_ctrl.matrixSum" "decomposeMatrix13.imat";
connectAttr "biped:spine_04_ctrl.matrixSum" "decomposeMatrix14.imat";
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
connectAttr "decomposeMatrix15.ot" "wm_catmullRomSplineInterpolation4.p1t[0]";
connectAttr "decomposeMatrix16.ot" "wm_catmullRomSplineInterpolation4.p1t[1]";
connectAttr "decomposeMatrix17.ot" "wm_catmullRomSplineInterpolation4.p1t[2]";
connectAttr "decomposeMatrix18.ot" "wm_catmullRomSplineInterpolation4.p1t[3]";
connectAttr "biped:spine_01_ctrl.matrixSum" "decomposeMatrix15.imat";
connectAttr "biped:spine_02_ctrl.matrixSum" "decomposeMatrix16.imat";
connectAttr "biped:spine_03_ctrl.matrixSum" "decomposeMatrix17.imat";
connectAttr "biped:spine_04_ctrl.matrixSum" "decomposeMatrix18.imat";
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
connectAttr "biped:spine_01_ctrl.rootTwist" "math_Multiply1.input1";
connectAttr "unitConversion1.o" "axisAngleToQuat1.iang";
connectAttr "math_Multiply1.output" "unitConversion1.i";
connectAttr "biped:spine_04_ctrl.endTwist" "math_Multiply2.input1";
connectAttr "unitConversion2.o" "axisAngleToQuat2.iang";
connectAttr "math_Multiply2.output" "unitConversion2.i";
connectAttr "axisAngleToQuat1.oq" "quatProd9.iq1";
connectAttr "axisAngleToQuat2.oq" "quatProd9.iq2";
connectAttr "biped:spine_01_ctrl.rootTwist" "math_Multiply3.input1";
connectAttr "unitConversion3.o" "axisAngleToQuat3.iang";
connectAttr "math_Multiply3.output" "unitConversion3.i";
connectAttr "biped:spine_04_ctrl.endTwist" "math_Multiply4.input1";
connectAttr "unitConversion4.o" "axisAngleToQuat4.iang";
connectAttr "math_Multiply4.output" "unitConversion4.i";
connectAttr "axisAngleToQuat3.oq" "quatProd10.iq1";
connectAttr "axisAngleToQuat4.oq" "quatProd10.iq2";
connectAttr "biped:spine_01_ctrl.rootTwist" "math_Multiply5.input1";
connectAttr "unitConversion5.o" "axisAngleToQuat5.iang";
connectAttr "math_Multiply5.output" "unitConversion5.i";
connectAttr "biped:spine_04_ctrl.endTwist" "math_Multiply6.input1";
connectAttr "unitConversion6.o" "axisAngleToQuat6.iang";
connectAttr "math_Multiply6.output" "unitConversion6.i";
connectAttr "axisAngleToQuat5.oq" "quatProd11.iq1";
connectAttr "axisAngleToQuat6.oq" "quatProd11.iq2";
connectAttr "biped:spine_01_ctrl.rootTwist" "math_Multiply7.input1";
connectAttr "unitConversion7.o" "axisAngleToQuat7.iang";
connectAttr "math_Multiply7.output" "unitConversion7.i";
connectAttr "biped:spine_04_ctrl.endTwist" "math_Multiply8.input1";
connectAttr "unitConversion8.o" "axisAngleToQuat8.iang";
connectAttr "math_Multiply8.output" "unitConversion8.i";
connectAttr "axisAngleToQuat7.oq" "quatProd12.iq1";
connectAttr "axisAngleToQuat8.oq" "quatProd12.iq2";
connectAttr "biped:spine_01_point.m" "multMatrix1.i[1]";
connectAttr "multMatrix1.o" "decomposeMatrix19.imat";
connectAttr "biped:spine_01_point.m" "multMatrix2.i[1]";
connectAttr "multMatrix2.o" "multMatrix3.i[0]";
connectAttr "multMatrix3.o" "decomposeMatrix20.imat";
connectAttr "quatProd9.oq" "quatProd13.iq1";
connectAttr "decomposeMatrix20.oq" "quatProd13.iq2";
connectAttr "quatProd13.oq" "quatToEuler9.iq";
connectAttr "biped:spine_02_point.m" "multMatrix4.i[1]";
connectAttr "multMatrix4.o" "decomposeMatrix21.imat";
connectAttr "biped:spine_02_point.m" "multMatrix5.i[1]";
connectAttr "multMatrix5.o" "multMatrix6.i[0]";
connectAttr "multMatrix6.o" "decomposeMatrix22.imat";
connectAttr "quatProd10.oq" "quatProd14.iq1";
connectAttr "decomposeMatrix22.oq" "quatProd14.iq2";
connectAttr "quatProd14.oq" "quatToEuler10.iq";
connectAttr "biped:spine_03_point.m" "multMatrix7.i[1]";
connectAttr "multMatrix7.o" "decomposeMatrix23.imat";
connectAttr "biped:spine_03_point.m" "multMatrix8.i[1]";
connectAttr "multMatrix8.o" "multMatrix9.i[0]";
connectAttr "multMatrix9.o" "decomposeMatrix24.imat";
connectAttr "quatProd11.oq" "quatProd15.iq1";
connectAttr "decomposeMatrix24.oq" "quatProd15.iq2";
connectAttr "quatProd15.oq" "quatToEuler11.iq";
connectAttr "biped:spine_04_point.m" "multMatrix10.i[1]";
connectAttr "multMatrix10.o" "decomposeMatrix25.imat";
connectAttr "biped:spine_04_point.m" "multMatrix11.i[1]";
connectAttr "multMatrix11.o" "multMatrix12.i[0]";
connectAttr "multMatrix12.o" "decomposeMatrix26.imat";
connectAttr "quatProd12.oq" "quatProd16.iq1";
connectAttr "decomposeMatrix26.oq" "quatProd16.iq2";
connectAttr "quatProd16.oq" "quatToEuler12.iq";
connectAttr "biped:neck_ctrl.m" "biped:neck_ctrl_matrixSum.i[0]";
connectAttr "biped:neck_ctrl_dst.m" "biped:neck_ctrl_matrixSum.i[1]";
connectAttr "biped:neck_ctrl_offset.m" "biped:neck_ctrl_matrixSum.i[2]";
connectAttr "biped:neck_ctrl.s" "biped:neck_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "biped:neck_ctrl.matrixSum" "biped:neck_ctrl_constrainR_mm.i[0]";
connectAttr "biped:neck_ctrl_constrainR_mm.o" "biped:neck_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:neck_ctrl.matrixSum" "decomposeMatrix27.imat";
connectAttr "biped:head_ctrl.m" "biped:head_ctrl_matrixSum.i[0]";
connectAttr "biped:head_ctrl_dst.m" "biped:head_ctrl_matrixSum.i[1]";
connectAttr "biped:head_ctrl_offset.m" "biped:head_ctrl_matrixSum.i[2]";
connectAttr "biped:head_ctrl.s" "biped:head_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "biped:head_ctrl.matrixSum" "biped:head_ctrl_constrainR_mm.i[0]";
connectAttr "biped:head_ctrl_constrainR_mm.o" "biped:head_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:head_ctrl.matrixSum" "decomposeMatrix28.imat";
connectAttr "biped:clavicle_l_ctrl.m" "biped:clavicle_l_ctrl_matrixSum.i[0]";
connectAttr "biped:clavicle_l_ctrl_dst.m" "biped:clavicle_l_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:clavicle_l_ctrl_offset.m" "biped:clavicle_l_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:upperarm_l_ctrl.m" "biped:upperarm_l_ctrl_matrixSum.i[0]";
connectAttr "biped:upperarm_l_ctrl_dst.m" "biped:upperarm_l_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:upperarm_l_ctrl_offset.m" "biped:upperarm_l_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:upperarm_l_ctrl.matrixSum" "decomposeMatrix29.imat";
connectAttr "biped:clavicle_l_ctrl.matrixSum" "decomposeMatrix30.imat";
connectAttr "decomposeMatrix29.ot" "math_SubtractVector1.input1";
connectAttr "decomposeMatrix30.ot" "math_SubtractVector1.input2";
connectAttr "math_SubtractVector1.output" "aimMatrix1.pmiv";
connectAttr "aimMatrix1.tmat" "multMatrix13.i[0]";
connectAttr "multMatrix13.o" "decomposeMatrix31.imat";
connectAttr "decomposeMatrix31.or" "decomposeRotate5.r";
connectAttr "decomposeRotate5.obv" "composeRotate5.bv";
connectAttr "decomposeRotate5.obh" "composeRotate5.bh";
connectAttr "composeRotate5.or" "eulerToQuat13.irt";
connectAttr "unitConversion9.o" "axisAngleToQuat9.iang";
connectAttr "biped:upperarm_l_ctrl.twist" "unitConversion9.i";
connectAttr "axisAngleToQuat9.oq" "quatProd17.iq1";
connectAttr "eulerToQuat13.oq" "quatProd17.iq2";
connectAttr "quatProd17.oq" "quatToEuler13.iq";
connectAttr "biped:clavicle_l_ctrl.matrixSum" "decomposeMatrix32.imat";
connectAttr "biped:upperarm_l_fk_ctrl.m" "biped:upperarm_l_fk_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:upperarm_l_fk_ctrl_dst.m" "biped:upperarm_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:upperarm_l_fk_ctrl_offset.m" "biped:upperarm_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:forearm_l_fk_ctrl.m" "biped:forearm_l_fk_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:forearm_l_fk_ctrl_dst.m" "biped:forearm_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:forearm_l_fk_ctrl_offset.m" "biped:forearm_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:hand_l_fk_ctrl.m" "biped:hand_l_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:hand_l_fk_ctrl_dst.m" "biped:hand_l_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:hand_l_fk_ctrl_offset.m" "biped:hand_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:upperarm_l_fk_ctrl.s" "multiplyDivide3.i2";
connectAttr "biped:upperarm_l_fk_ctrl.matrixSum" "biped:upperarm_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:clavicle_l_composeScaleMatrix_cm.omat" "biped:upperarm_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:upperarm_l_fk_ctrl_constrainR_mm.o" "biped:upperarm_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:upperarm_l_fk_ctrl.matrixSum" "decomposeMatrix33.imat";
connectAttr "biped:upperarm_l_fk.s" "biped:upperarm_l_fk_composeScaleMatrix_cm.is"
		;
connectAttr "biped:upperarm_l_fk.s" "multiplyDivide4.i1";
connectAttr "biped:forearm_l_fk_ctrl.s" "multiplyDivide4.i2";
connectAttr "biped:forearm_l_fk_ctrl.matrixSum" "biped:forearm_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:upperarm_l_fk_composeScaleMatrix_cm.omat" "biped:forearm_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:forearm_l_fk_ctrl_constrainR_mm.o" "biped:forearm_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:forearm_l_fk_ctrl.matrixSum" "decomposeMatrix34.imat";
connectAttr "biped:forearm_l_fk.s" "biped:forearm_l_fk_composeScaleMatrix_cm.is"
		;
connectAttr "biped:forearm_l_fk.s" "multiplyDivide5.i1";
connectAttr "biped:hand_l_fk_ctrl.s" "multiplyDivide5.i2";
connectAttr "biped:hand_l_fk_ctrl.matrixSum" "biped:hand_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:forearm_l_fk_composeScaleMatrix_cm.omat" "biped:hand_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:hand_l_fk_ctrl_constrainR_mm.o" "biped:hand_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:hand_l_fk_ctrl.matrixSum" "decomposeMatrix35.imat";
connectAttr "biped:upperarm_l_ik_ctrl.m" "biped:upperarm_l_ik_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:upperarm_l_ik_ctrl_dst.m" "biped:upperarm_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:upperarm_l_ik_ctrl_offset.m" "biped:upperarm_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:forearm_l_ik_ctrl.m" "biped:forearm_l_ik_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:forearm_l_ik_ctrl_dst.m" "biped:forearm_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:forearm_l_ik_ctrl_offset.m" "biped:forearm_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:arm_l_ik_eff_ctrl.m" "biped:arm_l_ik_eff_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:arm_l_ik_eff_ctrl_dst.m" "biped:arm_l_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:arm_l_ik_eff_ctrl_offset.m" "biped:arm_l_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:hand_l_ik_ctrl.m" "biped:hand_l_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:hand_l_ik_ctrl_dst.m" "biped:hand_l_ik_ctrl_matrixSum.i[1]";
connectAttr "biped:hand_l_ik_ctrl_offset.m" "biped:hand_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:arm_l_ik_pv_ctrl.m" "biped:arm_l_ik_pv_ctrl_matrixSum.i[0]";
connectAttr "biped:arm_l_ik_pv_ctrl_dst.m" "biped:arm_l_ik_pv_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:arm_l_ik_pv_ctrl_offset.m" "biped:arm_l_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:upperarm_l_ik_ctrl.matrixSum" "biped:upperarm_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "biped:upperarm_l_ik_ctrl_constrainT_mm.o" "biped:upperarm_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "biped:upperarm_l_ik_ctrl.matrixSum" "decomposeMatrix36.imat";
connectAttr "biped:arm_l_ik_eff_ctrl.matrixSum" "decomposeMatrix37.imat";
connectAttr "biped:arm_l_ik_pv_ctrl.matrixSum" "decomposeMatrix38.imat";
connectAttr "decomposeMatrix36.ot" "mue_ikTwoBone1.tup";
connectAttr "decomposeMatrix37.ot" "mue_ikTwoBone1.teff";
connectAttr "decomposeMatrix38.ot" "mue_ikTwoBone1.tpv";
connectAttr "len_up.output" "mue_ikTwoBone1.lenup";
connectAttr "len_low.output" "mue_ikTwoBone1.lenlow";
connectAttr "biped:upperarm_l_ik.sx" "len_up.input1";
connectAttr "biped:forearm_l_ik.sx" "len_low.input1";
connectAttr "mue_ikTwoBone1.rroot" "composeMatrix1.ir";
connectAttr "composeMatrix1.omat" "multMatrix14.i[0]";
connectAttr "multMatrix14.o" "decomposeMatrix39.imat";
connectAttr "mue_ikTwoBone1.rmid" "composeMatrix2.ir";
connectAttr "composeMatrix2.omat" "multMatrix15.i[0]";
connectAttr "multMatrix15.o" "decomposeMatrix40.imat";
connectAttr "biped:hand_l_ik_ctrl.matrixSum" "biped:hand_l_ik_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:arm_l_ik_eff_ctrl.matrixSum" "biped:hand_l_ik_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:upperarm_l_ik.im" "biped:hand_l_ik_ctrl_constrainR_mm.i[2]";
connectAttr "biped:forearm_l_ik.im" "biped:hand_l_ik_ctrl_constrainR_mm.i[3]";
connectAttr "composeMatrix3.omat" "biped:hand_l_ik_ctrl_constrainR_mm.i[4]";
connectAttr "biped:forearm_l_ik.s" "composeMatrix3.is";
connectAttr "biped:hand_l_ik_ctrl_constrainR_mm.o" "biped:hand_l_ik_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:upperarm_l_ik_ctrl.matrixSum" "distanceBetween1.im1";
connectAttr "biped:arm_l_ik_eff_ctrl.matrixSum" "distanceBetween1.im2";
connectAttr "distanceBetween1.d" "multiplyDivide6.i1x";
connectAttr "distanceBetween1.d" "condition1.ft";
connectAttr "multiplyDivide6.ox" "condition1.ctr";
connectAttr "biped:arm_l_ik_eff_ctrl.stretch" "mue_choiceTransform1.sel";
connectAttr "condition1.ocr" "mue_choiceTransform1.s[1].sx";
connectAttr "biped:upperarm_l_ik_ctrl.stretchUp" "multiplyDivide7.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide7.i2x";
connectAttr "biped:forearm_l_ik_ctrl.stretchLow" "multiplyDivide8.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide8.i2x";
connectAttr "biped:upperarm_l_ik_ctrl.matrixSum" "distanceBetween2.im1";
connectAttr "biped:arm_l_ik_pv_ctrl.matrixSum" "distanceBetween2.im2";
connectAttr "biped:arm_l_ik_pv_ctrl.matrixSum" "distanceBetween3.im1";
connectAttr "biped:arm_l_ik_eff_ctrl.matrixSum" "distanceBetween3.im2";
connectAttr "distanceBetween2.d" "multiplyDivide9.i1x";
connectAttr "distanceBetween3.d" "multiplyDivide9.i1y";
connectAttr "multiplyDivide7.ox" "mue_choiceTransform2.s[0].sx";
connectAttr "multiplyDivide9.ox" "mue_choiceTransform2.s[1].sx";
connectAttr "biped:arm_l_ik_pv_ctrl.lock" "mue_choiceTransform2.sel";
connectAttr "multiplyDivide8.ox" "mue_choiceTransform3.s[0].sx";
connectAttr "multiplyDivide9.oy" "mue_choiceTransform3.s[1].sx";
connectAttr "biped:arm_l_ik_pv_ctrl.lock" "mue_choiceTransform3.sel";
connectAttr "biped:upperarm_l_fk_ctrl.fk" "mue_choiceTransform4.sel";
connectAttr "biped:upperarm_l_ik.t" "mue_choiceTransform4.t[0]";
connectAttr "biped:upperarm_l_fk.t" "mue_choiceTransform4.t[1]";
connectAttr "biped:upperarm_l_ik.r" "mue_choiceTransform4.r[0]";
connectAttr "biped:upperarm_l_fk.r" "mue_choiceTransform4.r[1]";
connectAttr "biped:upperarm_l_ik.s" "mue_choiceTransform4.s[0]";
connectAttr "biped:upperarm_l_fk.s" "mue_choiceTransform4.s[1]";
connectAttr "biped:upperarm_l_fk_ctrl.fk" "mue_choiceTransform5.sel";
connectAttr "biped:forearm_l_ik.t" "mue_choiceTransform5.t[0]";
connectAttr "biped:forearm_l_fk.t" "mue_choiceTransform5.t[1]";
connectAttr "biped:forearm_l_ik.r" "mue_choiceTransform5.r[0]";
connectAttr "biped:forearm_l_fk.r" "mue_choiceTransform5.r[1]";
connectAttr "biped:forearm_l_ik.s" "mue_choiceTransform5.s[0]";
connectAttr "biped:forearm_l_fk.s" "mue_choiceTransform5.s[1]";
connectAttr "biped:upperarm_l_fk_ctrl.fk" "mue_choiceTransform6.sel";
connectAttr "biped:hand_l_ik.t" "mue_choiceTransform6.t[0]";
connectAttr "biped:hand_l_fk.t" "mue_choiceTransform6.t[1]";
connectAttr "biped:hand_l_ik.r" "mue_choiceTransform6.r[0]";
connectAttr "biped:hand_l_fk.r" "mue_choiceTransform6.r[1]";
connectAttr "biped:hand_l_ik.s" "mue_choiceTransform6.s[0]";
connectAttr "biped:hand_l_fk.s" "mue_choiceTransform6.s[1]";
connectAttr "biped:upperarm_l_fk_ctrl.fk" "reverse1.ix";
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
connectAttr "biped:thigh_l_fk_ctrl.s" "multiplyDivide10.i2";
connectAttr "biped:thigh_l_fk_ctrl.matrixSum" "biped:thigh_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:lowerbody_composeScaleMatrix_cm.omat" "biped:thigh_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:thigh_l_fk_ctrl_constrainR_mm.o" "biped:thigh_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:thigh_l_fk_ctrl.matrixSum" "decomposeMatrix41.imat";
connectAttr "biped:thigh_l_fk.s" "biped:thigh_l_fk_composeScaleMatrix_cm.is";
connectAttr "biped:thigh_l_fk.s" "multiplyDivide11.i1";
connectAttr "biped:calf_l_fk_ctrl.s" "multiplyDivide11.i2";
connectAttr "biped:calf_l_fk_ctrl.matrixSum" "biped:calf_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:thigh_l_fk_composeScaleMatrix_cm.omat" "biped:calf_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:calf_l_fk_ctrl_constrainR_mm.o" "biped:calf_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:calf_l_fk_ctrl.matrixSum" "decomposeMatrix42.imat";
connectAttr "biped:calf_l_fk.s" "biped:calf_l_fk_composeScaleMatrix_cm.is";
connectAttr "biped:calf_l_fk.s" "multiplyDivide12.i1";
connectAttr "biped:foot_l_fk_ctrl.s" "multiplyDivide12.i2";
connectAttr "biped:foot_l_fk_ctrl.matrixSum" "biped:foot_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:calf_l_fk_composeScaleMatrix_cm.omat" "biped:foot_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:foot_l_fk_ctrl_constrainR_mm.o" "biped:foot_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:foot_l_fk_ctrl.matrixSum" "decomposeMatrix43.imat";
connectAttr "biped:foot_l_fk.s" "biped:foot_l_fk_composeScaleMatrix_cm.is";
connectAttr "biped:foot_l_fk.s" "multiplyDivide13.i1";
connectAttr "biped:ball_l_fk_ctrl.s" "multiplyDivide13.i2";
connectAttr "biped:ball_l_fk_ctrl.matrixSum" "biped:ball_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:foot_l_fk_composeScaleMatrix_cm.omat" "biped:ball_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:ball_l_fk_ctrl_constrainR_mm.o" "biped:ball_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:ball_l_fk_ctrl.matrixSum" "decomposeMatrix44.imat";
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
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "decomposeMatrix45.imat";
connectAttr "biped:leg_l_ik_pv_ctrl.matrixSum" "decomposeMatrix46.imat";
connectAttr "biped:ball_l_ctrl.matrixSum" "multMatrix16.i[1]";
connectAttr "biped:toe_l_ctrl.matrixSum" "multMatrix16.i[2]";
connectAttr "biped:heel_l_ctrl.matrixSum" "multMatrix16.i[3]";
connectAttr "biped:foot_l_ik_ctrl.matrixSum" "multMatrix16.i[4]";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "multMatrix16.i[5]";
connectAttr "decomposeMatrix45.ot" "mue_ikTwoBone2.tup";
connectAttr "decomposeMatrix47.ot" "mue_ikTwoBone2.teff";
connectAttr "decomposeMatrix46.ot" "mue_ikTwoBone2.tpv";
connectAttr "len_up1.output" "mue_ikTwoBone2.lenup";
connectAttr "len_low1.output" "mue_ikTwoBone2.lenlow";
connectAttr "multMatrix16.o" "decomposeMatrix47.imat";
connectAttr "biped:thigh_l_ik.sx" "len_up1.input1";
connectAttr "biped:calf_l_ik.sx" "len_low1.input1";
connectAttr "mue_ikTwoBone2.rroot" "composeMatrix4.ir";
connectAttr "composeMatrix4.omat" "multMatrix17.i[0]";
connectAttr "multMatrix17.o" "decomposeMatrix48.imat";
connectAttr "mue_ikTwoBone2.rmid" "composeMatrix5.ir";
connectAttr "composeMatrix5.omat" "multMatrix18.i[0]";
connectAttr "multMatrix18.o" "decomposeMatrix49.imat";
connectAttr "multMatrix16.o" "multMatrix19.i[0]";
connectAttr "biped:thigh_l_ik.im" "multMatrix19.i[1]";
connectAttr "biped:calf_l_ik.im" "multMatrix19.i[2]";
connectAttr "composeMatrix6.omat" "multMatrix19.i[3]";
connectAttr "biped:calf_l_ik.s" "composeMatrix6.is";
connectAttr "multMatrix19.o" "decomposeMatrix50.imat";
connectAttr "biped:toe_l_ctrl.matrixSum" "multMatrix20.i[0]";
connectAttr "biped:heel_l_ctrl.matrixSum" "multMatrix20.i[1]";
connectAttr "biped:foot_l_ik_ctrl.matrixSum" "multMatrix20.i[2]";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "multMatrix20.i[3]";
connectAttr "biped:thigh_l_ik.im" "multMatrix20.i[4]";
connectAttr "biped:calf_l_ik.im" "multMatrix20.i[5]";
connectAttr "biped:foot_l_ik.im" "multMatrix20.i[6]";
connectAttr "multMatrix20.o" "decomposeMatrix51.imat";
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "biped:thigh_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "biped:thigh_l_ik_ctrl_constrainT_mm.o" "biped:thigh_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "distanceBetween4.im1";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "distanceBetween4.im2";
connectAttr "distanceBetween4.d" "multiplyDivide14.i1x";
connectAttr "distanceBetween4.d" "condition2.ft";
connectAttr "multiplyDivide14.ox" "condition2.ctr";
connectAttr "biped:leg_l_ik_eff_ctrl.stretch" "mue_choiceTransform7.sel";
connectAttr "condition2.ocr" "mue_choiceTransform7.s[1].sx";
connectAttr "biped:thigh_l_ik_ctrl.stretchUp" "multiplyDivide15.i1x";
connectAttr "mue_choiceTransform7.osx" "multiplyDivide15.i2x";
connectAttr "biped:calf_l_ik_ctrl.stretchLow" "multiplyDivide16.i1x";
connectAttr "mue_choiceTransform7.osx" "multiplyDivide16.i2x";
connectAttr "biped:thigh_l_ik_ctrl.matrixSum" "distanceBetween5.im1";
connectAttr "biped:leg_l_ik_pv_ctrl.matrixSum" "distanceBetween5.im2";
connectAttr "biped:leg_l_ik_pv_ctrl.matrixSum" "distanceBetween6.im1";
connectAttr "biped:leg_l_ik_eff_ctrl.matrixSum" "distanceBetween6.im2";
connectAttr "distanceBetween5.d" "multiplyDivide17.i1x";
connectAttr "distanceBetween6.d" "multiplyDivide17.i1y";
connectAttr "multiplyDivide15.ox" "mue_choiceTransform8.s[0].sx";
connectAttr "multiplyDivide17.ox" "mue_choiceTransform8.s[1].sx";
connectAttr "biped:leg_l_ik_pv_ctrl.lock" "mue_choiceTransform8.sel";
connectAttr "multiplyDivide16.ox" "mue_choiceTransform9.s[0].sx";
connectAttr "multiplyDivide17.oy" "mue_choiceTransform9.s[1].sx";
connectAttr "biped:leg_l_ik_pv_ctrl.lock" "mue_choiceTransform9.sel";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform10.sel";
connectAttr "biped:thigh_l_ik.t" "mue_choiceTransform10.t[0]";
connectAttr "biped:thigh_l_fk.t" "mue_choiceTransform10.t[1]";
connectAttr "biped:thigh_l_ik.r" "mue_choiceTransform10.r[0]";
connectAttr "biped:thigh_l_fk.r" "mue_choiceTransform10.r[1]";
connectAttr "biped:thigh_l_ik.s" "mue_choiceTransform10.s[0]";
connectAttr "biped:thigh_l_fk.s" "mue_choiceTransform10.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform11.sel";
connectAttr "biped:calf_l_ik.t" "mue_choiceTransform11.t[0]";
connectAttr "biped:calf_l_fk.t" "mue_choiceTransform11.t[1]";
connectAttr "biped:calf_l_ik.r" "mue_choiceTransform11.r[0]";
connectAttr "biped:calf_l_fk.r" "mue_choiceTransform11.r[1]";
connectAttr "biped:calf_l_ik.s" "mue_choiceTransform11.s[0]";
connectAttr "biped:calf_l_fk.s" "mue_choiceTransform11.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform12.sel";
connectAttr "biped:foot_l_ik.t" "mue_choiceTransform12.t[0]";
connectAttr "biped:foot_l_fk.t" "mue_choiceTransform12.t[1]";
connectAttr "biped:foot_l_ik.r" "mue_choiceTransform12.r[0]";
connectAttr "biped:foot_l_fk.r" "mue_choiceTransform12.r[1]";
connectAttr "biped:foot_l_ik.s" "mue_choiceTransform12.s[0]";
connectAttr "biped:foot_l_fk.s" "mue_choiceTransform12.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "mue_choiceTransform13.sel";
connectAttr "biped:ball_l_ik.t" "mue_choiceTransform13.t[0]";
connectAttr "biped:ball_l_fk.t" "mue_choiceTransform13.t[1]";
connectAttr "biped:ball_l_ik.r" "mue_choiceTransform13.r[0]";
connectAttr "biped:ball_l_fk.r" "mue_choiceTransform13.r[1]";
connectAttr "biped:ball_l_ik.s" "mue_choiceTransform13.s[0]";
connectAttr "biped:ball_l_fk.s" "mue_choiceTransform13.s[1]";
connectAttr "biped:thigh_l_fk_ctrl.fk" "reverse2.ix";
connectAttr "biped:thigh_r_fk_ctrl.m" "biped:thigh_r_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:thigh_r_fk_ctrl_dst.m" "biped:thigh_r_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:thigh_r_fk_ctrl_offset.m" "biped:thigh_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:calf_r_fk_ctrl.m" "biped:calf_r_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:calf_r_fk_ctrl_dst.m" "biped:calf_r_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:calf_r_fk_ctrl_offset.m" "biped:calf_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:foot_r_fk_ctrl.m" "biped:foot_r_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:foot_r_fk_ctrl_dst.m" "biped:foot_r_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:foot_r_fk_ctrl_offset.m" "biped:foot_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:ball_r_fk_ctrl.m" "biped:ball_r_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:ball_r_fk_ctrl_dst.m" "biped:ball_r_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:ball_r_fk_ctrl_offset.m" "biped:ball_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:thigh_r_fk_ctrl.s" "multiplyDivide18.i2";
connectAttr "biped:thigh_r_fk_ctrl.matrixSum" "biped:thigh_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:lowerbody_composeScaleMatrix_cm1.omat" "biped:thigh_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:thigh_r_fk_ctrl_constrainR_mm.o" "biped:thigh_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:thigh_r_fk_ctrl.matrixSum" "decomposeMatrix52.imat";
connectAttr "biped:thigh_r_fk.s" "biped:thigh_r_fk_composeScaleMatrix_cm.is";
connectAttr "biped:thigh_r_fk.s" "multiplyDivide19.i1";
connectAttr "biped:calf_r_fk_ctrl.s" "multiplyDivide19.i2";
connectAttr "biped:calf_r_fk_ctrl.matrixSum" "biped:calf_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:thigh_r_fk_composeScaleMatrix_cm.omat" "biped:calf_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:calf_r_fk_ctrl_constrainR_mm.o" "biped:calf_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:calf_r_fk_ctrl.matrixSum" "decomposeMatrix53.imat";
connectAttr "biped:calf_r_fk.s" "biped:calf_r_fk_composeScaleMatrix_cm.is";
connectAttr "biped:calf_r_fk.s" "multiplyDivide20.i1";
connectAttr "biped:foot_r_fk_ctrl.s" "multiplyDivide20.i2";
connectAttr "biped:foot_r_fk_ctrl.matrixSum" "biped:foot_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:calf_r_fk_composeScaleMatrix_cm.omat" "biped:foot_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:foot_r_fk_ctrl_constrainR_mm.o" "biped:foot_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:foot_r_fk_ctrl.matrixSum" "decomposeMatrix54.imat";
connectAttr "biped:foot_r_fk.s" "biped:foot_r_fk_composeScaleMatrix_cm.is";
connectAttr "biped:foot_r_fk.s" "multiplyDivide21.i1";
connectAttr "biped:ball_r_fk_ctrl.s" "multiplyDivide21.i2";
connectAttr "biped:ball_r_fk_ctrl.matrixSum" "biped:ball_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:foot_r_fk_composeScaleMatrix_cm.omat" "biped:ball_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:ball_r_fk_ctrl_constrainR_mm.o" "biped:ball_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:ball_r_fk_ctrl.matrixSum" "decomposeMatrix55.imat";
connectAttr "biped:thigh_r_ik_ctrl.m" "biped:thigh_r_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:thigh_r_ik_ctrl_dst.m" "biped:thigh_r_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:thigh_r_ik_ctrl_offset.m" "biped:thigh_r_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:calf_r_ik_ctrl.m" "biped:calf_r_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:calf_r_ik_ctrl_dst.m" "biped:calf_r_ik_ctrl_matrixSum.i[1]";
connectAttr "biped:calf_r_ik_ctrl_offset.m" "biped:calf_r_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:leg_r_ik_eff_ctrl.m" "biped:leg_r_ik_eff_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:leg_r_ik_eff_ctrl_dst.m" "biped:leg_r_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:leg_r_ik_eff_ctrl_offset.m" "biped:leg_r_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:foot_r_ik_ctrl.m" "biped:foot_r_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:foot_r_ik_ctrl_dst.m" "biped:foot_r_ik_ctrl_matrixSum.i[1]";
connectAttr "biped:foot_r_ik_ctrl_offset.m" "biped:foot_r_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:leg_r_ik_pv_ctrl.m" "biped:leg_r_ik_pv_ctrl_matrixSum.i[0]";
connectAttr "biped:leg_r_ik_pv_ctrl_dst.m" "biped:leg_r_ik_pv_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:leg_r_ik_pv_ctrl_offset.m" "biped:leg_r_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:heel_r_ctrl.m" "biped:heel_r_ctrl_matrixSum.i[0]";
connectAttr "biped:heel_r_ctrl_dst.m" "biped:heel_r_ctrl_matrixSum.i[1]";
connectAttr "biped:heel_r_ctrl_offset.m" "biped:heel_r_ctrl_matrixSum.i[2]";
connectAttr "biped:toe_r_ctrl.m" "biped:toe_r_ctrl_matrixSum.i[0]";
connectAttr "biped:toe_r_ctrl_dst.m" "biped:toe_r_ctrl_matrixSum.i[1]";
connectAttr "biped:toe_r_ctrl_offset.m" "biped:toe_r_ctrl_matrixSum.i[2]";
connectAttr "biped:ball_r_ctrl.m" "biped:ball_r_ctrl_matrixSum.i[0]";
connectAttr "biped:ball_r_ctrl_dst.m" "biped:ball_r_ctrl_matrixSum.i[1]";
connectAttr "biped:ball_r_ctrl_offset.m" "biped:ball_r_ctrl_matrixSum.i[2]";
connectAttr "biped:thigh_r_ik_ctrl.matrixSum" "decomposeMatrix56.imat";
connectAttr "biped:leg_r_ik_pv_ctrl.matrixSum" "decomposeMatrix57.imat";
connectAttr "biped:ball_r_ctrl.matrixSum" "multMatrix21.i[1]";
connectAttr "biped:toe_r_ctrl.matrixSum" "multMatrix21.i[2]";
connectAttr "biped:heel_r_ctrl.matrixSum" "multMatrix21.i[3]";
connectAttr "biped:foot_r_ik_ctrl.matrixSum" "multMatrix21.i[4]";
connectAttr "biped:leg_r_ik_eff_ctrl.matrixSum" "multMatrix21.i[5]";
connectAttr "decomposeMatrix56.ot" "mue_ikTwoBone3.tup";
connectAttr "decomposeMatrix58.ot" "mue_ikTwoBone3.teff";
connectAttr "decomposeMatrix57.ot" "mue_ikTwoBone3.tpv";
connectAttr "len_up2.output" "mue_ikTwoBone3.lenup";
connectAttr "len_low2.output" "mue_ikTwoBone3.lenlow";
connectAttr "multMatrix21.o" "decomposeMatrix58.imat";
connectAttr "biped:thigh_r_ik.sx" "len_up2.input1";
connectAttr "biped:calf_r_ik.sx" "len_low2.input1";
connectAttr "mue_ikTwoBone3.rroot" "composeMatrix7.ir";
connectAttr "composeMatrix7.omat" "multMatrix22.i[0]";
connectAttr "multMatrix22.o" "decomposeMatrix59.imat";
connectAttr "mue_ikTwoBone3.rmid" "composeMatrix8.ir";
connectAttr "composeMatrix8.omat" "multMatrix23.i[0]";
connectAttr "multMatrix23.o" "decomposeMatrix60.imat";
connectAttr "multMatrix21.o" "multMatrix24.i[0]";
connectAttr "biped:thigh_r_ik.im" "multMatrix24.i[1]";
connectAttr "biped:calf_r_ik.im" "multMatrix24.i[2]";
connectAttr "composeMatrix9.omat" "multMatrix24.i[3]";
connectAttr "biped:calf_r_ik.s" "composeMatrix9.is";
connectAttr "multMatrix24.o" "decomposeMatrix61.imat";
connectAttr "biped:toe_r_ctrl.matrixSum" "multMatrix25.i[0]";
connectAttr "biped:heel_r_ctrl.matrixSum" "multMatrix25.i[1]";
connectAttr "biped:foot_r_ik_ctrl.matrixSum" "multMatrix25.i[2]";
connectAttr "biped:leg_r_ik_eff_ctrl.matrixSum" "multMatrix25.i[3]";
connectAttr "biped:thigh_r_ik.im" "multMatrix25.i[4]";
connectAttr "biped:calf_r_ik.im" "multMatrix25.i[5]";
connectAttr "biped:foot_r_ik.im" "multMatrix25.i[6]";
connectAttr "multMatrix25.o" "decomposeMatrix62.imat";
connectAttr "biped:thigh_r_ik_ctrl.matrixSum" "biped:thigh_r_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "biped:thigh_r_ik_ctrl_constrainT_mm.o" "biped:thigh_r_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "biped:thigh_r_ik_ctrl.matrixSum" "distanceBetween7.im1";
connectAttr "biped:leg_r_ik_eff_ctrl.matrixSum" "distanceBetween7.im2";
connectAttr "distanceBetween7.d" "multiplyDivide22.i1x";
connectAttr "distanceBetween7.d" "condition3.ft";
connectAttr "multiplyDivide22.ox" "condition3.ctr";
connectAttr "biped:leg_r_ik_eff_ctrl.stretch" "mue_choiceTransform14.sel";
connectAttr "condition3.ocr" "mue_choiceTransform14.s[1].sx";
connectAttr "biped:thigh_r_ik_ctrl.stretchUp" "multiplyDivide23.i1x";
connectAttr "mue_choiceTransform14.osx" "multiplyDivide23.i2x";
connectAttr "biped:calf_r_ik_ctrl.stretchLow" "multiplyDivide24.i1x";
connectAttr "mue_choiceTransform14.osx" "multiplyDivide24.i2x";
connectAttr "biped:thigh_r_ik_ctrl.matrixSum" "distanceBetween8.im1";
connectAttr "biped:leg_r_ik_pv_ctrl.matrixSum" "distanceBetween8.im2";
connectAttr "biped:leg_r_ik_pv_ctrl.matrixSum" "distanceBetween9.im1";
connectAttr "biped:leg_r_ik_eff_ctrl.matrixSum" "distanceBetween9.im2";
connectAttr "distanceBetween8.d" "multiplyDivide25.i1x";
connectAttr "distanceBetween9.d" "multiplyDivide25.i1y";
connectAttr "multiplyDivide23.ox" "mue_choiceTransform15.s[0].sx";
connectAttr "multiplyDivide25.ox" "mue_choiceTransform15.s[1].sx";
connectAttr "biped:leg_r_ik_pv_ctrl.lock" "mue_choiceTransform15.sel";
connectAttr "multiplyDivide24.ox" "mue_choiceTransform16.s[0].sx";
connectAttr "multiplyDivide25.oy" "mue_choiceTransform16.s[1].sx";
connectAttr "biped:leg_r_ik_pv_ctrl.lock" "mue_choiceTransform16.sel";
connectAttr "biped:thigh_r_fk_ctrl.fk" "mue_choiceTransform17.sel";
connectAttr "biped:thigh_r_ik.t" "mue_choiceTransform17.t[0]";
connectAttr "biped:thigh_r_fk.t" "mue_choiceTransform17.t[1]";
connectAttr "biped:thigh_r_ik.r" "mue_choiceTransform17.r[0]";
connectAttr "biped:thigh_r_fk.r" "mue_choiceTransform17.r[1]";
connectAttr "biped:thigh_r_ik.s" "mue_choiceTransform17.s[0]";
connectAttr "biped:thigh_r_fk.s" "mue_choiceTransform17.s[1]";
connectAttr "biped:thigh_r_fk_ctrl.fk" "mue_choiceTransform18.sel";
connectAttr "biped:calf_r_ik.t" "mue_choiceTransform18.t[0]";
connectAttr "biped:calf_r_fk.t" "mue_choiceTransform18.t[1]";
connectAttr "biped:calf_r_ik.r" "mue_choiceTransform18.r[0]";
connectAttr "biped:calf_r_fk.r" "mue_choiceTransform18.r[1]";
connectAttr "biped:calf_r_ik.s" "mue_choiceTransform18.s[0]";
connectAttr "biped:calf_r_fk.s" "mue_choiceTransform18.s[1]";
connectAttr "biped:thigh_r_fk_ctrl.fk" "mue_choiceTransform19.sel";
connectAttr "biped:foot_r_ik.t" "mue_choiceTransform19.t[0]";
connectAttr "biped:foot_r_fk.t" "mue_choiceTransform19.t[1]";
connectAttr "biped:foot_r_ik.r" "mue_choiceTransform19.r[0]";
connectAttr "biped:foot_r_fk.r" "mue_choiceTransform19.r[1]";
connectAttr "biped:foot_r_ik.s" "mue_choiceTransform19.s[0]";
connectAttr "biped:foot_r_fk.s" "mue_choiceTransform19.s[1]";
connectAttr "biped:thigh_r_fk_ctrl.fk" "mue_choiceTransform20.sel";
connectAttr "biped:ball_r_ik.t" "mue_choiceTransform20.t[0]";
connectAttr "biped:ball_r_fk.t" "mue_choiceTransform20.t[1]";
connectAttr "biped:ball_r_ik.r" "mue_choiceTransform20.r[0]";
connectAttr "biped:ball_r_fk.r" "mue_choiceTransform20.r[1]";
connectAttr "biped:ball_r_ik.s" "mue_choiceTransform20.s[0]";
connectAttr "biped:ball_r_fk.s" "mue_choiceTransform20.s[1]";
connectAttr "biped:thigh_r_fk_ctrl.fk" "reverse3.ix";
connectAttr "biped:upperarm_r_fk_ctrl.m" "biped:upperarm_r_fk_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:upperarm_r_fk_ctrl_dst.m" "biped:upperarm_r_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:upperarm_r_fk_ctrl_offset.m" "biped:upperarm_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:forearm_r_fk_ctrl.m" "biped:forearm_r_fk_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:forearm_r_fk_ctrl_dst.m" "biped:forearm_r_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:forearm_r_fk_ctrl_offset.m" "biped:forearm_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:hand_r_fk_ctrl.m" "biped:hand_r_fk_ctrl_matrixSum.i[0]";
connectAttr "biped:hand_r_fk_ctrl_dst.m" "biped:hand_r_fk_ctrl_matrixSum.i[1]";
connectAttr "biped:hand_r_fk_ctrl_offset.m" "biped:hand_r_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:clavicle_r.s" "biped:clavicle_r_composeScaleMatrix_cm.is";
connectAttr "biped:clavicle_r.s" "multiplyDivide26.i1";
connectAttr "biped:upperarm_r_fk_ctrl.s" "multiplyDivide26.i2";
connectAttr "biped:upperarm_r_fk_ctrl.matrixSum" "biped:upperarm_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:clavicle_r_composeScaleMatrix_cm.omat" "biped:upperarm_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:upperarm_r_fk_ctrl_constrainR_mm.o" "biped:upperarm_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:upperarm_r_fk_ctrl.matrixSum" "decomposeMatrix63.imat";
connectAttr "biped:upperarm_r_fk.s" "biped:upperarm_r_fk_composeScaleMatrix_cm.is"
		;
connectAttr "biped:upperarm_r_fk.s" "multiplyDivide27.i1";
connectAttr "biped:forearm_r_fk_ctrl.s" "multiplyDivide27.i2";
connectAttr "biped:forearm_r_fk_ctrl.matrixSum" "biped:forearm_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:upperarm_r_fk_composeScaleMatrix_cm.omat" "biped:forearm_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:forearm_r_fk_ctrl_constrainR_mm.o" "biped:forearm_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:forearm_r_fk_ctrl.matrixSum" "decomposeMatrix64.imat";
connectAttr "biped:forearm_r_fk.s" "biped:forearm_r_fk_composeScaleMatrix_cm.is"
		;
connectAttr "biped:forearm_r_fk.s" "multiplyDivide28.i1";
connectAttr "biped:hand_r_fk_ctrl.s" "multiplyDivide28.i2";
connectAttr "biped:hand_r_fk_ctrl.matrixSum" "biped:hand_r_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:forearm_r_fk_composeScaleMatrix_cm.omat" "biped:hand_r_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:hand_r_fk_ctrl_constrainR_mm.o" "biped:hand_r_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:hand_r_fk_ctrl.matrixSum" "decomposeMatrix65.imat";
connectAttr "biped:upperarm_r_ik_ctrl.m" "biped:upperarm_r_ik_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:upperarm_r_ik_ctrl_dst.m" "biped:upperarm_r_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:upperarm_r_ik_ctrl_offset.m" "biped:upperarm_r_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:forearm_r_ik_ctrl.m" "biped:forearm_r_ik_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:forearm_r_ik_ctrl_dst.m" "biped:forearm_r_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:forearm_r_ik_ctrl_offset.m" "biped:forearm_r_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:arm_r_ik_eff_ctrl.m" "biped:arm_r_ik_eff_ctrl_matrixSum.i[0]"
		;
connectAttr "biped:arm_r_ik_eff_ctrl_dst.m" "biped:arm_r_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:arm_r_ik_eff_ctrl_offset.m" "biped:arm_r_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:hand_r_ik_ctrl.m" "biped:hand_r_ik_ctrl_matrixSum.i[0]";
connectAttr "biped:hand_r_ik_ctrl_dst.m" "biped:hand_r_ik_ctrl_matrixSum.i[1]";
connectAttr "biped:hand_r_ik_ctrl_offset.m" "biped:hand_r_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:arm_r_ik_pv_ctrl.m" "biped:arm_r_ik_pv_ctrl_matrixSum.i[0]";
connectAttr "biped:arm_r_ik_pv_ctrl_dst.m" "biped:arm_r_ik_pv_ctrl_matrixSum.i[1]"
		;
connectAttr "biped:arm_r_ik_pv_ctrl_offset.m" "biped:arm_r_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "biped:upperarm_r_ik_ctrl.matrixSum" "biped:upperarm_r_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "biped:upperarm_r_ik_ctrl_constrainT_mm.o" "biped:upperarm_r_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "biped:hand_r_ik_ctrl.matrixSum" "biped:hand_r_ik_ctrl_constrainR_mm.i[0]"
		;
connectAttr "biped:arm_r_ik_eff_ctrl.matrixSum" "biped:hand_r_ik_ctrl_constrainR_mm.i[1]"
		;
connectAttr "biped:upperarm_r_ik.im" "biped:hand_r_ik_ctrl_constrainR_mm.i[2]";
connectAttr "biped:forearm_r_ik.im" "biped:hand_r_ik_ctrl_constrainR_mm.i[3]";
connectAttr "composeMatrix12.omat" "biped:hand_r_ik_ctrl_constrainR_mm.i[4]";
connectAttr "biped:forearm_r_ik.s" "composeMatrix12.is";
connectAttr "biped:hand_r_ik_ctrl_constrainR_mm.o" "biped:hand_r_ik_ctrl_constrainR_dm.imat"
		;
connectAttr "biped:upperarm_r_ik_ctrl.matrixSum" "distanceBetween10.im1";
connectAttr "biped:arm_r_ik_eff_ctrl.matrixSum" "distanceBetween10.im2";
connectAttr "distanceBetween10.d" "multiplyDivide29.i1x";
connectAttr "distanceBetween10.d" "condition4.ft";
connectAttr "multiplyDivide29.ox" "condition4.ctr";
connectAttr "biped:arm_r_ik_eff_ctrl.stretch" "mue_choiceTransform21.sel";
connectAttr "condition4.ocr" "mue_choiceTransform21.s[1].sx";
connectAttr "biped:upperarm_r_ik_ctrl.stretchUp" "multiplyDivide30.i1x";
connectAttr "mue_choiceTransform21.osx" "multiplyDivide30.i2x";
connectAttr "biped:forearm_r_ik_ctrl.stretchLow" "multiplyDivide31.i1x";
connectAttr "mue_choiceTransform21.osx" "multiplyDivide31.i2x";
connectAttr "biped:upperarm_r_ik_ctrl.matrixSum" "distanceBetween11.im1";
connectAttr "biped:arm_r_ik_pv_ctrl.matrixSum" "distanceBetween11.im2";
connectAttr "biped:arm_r_ik_pv_ctrl.matrixSum" "distanceBetween12.im1";
connectAttr "biped:arm_r_ik_eff_ctrl.matrixSum" "distanceBetween12.im2";
connectAttr "distanceBetween11.d" "multiplyDivide32.i1x";
connectAttr "distanceBetween12.d" "multiplyDivide32.i1y";
connectAttr "multiplyDivide30.ox" "mue_choiceTransform22.s[0].sx";
connectAttr "multiplyDivide32.ox" "mue_choiceTransform22.s[1].sx";
connectAttr "biped:arm_r_ik_pv_ctrl.lock" "mue_choiceTransform22.sel";
connectAttr "multiplyDivide31.ox" "mue_choiceTransform23.s[0].sx";
connectAttr "multiplyDivide32.oy" "mue_choiceTransform23.s[1].sx";
connectAttr "biped:arm_r_ik_pv_ctrl.lock" "mue_choiceTransform23.sel";
connectAttr "biped:upperarm_r_fk_ctrl.fk" "mue_choiceTransform24.sel";
connectAttr "biped:upperarm_r_ik.t" "mue_choiceTransform24.t[0]";
connectAttr "biped:upperarm_r_fk.t" "mue_choiceTransform24.t[1]";
connectAttr "biped:upperarm_r_ik.r" "mue_choiceTransform24.r[0]";
connectAttr "biped:upperarm_r_fk.r" "mue_choiceTransform24.r[1]";
connectAttr "biped:upperarm_r_ik.s" "mue_choiceTransform24.s[0]";
connectAttr "biped:upperarm_r_fk.s" "mue_choiceTransform24.s[1]";
connectAttr "biped:upperarm_r_fk_ctrl.fk" "mue_choiceTransform25.sel";
connectAttr "biped:forearm_r_ik.t" "mue_choiceTransform25.t[0]";
connectAttr "biped:forearm_r_fk.t" "mue_choiceTransform25.t[1]";
connectAttr "biped:forearm_r_ik.r" "mue_choiceTransform25.r[0]";
connectAttr "biped:forearm_r_fk.r" "mue_choiceTransform25.r[1]";
connectAttr "biped:forearm_r_ik.s" "mue_choiceTransform25.s[0]";
connectAttr "biped:forearm_r_fk.s" "mue_choiceTransform25.s[1]";
connectAttr "biped:upperarm_r_fk_ctrl.fk" "mue_choiceTransform26.sel";
connectAttr "biped:hand_r_ik.t" "mue_choiceTransform26.t[0]";
connectAttr "biped:hand_r_fk.t" "mue_choiceTransform26.t[1]";
connectAttr "biped:hand_r_ik.r" "mue_choiceTransform26.r[0]";
connectAttr "biped:hand_r_fk.r" "mue_choiceTransform26.r[1]";
connectAttr "biped:hand_r_ik.s" "mue_choiceTransform26.s[0]";
connectAttr "biped:hand_r_fk.s" "mue_choiceTransform26.s[1]";
connectAttr "biped:upperarm_r_fk_ctrl.fk" "reverse4.ix";
connectAttr "biped:upperarm_r_ik.jo" "exprespy1.i[0]";
connectAttr "biped:arm_r_ik_eff_ctrl.m" "exprespy1.i[1]";
connectAttr "biped:arm_r_ik_eff_ctrl_offset.m" "exprespy1.i[2]";
connectAttr "biped:upperarm_r_ik_ctrl.m" "exprespy1.i[3]";
connectAttr "biped:upperarm_r_ik_ctrl_offset.m" "exprespy1.i[4]";
connectAttr "biped:arm_r_ik_pv_ctrl.m" "exprespy1.i[5]";
connectAttr "biped:arm_r_ik_pv_ctrl_offset.m" "exprespy1.i[6]";
connectAttr "biped:forearm_r_ik.jo" "exprespy1.i[7]";
connectAttr "exprespy1.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "biped:arm_r_ik_pv_ctrl_offset.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn"
		;
connectAttr "biped:arm_r_ik_eff_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn"
		;
connectAttr "biped:upperarm_r_ik_ctrl_offset.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn"
		;
connectAttr "biped:arm_r_ik_pv_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[4].dn"
		;
connectAttr "biped:forearm_r_ik.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[5].dn"
		;
connectAttr "biped:upperarm_r_ik.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[6].dn"
		;
connectAttr "biped:upperarm_r_ik_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[7].dn"
		;
connectAttr "biped:arm_r_ik_eff_ctrl_offset.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[8].dn"
		;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pCubeShape39.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape42.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape41.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape43.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape40.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape38.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape37.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape16.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape15.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape14.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape13.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape20.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape19.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape18.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape17.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape24.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape23.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape22.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape21.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape28.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape27.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape26.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape25.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape31.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape30.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape29.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape12.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape32.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape33.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape11.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape10.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape35.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape34.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape9.iog" ":initialShadingGroup.dsm" -na;
// End of biped.ma
