//Maya ASCII 2023 scene
//Name: mouth_worldAxis.ma
//Last modified: Wed, Oct 21, 2026 03:52:34 PM
//Codeset: 932
requires maya "2023";
requires -nodeType "math_LerpMatrix" -nodeType "math_LerpVector" "mayaMathNodes" "1.6.0";
requires -nodeType "mue_sdkRotate" -nodeType "mue_if" -nodeType "mue_sdkVector" -nodeType "mue_blendWeightedRotate"
		 -nodeType "mue_blendWeightedVector" -nodeType "mue_blendWeightedScale" "mue_maya_plugins" "1.0";
requires -nodeType "inverseMatrix" "matrixNodes" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "752C65E9-4646-412D-CB3B-8DB071612253";
createNode transform -s -n "persp";
	rename -uid "2453F528-4BE3-99B1-FF1C-4B8C7B57A462";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -12.436710932423054 32.009476607688185 29.018706580578453 ;
	setAttr ".r" -type "double3" -15.938352729603553 -24.599999999999078 -8.7451286025059455e-16 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "BF8939C4-41D0-082C-E133-898B4DDDB87E";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 42.467516143702213;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "6CFABB48-4888-5E32-BF60-96B7FD9E976C";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "33ABF8DB-4F95-889A-8E74-8B840D6F5B60";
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
	rename -uid "D4EC35DB-4840-024D-73CC-1A8F2621F3B2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "97B10736-4E0F-8A97-1773-A6B9A747DC2B";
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
	rename -uid "B6276873-4C16-D07E-2F87-928A3A603D96";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "893DD0FF-4EBE-6785-DCC9-8EBE0B6D9EFA";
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
createNode transform -n "root";
	rename -uid "1F29A1FC-4C38-E852-516F-FCAE5C1B797B";
createNode joint -n "head" -p "root";
	rename -uid "B6F9DA1D-4D45-51B4-1B52-76AD4D604EF4";
	setAttr ".t" -type "double3" 0 12.110762582686283 -7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint1" -p "head";
	rename -uid "E058C958-4B21-19F7-7D0E-569185B776AD";
	setAttr ".t" -type "double3" 0 16.073713823620388 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint2_L" -p "head";
	rename -uid "1B1A2038-4BFF-AB57-EBDE-BCB0B326E477";
	setAttr ".t" -type "double3" 4.0181219881116403 16.07371382362038 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint3_L" -p "head";
	rename -uid "98B39A46-4F40-D39A-376F-45893086C7C8";
	setAttr ".t" -type "double3" 7.9314556036454951 16.073713823620391 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint2_R" -p "head";
	rename -uid "1CD7DAAD-43AC-1213-5A31-56A8CF6088D2";
	setAttr ".t" -type "double3" -4.0181219881116403 16.073713823620391 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint3_R" -p "head";
	rename -uid "F3C65775-4886-AF25-A8B1-4EAA0F96A132";
	setAttr ".t" -type "double3" -7.9314556036454951 16.073713823620391 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint6" -p "head";
	rename -uid "16CBDD1E-468D-6E61-6040-4F8E836F1626";
	setAttr ".t" -type "double3" 0 10.491073182188233 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint7_L" -p "head";
	rename -uid "64EDB6E1-4738-6272-09AC-8FBCCFDEACEB";
	setAttr ".t" -type "double3" 4.0181219881116403 10.491073182188229 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint8_L" -p "head";
	rename -uid "CC92671F-4077-1A60-125F-9AB26122EF33";
	setAttr ".t" -type "double3" 7.9314556036454951 10.491073182188233 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint7_R" -p "head";
	rename -uid "21939001-445F-8147-272D-C4B981E39ECE";
	setAttr ".t" -type "double3" -4.0181219881116403 10.491073182188233 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "joint8_R" -p "head";
	rename -uid "86E625BD-408A-5AD2-0853-01BC4BD8CCF9";
	setAttr ".t" -type "double3" -7.9314556036454951 10.491073182188233 7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode joint -n "jaw" -p "head";
	rename -uid "79E7D054-434B-CA3C-18C0-3893C7EAD8D5";
	setAttr ".t" -type "double3" 0 9.726150099050562 -3.7911054655029393 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 25.821020268517216 0 0 ;
createNode joint -n "joint12" -p "jaw";
	rename -uid "5613D526-41CE-D4A2-3865-DDAF6D2107FF";
	setAttr ".t" -type "double3" 0 0 10.899999999999999 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
createNode transform -n "control_rig";
	rename -uid "A7E03BAE-4CAF-0513-7073-95B472A5C1C4";
createNode transform -n "root_ctrl" -p "control_rig";
	rename -uid "1CA2113B-4199-0296-F23F-21A751F722E8";
	addAttr -s false -ci true -h true -sn "mueControlsRootTag" -ln "mueControlsRootTag" 
		-at "message";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
createNode transform -n "global_ctrl" -p "root_ctrl";
	rename -uid "DEC9BA82-439E-ABF3-FA60-51B62137F175";
	addAttr -s false -ci true -h true -sn "mueControlsRootTag" -ln "mueControlsRootTag" 
		-at "message";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
createNode transform -n "local_ctrl" -p "global_ctrl";
	rename -uid "6E430657-4C98-E997-AE50-84A49E8FB9AC";
	addAttr -s false -ci true -h true -sn "mueControlsRootTag" -ln "mueControlsRootTag" 
		-at "message";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
createNode nurbsCurve -n "local_ctrlShape" -p "local_ctrl";
	rename -uid "EC324568-4699-3313-67D2-38A7B5F53998";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 4.1522341120980855e-14 -93.5
		-66.114484040942202 2.9360728977386597e-14 -66.114484040942202
		-93.5 2.5425101073456862e-30 -5.7252237860138761e-15
		-66.114484040942202 -2.9360728977386591e-14 66.114484040942187
		-1.1450447572027752e-14 -4.1522341120980855e-14 93.5
		66.114484040942187 -2.9360728977386597e-14 66.114484040942202
		93.5 -7.6275303220370579e-30 1.7175671358041627e-14
		66.114484040942202 2.9360728977386585e-14 -66.114484040942173
		0 4.1522341120980855e-14 -93.5
		;
createNode nurbsCurve -n "global_ctrlShape" -p "global_ctrl";
	rename -uid "704E034A-49D3-E93E-DB08-AE9CA09E2A11";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 7.5495165674510645e-14 -170
		-120.20815280171308 5.3383143595248354e-14 -120.20815280171308
		-170 4.6227456497194294e-30 -1.0409497792752502e-14
		-120.20815280171308 -5.3383143595248348e-14 120.20815280171307
		-2.0818995585505004e-14 -7.5495165674510645e-14 170
		120.20815280171307 -5.3383143595248367e-14 120.20815280171311
		170 -1.3868236949158289e-29 3.1228493378257507e-14
		120.20815280171311 5.3383143595248341e-14 -120.20815280171306
		0 7.5495165674510645e-14 -170
		;
createNode nurbsCurve -n "root_ctrlShape" -p "root_ctrl";
	rename -uid "634555A7-48FD-94E8-86C6-D98BC29D7195";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 7.5495165674510645e-15 -17
		-12.020815280171309 5.3383143595248357e-15 -12.020815280171309
		-17 4.6227456497194292e-31 -1.0409497792752501e-15
		-12.020815280171309 -5.3383143595248349e-15 12.020815280171307
		-2.0818995585505003e-15 -7.5495165674510645e-15 17
		12.020815280171307 -5.3383143595248365e-15 12.020815280171311
		17 -1.3868236949158288e-30 3.1228493378257506e-15
		12.020815280171311 5.3383143595248341e-15 -12.020815280171306
		0 7.5495165674510645e-15 -17
		;
createNode transform -n "root_rig" -p "control_rig";
	rename -uid "CC9AAE51-49E8-5541-DEE9-6E8DBF71B6D1";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	addAttr -ci true -sn "rigModule" -ln "rigModule" -dt "string";
	addAttr -ci true -sn "moduleName" -ln "moduleName" -dt "string";
	addAttr -ci true -sn "control" -ln "control" -dt "string";
	addAttr -ci true -sn "target" -ln "target" -dt "string";
	addAttr -ci true -sn "endControl" -ln "endControl" -dt "string";
	addAttr -ci true -sn "controlShapeName" -ln "controlShapeName" -dt "string";
	setAttr ".influenceJoint" -type "string" "root";
	setAttr ".rigModule" -type "string" "root";
	setAttr ".moduleName" -type "string" "root";
	setAttr ".control" -type "string" "root_ctrl,global_ctrl,local_ctrl";
	setAttr ".target" -type "string" "root_rig";
	setAttr ".endControl" -type "string" "local_ctrl";
	setAttr ".controlShapeName" -type "string" "octagon_y";
createNode joint -n "head_rig" -p "root_rig";
	rename -uid "8AF5C10D-47E1-EBEE-BECD-73BC4C021F2B";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".t" -type "double3" 0 12.110762582686283 -7.0347221867183318 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "head";
createNode joint -n "joint1_rig" -p "head_rig";
	rename -uid "2E871734-404A-695D-7206-9D8B99952D90";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint1";
createNode joint -n "joint2_L_rig" -p "head_rig";
	rename -uid "774F92C6-4DE9-1C00-CCB0-D1B6D16570ED";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint2_L";
createNode joint -n "joint3_L_rig" -p "head_rig";
	rename -uid "8214F3AE-4C82-0D54-4E1F-0C9587AC25A6";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint3_L";
createNode joint -n "joint6_rig" -p "head_rig";
	rename -uid "B3D7921A-4049-975B-9BF9-6599932019A9";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint6";
createNode joint -n "joint7_L_rig" -p "head_rig";
	rename -uid "051029A9-49E7-E0DE-6040-03817011ECE7";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint7_L";
createNode joint -n "joint8_L_rig" -p "head_rig";
	rename -uid "C735C2EC-4547-E6E0-88E9-F489475C610A";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint8_L";
createNode joint -n "joint2_R_rig" -p "head_rig";
	rename -uid "86A9CB29-45A6-1F8D-F213-8D929C0F6841";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint2_R";
createNode joint -n "joint3_R_rig" -p "head_rig";
	rename -uid "D6334D4F-4E1F-2B4B-3520-AEA1FDC8903C";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint3_R";
createNode joint -n "joint7_R_rig" -p "head_rig";
	rename -uid "F2892FBF-4396-57DB-31D9-DF9EBD51E92E";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint7_R";
createNode joint -n "joint8_R_rig" -p "head_rig";
	rename -uid "C68AC767-45D5-F34B-CC82-FEA2F9FC7C77";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".influenceJoint" -type "string" "joint8_R";
createNode joint -n "jaw_rig" -p "head_rig";
	rename -uid "F0FF2AB9-40AA-F798-9BA0-8FBDFDD68CD9";
	addAttr -ci true -sn "influenceJoint" -ln "influenceJoint" -dt "string";
	addAttr -ci true -sn "rigModule" -ln "rigModule" -dt "string";
	addAttr -ci true -sn "moduleName" -ln "moduleName" -dt "string";
	addAttr -ci true -sn "control" -ln "control" -dt "string";
	addAttr -ci true -sn "parentControl" -ln "parentControl" -dt "string";
	addAttr -ci true -sn "target" -ln "target" -dt "string";
	addAttr -ci true -sn "parentTarget" -ln "parentTarget" -dt "string";
	addAttr -ci true -sn "endControl" -ln "endControl" -dt "string";
	addAttr -ci true -sn "controlShapeName" -ln "controlShapeName" -dt "string";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 25.821020268517216 0 0 ;
	setAttr ".influenceJoint" -type "string" "jaw";
	setAttr ".rigModule" -type "string" "mouth";
	setAttr ".moduleName" -type "string" "mouth";
	setAttr ".control" -type "string" "jaw_rig_ctrl,joint1_rig_ctrl,joint6_rig_ctrl,joint2_L_rig_ctrl,joint3_L_rig_ctrl,joint7_L_rig_ctrl,joint8_L_rig_ctrl,joint2_R_rig_ctrl,joint3_R_rig_ctrl,joint7_R_rig_ctrl,joint8_R_rig_ctrl";
	setAttr ".parentControl" -type "string" "local_ctrl";
	setAttr ".target" -type "string" "jaw_rig,joint1_rig,joint6_rig,joint2_L_rig,joint3_L_rig,joint7_L_rig,joint8_L_rig,joint2_R_rig,joint3_R_rig,joint7_R_rig,joint8_R_rig";
	setAttr ".parentTarget" -type "string" "head_rig";
	setAttr ".endControl" -type "string" "jaw_rig_ctrl";
	setAttr ".controlShapeName" -type "string" "cube";
createNode joint -n "mouth_root_ctrl_offset" -p "head_rig";
	rename -uid "CC8D1197-4E49-B470-B7C3-4192BFD87A57";
	setAttr ".t" -type "double3" 0 13.282393502904311 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "mouth_root_ctrl_dst" -p "mouth_root_ctrl_offset";
	rename -uid "81F9C309-4256-B30F-8C94-98A9D3DFB4DF";
	setAttr ".ds" 2;
createNode transform -n "mouth_root_ctrl" -p "mouth_root_ctrl_dst";
	rename -uid "512368E3-4349-0EA9-F0DA-C88B5B0F9715";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "a" -ln "a" -min 0 -max 1 -at "double";
	addAttr -ci true -k true -sn "i" -ln "i" -min 0 -max 1 -at "double";
	addAttr -ci true -k true -sn "u" -ln "u" -min 0 -max 1 -at "double";
	addAttr -ci true -k true -sn "e" -ln "e" -min 0 -max 1 -at "double";
	addAttr -ci true -k true -sn "o" -ln "o" -min 0 -max 1 -at "double";
	addAttr -ci true -sn "editSDK" -ln "editSDK" -min 0 -max 1 -at "bool";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".a";
	setAttr -k on ".i";
	setAttr -k on ".u";
	setAttr -k on ".e";
	setAttr -k on ".o";
	setAttr -cb on ".editSDK";
createNode nurbsCurve -n "mouth_root_ctrlShape" -p "mouth_root_ctrl";
	rename -uid "A0B19EBA-4870-92AB-6ADD-9690A40C4896";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 4 0 no 3
		5 0 2 4 6 8
		5
		-25.532328438650392 25.532328438650392 25.532328438650392
		-25.532328438650392 -25.532328438650392 25.532328438650392
		25.532328438650392 -25.532328438650392 25.532328438650392
		25.532328438650392 25.532328438650392 25.532328438650392
		-25.532328438650392 25.532328438650392 25.532328438650392
		;
createNode joint -n "jaw_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "5E46848A-4C7C-4073-F1E5-7390CE0D1956";
	setAttr ".t" -type "double3" 0 -3.5562434038537489 -10.825827652221271 ;
	setAttr ".jo" -type "double3" 25.821020268517216 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "jaw_rig_ctrl_dst" -p "jaw_rig_ctrl_offset";
	rename -uid "9732F118-497D-E77F-310B-2087F101318B";
	setAttr ".ds" 2;
createNode transform -n "jaw_rig_ctrl" -p "jaw_rig_ctrl_dst";
	rename -uid "6B9B21AF-40AA-4D1D-86E3-37A714B67136";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "fixLip" -ln "fixLip" -min 0 -max 1 -at "bool";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".fixLip";
createNode nurbsCurve -n "jaw_rig_ctrlShape" -p "jaw_rig_ctrl";
	rename -uid "1E9D93D4-46FD-AD8B-C451-0693D5E6782E";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.25 -4.8959766369357229 13.107204089518413
		0.25 -4.8959766369357229 13.107204089518413
		0.25 -4.8959766369357229 13.607204089518413
		-0.25 -4.8959766369357229 13.607204089518413
		-0.25 -4.8959766369357229 13.107204089518413
		-0.25 -4.3959766369357229 13.107204089518413
		-0.25 -4.3959766369357229 13.607204089518413
		0.25 -4.3959766369357229 13.607204089518413
		0.25 -4.3959766369357229 13.107204089518413
		-0.25 -4.3959766369357229 13.107204089518413
		0.25 -4.3959766369357229 13.107204089518413
		0.25 -4.8959766369357229 13.107204089518413
		0.25 -4.8959766369357229 13.607204089518413
		0.25 -4.3959766369357229 13.607204089518413
		-0.25 -4.3959766369357229 13.607204089518413
		-0.25 -4.8959766369357229 13.607204089518413
		;
createNode joint -n "transform3_main_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "ED961A5D-4413-A5C9-00E4-32B63417D8AB";
	setAttr ".t" -type "double3" 12.766164219325196 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "transform3_main_ctrl_dst" -p "transform3_main_ctrl_offset";
	rename -uid "32D439EB-4918-03FF-F8BB-7EA5C124D24E";
	setAttr ".ds" 2;
createNode transform -n "transform3_main_ctrl" -p "transform3_main_ctrl_dst";
	rename -uid "0D816D31-4C69-A0FA-4A6E-008378860C27";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_main_ctrl";
createNode nurbsCurve -n "transform3_main_ctrlShape" -p "transform3_main_ctrl";
	rename -uid "ECB3B217-4D7F-400C-7767-329931D71979";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		0.93333333730697632 -0.25 0.5
		0.93333333730697632 0.25 0.5
		0.5 0 0.5
		0.93333333730697632 -0.25 0.5
		0.93333333730697632 0 0.5
		0.93333333730697632 0 0.75
		0.5 0 0.5
		0.93333333730697632 0 0.25
		0.93333333730697632 0 0.5
		;
createNode joint -n "transform4_main_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "7AD044B5-4CC1-58DF-1614-638E19628FD1";
	setAttr ".t" -type "double3" -12.766164219325196 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "transform4_main_ctrl_dst" -p "transform4_main_ctrl_offset";
	rename -uid "7B7C6E6D-4E10-144E-6987-F587D97F7C02";
	setAttr ".ds" 2;
createNode transform -n "transform4_main_ctrl" -p "transform4_main_ctrl_dst";
	rename -uid "D48066BD-4B55-1A6C-E4E8-3382E68ED4F7";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_main_ctrl";
createNode nurbsCurve -n "transform4_main_ctrlShape" -p "transform4_main_ctrl";
	rename -uid "DCB0E512-4FE8-2AFE-CB28-FCACB3431585";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		-0.93333333730697632 -0.25 0.5
		-0.93333333730697632 0.25 0.5
		-0.5 0 0.5
		-0.93333333730697632 -0.25 0.5
		-0.93333333730697632 0 0.5
		-0.93333333730697632 0 0.75
		-0.5 0 0.5
		-0.93333333730697632 0 0.25
		-0.93333333730697632 0 0.5
		;
createNode joint -n "joint1_rig_main_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "506A8F85-4477-DBEC-BE2E-A7ACD4394A36";
	setAttr ".t" -type "double3" 0 2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint1_rig_main_ctrl_dst" -p "joint1_rig_main_ctrl_offset";
	rename -uid "CD92B8A1-4FC5-15E1-4D76-A3A45CE4A114";
	setAttr ".ds" 2;
createNode transform -n "joint1_rig_main_ctrl" -p "joint1_rig_main_ctrl_dst";
	rename -uid "C0762320-4890-84AD-CF7E-C0B995795CCE";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_main_ctrl";
createNode nurbsCurve -n "joint1_rig_main_ctrlShape" -p "joint1_rig_main_ctrl";
	rename -uid "D292694D-4469-01B0-AA81-33B30CF0F06B";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		0.25000000000000006 0.93333333730697632 0.5
		-0.24999999999999994 0.93333333730697632 0.5
		0 0.5 0.5
		0.25000000000000006 0.93333333730697632 0.5
		5.3068028449682887e-17 0.93333333730697632 0.5
		5.3068028449682887e-17 0.93333333730697632 0.75
		0 0.5 0.5
		5.3068028449682887e-17 0.93333333730697632 0.25
		5.3068028449682887e-17 0.93333333730697632 0.5
		;
createNode joint -n "joint6_rig_main_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "BD789946-4F55-1EF3-B9B0-D799C99056A9";
	setAttr ".t" -type "double3" 0 -2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint6_rig_main_ctrl_dst" -p "joint6_rig_main_ctrl_offset";
	rename -uid "C4B12C0F-4FCE-048F-EE67-E7BADEC33934";
	setAttr ".ds" 2;
createNode transform -n "joint6_rig_main_ctrl" -p "joint6_rig_main_ctrl_dst";
	rename -uid "23BFD5F5-4982-DE11-CCF8-BA96283910F1";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_main_ctrl";
createNode nurbsCurve -n "joint6_rig_main_ctrlShape" -p "joint6_rig_main_ctrl";
	rename -uid "88B04340-40DC-5EA9-82E4-B98899800EA7";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		-0.25 -0.93333333730697632 0.5
		0.25 -0.93333333730697632 0.5
		0 -0.5 0.5
		-0.25 -0.93333333730697632 0.5
		0 -0.93333333730697632 0.5
		0 -0.93333333730697632 0.75
		0 -0.5 0.5
		0 -0.93333333730697632 0.25
		0 -0.93333333730697632 0.5
		;
createNode joint -n "joint1_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "FEEC8FE3-44B4-DE2C-3AFF-6F82ACEB949C";
	setAttr ".t" -type "double3" 0 2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint1_rig_ctrl_dst" -p "joint1_rig_ctrl_offset";
	rename -uid "FC8A1696-48D8-20F5-89F0-3A9A4A1E55D1";
	setAttr ".ds" 2;
createNode transform -n "joint1_rig_ctrl" -p "joint1_rig_ctrl_dst";
	rename -uid "5A4FA2C2-4E9F-9566-8988-AF8A764C45A1";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
createNode nurbsCurve -n "joint1_rig_ctrlShape" -p "joint1_rig_ctrl";
	rename -uid "D6B25E49-4D8A-9613-3061-21A9DCB47310";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.40000000000000002
		0.10000000000000001 0.59999999999999998 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.59999999999999998
		-0.10000000000000001 0.59999999999999998 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.59999999999999998
		;
createNode joint -n "joint6_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "FF7766AA-4543-97A6-8CED-5CA765D4AB42";
	setAttr ".t" -type "double3" 0 -2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint6_rig_ctrl_dst" -p "joint6_rig_ctrl_offset";
	rename -uid "9609C4E7-4C2A-56B5-C68E-BE866442616A";
	setAttr ".ds" 2;
createNode transform -n "joint6_rig_ctrl" -p "joint6_rig_ctrl_dst";
	rename -uid "887D5562-4E4F-1E8B-410F-0DB2FC1DD686";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 1 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
createNode nurbsCurve -n "joint6_rig_ctrlShape" -p "joint6_rig_ctrl";
	rename -uid "E949603D-4950-6C4F-544B-72B65FFF96B3";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.40000000000000002
		0.10000000000000001 -0.40000000000000002 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.59999999999999998
		-0.10000000000000001 -0.40000000000000002 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.59999999999999998
		;
createNode joint -n "joint2_L_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "74BD298D-441B-DDFC-B6C4-9298794D42A4";
	setAttr ".t" -type "double3" 4.0181219881116403 2.7913203207160713 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint2_L_rig_ctrl_dst" -p "joint2_L_rig_ctrl_offset";
	rename -uid "DF2A75DA-46D8-86EB-9AD5-8AA9041BF8B6";
	setAttr ".ds" 2;
createNode transform -n "joint2_L_rig_ctrl" -p "joint2_L_rig_ctrl_dst";
	rename -uid "8D676C39-4B64-36E3-F40B-9581E0E73C8E";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.25 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.33333333333333331 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint2_L_rig_ctrlShape" -p "joint2_L_rig_ctrl";
	rename -uid "1FEF5EE3-422E-324D-954A-E6A774B81AE8";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.40000000000000002
		0.10000000000000001 0.59999999999999998 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.59999999999999998
		-0.10000000000000001 0.59999999999999998 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.59999999999999998
		;
createNode joint -n "joint3_L_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "975B789D-4585-46D3-8CAD-EB9B56BE0100";
	setAttr ".t" -type "double3" 7.9314556036454951 2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint3_L_rig_ctrl_dst" -p "joint3_L_rig_ctrl_offset";
	rename -uid "70DC59E8-40E2-A2B5-647A-2FAB577E0E47";
	setAttr ".ds" 2;
createNode transform -n "joint3_L_rig_ctrl" -p "joint3_L_rig_ctrl_dst";
	rename -uid "2AE969A2-44F8-AB21-D969-39BC26DB7E65";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.5 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.66666666666666663 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint3_L_rig_ctrlShape" -p "joint3_L_rig_ctrl";
	rename -uid "C12615F3-414E-6AA1-7381-E6BF8E3E84B0";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.40000000000000002
		-0.10000000000000001 0.59999999999999998 0.40000000000000002
		0.10000000000000001 0.59999999999999998 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.40000000000000002
		0.10000000000000001 0.40000000000000002 0.59999999999999998
		0.10000000000000001 0.59999999999999998 0.59999999999999998
		-0.10000000000000001 0.59999999999999998 0.59999999999999998
		-0.10000000000000001 0.40000000000000002 0.59999999999999998
		;
createNode joint -n "joint7_L_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "0DDFA646-47AF-287B-21B5-8BB0CBB2B7C4";
	setAttr ".t" -type "double3" 4.0181219881116403 -2.7913203207160819 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint7_L_rig_ctrl_dst" -p "joint7_L_rig_ctrl_offset";
	rename -uid "D9ADEC23-41BA-0B39-9960-A8A0677407AE";
	setAttr ".ds" 2;
createNode transform -n "joint7_L_rig_ctrl" -p "joint7_L_rig_ctrl_dst";
	rename -uid "442605FD-4EBC-E363-817E-F79ACEFB1276";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.75 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.33333333333333337 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint7_L_rig_ctrlShape" -p "joint7_L_rig_ctrl";
	rename -uid "28865CDF-4551-E161-840F-65A3C3CDF236";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.40000000000000002
		0.10000000000000001 -0.40000000000000002 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.59999999999999998
		-0.10000000000000001 -0.40000000000000002 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.59999999999999998
		;
createNode joint -n "joint8_L_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "44DD8416-4DDA-7DB8-9FBE-038A55619510";
	setAttr ".t" -type "double3" 7.9314556036454951 -2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint8_L_rig_ctrl_dst" -p "joint8_L_rig_ctrl_offset";
	rename -uid "27059D92-4237-1DA5-4F88-40951658EB51";
	setAttr ".ds" 2;
createNode transform -n "joint8_L_rig_ctrl" -p "joint8_L_rig_ctrl_dst";
	rename -uid "191DC4EC-4391-612D-6705-DAA644AFF977";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.5 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.66666666666666674 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint8_L_rig_ctrlShape" -p "joint8_L_rig_ctrl";
	rename -uid "C53E5753-4EC5-B955-BCE8-F0ADE7B5D75F";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.40000000000000002
		-0.10000000000000001 -0.40000000000000002 0.40000000000000002
		0.10000000000000001 -0.40000000000000002 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.40000000000000002
		0.10000000000000001 -0.59999999999999998 0.59999999999999998
		0.10000000000000001 -0.40000000000000002 0.59999999999999998
		-0.10000000000000001 -0.40000000000000002 0.59999999999999998
		-0.10000000000000001 -0.59999999999999998 0.59999999999999998
		;
createNode joint -n "joint2_R_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "F3CDE6AB-42F6-6249-DB66-C28EB1AEB539";
	setAttr ".t" -type "double3" -4.0181219881116403 2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint2_R_rig_ctrl_dst" -p "joint2_R_rig_ctrl_offset";
	rename -uid "A6B60A38-453C-F3F0-379E-35BCF4FD5582";
	setAttr ".ds" 2;
createNode transform -n "joint2_R_rig_ctrl" -p "joint2_R_rig_ctrl_dst";
	rename -uid "4F6181A9-4DBF-E86B-5614-BABD631BA777";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.25 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.33333333333333331 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint2_R_rig_ctrlShape" -p "joint2_R_rig_ctrl";
	rename -uid "4D515127-4294-1BCF-F8F8-349672280F23";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0.099999999999999645 0.39999999999999147 0.40000000000000002
		-0.099999999999999645 0.39999999999999147 0.40000000000000002
		-0.099999999999999645 0.39999999999999147 0.59999999999999998
		0.099999999999999645 0.39999999999999147 0.59999999999999998
		0.099999999999999645 0.39999999999999147 0.40000000000000002
		0.099999999999999645 0.59999999999999432 0.40000000000000002
		0.099999999999999645 0.59999999999999432 0.59999999999999998
		-0.099999999999999645 0.59999999999999432 0.59999999999999998
		-0.099999999999999645 0.59999999999999432 0.40000000000000002
		0.099999999999999645 0.59999999999999432 0.40000000000000002
		-0.099999999999999645 0.59999999999999432 0.40000000000000002
		-0.099999999999999645 0.39999999999999147 0.40000000000000002
		-0.099999999999999645 0.39999999999999147 0.59999999999999998
		-0.099999999999999645 0.59999999999999432 0.59999999999999998
		0.099999999999999645 0.59999999999999432 0.59999999999999998
		0.099999999999999645 0.39999999999999147 0.59999999999999998
		;
createNode joint -n "joint3_R_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "52A21718-48B6-683B-0FF5-6ABB4AF8BA8A";
	setAttr ".t" -type "double3" -7.9314556036454951 2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint3_R_rig_ctrl_dst" -p "joint3_R_rig_ctrl_offset";
	rename -uid "A808762B-45C2-D26B-1DEC-64B2426BC30F";
	setAttr ".ds" 2;
createNode transform -n "joint3_R_rig_ctrl" -p "joint3_R_rig_ctrl_dst";
	rename -uid "9C4A8B45-4633-521E-B534-268C449F7F42";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.5 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.66666666666666663 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint3_R_rig_ctrlShape" -p "joint3_R_rig_ctrl";
	rename -uid "3DC5EEE7-4077-2C70-D650-2186DDCBFCB4";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0.099999999999999645 0.39999999999999858 0.40000000000000002
		-0.099999999999999645 0.39999999999999858 0.40000000000000002
		-0.099999999999999645 0.39999999999999858 0.59999999999999998
		0.099999999999999645 0.39999999999999858 0.59999999999999998
		0.099999999999999645 0.39999999999999858 0.40000000000000002
		0.099999999999999645 0.60000000000000142 0.40000000000000002
		0.099999999999999645 0.60000000000000142 0.59999999999999998
		-0.099999999999999645 0.60000000000000142 0.59999999999999998
		-0.099999999999999645 0.60000000000000142 0.40000000000000002
		0.099999999999999645 0.60000000000000142 0.40000000000000002
		-0.099999999999999645 0.60000000000000142 0.40000000000000002
		-0.099999999999999645 0.39999999999999858 0.40000000000000002
		-0.099999999999999645 0.39999999999999858 0.59999999999999998
		-0.099999999999999645 0.60000000000000142 0.59999999999999998
		0.099999999999999645 0.60000000000000142 0.59999999999999998
		0.099999999999999645 0.39999999999999858 0.59999999999999998
		;
createNode joint -n "joint7_R_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "98F9662E-4B4E-7DF2-C633-45A01C3E5730";
	setAttr ".t" -type "double3" -4.0181219881116403 -2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint7_R_rig_ctrl_dst" -p "joint7_R_rig_ctrl_offset";
	rename -uid "05F7C3B8-4CDE-A9D9-7035-5E91AF2AEE9E";
	setAttr ".ds" 2;
createNode transform -n "joint7_R_rig_ctrl" -p "joint7_R_rig_ctrl_dst";
	rename -uid "E4709E47-4E01-1CAA-C980-A88B72881EE8";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.75 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.33333333333333337 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint7_R_rig_ctrlShape" -p "joint7_R_rig_ctrl";
	rename -uid "484A217E-462A-E8BF-BC0F-E2976EEA9099";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0.099999999999999645 -0.60000000000000497 0.40000000000000002
		-0.099999999999999645 -0.60000000000000497 0.40000000000000002
		-0.099999999999999645 -0.60000000000000497 0.59999999999999998
		0.099999999999999645 -0.60000000000000497 0.59999999999999998
		0.099999999999999645 -0.60000000000000497 0.40000000000000002
		0.099999999999999645 -0.40000000000000213 0.40000000000000002
		0.099999999999999645 -0.40000000000000213 0.59999999999999998
		-0.099999999999999645 -0.40000000000000213 0.59999999999999998
		-0.099999999999999645 -0.40000000000000213 0.40000000000000002
		0.099999999999999645 -0.40000000000000213 0.40000000000000002
		-0.099999999999999645 -0.40000000000000213 0.40000000000000002
		-0.099999999999999645 -0.60000000000000497 0.40000000000000002
		-0.099999999999999645 -0.60000000000000497 0.59999999999999998
		-0.099999999999999645 -0.40000000000000213 0.59999999999999998
		0.099999999999999645 -0.40000000000000213 0.59999999999999998
		0.099999999999999645 -0.60000000000000497 0.59999999999999998
		;
createNode joint -n "joint8_R_rig_ctrl_offset" -p "mouth_root_ctrl";
	rename -uid "D6CC6F21-4219-E483-5EB1-C2A230831E51";
	setAttr ".t" -type "double3" -7.9314556036454951 -2.7913203207160784 0 ;
	setAttr ".ds" 2;
createNode joint -n "joint8_R_rig_ctrl_dst" -p "joint8_R_rig_ctrl_offset";
	rename -uid "5E208D29-4352-D74B-E58F-C4B719364B4B";
	setAttr ".ds" 2;
createNode transform -n "joint8_R_rig_ctrl" -p "joint8_R_rig_ctrl_dst";
	rename -uid "1BC34FC8-4592-7760-9449-A1BF4E902461";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -dv 0.5 -at "double";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -dv 0.66666666666666674 -at "double";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_ctrl";
	setAttr -k on ".wtJaw";
	setAttr -k on ".wtCorner";
createNode nurbsCurve -n "joint8_R_rig_ctrlShape" -p "joint8_R_rig_ctrl";
	rename -uid "9216F7AF-4085-262F-D14C-1996BC820B49";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0.099999999999999645 -0.60000000000000142 0.40000000000000002
		-0.099999999999999645 -0.60000000000000142 0.40000000000000002
		-0.099999999999999645 -0.60000000000000142 0.59999999999999998
		0.099999999999999645 -0.60000000000000142 0.59999999999999998
		0.099999999999999645 -0.60000000000000142 0.40000000000000002
		0.099999999999999645 -0.39999999999999858 0.40000000000000002
		0.099999999999999645 -0.39999999999999858 0.59999999999999998
		-0.099999999999999645 -0.39999999999999858 0.59999999999999998
		-0.099999999999999645 -0.39999999999999858 0.40000000000000002
		0.099999999999999645 -0.39999999999999858 0.40000000000000002
		-0.099999999999999645 -0.39999999999999858 0.40000000000000002
		-0.099999999999999645 -0.60000000000000142 0.40000000000000002
		-0.099999999999999645 -0.60000000000000142 0.59999999999999998
		-0.099999999999999645 -0.39999999999999858 0.59999999999999998
		0.099999999999999645 -0.39999999999999858 0.59999999999999998
		0.099999999999999645 -0.60000000000000142 0.59999999999999998
		;
createNode transform -n "mouth_settings_grp" -p "control_rig";
	rename -uid "03B09F7C-44B1-180E-4F22-5DBA4040E4C6";
	setAttr -k off ".v";
	setAttr -l on ".t" -type "double3" 0 12.110762582686283 -7.0347221867183318 ;
	setAttr -l on ".t";
	setAttr -k off ".tx";
	setAttr -k off ".ty";
	setAttr -k off ".tz";
	setAttr -l on ".r";
	setAttr -k off ".rx";
	setAttr -k off ".ry";
	setAttr -k off ".rz";
	setAttr -l on ".s";
	setAttr -k off ".sx";
	setAttr -k off ".sy";
	setAttr -k off ".sz";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
createNode joint -n "joint1_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "122086BD-4EF5-A5AF-E4FD-F5B1B0211428";
	setAttr ".t" -type "double3" 0 16.073713823620388 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint1_rig_sdk_ctrl_dst" -p "joint1_rig_sdk_ctrl_offset";
	rename -uid "A13DE68B-4974-DFA7-A596-34AF68014F27";
	setAttr ".ds" 2;
createNode transform -n "joint1_rig_sdk_ctrl" -p "joint1_rig_sdk_ctrl_dst";
	rename -uid "A48F10F4-4ABC-A817-633E-4D930DEF6E55";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint1_rig_sdk_ctrlShape" -p "joint1_rig_sdk_ctrl";
	rename -uid "0E469A7A-407F-7A47-5B05-7C9B8A863C82";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 0.59999999999999998 0.5
		-0.070710678118654766 0.57071067811865472 0.5
		-0.10000000000000001 0.5 0.5
		-0.070710678118654766 0.42928932188134528 0.49999999999999994
		-1.2246467991473533e-17 0.40000000000000002 0.49999999999999994
		0.070710678118654752 0.42928932188134522 0.49999999999999994
		0.10000000000000001 0.5 0.5
		0.070710678118654766 0.57071067811865472 0.5
		0 0.59999999999999998 0.5
		;
createNode joint -n "joint2_L_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "926A64FA-4706-E924-3DFA-669B80315445";
	setAttr ".t" -type "double3" 4.0181219881116403 16.07371382362038 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint2_L_rig_sdk_ctrl_dst" -p "joint2_L_rig_sdk_ctrl_offset";
	rename -uid "9B3B5AC5-4744-69A3-CD19-CEA006EF6CB4";
	setAttr ".ds" 2;
createNode transform -n "joint2_L_rig_sdk_ctrl" -p "joint2_L_rig_sdk_ctrl_dst";
	rename -uid "CF146C85-4DB7-ACC9-78E4-D1BDF860EDCC";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint2_L_rig_sdk_ctrlShape" -p "joint2_L_rig_sdk_ctrl";
	rename -uid "27D4FFCC-42AC-7E0E-6B2D-C3950CBDC75F";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 0.59999999999999998 0.5
		-0.070710678118654766 0.57071067811865472 0.5
		-0.10000000000000001 0.5 0.5
		-0.070710678118654766 0.42928932188134528 0.49999999999999994
		-1.2246467991473533e-17 0.40000000000000002 0.49999999999999994
		0.070710678118654752 0.42928932188134522 0.49999999999999994
		0.10000000000000001 0.5 0.5
		0.070710678118654766 0.57071067811865472 0.5
		0 0.59999999999999998 0.5
		;
createNode joint -n "joint3_L_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "299F3688-43C4-4150-67BE-08B36BF281A1";
	setAttr ".t" -type "double3" 7.9314556036454951 16.073713823620388 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint3_L_rig_sdk_ctrl_dst" -p "joint3_L_rig_sdk_ctrl_offset";
	rename -uid "64E5530A-4FFD-0B7D-83BD-C793FF3A4B85";
	setAttr ".ds" 2;
createNode transform -n "joint3_L_rig_sdk_ctrl" -p "joint3_L_rig_sdk_ctrl_dst";
	rename -uid "421DDAC9-412E-C288-ADB6-C8A17643B888";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint3_L_rig_sdk_ctrlShape" -p "joint3_L_rig_sdk_ctrl";
	rename -uid "87E40760-406B-6580-346F-D28E911324FB";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 0.59999999999999998 0.5
		-0.070710678118654766 0.57071067811865472 0.5
		-0.10000000000000001 0.5 0.5
		-0.070710678118654766 0.42928932188134528 0.49999999999999994
		-1.2246467991473533e-17 0.40000000000000002 0.49999999999999994
		0.070710678118654752 0.42928932188134522 0.49999999999999994
		0.10000000000000001 0.5 0.5
		0.070710678118654766 0.57071067811865472 0.5
		0 0.59999999999999998 0.5
		;
createNode joint -n "joint2_R_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "D5498AEF-4B89-B8F7-209C-B18A74E70B73";
	setAttr ".t" -type "double3" -4.0181219881116403 16.073713823620388 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint2_R_rig_sdk_ctrl_dst" -p "joint2_R_rig_sdk_ctrl_offset";
	rename -uid "72DE22B2-46A6-DEBC-08F9-C49455A352D5";
	setAttr ".ds" 2;
createNode transform -n "joint2_R_rig_sdk_ctrl" -p "joint2_R_rig_sdk_ctrl_dst";
	rename -uid "6A60206B-4725-3185-F7BF-E49A98411E46";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint2_R_rig_sdk_ctrlShape" -p "joint2_R_rig_sdk_ctrl";
	rename -uid "3D2C6F41-47C9-DEFE-4879-BFBA3B197A2E";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 0.59999999999999432 0.5
		0.070710678118654613 0.57071067811864751 0.5
		0.099999999999999645 0.49999999999999289 0.5
		0.070710678118654613 0.42928932188133828 0.49999999999999994
		0 0.39999999999999147 0.49999999999999994
		-0.070710678118654613 0.42928932188133828 0.49999999999999994
		-0.099999999999999645 0.49999999999999289 0.5
		-0.070710678118654613 0.57071067811864751 0.5
		0 0.59999999999999432 0.5
		;
createNode joint -n "joint3_R_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "9D8A681E-4023-5EDE-B239-0D8ED6FF0E7F";
	setAttr ".t" -type "double3" -7.9314556036454951 16.073713823620388 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint3_R_rig_sdk_ctrl_dst" -p "joint3_R_rig_sdk_ctrl_offset";
	rename -uid "4D505239-4181-26CA-01D7-EB8259A8DB12";
	setAttr ".ds" 2;
createNode transform -n "joint3_R_rig_sdk_ctrl" -p "joint3_R_rig_sdk_ctrl_dst";
	rename -uid "478FEBC1-49DF-75FB-768A-07A8667EEA91";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint3_R_rig_sdk_ctrlShape" -p "joint3_R_rig_sdk_ctrl";
	rename -uid "A4C9377D-4B51-A75C-30EB-05A73471A771";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 0.60000000000000142 0.5
		0.070710678118654613 0.57071067811865461 0.5
		0.099999999999999645 0.5 0.5
		0.070710678118654613 0.42928932188134539 0.49999999999999994
		0 0.39999999999999858 0.49999999999999994
		-0.070710678118656389 0.42928932188134539 0.49999999999999994
		-0.099999999999999645 0.5 0.5
		-0.070710678118656389 0.57071067811865461 0.5
		0 0.60000000000000142 0.5
		;
createNode joint -n "joint6_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "7A3BCBDF-4C4B-DB80-13DA-AD846DBAE5EF";
	setAttr ".t" -type "double3" 0 10.491073182188233 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint6_rig_sdk_ctrl_dst" -p "joint6_rig_sdk_ctrl_offset";
	rename -uid "B1F047B9-4A92-FA4E-E1D0-2DA155A78E81";
	setAttr ".ds" 2;
createNode transform -n "joint6_rig_sdk_ctrl" -p "joint6_rig_sdk_ctrl_dst";
	rename -uid "DA28E0D1-4F02-2213-2CD9-F1881BEFF36F";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint6_rig_sdk_ctrlShape" -p "joint6_rig_sdk_ctrl";
	rename -uid "BA7B172D-4E2C-D374-8BDB-2F8E94F77DFF";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 -0.40000000000000002 0.5
		-0.070710678118654766 -0.42928932188134522 0.5
		-0.10000000000000001 -0.5 0.5
		-0.070710678118654766 -0.57071067811865472 0.49999999999999994
		-1.2246467991473533e-17 -0.59999999999999998 0.49999999999999994
		0.070710678118654752 -0.57071067811865472 0.49999999999999994
		0.10000000000000001 -0.5 0.5
		0.070710678118654766 -0.42928932188134528 0.5
		0 -0.40000000000000002 0.5
		;
createNode joint -n "joint7_L_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "70A1A6E3-4576-2FBA-047C-A99E63BD5917";
	setAttr ".t" -type "double3" 4.0181219881116403 10.491073182188229 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint7_L_rig_sdk_ctrl_dst" -p "joint7_L_rig_sdk_ctrl_offset";
	rename -uid "194D12EB-4CF9-C37E-2D9E-4E83B46A6595";
	setAttr ".ds" 2;
createNode transform -n "joint7_L_rig_sdk_ctrl" -p "joint7_L_rig_sdk_ctrl_dst";
	rename -uid "DDBE8244-45EF-F7C2-6CC3-60AC9583B5DE";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint7_L_rig_sdk_ctrlShape" -p "joint7_L_rig_sdk_ctrl";
	rename -uid "0697C164-4EFE-AC58-A069-34AF9C5528C9";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 -0.40000000000000002 0.5
		-0.070710678118654766 -0.42928932188134522 0.5
		-0.10000000000000001 -0.5 0.5
		-0.070710678118654766 -0.57071067811865472 0.49999999999999994
		-1.2246467991473533e-17 -0.59999999999999998 0.49999999999999994
		0.070710678118654752 -0.57071067811865472 0.49999999999999994
		0.10000000000000001 -0.5 0.5
		0.070710678118654766 -0.42928932188134528 0.5
		0 -0.40000000000000002 0.5
		;
createNode joint -n "joint8_L_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "746FA237-445E-A497-ED7A-DBB850EC9688";
	setAttr ".t" -type "double3" 7.9314556036454951 10.491073182188233 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint8_L_rig_sdk_ctrl_dst" -p "joint8_L_rig_sdk_ctrl_offset";
	rename -uid "239B7105-4890-25A8-78CF-09B2875FA826";
	setAttr ".ds" 2;
createNode transform -n "joint8_L_rig_sdk_ctrl" -p "joint8_L_rig_sdk_ctrl_dst";
	rename -uid "D33CE3DB-43C5-E351-5230-A8B9795FACF7";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint8_L_rig_sdk_ctrlShape" -p "joint8_L_rig_sdk_ctrl";
	rename -uid "2C50645A-425D-CF81-3F47-F7AE40ACF6F0";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 -0.40000000000000002 0.5
		-0.070710678118654766 -0.42928932188134522 0.5
		-0.10000000000000001 -0.5 0.5
		-0.070710678118654766 -0.57071067811865472 0.49999999999999994
		-1.2246467991473533e-17 -0.59999999999999998 0.49999999999999994
		0.070710678118654752 -0.57071067811865472 0.49999999999999994
		0.10000000000000001 -0.5 0.5
		0.070710678118654766 -0.42928932188134528 0.5
		0 -0.40000000000000002 0.5
		;
createNode joint -n "joint7_R_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "0215AA4C-40D9-FECB-39FF-FA8B35D64A47";
	setAttr ".t" -type "double3" -4.0181219881116403 10.491073182188233 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint7_R_rig_sdk_ctrl_dst" -p "joint7_R_rig_sdk_ctrl_offset";
	rename -uid "D8D680FA-491E-6120-3A04-A98D60CF18A3";
	setAttr ".ds" 2;
createNode transform -n "joint7_R_rig_sdk_ctrl" -p "joint7_R_rig_sdk_ctrl_dst";
	rename -uid "D7C41A8E-4D86-B3AE-0126-8780603FAEA8";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint7_R_rig_sdk_ctrlShape" -p "joint7_R_rig_sdk_ctrl";
	rename -uid "BA0D5F8A-4FF1-DCE7-9C8C-4BA442BAD58D";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 -0.40000000000000213 0.5
		0.070710678118654613 -0.42928932188134894 0.5
		0.099999999999999645 -0.50000000000000355 0.5
		0.070710678118654613 -0.57071067811865817 0.49999999999999994
		0 -0.60000000000000497 0.49999999999999994
		-0.070710678118654613 -0.57071067811865817 0.49999999999999994
		-0.099999999999999645 -0.50000000000000355 0.5
		-0.070710678118654613 -0.42928932188134894 0.5
		0 -0.40000000000000213 0.5
		;
createNode joint -n "joint8_R_rig_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "70FBF69C-4757-346F-FF06-C9824F13C006";
	setAttr ".t" -type "double3" -7.9314556036454951 10.491073182188233 7.0347221867183318 ;
	setAttr ".ds" 2;
createNode joint -n "joint8_R_rig_sdk_ctrl_dst" -p "joint8_R_rig_sdk_ctrl_offset";
	rename -uid "1967DAA7-44E3-FDB4-0FF6-21BD4C94F188";
	setAttr ".ds" 2;
createNode transform -n "joint8_R_rig_sdk_ctrl" -p "joint8_R_rig_sdk_ctrl_dst";
	rename -uid "B74AD591-4AD3-AE7A-37B5-DEAC74CEB630";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -sn "suffix" -ln "suffix" -dt "string";
	setAttr -l on ".rp";
	setAttr -l on ".rpt";
	setAttr -l on ".sp";
	setAttr -l on ".spt";
	setAttr ".suffix" -type "string" "_sdk_ctrl";
createNode nurbsCurve -n "joint8_R_rig_sdk_ctrlShape" -p "joint8_R_rig_sdk_ctrl";
	rename -uid "83449306-43BB-D4C9-13B5-A38761AE7471";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 -0.39999999999999858 0.5
		0.070710678118654613 -0.42928932188134539 0.5
		0.099999999999999645 -0.5 0.5
		0.070710678118654613 -0.57071067811865461 0.49999999999999994
		0 -0.60000000000000142 0.49999999999999994
		-0.070710678118656389 -0.57071067811865461 0.49999999999999994
		-0.099999999999999645 -0.5 0.5
		-0.070710678118656389 -0.42928932188134539 0.5
		0 -0.39999999999999858 0.5
		;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "2E200A34-4A6F-CCF9-375B-2C99226BC0DA";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "C810721E-408F-DEE4-8E0F-639BBF056FFB";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "85A7045D-44E8-589F-CC73-8FA4A825B528";
createNode displayLayerManager -n "layerManager";
	rename -uid "ACF50B51-4744-F114-0B7F-2E997CCC9AFD";
createNode displayLayer -n "defaultLayer";
	rename -uid "F4AAAFAB-445C-6E88-C704-D6BE3FFA5E83";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "B4C5BCAA-4D70-6EF8-4952-5994C3835FB4";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "C5BE8D18-406D-6BAF-ECA9-E2A5BF8B580F";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "12E4A947-432D-4776-D948-7495D1BB0AA7";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "DF384B9B-44F0-D603-40C3-6782F6F16F78";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "5762ACFC-471C-B168-2634-2999A62F2F7C";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "24764257-4F9B-3F7E-0584-8BB737D80150";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode controller -n "global_ctrl_tag";
	rename -uid "3D33125B-4095-3375-4487-5499B56B20E2";
createNode controller -n "root_ctrl_tag";
	rename -uid "0B3AEDB7-493B-E789-5C8D-61A694DC8440";
createNode controller -n "local_ctrl_tag";
	rename -uid "38AD26E3-4594-1B55-96E8-94AEBD30C81D";
createNode controller -n "jaw_rig_ctrl_tag";
	rename -uid "7EFA85CB-456E-07B3-A694-8E9A6BAB3D34";
createNode controller -n "transform1_main_ctrl_tag";
	rename -uid "8921FC1F-4E8F-3EA3-021D-7486A4F53499";
createNode controller -n "transform2_main_ctrl_tag";
	rename -uid "C4C39FEB-436C-7836-DF82-06ACFDF425A2";
createNode controller -n "joint1_rig_main_ctrl_tag";
	rename -uid "67FEF1CD-4610-48C1-8E03-E2B992174931";
createNode controller -n "joint6_rig_main_ctrl_tag";
	rename -uid "CBE935FE-4858-7165-5EDF-EAA3BB92543D";
createNode controller -n "mouth_root_ctrl_tag";
	rename -uid "F40DCEE5-4531-9091-04A6-4EB372C1C406";
	setAttr ".cwsb" yes;
	setAttr -s 5 ".child";
createNode controller -n "joint1_rig_ctrl_tag";
	rename -uid "F664D516-4E1B-4424-70E2-E1B78890B676";
createNode controller -n "joint2_L_rig_ctrl_tag";
	rename -uid "267375D5-4D56-46B1-39CE-2E8140C2C731";
createNode controller -n "joint3_L_rig_ctrl_tag";
	rename -uid "D06795CA-47E6-8959-DCB9-67B57DE7965E";
createNode controller -n "joint2_R_rig_ctrl_tag";
	rename -uid "521DFF25-4F37-A993-72F5-EA885618123D";
createNode controller -n "joint3_R_rig_ctrl_tag";
	rename -uid "D5815A92-4A10-03F2-5199-32AC89A86B6B";
createNode controller -n "joint6_rig_ctrl_tag";
	rename -uid "4E5FFE2D-4700-C1C7-59D6-84A069F02085";
createNode controller -n "joint7_L_rig_ctrl_tag";
	rename -uid "D62CC336-45F8-8AA7-F103-2AA059726938";
createNode controller -n "joint8_L_rig_ctrl_tag";
	rename -uid "6D380CC6-464A-55A5-D953-BE86050E2093";
createNode controller -n "joint7_R_rig_ctrl_tag";
	rename -uid "98A600E0-4003-90FE-5524-E3B347BBB443";
createNode controller -n "joint8_R_rig_ctrl_tag";
	rename -uid "1CB0F72C-4113-8BB8-4988-439A46C57709";
createNode controller -n "controller1";
	rename -uid "30546422-4E83-CB69-F03B-DDB09D7EFBF8";
	setAttr ".cwsb" yes;
	setAttr -s 10 ".child";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "64984493-46D2-229F-050C-3782739B8355";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 525\n            -height 340\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 525\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 525\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1057\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 1\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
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
		+ "                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n"
		+ "                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1057\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1057\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 5 -size 12 -divisions 5 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "DBB0AAC4-4876-A3AE-4136-9EB857FDE76F";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode controller -n "global_ctrl_tag1";
	rename -uid "0B1F3C2B-4195-4712-69B4-0C87331A9559";
createNode controller -n "root_ctrl_tag1";
	rename -uid "BC5C84B6-44BD-7262-FE43-049A5FE40D16";
createNode controller -n "local_ctrl_tag1";
	rename -uid "5FAB8F40-459D-88C4-4F7D-6898E477A6FF";
createNode controller -n "global_ctrl_tag2";
	rename -uid "135CB147-4779-FA32-CCFC-B7B947C99C8A";
createNode controller -n "root_ctrl_tag2";
	rename -uid "AF80DC03-4DD0-E5BA-9634-0292DFC401F5";
createNode controller -n "local_ctrl_tag2";
	rename -uid "0AA3A704-495B-B559-21F3-5080EC877CF6";
createNode multMatrix -n "multMatrix1";
	rename -uid "F217F65C-4107-ECD3-A881-A3AA5D87AF20";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "6EC01EB2-4701-972B-5BE3-6AAC2C363DC9";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "70BF8959-46FA-7BD9-FCCD-AEAEF82335DF";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "75050951-4810-C4B9-7D26-548A32057C17";
createNode multMatrix -n "mouth_root_ctrl_matrixSum";
	rename -uid "3F97D90C-4FE8-C062-8C1E-53AE63AC4D98";
	setAttr -s 3 ".i";
createNode composeMatrix -n "mouth_root_ctrl_composeScaleMatrix_cm";
	rename -uid "0E4F56F4-49C4-5175-0E0E-21A83E45AD4F";
createNode inverseMatrix -n "mouth_root_ctrl_inverseScaleMatrix_im";
	rename -uid "EB35F367-44C7-F364-2E66-8189F5248719";
createNode multMatrix -n "jaw_rig_ctrl_matrixSum";
	rename -uid "CF47FC4C-4DC7-A971-5F7C-718B27BABFC8";
	setAttr -s 3 ".i";
createNode multMatrix -n "transform3_main_ctrl_matrixSum";
	rename -uid "4BCEB5CD-4B7E-CF9E-E9E8-57A20F897E07";
	setAttr -s 3 ".i";
createNode multMatrix -n "transform4_main_ctrl_matrixSum";
	rename -uid "6B51C462-448F-7CD6-E50B-00A2FCDB662B";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint1_rig_main_ctrl_matrixSum";
	rename -uid "25B63BD9-4CDF-70BF-8D5F-D7961D16EAB3";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint6_rig_main_ctrl_matrixSum";
	rename -uid "19DB71DA-49CA-CB4A-9D31-2EA50C44E93F";
	setAttr -s 3 ".i";
createNode controller -n "jaw_rig_ctrl_tag1";
	rename -uid "232714F7-4B63-DD7F-BBB4-ECB5B34ABF11";
createNode controller -n "transform3_main_ctrl_tag";
	rename -uid "36BBF067-4152-E25F-44AE-9B8014AB975A";
createNode controller -n "transform4_main_ctrl_tag";
	rename -uid "0304B011-4DF2-C1F9-2B46-68ACB38D52E7";
createNode controller -n "joint1_rig_main_ctrl_tag1";
	rename -uid "F570E156-47BA-B09C-DA4B-9B8F1BF0F3CF";
createNode controller -n "joint6_rig_main_ctrl_tag1";
	rename -uid "A827B2C9-4B12-665C-94C6-939D07062EBE";
createNode controller -n "mouth_root_ctrl_tag1";
	rename -uid "290C6205-436F-B3CC-5539-B6BD3ACBA3B1";
	setAttr ".cwsb" yes;
	setAttr -s 5 ".child";
createNode multMatrix -n "joint1_rig_ctrl_matrixSum";
	rename -uid "05B4FAB8-434E-CCB2-9F3D-1AB5F922B577";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint6_rig_ctrl_matrixSum";
	rename -uid "4B81DDD1-49FB-7DC9-B3CB-2CB8E27A3062";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint2_L_rig_ctrl_matrixSum";
	rename -uid "618D3F11-425C-94A1-BBEF-CAADB91B24D1";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint3_L_rig_ctrl_matrixSum";
	rename -uid "99C8C868-44DA-D96A-1CBA-8C8831E6D176";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint7_L_rig_ctrl_matrixSum";
	rename -uid "671646CC-4E38-C5AB-A7C1-7E83D107FB7A";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint8_L_rig_ctrl_matrixSum";
	rename -uid "F4DA8857-4149-F4C3-A4DF-98A1277EF6E8";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint2_R_rig_ctrl_matrixSum";
	rename -uid "AE614E78-4C22-4606-7B53-E795587CDE32";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint3_R_rig_ctrl_matrixSum";
	rename -uid "04C614A4-4C82-61FD-4DA6-65882B515765";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint7_R_rig_ctrl_matrixSum";
	rename -uid "5489C41C-4C48-BC48-F764-C19E022BFD5B";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint8_R_rig_ctrl_matrixSum";
	rename -uid "4E1D47EB-4422-F95B-FBD2-1589E10C6599";
	setAttr -s 3 ".i";
createNode controller -n "joint1_rig_ctrl_tag1";
	rename -uid "F66115B2-4CF2-9099-49F3-46AFC95BE468";
createNode controller -n "joint2_L_rig_ctrl_tag1";
	rename -uid "440ED8E2-43F6-B4BA-AC06-E2A499A397BF";
createNode controller -n "joint3_L_rig_ctrl_tag1";
	rename -uid "7C7034DD-48AB-B662-2953-07A60862CA68";
createNode controller -n "joint2_R_rig_ctrl_tag1";
	rename -uid "8E87ED90-4950-0AE5-836C-208F0BB3ECD1";
createNode controller -n "joint3_R_rig_ctrl_tag1";
	rename -uid "D3C04F2C-4596-8250-EFD9-AAB8B205B26E";
createNode controller -n "joint6_rig_ctrl_tag1";
	rename -uid "1795D936-409E-2B0B-3352-DEBC475BDA57";
createNode controller -n "joint7_L_rig_ctrl_tag1";
	rename -uid "02A87F32-45B5-1F2B-8C99-DEA62EC11182";
createNode controller -n "joint8_L_rig_ctrl_tag1";
	rename -uid "1C80F415-4E4E-558D-0A72-00AA6735B331";
createNode controller -n "joint7_R_rig_ctrl_tag1";
	rename -uid "AE43E412-4607-7255-BCA0-43AD0A0CBB7F";
createNode controller -n "joint8_R_rig_ctrl_tag1";
	rename -uid "5E22B457-4A4B-D316-F828-E39FE2CC9719";
createNode controller -n "controller2";
	rename -uid "FE1E0F53-4D70-F8E0-368A-E5BFD791325F";
	setAttr ".cwsb" yes;
	setAttr -s 10 ".child";
createNode multMatrix -n "joint1_rig_sdk_ctrl_matrixSum";
	rename -uid "CE41145C-4160-04FA-0385-35BB3F883819";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint2_L_rig_sdk_ctrl_matrixSum";
	rename -uid "0731F047-4374-7D1B-6221-FAA0DA367D6A";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint3_L_rig_sdk_ctrl_matrixSum";
	rename -uid "42F80722-4916-0206-F939-75A8D86AF770";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint2_R_rig_sdk_ctrl_matrixSum";
	rename -uid "E714BA36-43C7-5300-15E8-2EBB46626862";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint3_R_rig_sdk_ctrl_matrixSum";
	rename -uid "C32117CF-4917-D8A4-1289-ADA1705A340F";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint6_rig_sdk_ctrl_matrixSum";
	rename -uid "9563E86F-4E75-6FCE-3DA1-F09382076453";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint7_L_rig_sdk_ctrl_matrixSum";
	rename -uid "8C8FABDE-434A-92EB-610D-8CAA4AC1437B";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint8_L_rig_sdk_ctrl_matrixSum";
	rename -uid "D111363E-47A9-F526-C9D5-18A59438FD1D";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint7_R_rig_sdk_ctrl_matrixSum";
	rename -uid "62BD047D-4263-34AB-673B-3E9C68D34F40";
	setAttr -s 3 ".i";
createNode multMatrix -n "joint8_R_rig_sdk_ctrl_matrixSum";
	rename -uid "1EF5E24A-4800-5525-8A74-4B84C9A75793";
	setAttr -s 3 ".i";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "E6C3ACC7-4609-324F-7B3F-6587BD0FFA7E";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "0062244E-4C6C-AB69-C7CB-F2B7C27BD6A2";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector1";
	rename -uid "A5309CF6-4C84-0EAE-88A6-D991F0BC5C1E";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "6A0A13D2-4AE2-080D-DD1D-729ED88FDB41";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "DFF85BBB-43CF-A244-596E-118D765D6342";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "A41BC5F2-49C6-3319-85F2-28B3FD07BCF3";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "4A3D915C-4D0F-C646-ED7D-218F1CEC5638";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "19EFBF6F-49E9-E44A-5866-6284BAD724B1";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate1";
	rename -uid "FC4D46A7-4F99-0EBC-13A6-85A2F9F09EED";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "113393EA-4D95-4315-4B9B-5AB1D36F5832";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "A74144D7-49C6-C966-9D4B-E99A738504FB";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "A1C29D47-4A54-D85D-C7C3-89AAC8C2DA37";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "D13F84D1-4987-8025-B528-33B23791B310";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "ADC3F9F9-4F6C-EC72-899F-578C9C6BF870";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale1";
	rename -uid "2761103C-4424-B565-D334-D3AA834CD241";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "8CCA65B3-4731-12D5-8DC3-57BFFCF8C927";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "B6FFA7EB-4964-ADBC-3F8A-47AF308D58A4";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "53B5B3E7-4022-C46B-A978-04A195AB5BDC";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint1_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "FF866D25-45A2-008A-6CFF-98984B2CF966";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "03771E04-4EF6-43DC-813A-DEB390609011";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector2";
	rename -uid "A70A26A2-46CD-16A1-2162-5783539FEAB6";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "F2917ED5-4D18-DE57-A0BD-5A97AC1C4DC7";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "1F8CC43A-4E17-91AD-CEEB-F9BD4ED63D90";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "F2239655-4AC9-E3C7-FF20-609DD4B24352";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "E76C7BC6-4B2D-6671-84C0-13ACC04C0E9A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "6857F285-496D-63EA-9BE6-CE88D29E1DD2";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate2";
	rename -uid "1DCB940E-4D4F-24D9-218C-D2887182E9F0";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "81D02CF3-45BE-50E5-8FCD-3CA26FFB53FA";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "55A76FC7-4D97-F838-8963-3C977284D27D";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "4C4CC998-4DEB-3A7C-06C5-289725B06C0D";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "60EC8FF1-4F29-4CEA-8AF7-09BDC4EF6493";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "6CA594E6-46AB-FC72-1E24-CE98C5F8E592";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale2";
	rename -uid "879DC85D-48DD-F409-8F21-3CB70FBF3125";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "828408CF-489C-BCA9-0B8F-9893E76CFC94";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "3500B797-4FB6-459E-F48B-1383F93BAC9D";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "2EBA8DF2-4CFB-1141-4E06-239FF959F6AB";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "3BE77736-4173-4A50-659F-5592978D7B5A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "06CD8BE4-4728-9238-7B91-049A0B190319";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector3";
	rename -uid "93D3D09F-4309-66D3-AB83-2FBFD638EBC7";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "FC83F384-4A02-78C8-A42E-D480E190FA45";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "B1A44C47-45DB-1C42-4858-8CBF54433B6F";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "E63B56D1-4365-6A17-626E-03ABD6B382E1";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "8FC74289-42C0-14BA-A2CD-A58785AD1161";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "A9C60D92-4F3A-B9B0-0E32-C1917077B4E9";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate3";
	rename -uid "FAB175E9-48B3-7775-0EB5-15862E451D44";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "347AC530-4F0E-43E2-2692-3E94B7666E1F";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "F9B7019C-4739-EF2C-AC2F-789D3C9DD053";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "004CE783-4364-9CF0-1739-B3B1205E242A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "C1F999E3-4789-BD29-BB01-D9A3F1BE7455";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "B0EBFC7A-4AD2-2256-C829-22ADE5AFA628";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale3";
	rename -uid "5EDEFDB9-4105-0551-23B4-C9AAC0ABF267";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "F6AD2BF5-45B9-0AB3-ADA5-EC9233C85D51";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "3E59BAC1-4298-CD8E-4870-02BA9197946E";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "81333FF0-47B6-482C-6D4A-9692E3395511";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "52FF7326-454F-5F4C-65AE-6EBB7802AFEE";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "B6DF7F92-4CFE-298A-7152-6694B3A30697";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector4";
	rename -uid "D6C2D2F2-4E1E-EF5C-3CD6-F6BF39BF24B8";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "3B524AEA-435F-52DA-A080-40A2BE5461C3";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "38811D35-4754-9063-D1A5-648441AF14D2";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "22100802-468A-2C69-6875-1C89E7B4D5F0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "863AEB8A-438D-AD4E-74B4-DAA4B28A968C";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "F1F81C4F-455E-798A-4B10-63B8BCE3A999";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate4";
	rename -uid "3E615C58-4171-A5DE-6CC9-49AFF328289D";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "F96B6B57-4514-0DD6-5B69-0686027ED381";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "9F5A5AC3-4462-50FA-9C38-BD8804900F42";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "0D6BA4C6-46A2-EC4A-D8EA-4DB54542390A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "1B04E365-4A1D-9CD0-0417-43A92F7A37DB";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "9623EDEF-4B50-0959-A629-5482BA3B5531";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale4";
	rename -uid "58052B5C-4B53-6A4B-DE3D-EAB8BFCBAD19";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "031742CA-48AA-5E3E-751C-E4A2C43BEF0E";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "7F427D47-4EA8-A0D9-8EC1-C0A7897548C4";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "C258AB21-462D-D009-C0CE-708CF3045ED9";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint2_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "5259FAC4-45E3-043F-0182-B0B6A15E79A6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "86505125-48AC-540E-C884-74BA1EE19EC0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector5";
	rename -uid "BC03B113-4338-DADC-CF0B-4B97D70EE567";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "5B6D006E-4ADC-3E2A-2DF2-669521A7B911";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "7CD34B2E-4B35-2CFB-6258-E8BF5E19E95E";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "E0393232-43CF-216B-C4FD-FDB07EEF176C";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "2330315E-446A-4AFF-8E64-22B660DA066F";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "71276089-4770-5714-34F2-CC8816EC013B";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate5";
	rename -uid "5CA00CF4-4AF9-BF7E-46D4-0EA3416DC656";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "ABE3002A-45B5-0010-73D5-2DAE78068899";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "C6BB511A-468C-E055-5BBB-66A191079F1E";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "749E330D-4819-EB11-A81A-FC980AAF61D7";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "B68001EF-4B26-CA0A-68F3-18A54C925108";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "BFFD1DE1-4463-C34F-E68A-B79DE709C736";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale5";
	rename -uid "E2D053C1-457E-9D9A-6331-5D82D5FB686A";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "025465E8-4B66-2DC9-C95C-E193EC8A1B70";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "C1186D73-4669-CBBC-869C-299A72088BCA";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "F9073CC8-4516-6316-8764-42942C0853B5";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint3_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "0A575321-4D27-E67A-7DC0-5BA5F768B1B6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "1F8F434F-4821-A9D2-07B0-58B740F9DDA7";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector6";
	rename -uid "158E4C99-4C4E-1E4E-333A-A4810FB56F08";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "AA0DAF16-4F34-C2BE-DEBF-3E8262087220";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "A3096E87-49B9-0ED7-AE6E-62AC764CE29A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "852C6D01-4B15-BC2A-1EF1-94BE5C7851B1";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "50E9FA37-4DA3-F425-1EBA-98964AA72C06";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "44DEC413-41E9-3322-DC19-8690831F1C16";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate6";
	rename -uid "84AFFFCF-4688-F829-4F1C-3E9A3565B552";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "5F4D71DE-4D78-E21F-D4F7-2293E535435C";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "6826505A-46DF-D0AC-1BA4-28849284FAC1";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "F3E1CBC2-4CC0-93D7-086C-4FA809D01496";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "9310C16A-4F25-E0EF-210B-7598868E7A02";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "2109A670-4F35-4A47-631E-2CAC09065EA6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale6";
	rename -uid "BB9D2DC8-402F-C44A-511F-159B5D75051B";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "829726A3-41E4-086E-BEE4-F19BB562A9C6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "BAEE0FFE-4D04-6EB3-3102-409883F31710";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "021716E7-4486-FFB3-635F-678E6BE3D876";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint6_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "715E5A1B-4B1F-9F8D-5470-77B7B3299014";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "284DEF4E-4554-65E0-50EA-A5891E59A821";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector7";
	rename -uid "56B746B6-4050-A36C-D3BD-139B7BDD66D8";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "E1FCF5D6-4E0A-19AE-3972-B6A89005FCA0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "622CF58F-441C-9B61-A7BE-75B0B1D1D154";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "68365984-43E5-9EA7-BFCE-C39B6DB45F9B";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "7F5DB19A-4285-049B-2BE7-428D9ABAD8C2";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "22A6D0FF-4BF4-6127-A8BB-EF9CA1B24A87";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate7";
	rename -uid "3EB9DCC5-42A5-82AD-F060-6ABEBD90FACF";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "9B8C453B-4A68-4261-2932-24A0E7CCF685";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "8BAA8F8C-44CD-DE03-6A8F-CCA9C3E4A8C8";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "8D474A18-475C-2B9E-E659-1FB1B1CF65FC";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "EEEFE2CB-4A3C-9BF3-5CEC-2C96C58290E3";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "71BAC22E-457F-5199-3581-7E95E9390263";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale7";
	rename -uid "BA26669C-4C41-3F2D-255B-76815A9FC811";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "06C74100-4EA4-33D4-8C0B-468DDAA984D7";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "8CD25088-4647-6BA1-DFE6-E7A176611FEC";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "1E58409F-4750-7C2C-63CB-04889D83C056";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "E9D33822-47D0-FF63-D520-A892004D9CAE";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "910A568C-49B3-B8C5-0B53-4F8C092FED8D";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector8";
	rename -uid "C4EE6CDC-49CD-8024-F2B0-379F64AE0782";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "73554D14-44FD-25DC-6817-4ABA63F9A2AB";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "AC221FAA-445E-D2F5-F0CF-828AEF392DE6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "9DC11AB6-4358-980D-3E6D-0C91BCC9343A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "0355D339-4B67-D0D7-0841-088883B5F3BD";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "E79F62BB-4A09-D8AF-3871-DFBB6B5AD2C9";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate8";
	rename -uid "98E9A634-4B19-40F9-F34E-898612493D60";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "485F3889-42A3-6EF5-5762-A9910E139985";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "18D3C024-4532-B9A5-7270-97914773D0B9";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "AA8157A0-4C7F-8170-71C0-F685944F4D1B";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "F6CDEFE6-42A9-F709-0C39-09940D808950";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "81FF3534-474C-547F-BE5A-8384B07BB3D6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale8";
	rename -uid "962BF010-4675-165A-851D-ADB6D0C798C3";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "46287B17-49C5-D9D1-55F3-6098DB0F55E6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "DC17D847-4FF0-6537-7D00-D781BDF0C9EE";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "4F27CBD0-4734-DEC1-B357-2BB80667741F";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_L_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "D708E104-4663-3D80-EE84-52B438D9B2D0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "F4197B5B-4E0B-C338-15DD-5AA6A48456C0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector9";
	rename -uid "98576D74-4E0A-8397-B8D8-F2A389E93B08";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "F45EA6C1-4308-FDB0-219A-4B9521536405";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "0027AB2C-45D4-0EAD-726A-DE9C2F4F2E9C";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "67F2C26E-4449-DC42-DCB0-209202D6E5A6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "9145EA77-46D2-8745-4BF9-73B5A33028A6";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "F15C4F09-4308-02B2-675E-54B8F41981D2";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate9";
	rename -uid "8FE3C69F-487D-6635-50B1-7AA516550A03";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "6A3AB991-449B-D359-94B9-D19C8EFC3906";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "87FD031B-4B00-504B-53EB-3DB95CA484D1";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "63105893-4E46-690B-1A55-A696BBB1C67D";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "E8B9E8CC-4A06-31E6-57AE-C0B086F24814";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "23D3FDDD-48B9-AF7B-99B8-E1BE5E72FD36";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale9";
	rename -uid "428099DB-41FD-EF91-7793-0D8BE4DE98C5";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "2C93C18D-4807-D44B-0306-6A81DEFF60C1";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "B596E045-4BA0-95DD-86F8-F78E4957A1A8";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "F094A5F9-4A7B-8C52-6E25-9A873C909468";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint7_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "3EC8BD28-4068-FE32-CC54-AD98EA227A6B";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "10C84948-482C-3323-B36A-9AA927BF003A";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_blendWeightedVector -n "mue_blendWeightedVector10";
	rename -uid "36733B7F-47B7-3E5F-B764-28802C0DDD88";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "5AF73B7D-4893-0473-F4CF-47972D7787B9";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "BB8F6DF7-4F24-70B3-1AF7-13B8B53B0165";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "CBAA1FBE-4C73-2624-9E6E-B8B048B9AE52";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "t";
createNode mue_sdkRotate -n "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "6FB83C3C-4581-EE22-D12B-D9B893461A8B";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "AFC90EC7-4BA7-669D-0D21-BE9BF53DE55C";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_blendWeightedRotate -n "mue_blendWeightedRotate10";
	rename -uid "9AA65E15-4AB8-9C6B-4209-49B8D5430198";
	setAttr -s 5 ".i";
createNode mue_sdkRotate -n "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "9FDBEBCF-4254-C68A-BC33-CF8E072EDFCB";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "DFA20602-41E6-432A-8AB9-559AA31C51CF";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkRotate -n "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "16F64B38-4DA6-04F3-72E3-D78BAE881E9F";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "r";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a";
	rename -uid "A4B0D916-4899-3DDF-A546-B788FC7200C0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i";
	rename -uid "D8B750F0-4CF7-9634-7A1E-859BD2700C2D";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_blendWeightedScale -n "mue_blendWeightedScale10";
	rename -uid "E1B11E35-4DDE-4BAF-5FD9-0A9BEE001C60";
	setAttr -s 5 ".i";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u";
	rename -uid "343DDFDF-492F-A44C-4D6D-128BE4D218F5";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e";
	rename -uid "A32BF1C0-4EC3-DC3B-9BF2-5D89463081EB";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode mue_sdkVector -n "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o";
	rename -uid "F30BE03B-45B8-7700-1F00-56B2EE37D2F0";
	addAttr -ci true -sn "driverType" -ln "driverType" -dt "string";
	addAttr -ci true -sn "drivenNode" -ln "drivenNode" -dt "string";
	addAttr -ci true -sn "drivenAttr" -ln "drivenAttr" -dt "string";
	setAttr -s 2 ".ks";
	setAttr ".ks[0].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[0].ke" yes;
	setAttr ".ks[1].kt" 1;
	setAttr ".ks[1].kv" -type "double3" 1 1 1 ;
	setAttr ".ks[1].ke" yes;
	setAttr ".driverType" -type "string" "addAttrDouble";
	setAttr ".drivenNode" -type "string" "joint8_R_rig_sdk_ctrl";
	setAttr ".drivenAttr" -type "string" "s";
createNode reverse -n "reverse1";
	rename -uid "F737E589-482F-794D-F748-1F96F930B924";
createNode multMatrix -n "joint1_rig_ctrl_jaw_mm";
	rename -uid "4E12EF26-4352-F77A-FC10-6EAC33E4BA89";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 0 10.429129197353685 6.9802130180946751 1;
createNode math_LerpMatrix -n "joint1_rig_ctrl_lerpMatJaw_lm";
	rename -uid "54CBDF2D-4CD7-CE88-7220-1188E1D6049E";
createNode mue_if -n "mue_if1";
	rename -uid "4174B897-457C-5FA0-743C-6D99E26F6070";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint1_rig_ctrl_result_mm";
	rename -uid "78F3EA06-4F44-EE02-B8BB-61AB51489F57";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint1_rig_ctrl_result_dm";
	rename -uid "293E656F-47CD-FEF7-E8C9-C8AEA4DEEDF6";
createNode multMatrix -n "joint1_rig_ctrl_jaw_R_mm";
	rename -uid "B7EC4441-44F7-6627-CFCC-36AA108A78C9";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 0 10.429129197353685 6.9802130180946751 1;
createNode pickMatrix -n "joint1_rig_ctrl_jaw_R_mm1";
	rename -uid "A459EE38-4A65-6812-A903-E0BECB4470D7";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint1_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "C79D4E41-42E0-6BA1-5CE6-DA8E9502FF29";
createNode mue_if -n "mue_if2";
	rename -uid "AC0DBAA9-45CF-6F0B-6E8D-5A81D28B2AE2";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint1_rig_ctrl_result_R_mm";
	rename -uid "C295C1E5-4546-53F2-4826-99A16E8E59E5";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint1_rig_ctrl_result_R_dm";
	rename -uid "101576E0-468C-AAD5-CB02-609178ADCA68";
createNode multMatrix -n "joint6_rig_ctrl_jaw_mm";
	rename -uid "F67F64B6-4879-3A18-D750-FCAB6382CE9D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 0 5.4038647774261364 9.4117956387720572 1;
createNode math_LerpMatrix -n "joint6_rig_ctrl_lerpMatJaw_lm";
	rename -uid "7A621C69-4696-5468-5D49-12A8F8AF68C6";
createNode mue_if -n "mue_if3";
	rename -uid "ADD071FF-45DE-2E2E-B91C-A2A2F800D826";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint6_rig_ctrl_result_mm";
	rename -uid "C22F7E93-4531-0FA6-88D9-A881EBEBE960";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint6_rig_ctrl_result_dm";
	rename -uid "C1F19A23-4467-77D2-2ED9-E695C369BF01";
createNode multMatrix -n "joint6_rig_ctrl_jaw_R_mm";
	rename -uid "786785F4-4CC6-2291-0D85-4BAB87ACE82F";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 0 5.4038647774261364 9.4117956387720572 1;
createNode pickMatrix -n "joint6_rig_ctrl_jaw_R_mm1";
	rename -uid "41115CB9-4DDB-4ECA-C3B9-A682CB1864E1";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint6_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "5F15A5B3-49F0-CABC-B1DB-FFB07E82A14E";
createNode mue_if -n "mue_if4";
	rename -uid "A19E18BC-460E-825E-9AC0-4BA04108142C";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint6_rig_ctrl_result_R_mm";
	rename -uid "75879882-4199-B118-B983-B0847016432C";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint6_rig_ctrl_result_R_dm";
	rename -uid "84102018-4096-1006-D440-AAB47D99CA2F";
createNode multMatrix -n "joint2_L_rig_ctrl_mainTop_mm";
	rename -uid "84AE4788-4AB1-2239-2AEA-6AB792625932";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.0181219881116403 -7.1054273576010019e-15 0 1;
createNode multMatrix -n "joint2_L_rig_ctrl_mainCorner_mm";
	rename -uid "0B8BB1DF-4322-CDA4-7D7F-D1ABE92A1E12";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -8.7480422312135566 2.7913203207160713 0 1;
createNode math_LerpMatrix -n "joint2_L_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "95740DEB-4A85-F5FE-29DE-21881C7DD26B";
createNode multMatrix -n "joint2_L_rig_ctrl_jaw_mm";
	rename -uid "D14A6ECA-4F1E-D51F-998C-F3BC895D731B";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 4.0181219881116403 10.429129197353678 6.9802130180946786 1;
createNode math_LerpMatrix -n "joint2_L_rig_ctrl_lerpMatJaw_lm";
	rename -uid "82680DB1-4C34-1316-9F38-9A891ECA764F";
createNode mue_if -n "mue_if5";
	rename -uid "4DFA3712-47D1-D192-5072-AB8E3BFA7563";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint2_L_rig_ctrl_result_mm";
	rename -uid "99258D54-4B22-364E-A210-5383C5E9F628";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint2_L_rig_ctrl_result_dm";
	rename -uid "95E2B759-43A1-291A-1308-C188DE1AED35";
createNode multMatrix -n "joint2_L_rig_ctrl_jaw_R_mm";
	rename -uid "C15299F1-4365-9330-C3C4-B2A84B0032BD";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 4.0181219881116403 10.429129197353678 6.9802130180946786 1;
createNode pickMatrix -n "joint2_L_rig_ctrl_jaw_R_mm1";
	rename -uid "F41C8C39-4EDB-96C4-BB27-5EB486F79D68";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint2_L_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "E97D5325-44B9-DB80-0497-BF9BA441AD47";
createNode mue_if -n "mue_if6";
	rename -uid "3CD9E3C4-43EE-CC1D-F282-33996E6A5EEF";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint2_L_rig_ctrl_result_R_mm";
	rename -uid "B7284BF1-4A85-89F3-8538-A999CD7BE9BB";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint2_L_rig_ctrl_result_R_dm";
	rename -uid "C59EE177-4032-759F-D169-228BC9B07140";
createNode multMatrix -n "joint3_L_rig_ctrl_mainTop_mm";
	rename -uid "171DA007-4046-CE4E-8715-39883309CCBA";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 7.9314556036454951 0 0 1;
createNode multMatrix -n "joint3_L_rig_ctrl_mainCorner_mm";
	rename -uid "0F1B65A5-4656-A6D3-F366-F3AF715982E7";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.834708615679701 2.7913203207160784 0 1;
createNode math_LerpMatrix -n "joint3_L_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "80C165B4-45A2-FB0E-446A-8BB5128E61F9";
createNode multMatrix -n "joint3_L_rig_ctrl_jaw_mm";
	rename -uid "E20771DA-49F0-DDFF-BF1A-FC97A8A41B75";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 7.9314556036454951 10.429129197353685 6.9802130180946751 1;
createNode math_LerpMatrix -n "joint3_L_rig_ctrl_lerpMatJaw_lm";
	rename -uid "897FF36C-4A75-5A70-B107-859CC7A1A042";
createNode mue_if -n "mue_if7";
	rename -uid "565D2AD4-484D-950C-6F48-73B8C839E39B";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint3_L_rig_ctrl_result_mm";
	rename -uid "66DF4C9C-4BFC-C50C-6DE7-A19EAC9EA0E0";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint3_L_rig_ctrl_result_dm";
	rename -uid "21954234-44BD-C3F4-0148-51ACEA5F2616";
createNode multMatrix -n "joint3_L_rig_ctrl_jaw_R_mm";
	rename -uid "163DD877-4191-4A1D-F40D-86BB3BC32660";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 7.9314556036454951 10.429129197353685 6.9802130180946751 1;
createNode pickMatrix -n "joint3_L_rig_ctrl_jaw_R_mm1";
	rename -uid "8F58B153-4097-D622-BB94-46BDCF800ED3";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint3_L_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "AAAA27BF-48A1-270E-E29E-3AA65833EC7E";
createNode mue_if -n "mue_if8";
	rename -uid "A2EB2BA3-409B-61F8-1637-8CAD8190471B";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint3_L_rig_ctrl_result_R_mm";
	rename -uid "6C5334F9-4B70-E9AF-F379-BE9DB5CBB47D";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint3_L_rig_ctrl_result_R_dm";
	rename -uid "267D4671-4BBE-5CD1-1F15-64B039576BB1";
createNode multMatrix -n "joint7_L_rig_ctrl_mainTop_mm";
	rename -uid "7C83FFD5-4B1A-EE76-F7FC-869AD2E7CB04";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.0181219881116403 -3.5527136788005009e-15 0 1;
createNode multMatrix -n "joint7_L_rig_ctrl_mainCorner_mm";
	rename -uid "7CE2C40A-4EBD-D421-CFBE-72B9547A8F7F";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -8.7480422312135566 -2.7913203207160819 0 1;
createNode math_LerpMatrix -n "joint7_L_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "EA054B50-420F-5F8E-55CC-52A4D0B4F146";
createNode multMatrix -n "joint7_L_rig_ctrl_jaw_mm";
	rename -uid "AA88F617-4EB6-1CC7-53B2-8D9FA12C21E7";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 4.0181219881116403 5.4038647774261328 9.4117956387720589 1;
createNode math_LerpMatrix -n "joint7_L_rig_ctrl_lerpMatJaw_lm";
	rename -uid "9EA1D079-45F1-7473-4FD9-9DACAD2E68BF";
createNode mue_if -n "mue_if9";
	rename -uid "846FF4C1-4A51-2043-C2EF-36843FEE5D83";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint7_L_rig_ctrl_result_mm";
	rename -uid "1CCC8075-449D-3FCD-C2BC-97AEE84E324E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint7_L_rig_ctrl_result_dm";
	rename -uid "E3BA44AB-44E6-E43D-989B-3EBD1AF495B4";
createNode multMatrix -n "joint7_L_rig_ctrl_jaw_R_mm";
	rename -uid "72759DEE-484E-1C10-EE20-40BD6D5FC31C";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 4.0181219881116403 5.4038647774261328 9.4117956387720589 1;
createNode pickMatrix -n "joint7_L_rig_ctrl_jaw_R_mm1";
	rename -uid "D118760F-4CFE-9557-C801-999556C41CDC";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint7_L_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "B47F769E-45CB-FAD3-732C-E991EADDD8D2";
createNode mue_if -n "mue_if10";
	rename -uid "AA742BB9-4AA9-29F7-1852-A0931C70527F";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint7_L_rig_ctrl_result_R_mm";
	rename -uid "9D7A49BF-4728-4A53-6157-B8B7493C3374";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint7_L_rig_ctrl_result_R_dm";
	rename -uid "D96D3AC0-4FD0-9A0E-2C42-E88467E39CB8";
createNode multMatrix -n "joint8_L_rig_ctrl_mainTop_mm";
	rename -uid "B747E3B7-4CDA-3CB2-7A32-1AB87D11AE5A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 7.9314556036454951 0 0 1;
createNode multMatrix -n "joint8_L_rig_ctrl_mainCorner_mm";
	rename -uid "D6F93ED0-40C5-F3E1-F405-17A11042F368";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.834708615679701 -2.7913203207160784 0 1;
createNode math_LerpMatrix -n "joint8_L_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "130F9B10-416E-E371-A97F-7E9478B643A9";
createNode multMatrix -n "joint8_L_rig_ctrl_jaw_mm";
	rename -uid "1DD877E3-4CA7-BDE4-8056-9B8CFCCD1D2A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 7.9314556036454951 5.4038647774261364 9.4117956387720572 1;
createNode math_LerpMatrix -n "joint8_L_rig_ctrl_lerpMatJaw_lm";
	rename -uid "225A4718-4794-125B-FA72-FEA8D6A76024";
createNode mue_if -n "mue_if11";
	rename -uid "71FEBD1B-4C4C-1A19-3CA5-F2BA093B3480";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint8_L_rig_ctrl_result_mm";
	rename -uid "5AE5C95A-43C6-BBDD-36F2-1B886E4C786F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint8_L_rig_ctrl_result_dm";
	rename -uid "DC09BD24-441D-8F54-B714-05820FB9F571";
createNode multMatrix -n "joint8_L_rig_ctrl_jaw_R_mm";
	rename -uid "D1F53455-45BB-CA7B-0F11-7CB7BFE03EA5";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 7.9314556036454951 5.4038647774261364 9.4117956387720572 1;
createNode pickMatrix -n "joint8_L_rig_ctrl_jaw_R_mm1";
	rename -uid "B8A419C8-45C0-6BBB-F4FC-EBAA459E5B44";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint8_L_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "2F1D9074-4EFE-4FF9-ED03-EAAD5661A1E9";
createNode mue_if -n "mue_if12";
	rename -uid "77A0DD09-4D67-AE5D-4C2E-E6893A4A61FE";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint8_L_rig_ctrl_result_R_mm";
	rename -uid "49525264-4BE8-3B22-3A7E-258714932958";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint8_L_rig_ctrl_result_R_dm";
	rename -uid "A8EC3184-40D1-4419-B757-6AA384873FCF";
createNode multMatrix -n "joint2_R_rig_ctrl_mainTop_mm";
	rename -uid "365E867C-4BA8-1F20-B998-7BBE9ABE37C4";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.0181219881116403 0 0 1;
createNode multMatrix -n "joint2_R_rig_ctrl_mainCorner_mm";
	rename -uid "9173DE71-4D8F-956E-F9B8-8388E5D9CB4D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 8.7480422312135566 2.7913203207160784 0 1;
createNode math_LerpMatrix -n "joint2_R_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "B510C8F5-43C3-437B-E43C-19BCAC227DD5";
createNode multMatrix -n "joint2_R_rig_ctrl_jaw_mm";
	rename -uid "38BCAE45-4911-9418-7F03-6AA4F1895D1D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -4.0181219881116403 10.429129197353685 6.9802130180946751 1;
createNode math_LerpMatrix -n "joint2_R_rig_ctrl_lerpMatJaw_lm";
	rename -uid "1D539255-40CF-B24B-E716-C4B5ECE3E386";
createNode mue_if -n "mue_if13";
	rename -uid "2817E386-4634-14C9-9268-ACA41C8784FE";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint2_R_rig_ctrl_result_mm";
	rename -uid "B8805BC8-4C8E-02E5-F387-528E51BCBDFE";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint2_R_rig_ctrl_result_dm";
	rename -uid "A3C927DD-4C91-5617-C24E-CC9AA79C59E8";
createNode multMatrix -n "joint2_R_rig_ctrl_jaw_R_mm";
	rename -uid "6E8D7F96-4B5E-7D46-27FB-7481BFEC2C77";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -4.0181219881116403 10.429129197353685 6.9802130180946751 1;
createNode pickMatrix -n "joint2_R_rig_ctrl_jaw_R_mm1";
	rename -uid "ADA157B4-4977-9655-FB29-3F84574D1B88";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint2_R_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "82B1BD09-48DE-88A0-B505-28A0635EBCED";
createNode mue_if -n "mue_if14";
	rename -uid "9FF6EAA1-49C2-5A99-51D3-C783EB8784C6";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint2_R_rig_ctrl_result_R_mm";
	rename -uid "FFC75A42-4633-3A42-03C6-AA8B5AB31C0F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint2_R_rig_ctrl_result_R_dm";
	rename -uid "0709E41C-4056-33BE-3140-BEA5BF0BE1FA";
createNode multMatrix -n "joint3_R_rig_ctrl_mainTop_mm";
	rename -uid "DC9FFC8F-479D-3368-D0D7-FE963D15ACE8";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -7.9314556036454951 0 0 1;
createNode multMatrix -n "joint3_R_rig_ctrl_mainCorner_mm";
	rename -uid "008B4B39-42FE-FB0D-475E-F4A395BE3092";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.834708615679701 2.7913203207160784 0 1;
createNode math_LerpMatrix -n "joint3_R_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "9B892882-4574-8843-45F8-089DEF94F0D3";
createNode multMatrix -n "joint3_R_rig_ctrl_jaw_mm";
	rename -uid "89844F22-4E7F-61D6-D675-858C5823807E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -7.9314556036454951 10.429129197353685 6.9802130180946751 1;
createNode math_LerpMatrix -n "joint3_R_rig_ctrl_lerpMatJaw_lm";
	rename -uid "05CE322E-4180-960F-065F-BB885D38B096";
createNode mue_if -n "mue_if15";
	rename -uid "8EC3C8E6-4719-20F8-5A03-65821B93798E";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint3_R_rig_ctrl_result_mm";
	rename -uid "E1DB5BA6-4CEF-615D-E0B3-2F95DB206064";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint3_R_rig_ctrl_result_dm";
	rename -uid "5CCD8885-448B-64AA-1917-DAABE3F64273";
createNode multMatrix -n "joint3_R_rig_ctrl_jaw_R_mm";
	rename -uid "B664C23F-487F-AB96-9ED5-578665B8F31E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -7.9314556036454951 10.429129197353685 6.9802130180946751 1;
createNode pickMatrix -n "joint3_R_rig_ctrl_jaw_R_mm1";
	rename -uid "45D03904-49C7-248A-EC5D-7A97E066390A";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint3_R_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "B2BB79B8-474B-2851-1D97-7BB59A706632";
createNode mue_if -n "mue_if16";
	rename -uid "20D3DDF3-4D1B-B22D-272F-46BE882ADB72";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint3_R_rig_ctrl_result_R_mm";
	rename -uid "2562A890-4F7A-1CB0-457E-6BBA08A2B7EB";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint3_R_rig_ctrl_result_R_dm";
	rename -uid "20414D34-44D4-AC0C-1611-74A326AA3234";
createNode multMatrix -n "joint7_R_rig_ctrl_mainTop_mm";
	rename -uid "B3DF6ECD-4509-FC60-A1BA-F1B69527BCFC";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.0181219881116403 0 0 1;
createNode multMatrix -n "joint7_R_rig_ctrl_mainCorner_mm";
	rename -uid "F5F820EE-44DD-87E0-2CE5-618E0FB5A623";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 8.7480422312135566 -2.7913203207160784 0 1;
createNode math_LerpMatrix -n "joint7_R_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "60A8B807-476C-A212-A7A0-42AAB2985C71";
createNode multMatrix -n "joint7_R_rig_ctrl_jaw_mm";
	rename -uid "DA7862F5-4453-D0D2-279B-A69E1C545D35";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -4.0181219881116403 5.4038647774261364 9.4117956387720572 1;
createNode math_LerpMatrix -n "joint7_R_rig_ctrl_lerpMatJaw_lm";
	rename -uid "98EC6327-49EF-D0D8-37AE-6EAFAE005FC9";
createNode mue_if -n "mue_if17";
	rename -uid "BEAC0DCD-4D9F-647E-B775-EA9838DFB97C";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint7_R_rig_ctrl_result_mm";
	rename -uid "93272252-4EDD-3577-19DB-FA9E84FE0468";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint7_R_rig_ctrl_result_dm";
	rename -uid "2B826FBE-40F5-A980-D385-249447275D26";
createNode multMatrix -n "joint7_R_rig_ctrl_jaw_R_mm";
	rename -uid "453BBF94-4BCC-CDFC-5C2E-5C895FFE7C55";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -4.0181219881116403 5.4038647774261364 9.4117956387720572 1;
createNode pickMatrix -n "joint7_R_rig_ctrl_jaw_R_mm1";
	rename -uid "7C0B4EBB-4D70-018C-F74A-45A3B110C7D1";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint7_R_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "E8C73CDB-4BC0-3101-E96D-D4AD1AAAF390";
createNode mue_if -n "mue_if18";
	rename -uid "9A96DA78-4ECA-1BE6-A98D-F5A6AC84F130";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint7_R_rig_ctrl_result_R_mm";
	rename -uid "6555DB43-4507-1CB3-9EE3-88BFD94A9224";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint7_R_rig_ctrl_result_R_dm";
	rename -uid "064B5D15-44F9-0886-A10E-62B75061E49B";
createNode multMatrix -n "joint8_R_rig_ctrl_mainTop_mm";
	rename -uid "841FA4AB-4DA6-39C4-BF23-A2A9BC921778";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -7.9314556036454951 0 0 1;
createNode multMatrix -n "joint8_R_rig_ctrl_mainCorner_mm";
	rename -uid "7ACEAA23-444F-B930-9402-F0AEF46B044A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.834708615679701 -2.7913203207160784 0 1;
createNode math_LerpMatrix -n "joint8_R_rig_ctrl_lerpMatTopCorner_lm";
	rename -uid "E7B0820B-4A60-9080-F0E7-DFB3F6BA696A";
createNode multMatrix -n "joint8_R_rig_ctrl_jaw_mm";
	rename -uid "6CCF684F-4CFB-8665-705C-999978FECFDC";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -7.9314556036454951 5.4038647774261364 9.4117956387720572 1;
createNode math_LerpMatrix -n "joint8_R_rig_ctrl_lerpMatJaw_lm";
	rename -uid "63C5F086-449F-8F20-780F-14BA63572ACD";
createNode mue_if -n "mue_if19";
	rename -uid "A379FA84-43AB-1BA0-FF69-0D9108A4A45B";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint8_R_rig_ctrl_result_mm";
	rename -uid "9400BFB2-4118-0D95-A11E-AFBAA1AA7825";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint8_R_rig_ctrl_result_dm";
	rename -uid "15229DC4-41A3-74AE-F570-7FA280684836";
createNode multMatrix -n "joint8_R_rig_ctrl_jaw_R_mm";
	rename -uid "010286BE-4069-1B1D-0C48-56901D95FCEE";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 -0.43556137262913452 0
		 0 0.43556137262913452 0.90015903632270688 0 -7.9314556036454951 5.4038647774261364 9.4117956387720572 1;
createNode pickMatrix -n "joint8_R_rig_ctrl_jaw_R_mm1";
	rename -uid "89639FE3-409D-BAF7-FEB1-18A381FAB910";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "joint8_R_rig_ctrl_lerpMatJaw_R_lm";
	rename -uid "E2931B62-4FDB-5FFA-3088-E78AFA1F0E8E";
createNode mue_if -n "mue_if20";
	rename -uid "808516F1-4611-4ED5-A8BE-92952E1A53D1";
	setAttr ".ia" 0.5;
createNode multMatrix -n "joint8_R_rig_ctrl_result_R_mm";
	rename -uid "C6E2FB6D-4271-5084-B0E2-C1B0B9805326";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "joint8_R_rig_ctrl_result_R_dm";
	rename -uid "261E28FF-426F-640B-2F1C-C198983004F8";
createNode multMatrix -n "joint1_rig_ctrl_constrainS_mm";
	rename -uid "99E18065-4644-F357-566F-51802F775D10";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint1_rig_ctrl_constrainS_dm";
	rename -uid "7D54629C-4985-8283-9791-FDB213E3990D";
createNode multiplyDivide -n "joint1_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "A7C0E40B-4B9D-3105-2B4B-909F89DA01F2";
createNode multiplyDivide -n "joint1_rig_ctrl_multiplyScaleJawTweakMain_md";
	rename -uid "8C964D21-486C-C49E-23E9-0E9B01BA2A57";
createNode multiplyDivide -n "joint1_rig_ctrl_constrainS_md";
	rename -uid "C0D4B486-44A2-CE14-DC96-BDBB148BF85C";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint6_rig_ctrl_constrainS_mm";
	rename -uid "A307DFD2-4DEE-17FF-C81D-DFB5D188BC41";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint6_rig_ctrl_constrainS_dm";
	rename -uid "2EC7DF98-4F50-B5B1-6F71-A9BE104BE802";
createNode multiplyDivide -n "joint6_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "44FC100F-4603-1F3B-6085-08A2D717662B";
createNode multiplyDivide -n "joint6_rig_ctrl_multiplyScaleJawTweakMain_md";
	rename -uid "179C4D6F-46BE-5953-9FF6-939D73C911F3";
createNode multiplyDivide -n "joint6_rig_ctrl_constrainS_md";
	rename -uid "470628A2-4812-250E-FD8D-7CBF41898412";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint1_rig_ctrl_constrainR_mm";
	rename -uid "A1B470BE-4F6D-659C-2FC2-81A3BAB5A29D";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint1_rig_ctrl_constrainR_dm";
	rename -uid "B2C715C4-4207-623B-3AF1-6299727F222E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint6_rig_ctrl_constrainR_mm";
	rename -uid "CBB9FCC5-4E32-922E-99B5-148160BAC92C";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint6_rig_ctrl_constrainR_dm";
	rename -uid "C736A4F5-4834-FD6C-A558-CA91FD0BD085";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint1_rig_ctrl_constrainT_mm";
	rename -uid "FFB37247-4302-0BF7-E5FE-878418759411";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint1_rig_ctrl_constrainT_dm";
	rename -uid "EFF4C3B1-4162-244C-0FD2-388738BF46D7";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint6_rig_ctrl_constrainT_mm";
	rename -uid "B68F8B70-4690-02D0-DDC5-F796FF376574";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint6_rig_ctrl_constrainT_dm";
	rename -uid "A60193E9-4204-57AD-E55A-27881CF388DB";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint2_L_rig_ctrl_constrainS_mm";
	rename -uid "6F66FA8F-412E-9139-1472-ECAABF7FBF68";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint2_L_rig_ctrl_constrainS_dm";
	rename -uid "6D701807-4966-4555-8AB2-F2A85C100828";
createNode multiplyDivide -n "joint2_L_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "9F886BD3-4B21-02CB-7B4C-16BEDD38782B";
createNode math_LerpVector -n "joint2_L_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "8C859869-4A31-9779-2EC8-83B4A59B62E7";
createNode multiplyDivide -n "joint2_L_rig_ctrl_constrainS_md";
	rename -uid "4F1E8DCB-4526-B97E-53BC-1C959129E657";
createNode multiplyDivide -n "joint2_L_rig_ctrl_constrainS_md1";
	rename -uid "7E4C9D72-42BC-815F-CB31-CB8E118EE40C";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint3_L_rig_ctrl_constrainS_mm";
	rename -uid "FA5437B7-4799-5FF6-F4EF-4292B7373220";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint3_L_rig_ctrl_constrainS_dm";
	rename -uid "CCA89018-4EA0-93E4-49D0-7E8F974056B5";
createNode multiplyDivide -n "joint3_L_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "F4FCF7E9-426D-BE58-9AFE-64AC720031A0";
createNode math_LerpVector -n "joint3_L_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "137CD0FD-4A5E-8C1E-B27E-189E9C5CCEAE";
createNode multiplyDivide -n "joint3_L_rig_ctrl_constrainS_md";
	rename -uid "FD3992CF-47CA-27F0-AF8A-C39668E86470";
createNode multiplyDivide -n "joint3_L_rig_ctrl_constrainS_md1";
	rename -uid "170CEDEF-470E-0644-4BE1-61895009D318";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint7_L_rig_ctrl_constrainS_mm";
	rename -uid "7C9EBC23-4014-D7E1-1B4A-A58A40093390";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint7_L_rig_ctrl_constrainS_dm";
	rename -uid "E43DD104-43AA-9E6A-54D9-E9A14878A8E1";
createNode multiplyDivide -n "joint7_L_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "E304C3BD-4ABE-6A18-A0E9-56A36082DFA3";
createNode math_LerpVector -n "joint7_L_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "BA55A0FC-4B80-BC4A-431A-1E8AF7EA691A";
createNode multiplyDivide -n "joint7_L_rig_ctrl_constrainS_md";
	rename -uid "6E5C7FFA-402E-2643-775E-6E9D0F7DC019";
createNode multiplyDivide -n "joint7_L_rig_ctrl_constrainS_md1";
	rename -uid "4939C254-4F9B-1CED-3B7B-18B19BAE7D73";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint8_L_rig_ctrl_constrainS_mm";
	rename -uid "D224F20C-4B73-D950-511B-B58EBD615148";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint8_L_rig_ctrl_constrainS_dm";
	rename -uid "A353D7F5-450B-B7C4-AB4B-B8AFA09016B2";
createNode multiplyDivide -n "joint8_L_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "CC96E4D1-4588-7121-BDB9-FEBBA58082B7";
createNode math_LerpVector -n "joint8_L_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "7BB68BED-469F-3C91-606B-F795A4E4A163";
createNode multiplyDivide -n "joint8_L_rig_ctrl_constrainS_md";
	rename -uid "66FB9C91-48BB-0569-5481-54956DD099CD";
createNode multiplyDivide -n "joint8_L_rig_ctrl_constrainS_md1";
	rename -uid "74300A73-4322-FD35-EA5D-6A8F57844ED6";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint2_R_rig_ctrl_constrainS_mm";
	rename -uid "E85FC99E-4408-9D51-0A3D-3D9F2BF674C9";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint2_R_rig_ctrl_constrainS_dm";
	rename -uid "CDAE1716-4CFF-61BE-30B3-578A45F5E69B";
createNode multiplyDivide -n "joint2_R_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "7219B6E4-4BA6-0194-2E44-76A6E937D519";
createNode math_LerpVector -n "joint2_R_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "4BAC37EF-4450-B718-467A-33987D5FBFC9";
createNode multiplyDivide -n "joint2_R_rig_ctrl_constrainS_md";
	rename -uid "4D0A78F3-4AAB-AE44-C389-829D90E9BE76";
createNode multiplyDivide -n "joint2_R_rig_ctrl_constrainS_md1";
	rename -uid "204F261D-44FD-4025-E0C7-D5BD73812F92";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint3_R_rig_ctrl_constrainS_mm";
	rename -uid "8950F2CE-4789-CA30-CFE5-91A574502933";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint3_R_rig_ctrl_constrainS_dm";
	rename -uid "0EF460E8-4FCF-D742-8A45-DAAED452E1D0";
createNode multiplyDivide -n "joint3_R_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "78CD80AF-4604-0779-E14D-1BBB6B892F93";
createNode math_LerpVector -n "joint3_R_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "E4C973C0-4A56-0D18-D576-4CA3874F7C34";
createNode multiplyDivide -n "joint3_R_rig_ctrl_constrainS_md";
	rename -uid "81D5FAB5-462E-8933-2099-05A671FF3814";
createNode multiplyDivide -n "joint3_R_rig_ctrl_constrainS_md1";
	rename -uid "25055919-4558-589A-FD48-FD8EBFC4B345";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint7_R_rig_ctrl_constrainS_mm";
	rename -uid "8BC35FEE-4B22-9E8D-1F65-8F8B167362CF";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint7_R_rig_ctrl_constrainS_dm";
	rename -uid "88CC2CE0-488C-C24E-F75D-ACBB67C6C542";
createNode multiplyDivide -n "joint7_R_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "37D1569C-4A02-0D14-4727-4882FE248A2C";
createNode math_LerpVector -n "joint7_R_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "9C29B723-4B86-98BF-B5C4-E4891D785847";
createNode multiplyDivide -n "joint7_R_rig_ctrl_constrainS_md";
	rename -uid "8BD03B94-4940-1B5F-05CE-EEB6CAD5B613";
createNode multiplyDivide -n "joint7_R_rig_ctrl_constrainS_md1";
	rename -uid "D7F7CD55-4D11-2E45-7938-24A62000A12D";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint8_R_rig_ctrl_constrainS_mm";
	rename -uid "5450D128-453F-5CED-8ECD-97B21B2126E4";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 0.90015903632270688 0.43556137262913452 0
		 0 -0.43556137262913452 0.90015903632270688 0 0 0 0 1;
createNode decomposeMatrix -n "joint8_R_rig_ctrl_constrainS_dm";
	rename -uid "687C2B8C-41E5-406F-541A-36A598C26BE7";
createNode multiplyDivide -n "joint8_R_rig_ctrl_multiplyScaleJawTweak_md";
	rename -uid "DA21CB0D-47FB-D041-E93A-9183F062107C";
createNode math_LerpVector -n "joint8_R_rig_ctrl_lerpScaleTopCorner_lv";
	rename -uid "25A9232F-4A03-0D78-BDA4-A78A9513E192";
createNode multiplyDivide -n "joint8_R_rig_ctrl_constrainS_md";
	rename -uid "8E7812B5-4410-5071-AA4E-A1ACCED4FA47";
createNode multiplyDivide -n "joint8_R_rig_ctrl_constrainS_md1";
	rename -uid "B07AFCC8-4BC6-AC6D-788C-0C8987544645";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint2_L_rig_ctrl_constrainR_mm";
	rename -uid "7312F6ED-40AF-2D93-3069-40924050B95B";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint2_L_rig_ctrl_constrainR_dm";
	rename -uid "E619631A-4A55-A78A-3F5F-E8B22D0BCE54";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint3_L_rig_ctrl_constrainR_mm";
	rename -uid "58050CC7-42E8-98D7-18DA-F0B1B5C7FF9F";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint3_L_rig_ctrl_constrainR_dm";
	rename -uid "DE2DC2D9-4401-3941-FBAC-229D4676671F";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint7_L_rig_ctrl_constrainR_mm";
	rename -uid "A38B9B0C-44AF-414D-FA60-5FB566C0E8A6";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint7_L_rig_ctrl_constrainR_dm";
	rename -uid "9B5FC779-49C3-C696-E67F-5CA7DFDA10CA";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint8_L_rig_ctrl_constrainR_mm";
	rename -uid "4B729B84-4ECC-AB05-8B5E-CC839170123D";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint8_L_rig_ctrl_constrainR_dm";
	rename -uid "47A59D4E-432D-CDC6-862D-47AC8627149F";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint2_R_rig_ctrl_constrainR_mm";
	rename -uid "F3C349CA-49FC-2F1B-E2CE-26B513DCB034";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint2_R_rig_ctrl_constrainR_dm";
	rename -uid "3B44625E-4855-EF73-2548-E18CEDD7E237";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint3_R_rig_ctrl_constrainR_mm";
	rename -uid "778738A2-4831-4073-30F4-61BF3196A6A9";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint3_R_rig_ctrl_constrainR_dm";
	rename -uid "F7ECD296-4EF5-9DF2-DC0A-FABC72A41865";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint7_R_rig_ctrl_constrainR_mm";
	rename -uid "923C56BB-4FA7-EB3E-6730-35B164820F98";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint7_R_rig_ctrl_constrainR_dm";
	rename -uid "F9889941-48EB-10A3-E97F-698C6A49A99D";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint8_R_rig_ctrl_constrainR_mm";
	rename -uid "54CDDF51-491B-1726-62A4-A7AD689A5C94";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "joint8_R_rig_ctrl_constrainR_dm";
	rename -uid "D0F3EC12-46EB-2580-BCBC-A58427E3CC93";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint2_L_rig_ctrl_constrainT_mm";
	rename -uid "49713A43-4C52-8C67-3F6C-048E161B0277";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint2_L_rig_ctrl_constrainT_dm";
	rename -uid "BB756946-4EBF-C0FA-73E0-BA86096672C9";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint3_L_rig_ctrl_constrainT_mm";
	rename -uid "1A2DE4AD-4459-34D0-C495-1692DBD2669D";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint3_L_rig_ctrl_constrainT_dm";
	rename -uid "23F8FF1C-44D4-DC94-D4D2-94892EAA0C18";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint7_L_rig_ctrl_constrainT_mm";
	rename -uid "A57C5359-4715-FA78-3115-BDA67A76792B";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint7_L_rig_ctrl_constrainT_dm";
	rename -uid "6DD4A10D-4C4D-2B84-4699-5C871F9EDAAC";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint8_L_rig_ctrl_constrainT_mm";
	rename -uid "72D738FE-4ACA-AE6A-A880-188D4384D35C";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint8_L_rig_ctrl_constrainT_dm";
	rename -uid "71255845-4E22-5173-8BCB-43B12CBC11D5";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint2_R_rig_ctrl_constrainT_mm";
	rename -uid "D24CFAC1-4F54-D0F0-2E48-47A27F96387A";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint2_R_rig_ctrl_constrainT_dm";
	rename -uid "902FC124-4DCD-6826-D7EC-10B578A94802";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint3_R_rig_ctrl_constrainT_mm";
	rename -uid "69717CD9-4EFF-838C-E09B-2BA36FEEEB2F";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint3_R_rig_ctrl_constrainT_dm";
	rename -uid "FC41FA7D-4027-0A10-0137-EB8823B6B905";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint7_R_rig_ctrl_constrainT_mm";
	rename -uid "1B80F621-421F-AE16-3C61-3BBE8AD8B9DA";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint7_R_rig_ctrl_constrainT_dm";
	rename -uid "BC3BC04C-4BB5-BB44-BE21-C8A4AF69AD67";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "joint8_R_rig_ctrl_constrainT_mm";
	rename -uid "E292FA78-4FAF-E7D2-0CEA-16BF37F60C3B";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "joint8_R_rig_ctrl_constrainT_dm";
	rename -uid "F4F585F9-4744-2BAC-6D5A-1B90870D5631";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "12F12A74-463E-B848-8D33-3A8AF970D2C9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "jaw_rig_ctrl_constrainR_mm";
	rename -uid "221802E9-452C-33C3-25E0-B48A5374FBBD";
	setAttr -s 4 ".i";
	setAttr ".i[3]" -type "matrix" 1 0 0 0 0 0.90015903632270666 -0.43556137262913447 0
		 0 0.43556137262913447 0.90015903632270677 0 0 0 0 1;
createNode decomposeMatrix -n "jaw_rig_ctrl_constrainR_dm";
	rename -uid "1566A5A4-4D50-A2A5-D27A-2BAC5AC48907";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "jaw_rig_ctrl_constrainT_mm";
	rename -uid "CF7DE948-4DE8-2AE7-8C7C-19A100099B2C";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "jaw_rig_ctrl_constrainT_dm";
	rename -uid "EBAB713D-4EA4-DDFB-F326-C6BC4BD7AF95";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "8F47D45A-4E38-C26F-BEC2-718EA06B31B4";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 427.38093539835984 -1320.5399559826697 ;
	setAttr ".tgi[0].vh" -type "double2" 1349.9999463558217 -613.98377667007367 ;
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
connectAttr "head.s" "joint1.is";
connectAttr "head.s" "joint2_L.is";
connectAttr "head.s" "joint3_L.is";
connectAttr "head.s" "joint2_R.is";
connectAttr "head.s" "joint3_R.is";
connectAttr "head.s" "joint6.is";
connectAttr "head.s" "joint7_L.is";
connectAttr "head.s" "joint8_L.is";
connectAttr "head.s" "joint7_R.is";
connectAttr "head.s" "joint8_R.is";
connectAttr "head.s" "jaw.is";
connectAttr "jaw.s" "joint12.is";
connectAttr "decomposeMatrix1.otx" "root_rig.tx";
connectAttr "decomposeMatrix1.oty" "root_rig.ty";
connectAttr "decomposeMatrix1.otz" "root_rig.tz";
connectAttr "decomposeMatrix1.orx" "root_rig.rx";
connectAttr "decomposeMatrix1.ory" "root_rig.ry";
connectAttr "decomposeMatrix1.orz" "root_rig.rz";
connectAttr "multiplyDivide2.ox" "root_rig.sx";
connectAttr "multiplyDivide2.oy" "root_rig.sy";
connectAttr "multiplyDivide2.oz" "root_rig.sz";
connectAttr "head_rig.s" "joint1_rig.is";
connectAttr "joint1_rig_ctrl_constrainS_md.ox" "joint1_rig.sx";
connectAttr "joint1_rig_ctrl_constrainS_md.oy" "joint1_rig.sy";
connectAttr "joint1_rig_ctrl_constrainS_md.oz" "joint1_rig.sz";
connectAttr "joint1_rig_ctrl_constrainR_dm.orx" "joint1_rig.rx";
connectAttr "joint1_rig_ctrl_constrainR_dm.ory" "joint1_rig.ry";
connectAttr "joint1_rig_ctrl_constrainR_dm.orz" "joint1_rig.rz";
connectAttr "joint1_rig_ctrl_constrainT_dm.otx" "joint1_rig.tx";
connectAttr "joint1_rig_ctrl_constrainT_dm.oty" "joint1_rig.ty";
connectAttr "joint1_rig_ctrl_constrainT_dm.otz" "joint1_rig.tz";
connectAttr "head_rig.s" "joint2_L_rig.is";
connectAttr "joint2_L_rig_ctrl_constrainS_md1.ox" "joint2_L_rig.sx";
connectAttr "joint2_L_rig_ctrl_constrainS_md1.oy" "joint2_L_rig.sy";
connectAttr "joint2_L_rig_ctrl_constrainS_md1.oz" "joint2_L_rig.sz";
connectAttr "joint2_L_rig_ctrl_constrainR_dm.orx" "joint2_L_rig.rx";
connectAttr "joint2_L_rig_ctrl_constrainR_dm.ory" "joint2_L_rig.ry";
connectAttr "joint2_L_rig_ctrl_constrainR_dm.orz" "joint2_L_rig.rz";
connectAttr "joint2_L_rig_ctrl_constrainT_dm.otx" "joint2_L_rig.tx";
connectAttr "joint2_L_rig_ctrl_constrainT_dm.oty" "joint2_L_rig.ty";
connectAttr "joint2_L_rig_ctrl_constrainT_dm.otz" "joint2_L_rig.tz";
connectAttr "head_rig.s" "joint3_L_rig.is";
connectAttr "joint3_L_rig_ctrl_constrainS_md1.ox" "joint3_L_rig.sx";
connectAttr "joint3_L_rig_ctrl_constrainS_md1.oy" "joint3_L_rig.sy";
connectAttr "joint3_L_rig_ctrl_constrainS_md1.oz" "joint3_L_rig.sz";
connectAttr "joint3_L_rig_ctrl_constrainR_dm.orx" "joint3_L_rig.rx";
connectAttr "joint3_L_rig_ctrl_constrainR_dm.ory" "joint3_L_rig.ry";
connectAttr "joint3_L_rig_ctrl_constrainR_dm.orz" "joint3_L_rig.rz";
connectAttr "joint3_L_rig_ctrl_constrainT_dm.otx" "joint3_L_rig.tx";
connectAttr "joint3_L_rig_ctrl_constrainT_dm.oty" "joint3_L_rig.ty";
connectAttr "joint3_L_rig_ctrl_constrainT_dm.otz" "joint3_L_rig.tz";
connectAttr "head_rig.s" "joint6_rig.is";
connectAttr "joint6_rig_ctrl_constrainS_md.ox" "joint6_rig.sx";
connectAttr "joint6_rig_ctrl_constrainS_md.oy" "joint6_rig.sy";
connectAttr "joint6_rig_ctrl_constrainS_md.oz" "joint6_rig.sz";
connectAttr "joint6_rig_ctrl_constrainR_dm.orx" "joint6_rig.rx";
connectAttr "joint6_rig_ctrl_constrainR_dm.ory" "joint6_rig.ry";
connectAttr "joint6_rig_ctrl_constrainR_dm.orz" "joint6_rig.rz";
connectAttr "joint6_rig_ctrl_constrainT_dm.otx" "joint6_rig.tx";
connectAttr "joint6_rig_ctrl_constrainT_dm.oty" "joint6_rig.ty";
connectAttr "joint6_rig_ctrl_constrainT_dm.otz" "joint6_rig.tz";
connectAttr "head_rig.s" "joint7_L_rig.is";
connectAttr "joint7_L_rig_ctrl_constrainS_md1.ox" "joint7_L_rig.sx";
connectAttr "joint7_L_rig_ctrl_constrainS_md1.oy" "joint7_L_rig.sy";
connectAttr "joint7_L_rig_ctrl_constrainS_md1.oz" "joint7_L_rig.sz";
connectAttr "joint7_L_rig_ctrl_constrainR_dm.orx" "joint7_L_rig.rx";
connectAttr "joint7_L_rig_ctrl_constrainR_dm.ory" "joint7_L_rig.ry";
connectAttr "joint7_L_rig_ctrl_constrainR_dm.orz" "joint7_L_rig.rz";
connectAttr "joint7_L_rig_ctrl_constrainT_dm.otx" "joint7_L_rig.tx";
connectAttr "joint7_L_rig_ctrl_constrainT_dm.oty" "joint7_L_rig.ty";
connectAttr "joint7_L_rig_ctrl_constrainT_dm.otz" "joint7_L_rig.tz";
connectAttr "head_rig.s" "joint8_L_rig.is";
connectAttr "joint8_L_rig_ctrl_constrainS_md1.ox" "joint8_L_rig.sx";
connectAttr "joint8_L_rig_ctrl_constrainS_md1.oy" "joint8_L_rig.sy";
connectAttr "joint8_L_rig_ctrl_constrainS_md1.oz" "joint8_L_rig.sz";
connectAttr "joint8_L_rig_ctrl_constrainR_dm.orx" "joint8_L_rig.rx";
connectAttr "joint8_L_rig_ctrl_constrainR_dm.ory" "joint8_L_rig.ry";
connectAttr "joint8_L_rig_ctrl_constrainR_dm.orz" "joint8_L_rig.rz";
connectAttr "joint8_L_rig_ctrl_constrainT_dm.otx" "joint8_L_rig.tx";
connectAttr "joint8_L_rig_ctrl_constrainT_dm.oty" "joint8_L_rig.ty";
connectAttr "joint8_L_rig_ctrl_constrainT_dm.otz" "joint8_L_rig.tz";
connectAttr "head_rig.s" "joint2_R_rig.is";
connectAttr "joint2_R_rig_ctrl_constrainS_md1.ox" "joint2_R_rig.sx";
connectAttr "joint2_R_rig_ctrl_constrainS_md1.oy" "joint2_R_rig.sy";
connectAttr "joint2_R_rig_ctrl_constrainS_md1.oz" "joint2_R_rig.sz";
connectAttr "joint2_R_rig_ctrl_constrainR_dm.orx" "joint2_R_rig.rx";
connectAttr "joint2_R_rig_ctrl_constrainR_dm.ory" "joint2_R_rig.ry";
connectAttr "joint2_R_rig_ctrl_constrainR_dm.orz" "joint2_R_rig.rz";
connectAttr "joint2_R_rig_ctrl_constrainT_dm.otx" "joint2_R_rig.tx";
connectAttr "joint2_R_rig_ctrl_constrainT_dm.oty" "joint2_R_rig.ty";
connectAttr "joint2_R_rig_ctrl_constrainT_dm.otz" "joint2_R_rig.tz";
connectAttr "head_rig.s" "joint3_R_rig.is";
connectAttr "joint3_R_rig_ctrl_constrainS_md1.ox" "joint3_R_rig.sx";
connectAttr "joint3_R_rig_ctrl_constrainS_md1.oy" "joint3_R_rig.sy";
connectAttr "joint3_R_rig_ctrl_constrainS_md1.oz" "joint3_R_rig.sz";
connectAttr "joint3_R_rig_ctrl_constrainR_dm.orx" "joint3_R_rig.rx";
connectAttr "joint3_R_rig_ctrl_constrainR_dm.ory" "joint3_R_rig.ry";
connectAttr "joint3_R_rig_ctrl_constrainR_dm.orz" "joint3_R_rig.rz";
connectAttr "joint3_R_rig_ctrl_constrainT_dm.otx" "joint3_R_rig.tx";
connectAttr "joint3_R_rig_ctrl_constrainT_dm.oty" "joint3_R_rig.ty";
connectAttr "joint3_R_rig_ctrl_constrainT_dm.otz" "joint3_R_rig.tz";
connectAttr "head_rig.s" "joint7_R_rig.is";
connectAttr "joint7_R_rig_ctrl_constrainS_md1.ox" "joint7_R_rig.sx";
connectAttr "joint7_R_rig_ctrl_constrainS_md1.oy" "joint7_R_rig.sy";
connectAttr "joint7_R_rig_ctrl_constrainS_md1.oz" "joint7_R_rig.sz";
connectAttr "joint7_R_rig_ctrl_constrainR_dm.orx" "joint7_R_rig.rx";
connectAttr "joint7_R_rig_ctrl_constrainR_dm.ory" "joint7_R_rig.ry";
connectAttr "joint7_R_rig_ctrl_constrainR_dm.orz" "joint7_R_rig.rz";
connectAttr "joint7_R_rig_ctrl_constrainT_dm.otx" "joint7_R_rig.tx";
connectAttr "joint7_R_rig_ctrl_constrainT_dm.oty" "joint7_R_rig.ty";
connectAttr "joint7_R_rig_ctrl_constrainT_dm.otz" "joint7_R_rig.tz";
connectAttr "head_rig.s" "joint8_R_rig.is";
connectAttr "joint8_R_rig_ctrl_constrainS_md1.ox" "joint8_R_rig.sx";
connectAttr "joint8_R_rig_ctrl_constrainS_md1.oy" "joint8_R_rig.sy";
connectAttr "joint8_R_rig_ctrl_constrainS_md1.oz" "joint8_R_rig.sz";
connectAttr "joint8_R_rig_ctrl_constrainR_dm.orx" "joint8_R_rig.rx";
connectAttr "joint8_R_rig_ctrl_constrainR_dm.ory" "joint8_R_rig.ry";
connectAttr "joint8_R_rig_ctrl_constrainR_dm.orz" "joint8_R_rig.rz";
connectAttr "joint8_R_rig_ctrl_constrainT_dm.otx" "joint8_R_rig.tx";
connectAttr "joint8_R_rig_ctrl_constrainT_dm.oty" "joint8_R_rig.ty";
connectAttr "joint8_R_rig_ctrl_constrainT_dm.otz" "joint8_R_rig.tz";
connectAttr "head_rig.s" "jaw_rig.is";
connectAttr "multiplyDivide3.ox" "jaw_rig.sx";
connectAttr "multiplyDivide3.oy" "jaw_rig.sy";
connectAttr "multiplyDivide3.oz" "jaw_rig.sz";
connectAttr "jaw_rig_ctrl_constrainR_dm.orx" "jaw_rig.rx";
connectAttr "jaw_rig_ctrl_constrainR_dm.ory" "jaw_rig.ry";
connectAttr "jaw_rig_ctrl_constrainR_dm.orz" "jaw_rig.rz";
connectAttr "jaw_rig_ctrl_constrainT_dm.otx" "jaw_rig.tx";
connectAttr "jaw_rig_ctrl_constrainT_dm.oty" "jaw_rig.ty";
connectAttr "jaw_rig_ctrl_constrainT_dm.otz" "jaw_rig.tz";
connectAttr "head_rig.s" "mouth_root_ctrl_offset.is";
connectAttr "mouth_root_ctrl_offset.s" "mouth_root_ctrl_dst.is";
connectAttr "mouth_root_ctrl_matrixSum.o" "mouth_root_ctrl.matrixSum";
connectAttr "jaw_rig_ctrl_offset.s" "jaw_rig_ctrl_dst.is";
connectAttr "jaw_rig_ctrl_matrixSum.o" "jaw_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "jaw_rig_ctrl.v";
connectAttr "transform3_main_ctrl_offset.s" "transform3_main_ctrl_dst.is";
connectAttr "transform3_main_ctrl_matrixSum.o" "transform3_main_ctrl.matrixSum";
connectAttr "reverse1.ox" "transform3_main_ctrl.v";
connectAttr "transform4_main_ctrl_offset.s" "transform4_main_ctrl_dst.is";
connectAttr "transform4_main_ctrl_matrixSum.o" "transform4_main_ctrl.matrixSum";
connectAttr "reverse1.ox" "transform4_main_ctrl.v";
connectAttr "joint1_rig_main_ctrl_offset.s" "joint1_rig_main_ctrl_dst.is";
connectAttr "joint1_rig_main_ctrl_matrixSum.o" "joint1_rig_main_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint1_rig_main_ctrl.v";
connectAttr "joint6_rig_main_ctrl_offset.s" "joint6_rig_main_ctrl_dst.is";
connectAttr "joint6_rig_main_ctrl_matrixSum.o" "joint6_rig_main_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint6_rig_main_ctrl.v";
connectAttr "joint1_rig_ctrl_offset.s" "joint1_rig_ctrl_dst.is";
connectAttr "joint1_rig_ctrl_result_dm.otx" "joint1_rig_ctrl_dst.tx";
connectAttr "joint1_rig_ctrl_result_dm.oty" "joint1_rig_ctrl_dst.ty";
connectAttr "joint1_rig_ctrl_result_dm.otz" "joint1_rig_ctrl_dst.tz";
connectAttr "joint1_rig_ctrl_result_R_dm.orx" "joint1_rig_ctrl_dst.rx";
connectAttr "joint1_rig_ctrl_result_R_dm.ory" "joint1_rig_ctrl_dst.ry";
connectAttr "joint1_rig_ctrl_result_R_dm.orz" "joint1_rig_ctrl_dst.rz";
connectAttr "joint1_rig_ctrl_matrixSum.o" "joint1_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint1_rig_ctrl.v";
connectAttr "joint6_rig_ctrl_offset.s" "joint6_rig_ctrl_dst.is";
connectAttr "joint6_rig_ctrl_result_dm.otx" "joint6_rig_ctrl_dst.tx";
connectAttr "joint6_rig_ctrl_result_dm.oty" "joint6_rig_ctrl_dst.ty";
connectAttr "joint6_rig_ctrl_result_dm.otz" "joint6_rig_ctrl_dst.tz";
connectAttr "joint6_rig_ctrl_result_R_dm.orx" "joint6_rig_ctrl_dst.rx";
connectAttr "joint6_rig_ctrl_result_R_dm.ory" "joint6_rig_ctrl_dst.ry";
connectAttr "joint6_rig_ctrl_result_R_dm.orz" "joint6_rig_ctrl_dst.rz";
connectAttr "joint6_rig_ctrl_matrixSum.o" "joint6_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint6_rig_ctrl.v";
connectAttr "joint2_L_rig_ctrl_offset.s" "joint2_L_rig_ctrl_dst.is";
connectAttr "joint2_L_rig_ctrl_result_dm.otx" "joint2_L_rig_ctrl_dst.tx";
connectAttr "joint2_L_rig_ctrl_result_dm.oty" "joint2_L_rig_ctrl_dst.ty";
connectAttr "joint2_L_rig_ctrl_result_dm.otz" "joint2_L_rig_ctrl_dst.tz";
connectAttr "joint2_L_rig_ctrl_result_R_dm.orx" "joint2_L_rig_ctrl_dst.rx";
connectAttr "joint2_L_rig_ctrl_result_R_dm.ory" "joint2_L_rig_ctrl_dst.ry";
connectAttr "joint2_L_rig_ctrl_result_R_dm.orz" "joint2_L_rig_ctrl_dst.rz";
connectAttr "joint2_L_rig_ctrl_matrixSum.o" "joint2_L_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint2_L_rig_ctrl.v";
connectAttr "joint3_L_rig_ctrl_offset.s" "joint3_L_rig_ctrl_dst.is";
connectAttr "joint3_L_rig_ctrl_result_dm.otx" "joint3_L_rig_ctrl_dst.tx";
connectAttr "joint3_L_rig_ctrl_result_dm.oty" "joint3_L_rig_ctrl_dst.ty";
connectAttr "joint3_L_rig_ctrl_result_dm.otz" "joint3_L_rig_ctrl_dst.tz";
connectAttr "joint3_L_rig_ctrl_result_R_dm.orx" "joint3_L_rig_ctrl_dst.rx";
connectAttr "joint3_L_rig_ctrl_result_R_dm.ory" "joint3_L_rig_ctrl_dst.ry";
connectAttr "joint3_L_rig_ctrl_result_R_dm.orz" "joint3_L_rig_ctrl_dst.rz";
connectAttr "joint3_L_rig_ctrl_matrixSum.o" "joint3_L_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint3_L_rig_ctrl.v";
connectAttr "joint7_L_rig_ctrl_offset.s" "joint7_L_rig_ctrl_dst.is";
connectAttr "joint7_L_rig_ctrl_result_dm.otx" "joint7_L_rig_ctrl_dst.tx";
connectAttr "joint7_L_rig_ctrl_result_dm.oty" "joint7_L_rig_ctrl_dst.ty";
connectAttr "joint7_L_rig_ctrl_result_dm.otz" "joint7_L_rig_ctrl_dst.tz";
connectAttr "joint7_L_rig_ctrl_result_R_dm.orx" "joint7_L_rig_ctrl_dst.rx";
connectAttr "joint7_L_rig_ctrl_result_R_dm.ory" "joint7_L_rig_ctrl_dst.ry";
connectAttr "joint7_L_rig_ctrl_result_R_dm.orz" "joint7_L_rig_ctrl_dst.rz";
connectAttr "joint7_L_rig_ctrl_matrixSum.o" "joint7_L_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint7_L_rig_ctrl.v";
connectAttr "joint8_L_rig_ctrl_offset.s" "joint8_L_rig_ctrl_dst.is";
connectAttr "joint8_L_rig_ctrl_result_dm.otx" "joint8_L_rig_ctrl_dst.tx";
connectAttr "joint8_L_rig_ctrl_result_dm.oty" "joint8_L_rig_ctrl_dst.ty";
connectAttr "joint8_L_rig_ctrl_result_dm.otz" "joint8_L_rig_ctrl_dst.tz";
connectAttr "joint8_L_rig_ctrl_result_R_dm.orx" "joint8_L_rig_ctrl_dst.rx";
connectAttr "joint8_L_rig_ctrl_result_R_dm.ory" "joint8_L_rig_ctrl_dst.ry";
connectAttr "joint8_L_rig_ctrl_result_R_dm.orz" "joint8_L_rig_ctrl_dst.rz";
connectAttr "joint8_L_rig_ctrl_matrixSum.o" "joint8_L_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint8_L_rig_ctrl.v";
connectAttr "joint2_R_rig_ctrl_offset.s" "joint2_R_rig_ctrl_dst.is";
connectAttr "joint2_R_rig_ctrl_result_dm.otx" "joint2_R_rig_ctrl_dst.tx";
connectAttr "joint2_R_rig_ctrl_result_dm.oty" "joint2_R_rig_ctrl_dst.ty";
connectAttr "joint2_R_rig_ctrl_result_dm.otz" "joint2_R_rig_ctrl_dst.tz";
connectAttr "joint2_R_rig_ctrl_result_R_dm.orx" "joint2_R_rig_ctrl_dst.rx";
connectAttr "joint2_R_rig_ctrl_result_R_dm.ory" "joint2_R_rig_ctrl_dst.ry";
connectAttr "joint2_R_rig_ctrl_result_R_dm.orz" "joint2_R_rig_ctrl_dst.rz";
connectAttr "joint2_R_rig_ctrl_matrixSum.o" "joint2_R_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint2_R_rig_ctrl.v";
connectAttr "joint3_R_rig_ctrl_offset.s" "joint3_R_rig_ctrl_dst.is";
connectAttr "joint3_R_rig_ctrl_result_dm.otx" "joint3_R_rig_ctrl_dst.tx";
connectAttr "joint3_R_rig_ctrl_result_dm.oty" "joint3_R_rig_ctrl_dst.ty";
connectAttr "joint3_R_rig_ctrl_result_dm.otz" "joint3_R_rig_ctrl_dst.tz";
connectAttr "joint3_R_rig_ctrl_result_R_dm.orx" "joint3_R_rig_ctrl_dst.rx";
connectAttr "joint3_R_rig_ctrl_result_R_dm.ory" "joint3_R_rig_ctrl_dst.ry";
connectAttr "joint3_R_rig_ctrl_result_R_dm.orz" "joint3_R_rig_ctrl_dst.rz";
connectAttr "joint3_R_rig_ctrl_matrixSum.o" "joint3_R_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint3_R_rig_ctrl.v";
connectAttr "joint7_R_rig_ctrl_offset.s" "joint7_R_rig_ctrl_dst.is";
connectAttr "joint7_R_rig_ctrl_result_dm.otx" "joint7_R_rig_ctrl_dst.tx";
connectAttr "joint7_R_rig_ctrl_result_dm.oty" "joint7_R_rig_ctrl_dst.ty";
connectAttr "joint7_R_rig_ctrl_result_dm.otz" "joint7_R_rig_ctrl_dst.tz";
connectAttr "joint7_R_rig_ctrl_result_R_dm.orx" "joint7_R_rig_ctrl_dst.rx";
connectAttr "joint7_R_rig_ctrl_result_R_dm.ory" "joint7_R_rig_ctrl_dst.ry";
connectAttr "joint7_R_rig_ctrl_result_R_dm.orz" "joint7_R_rig_ctrl_dst.rz";
connectAttr "joint7_R_rig_ctrl_matrixSum.o" "joint7_R_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint7_R_rig_ctrl.v";
connectAttr "joint8_R_rig_ctrl_offset.s" "joint8_R_rig_ctrl_dst.is";
connectAttr "joint8_R_rig_ctrl_result_dm.otx" "joint8_R_rig_ctrl_dst.tx";
connectAttr "joint8_R_rig_ctrl_result_dm.oty" "joint8_R_rig_ctrl_dst.ty";
connectAttr "joint8_R_rig_ctrl_result_dm.otz" "joint8_R_rig_ctrl_dst.tz";
connectAttr "joint8_R_rig_ctrl_result_R_dm.orx" "joint8_R_rig_ctrl_dst.rx";
connectAttr "joint8_R_rig_ctrl_result_R_dm.ory" "joint8_R_rig_ctrl_dst.ry";
connectAttr "joint8_R_rig_ctrl_result_R_dm.orz" "joint8_R_rig_ctrl_dst.rz";
connectAttr "joint8_R_rig_ctrl_matrixSum.o" "joint8_R_rig_ctrl.matrixSum";
connectAttr "reverse1.ox" "joint8_R_rig_ctrl.v";
connectAttr "mouth_root_ctrl.editSDK" "mouth_settings_grp.v" -l on;
connectAttr "joint1_rig_sdk_ctrl_offset.s" "joint1_rig_sdk_ctrl_dst.is";
connectAttr "joint1_rig_sdk_ctrl_matrixSum.o" "joint1_rig_sdk_ctrl.matrixSum";
connectAttr "mue_blendWeightedVector1.ovx" "joint1_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector1.ovy" "joint1_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector1.ovz" "joint1_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate1.orx" "joint1_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate1.ory" "joint1_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate1.orz" "joint1_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale1.osx" "joint1_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale1.osy" "joint1_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale1.osz" "joint1_rig_sdk_ctrl.sz";
connectAttr "joint2_L_rig_sdk_ctrl_offset.s" "joint2_L_rig_sdk_ctrl_dst.is";
connectAttr "joint2_L_rig_sdk_ctrl_matrixSum.o" "joint2_L_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector2.ovx" "joint2_L_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector2.ovy" "joint2_L_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector2.ovz" "joint2_L_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate2.orx" "joint2_L_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate2.ory" "joint2_L_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate2.orz" "joint2_L_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale2.osx" "joint2_L_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale2.osy" "joint2_L_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale2.osz" "joint2_L_rig_sdk_ctrl.sz";
connectAttr "joint3_L_rig_sdk_ctrl_offset.s" "joint3_L_rig_sdk_ctrl_dst.is";
connectAttr "joint3_L_rig_sdk_ctrl_matrixSum.o" "joint3_L_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector3.ovx" "joint3_L_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector3.ovy" "joint3_L_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector3.ovz" "joint3_L_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate3.orx" "joint3_L_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate3.ory" "joint3_L_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate3.orz" "joint3_L_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale3.osx" "joint3_L_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale3.osy" "joint3_L_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale3.osz" "joint3_L_rig_sdk_ctrl.sz";
connectAttr "joint2_R_rig_sdk_ctrl_offset.s" "joint2_R_rig_sdk_ctrl_dst.is";
connectAttr "joint2_R_rig_sdk_ctrl_matrixSum.o" "joint2_R_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector4.ovx" "joint2_R_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector4.ovy" "joint2_R_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector4.ovz" "joint2_R_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate4.orx" "joint2_R_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate4.ory" "joint2_R_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate4.orz" "joint2_R_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale4.osx" "joint2_R_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale4.osy" "joint2_R_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale4.osz" "joint2_R_rig_sdk_ctrl.sz";
connectAttr "joint3_R_rig_sdk_ctrl_offset.s" "joint3_R_rig_sdk_ctrl_dst.is";
connectAttr "joint3_R_rig_sdk_ctrl_matrixSum.o" "joint3_R_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector5.ovx" "joint3_R_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector5.ovy" "joint3_R_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector5.ovz" "joint3_R_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate5.orx" "joint3_R_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate5.ory" "joint3_R_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate5.orz" "joint3_R_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale5.osx" "joint3_R_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale5.osy" "joint3_R_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale5.osz" "joint3_R_rig_sdk_ctrl.sz";
connectAttr "joint6_rig_sdk_ctrl_offset.s" "joint6_rig_sdk_ctrl_dst.is";
connectAttr "joint6_rig_sdk_ctrl_matrixSum.o" "joint6_rig_sdk_ctrl.matrixSum";
connectAttr "mue_blendWeightedVector6.ovx" "joint6_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector6.ovy" "joint6_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector6.ovz" "joint6_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate6.orx" "joint6_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate6.ory" "joint6_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate6.orz" "joint6_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale6.osx" "joint6_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale6.osy" "joint6_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale6.osz" "joint6_rig_sdk_ctrl.sz";
connectAttr "joint7_L_rig_sdk_ctrl_offset.s" "joint7_L_rig_sdk_ctrl_dst.is";
connectAttr "joint7_L_rig_sdk_ctrl_matrixSum.o" "joint7_L_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector7.ovx" "joint7_L_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector7.ovy" "joint7_L_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector7.ovz" "joint7_L_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate7.orx" "joint7_L_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate7.ory" "joint7_L_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate7.orz" "joint7_L_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale7.osx" "joint7_L_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale7.osy" "joint7_L_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale7.osz" "joint7_L_rig_sdk_ctrl.sz";
connectAttr "joint8_L_rig_sdk_ctrl_offset.s" "joint8_L_rig_sdk_ctrl_dst.is";
connectAttr "joint8_L_rig_sdk_ctrl_matrixSum.o" "joint8_L_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector8.ovx" "joint8_L_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector8.ovy" "joint8_L_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector8.ovz" "joint8_L_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate8.orx" "joint8_L_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate8.ory" "joint8_L_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate8.orz" "joint8_L_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale8.osx" "joint8_L_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale8.osy" "joint8_L_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale8.osz" "joint8_L_rig_sdk_ctrl.sz";
connectAttr "joint7_R_rig_sdk_ctrl_offset.s" "joint7_R_rig_sdk_ctrl_dst.is";
connectAttr "joint7_R_rig_sdk_ctrl_matrixSum.o" "joint7_R_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector9.ovx" "joint7_R_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector9.ovy" "joint7_R_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector9.ovz" "joint7_R_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate9.orx" "joint7_R_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate9.ory" "joint7_R_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate9.orz" "joint7_R_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale9.osx" "joint7_R_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale9.osy" "joint7_R_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale9.osz" "joint7_R_rig_sdk_ctrl.sz";
connectAttr "joint8_R_rig_sdk_ctrl_offset.s" "joint8_R_rig_sdk_ctrl_dst.is";
connectAttr "joint8_R_rig_sdk_ctrl_matrixSum.o" "joint8_R_rig_sdk_ctrl.matrixSum"
		;
connectAttr "mue_blendWeightedVector10.ovx" "joint8_R_rig_sdk_ctrl.tx";
connectAttr "mue_blendWeightedVector10.ovy" "joint8_R_rig_sdk_ctrl.ty";
connectAttr "mue_blendWeightedVector10.ovz" "joint8_R_rig_sdk_ctrl.tz";
connectAttr "mue_blendWeightedRotate10.orx" "joint8_R_rig_sdk_ctrl.rx";
connectAttr "mue_blendWeightedRotate10.ory" "joint8_R_rig_sdk_ctrl.ry";
connectAttr "mue_blendWeightedRotate10.orz" "joint8_R_rig_sdk_ctrl.rz";
connectAttr "mue_blendWeightedScale10.osx" "joint8_R_rig_sdk_ctrl.sx";
connectAttr "mue_blendWeightedScale10.osy" "joint8_R_rig_sdk_ctrl.sy";
connectAttr "mue_blendWeightedScale10.osz" "joint8_R_rig_sdk_ctrl.sz";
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
connectAttr "root_ctrl_tag.prep" "global_ctrl_tag.prep";
connectAttr "local_ctrl_tag.pare" "global_ctrl_tag.child[0]";
connectAttr "global_ctrl_tag.pare" "root_ctrl_tag.child[0]";
connectAttr "global_ctrl_tag.prep" "local_ctrl_tag.prep";
connectAttr "mouth_root_ctrl_tag.prep" "jaw_rig_ctrl_tag.prep";
connectAttr "mouth_root_ctrl_tag.prep" "transform1_main_ctrl_tag.prep";
connectAttr "mouth_root_ctrl_tag.prep" "transform2_main_ctrl_tag.prep";
connectAttr "mouth_root_ctrl_tag.prep" "joint1_rig_main_ctrl_tag.prep";
connectAttr "mouth_root_ctrl_tag.prep" "joint6_rig_main_ctrl_tag.prep";
connectAttr "jaw_rig_ctrl_tag.pare" "mouth_root_ctrl_tag.child[0]";
connectAttr "transform1_main_ctrl_tag.pare" "mouth_root_ctrl_tag.child[1]";
connectAttr "transform2_main_ctrl_tag.pare" "mouth_root_ctrl_tag.child[2]";
connectAttr "joint1_rig_main_ctrl_tag.pare" "mouth_root_ctrl_tag.child[3]";
connectAttr "joint6_rig_main_ctrl_tag.pare" "mouth_root_ctrl_tag.child[4]";
connectAttr "controller1.prep" "joint1_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint2_L_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint3_L_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint2_R_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint3_R_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint6_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint7_L_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint8_L_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint7_R_rig_ctrl_tag.prep";
connectAttr "controller1.prep" "joint8_R_rig_ctrl_tag.prep";
connectAttr "joint1_rig_ctrl_tag.pare" "controller1.child[0]";
connectAttr "joint2_L_rig_ctrl_tag.pare" "controller1.child[1]";
connectAttr "joint3_L_rig_ctrl_tag.pare" "controller1.child[2]";
connectAttr "joint2_R_rig_ctrl_tag.pare" "controller1.child[3]";
connectAttr "joint3_R_rig_ctrl_tag.pare" "controller1.child[4]";
connectAttr "joint6_rig_ctrl_tag.pare" "controller1.child[5]";
connectAttr "joint7_L_rig_ctrl_tag.pare" "controller1.child[6]";
connectAttr "joint8_L_rig_ctrl_tag.pare" "controller1.child[7]";
connectAttr "joint7_R_rig_ctrl_tag.pare" "controller1.child[8]";
connectAttr "joint8_R_rig_ctrl_tag.pare" "controller1.child[9]";
connectAttr "root_ctrl_tag1.prep" "global_ctrl_tag1.prep";
connectAttr "local_ctrl_tag1.pare" "global_ctrl_tag1.child[0]";
connectAttr "global_ctrl_tag1.pare" "root_ctrl_tag1.child[0]";
connectAttr "global_ctrl_tag1.prep" "local_ctrl_tag1.prep";
connectAttr "global_ctrl.msg" "global_ctrl_tag2.act";
connectAttr "root_ctrl_tag2.prep" "global_ctrl_tag2.prep";
connectAttr "local_ctrl_tag2.pare" "global_ctrl_tag2.child[0]";
connectAttr "root_ctrl.msg" "root_ctrl_tag2.act";
connectAttr "global_ctrl_tag2.pare" "root_ctrl_tag2.child[0]";
connectAttr "local_ctrl.msg" "local_ctrl_tag2.act";
connectAttr "global_ctrl_tag2.prep" "local_ctrl_tag2.prep";
connectAttr "local_ctrl.wm" "multMatrix1.i[1]";
connectAttr "multMatrix1.o" "decomposeMatrix1.imat";
connectAttr "root_ctrl.s" "multiplyDivide1.i1";
connectAttr "global_ctrl.s" "multiplyDivide1.i2";
connectAttr "multiplyDivide1.o" "multiplyDivide2.i1";
connectAttr "local_ctrl.s" "multiplyDivide2.i2";
connectAttr "mouth_root_ctrl.m" "mouth_root_ctrl_matrixSum.i[0]";
connectAttr "mouth_root_ctrl_dst.m" "mouth_root_ctrl_matrixSum.i[1]";
connectAttr "mouth_root_ctrl_offset.m" "mouth_root_ctrl_matrixSum.i[2]";
connectAttr "mouth_root_ctrl.s" "mouth_root_ctrl_composeScaleMatrix_cm.is";
connectAttr "mouth_root_ctrl_composeScaleMatrix_cm.omat" "mouth_root_ctrl_inverseScaleMatrix_im.imat"
		;
connectAttr "jaw_rig_ctrl.m" "jaw_rig_ctrl_matrixSum.i[0]";
connectAttr "jaw_rig_ctrl_dst.m" "jaw_rig_ctrl_matrixSum.i[1]";
connectAttr "jaw_rig_ctrl_offset.m" "jaw_rig_ctrl_matrixSum.i[2]";
connectAttr "transform3_main_ctrl.m" "transform3_main_ctrl_matrixSum.i[0]";
connectAttr "transform3_main_ctrl_dst.m" "transform3_main_ctrl_matrixSum.i[1]";
connectAttr "transform3_main_ctrl_offset.m" "transform3_main_ctrl_matrixSum.i[2]"
		;
connectAttr "transform4_main_ctrl.m" "transform4_main_ctrl_matrixSum.i[0]";
connectAttr "transform4_main_ctrl_dst.m" "transform4_main_ctrl_matrixSum.i[1]";
connectAttr "transform4_main_ctrl_offset.m" "transform4_main_ctrl_matrixSum.i[2]"
		;
connectAttr "joint1_rig_main_ctrl.m" "joint1_rig_main_ctrl_matrixSum.i[0]";
connectAttr "joint1_rig_main_ctrl_dst.m" "joint1_rig_main_ctrl_matrixSum.i[1]";
connectAttr "joint1_rig_main_ctrl_offset.m" "joint1_rig_main_ctrl_matrixSum.i[2]"
		;
connectAttr "joint6_rig_main_ctrl.m" "joint6_rig_main_ctrl_matrixSum.i[0]";
connectAttr "joint6_rig_main_ctrl_dst.m" "joint6_rig_main_ctrl_matrixSum.i[1]";
connectAttr "joint6_rig_main_ctrl_offset.m" "joint6_rig_main_ctrl_matrixSum.i[2]"
		;
connectAttr "jaw_rig_ctrl.msg" "jaw_rig_ctrl_tag1.act";
connectAttr "mouth_root_ctrl_tag1.prep" "jaw_rig_ctrl_tag1.prep";
connectAttr "transform3_main_ctrl.msg" "transform3_main_ctrl_tag.act";
connectAttr "mouth_root_ctrl_tag1.prep" "transform3_main_ctrl_tag.prep";
connectAttr "transform4_main_ctrl.msg" "transform4_main_ctrl_tag.act";
connectAttr "mouth_root_ctrl_tag1.prep" "transform4_main_ctrl_tag.prep";
connectAttr "joint1_rig_main_ctrl.msg" "joint1_rig_main_ctrl_tag1.act";
connectAttr "mouth_root_ctrl_tag1.prep" "joint1_rig_main_ctrl_tag1.prep";
connectAttr "joint6_rig_main_ctrl.msg" "joint6_rig_main_ctrl_tag1.act";
connectAttr "mouth_root_ctrl_tag1.prep" "joint6_rig_main_ctrl_tag1.prep";
connectAttr "mouth_root_ctrl.msg" "mouth_root_ctrl_tag1.act";
connectAttr "jaw_rig_ctrl_tag1.pare" "mouth_root_ctrl_tag1.child[0]";
connectAttr "transform3_main_ctrl_tag.pare" "mouth_root_ctrl_tag1.child[1]";
connectAttr "transform4_main_ctrl_tag.pare" "mouth_root_ctrl_tag1.child[2]";
connectAttr "joint1_rig_main_ctrl_tag1.pare" "mouth_root_ctrl_tag1.child[3]";
connectAttr "joint6_rig_main_ctrl_tag1.pare" "mouth_root_ctrl_tag1.child[4]";
connectAttr "joint1_rig_ctrl.m" "joint1_rig_ctrl_matrixSum.i[0]";
connectAttr "joint1_rig_ctrl_dst.m" "joint1_rig_ctrl_matrixSum.i[1]";
connectAttr "joint1_rig_ctrl_offset.m" "joint1_rig_ctrl_matrixSum.i[2]";
connectAttr "joint6_rig_ctrl.m" "joint6_rig_ctrl_matrixSum.i[0]";
connectAttr "joint6_rig_ctrl_dst.m" "joint6_rig_ctrl_matrixSum.i[1]";
connectAttr "joint6_rig_ctrl_offset.m" "joint6_rig_ctrl_matrixSum.i[2]";
connectAttr "joint2_L_rig_ctrl.m" "joint2_L_rig_ctrl_matrixSum.i[0]";
connectAttr "joint2_L_rig_ctrl_dst.m" "joint2_L_rig_ctrl_matrixSum.i[1]";
connectAttr "joint2_L_rig_ctrl_offset.m" "joint2_L_rig_ctrl_matrixSum.i[2]";
connectAttr "joint3_L_rig_ctrl.m" "joint3_L_rig_ctrl_matrixSum.i[0]";
connectAttr "joint3_L_rig_ctrl_dst.m" "joint3_L_rig_ctrl_matrixSum.i[1]";
connectAttr "joint3_L_rig_ctrl_offset.m" "joint3_L_rig_ctrl_matrixSum.i[2]";
connectAttr "joint7_L_rig_ctrl.m" "joint7_L_rig_ctrl_matrixSum.i[0]";
connectAttr "joint7_L_rig_ctrl_dst.m" "joint7_L_rig_ctrl_matrixSum.i[1]";
connectAttr "joint7_L_rig_ctrl_offset.m" "joint7_L_rig_ctrl_matrixSum.i[2]";
connectAttr "joint8_L_rig_ctrl.m" "joint8_L_rig_ctrl_matrixSum.i[0]";
connectAttr "joint8_L_rig_ctrl_dst.m" "joint8_L_rig_ctrl_matrixSum.i[1]";
connectAttr "joint8_L_rig_ctrl_offset.m" "joint8_L_rig_ctrl_matrixSum.i[2]";
connectAttr "joint2_R_rig_ctrl.m" "joint2_R_rig_ctrl_matrixSum.i[0]";
connectAttr "joint2_R_rig_ctrl_dst.m" "joint2_R_rig_ctrl_matrixSum.i[1]";
connectAttr "joint2_R_rig_ctrl_offset.m" "joint2_R_rig_ctrl_matrixSum.i[2]";
connectAttr "joint3_R_rig_ctrl.m" "joint3_R_rig_ctrl_matrixSum.i[0]";
connectAttr "joint3_R_rig_ctrl_dst.m" "joint3_R_rig_ctrl_matrixSum.i[1]";
connectAttr "joint3_R_rig_ctrl_offset.m" "joint3_R_rig_ctrl_matrixSum.i[2]";
connectAttr "joint7_R_rig_ctrl.m" "joint7_R_rig_ctrl_matrixSum.i[0]";
connectAttr "joint7_R_rig_ctrl_dst.m" "joint7_R_rig_ctrl_matrixSum.i[1]";
connectAttr "joint7_R_rig_ctrl_offset.m" "joint7_R_rig_ctrl_matrixSum.i[2]";
connectAttr "joint8_R_rig_ctrl.m" "joint8_R_rig_ctrl_matrixSum.i[0]";
connectAttr "joint8_R_rig_ctrl_dst.m" "joint8_R_rig_ctrl_matrixSum.i[1]";
connectAttr "joint8_R_rig_ctrl_offset.m" "joint8_R_rig_ctrl_matrixSum.i[2]";
connectAttr "joint1_rig_ctrl.msg" "joint1_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint1_rig_ctrl_tag1.prep";
connectAttr "joint2_L_rig_ctrl.msg" "joint2_L_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint2_L_rig_ctrl_tag1.prep";
connectAttr "joint3_L_rig_ctrl.msg" "joint3_L_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint3_L_rig_ctrl_tag1.prep";
connectAttr "joint2_R_rig_ctrl.msg" "joint2_R_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint2_R_rig_ctrl_tag1.prep";
connectAttr "joint3_R_rig_ctrl.msg" "joint3_R_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint3_R_rig_ctrl_tag1.prep";
connectAttr "joint6_rig_ctrl.msg" "joint6_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint6_rig_ctrl_tag1.prep";
connectAttr "joint7_L_rig_ctrl.msg" "joint7_L_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint7_L_rig_ctrl_tag1.prep";
connectAttr "joint8_L_rig_ctrl.msg" "joint8_L_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint8_L_rig_ctrl_tag1.prep";
connectAttr "joint7_R_rig_ctrl.msg" "joint7_R_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint7_R_rig_ctrl_tag1.prep";
connectAttr "joint8_R_rig_ctrl.msg" "joint8_R_rig_ctrl_tag1.act";
connectAttr "controller2.prep" "joint8_R_rig_ctrl_tag1.prep";
connectAttr "joint1_rig_ctrl_tag1.pare" "controller2.child[0]";
connectAttr "joint2_L_rig_ctrl_tag1.pare" "controller2.child[1]";
connectAttr "joint3_L_rig_ctrl_tag1.pare" "controller2.child[2]";
connectAttr "joint2_R_rig_ctrl_tag1.pare" "controller2.child[3]";
connectAttr "joint3_R_rig_ctrl_tag1.pare" "controller2.child[4]";
connectAttr "joint6_rig_ctrl_tag1.pare" "controller2.child[5]";
connectAttr "joint7_L_rig_ctrl_tag1.pare" "controller2.child[6]";
connectAttr "joint8_L_rig_ctrl_tag1.pare" "controller2.child[7]";
connectAttr "joint7_R_rig_ctrl_tag1.pare" "controller2.child[8]";
connectAttr "joint8_R_rig_ctrl_tag1.pare" "controller2.child[9]";
connectAttr "joint1_rig_sdk_ctrl.m" "joint1_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint1_rig_sdk_ctrl_dst.m" "joint1_rig_sdk_ctrl_matrixSum.i[1]";
connectAttr "joint1_rig_sdk_ctrl_offset.m" "joint1_rig_sdk_ctrl_matrixSum.i[2]";
connectAttr "joint2_L_rig_sdk_ctrl.m" "joint2_L_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint2_L_rig_sdk_ctrl_dst.m" "joint2_L_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint2_L_rig_sdk_ctrl_offset.m" "joint2_L_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint3_L_rig_sdk_ctrl.m" "joint3_L_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint3_L_rig_sdk_ctrl_dst.m" "joint3_L_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint3_L_rig_sdk_ctrl_offset.m" "joint3_L_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint2_R_rig_sdk_ctrl.m" "joint2_R_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint2_R_rig_sdk_ctrl_dst.m" "joint2_R_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint2_R_rig_sdk_ctrl_offset.m" "joint2_R_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint3_R_rig_sdk_ctrl.m" "joint3_R_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint3_R_rig_sdk_ctrl_dst.m" "joint3_R_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint3_R_rig_sdk_ctrl_offset.m" "joint3_R_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint6_rig_sdk_ctrl.m" "joint6_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint6_rig_sdk_ctrl_dst.m" "joint6_rig_sdk_ctrl_matrixSum.i[1]";
connectAttr "joint6_rig_sdk_ctrl_offset.m" "joint6_rig_sdk_ctrl_matrixSum.i[2]";
connectAttr "joint7_L_rig_sdk_ctrl.m" "joint7_L_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint7_L_rig_sdk_ctrl_dst.m" "joint7_L_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint7_L_rig_sdk_ctrl_offset.m" "joint7_L_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint8_L_rig_sdk_ctrl.m" "joint8_L_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint8_L_rig_sdk_ctrl_dst.m" "joint8_L_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint8_L_rig_sdk_ctrl_offset.m" "joint8_L_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint7_R_rig_sdk_ctrl.m" "joint7_R_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint7_R_rig_sdk_ctrl_dst.m" "joint7_R_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint7_R_rig_sdk_ctrl_offset.m" "joint7_R_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "joint8_R_rig_sdk_ctrl.m" "joint8_R_rig_sdk_ctrl_matrixSum.i[0]";
connectAttr "joint8_R_rig_sdk_ctrl_dst.m" "joint8_R_rig_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "joint8_R_rig_sdk_ctrl_offset.m" "joint8_R_rig_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "mouth_root_ctrl.a" "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector1.i[0].iv"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector1.i[1].iv"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector1.i[2].iv"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector1.i[3].iv"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector1.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint1_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate1.i[0].ir"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate1.i[1].ir"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate1.i[2].ir"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate1.i[3].ir"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate1.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint1_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale1.i[0].is"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale1.i[1].is"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale1.i[2].is"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale1.i[3].is"
		;
connectAttr "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale1.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint1_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector2.i[0].iv"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector2.i[1].iv"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector2.i[2].iv"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector2.i[3].iv"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector2.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint2_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate2.i[0].ir"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate2.i[1].ir"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate2.i[2].ir"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate2.i[3].ir"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate2.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint2_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale2.i[0].is"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale2.i[1].is"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale2.i[2].is"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale2.i[3].is"
		;
connectAttr "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale2.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint2_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector3.i[0].iv"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector3.i[1].iv"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector3.i[2].iv"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector3.i[3].iv"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector3.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint3_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate3.i[0].ir"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate3.i[1].ir"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate3.i[2].ir"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate3.i[3].ir"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate3.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint3_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale3.i[0].is"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale3.i[1].is"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale3.i[2].is"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale3.i[3].is"
		;
connectAttr "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale3.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint3_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector4.i[0].iv"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector4.i[1].iv"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector4.i[2].iv"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector4.i[3].iv"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector4.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint2_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate4.i[0].ir"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate4.i[1].ir"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate4.i[2].ir"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate4.i[3].ir"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate4.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint2_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale4.i[0].is"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale4.i[1].is"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale4.i[2].is"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale4.i[3].is"
		;
connectAttr "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale4.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint2_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector5.i[0].iv"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector5.i[1].iv"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector5.i[2].iv"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector5.i[3].iv"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector5.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint3_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate5.i[0].ir"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate5.i[1].ir"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate5.i[2].ir"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate5.i[3].ir"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate5.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint3_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale5.i[0].is"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale5.i[1].is"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale5.i[2].is"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale5.i[3].is"
		;
connectAttr "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale5.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint3_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector6.i[0].iv"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector6.i[1].iv"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector6.i[2].iv"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector6.i[3].iv"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector6.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint6_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate6.i[0].ir"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate6.i[1].ir"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate6.i[2].ir"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate6.i[3].ir"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate6.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint6_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale6.i[0].is"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale6.i[1].is"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale6.i[2].is"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale6.i[3].is"
		;
connectAttr "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale6.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint6_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector7.i[0].iv"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector7.i[1].iv"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector7.i[2].iv"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector7.i[3].iv"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector7.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint7_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate7.i[0].ir"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate7.i[1].ir"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate7.i[2].ir"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate7.i[3].ir"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate7.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint7_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale7.i[0].is"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale7.i[1].is"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale7.i[2].is"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale7.i[3].is"
		;
connectAttr "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale7.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint7_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector8.i[0].iv"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector8.i[1].iv"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector8.i[2].iv"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector8.i[3].iv"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector8.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint8_L_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate8.i[0].ir"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate8.i[1].ir"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate8.i[2].ir"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate8.i[3].ir"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate8.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint8_L_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale8.i[0].is"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale8.i[1].is"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale8.i[2].is"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale8.i[3].is"
		;
connectAttr "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale8.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint8_L_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector9.i[0].iv"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector9.i[1].iv"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector9.i[2].iv"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector9.i[3].iv"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector9.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint7_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate9.i[0].ir"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate9.i[1].ir"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate9.i[2].ir"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate9.i[3].ir"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate9.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint7_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale9.i[0].is"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale9.i[1].is"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale9.i[2].is"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale9.i[3].is"
		;
connectAttr "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale9.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint7_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedVector10.i[0].iv"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedVector10.i[1].iv"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedVector10.i[2].iv"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedVector10.i[3].iv"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedVector10.i[4].iv"
		;
connectAttr "mouth_root_ctrl.u" "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint8_R_rig_sdk_ctrl_sdk_pos_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_a.or" "mue_blendWeightedRotate10.i[0].ir"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_i.or" "mue_blendWeightedRotate10.i[1].ir"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.or" "mue_blendWeightedRotate10.i[2].ir"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.or" "mue_blendWeightedRotate10.i[3].ir"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.or" "mue_blendWeightedRotate10.i[4].ir"
		;
connectAttr "mouth_root_ctrl.u" "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint8_R_rig_sdk_ctrl_sdk_rot_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.a" "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.it"
		;
connectAttr "mouth_root_ctrl.i" "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.it"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_a.ov" "mue_blendWeightedScale10.i[0].is"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_i.ov" "mue_blendWeightedScale10.i[1].is"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.ov" "mue_blendWeightedScale10.i[2].is"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.ov" "mue_blendWeightedScale10.i[3].is"
		;
connectAttr "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.ov" "mue_blendWeightedScale10.i[4].is"
		;
connectAttr "mouth_root_ctrl.u" "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_u.it"
		;
connectAttr "mouth_root_ctrl.e" "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_e.it"
		;
connectAttr "mouth_root_ctrl.o" "joint8_R_rig_sdk_ctrl_sdk_scale_addAttrDouble_mouth_root_ctrl_o.it"
		;
connectAttr "mouth_root_ctrl.editSDK" "reverse1.ix";
connectAttr "jaw_rig_ctrl.matrixSum" "joint1_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint1_rig_ctrl_offset.im" "joint1_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint1_rig_ctrl_jaw_mm.o" "joint1_rig_ctrl_lerpMatJaw_lm.input2";
connectAttr "mue_if1.out" "joint1_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if1.cond";
connectAttr "joint1_rig_ctrl.wtJaw" "mue_if1.ib";
connectAttr "joint1_rig_sdk_ctrl.m" "joint1_rig_ctrl_result_mm.i[0]";
connectAttr "joint1_rig_ctrl_lerpMatJaw_lm.output" "joint1_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint1_rig_main_ctrl.matrixSum" "joint1_rig_ctrl_result_mm.i[2]";
connectAttr "joint1_rig_ctrl_offset.im" "joint1_rig_ctrl_result_mm.i[3]";
connectAttr "joint1_rig_ctrl_result_mm.o" "joint1_rig_ctrl_result_dm.imat";
connectAttr "joint1_rig_ctrl_jaw_R_mm1.tmat" "joint1_rig_ctrl_jaw_R_mm.i[1]";
connectAttr "joint1_rig_ctrl_offset.im" "joint1_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint1_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint1_rig_ctrl_jaw_R_mm.o" "joint1_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if2.out" "joint1_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if2.cond";
connectAttr "joint1_rig_ctrl.wtJaw" "mue_if2.ib";
connectAttr "joint1_rig_sdk_ctrl.m" "joint1_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint1_rig_ctrl_lerpMatJaw_R_lm.output" "joint1_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint1_rig_main_ctrl.matrixSum" "joint1_rig_ctrl_result_R_mm.i[2]";
connectAttr "joint1_rig_ctrl_offset.im" "joint1_rig_ctrl_result_R_mm.i[3]";
connectAttr "joint1_rig_ctrl_result_R_mm.o" "joint1_rig_ctrl_result_R_dm.imat";
connectAttr "jaw_rig_ctrl.matrixSum" "joint6_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint6_rig_ctrl_offset.im" "joint6_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint6_rig_ctrl_jaw_mm.o" "joint6_rig_ctrl_lerpMatJaw_lm.input2";
connectAttr "mue_if3.out" "joint6_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if3.cond";
connectAttr "joint6_rig_ctrl.wtJaw" "mue_if3.ib";
connectAttr "joint6_rig_sdk_ctrl.m" "joint6_rig_ctrl_result_mm.i[0]";
connectAttr "joint6_rig_ctrl_lerpMatJaw_lm.output" "joint6_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint6_rig_main_ctrl.matrixSum" "joint6_rig_ctrl_result_mm.i[2]";
connectAttr "joint6_rig_ctrl_offset.im" "joint6_rig_ctrl_result_mm.i[3]";
connectAttr "joint6_rig_ctrl_result_mm.o" "joint6_rig_ctrl_result_dm.imat";
connectAttr "joint6_rig_ctrl_jaw_R_mm1.tmat" "joint6_rig_ctrl_jaw_R_mm.i[1]";
connectAttr "joint6_rig_ctrl_offset.im" "joint6_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint6_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint6_rig_ctrl_jaw_R_mm.o" "joint6_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if4.out" "joint6_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if4.cond";
connectAttr "joint6_rig_ctrl.wtJaw" "mue_if4.ib";
connectAttr "joint6_rig_sdk_ctrl.m" "joint6_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint6_rig_ctrl_lerpMatJaw_R_lm.output" "joint6_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint6_rig_main_ctrl.matrixSum" "joint6_rig_ctrl_result_R_mm.i[2]";
connectAttr "joint6_rig_ctrl_offset.im" "joint6_rig_ctrl_result_R_mm.i[3]";
connectAttr "joint6_rig_ctrl_result_R_mm.o" "joint6_rig_ctrl_result_R_dm.imat";
connectAttr "joint1_rig_main_ctrl.matrixSum" "joint2_L_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint2_L_rig_ctrl_offset.im" "joint2_L_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform3_main_ctrl.matrixSum" "joint2_L_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint2_L_rig_ctrl_offset.im" "joint2_L_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint2_L_rig_ctrl_mainTop_mm.o" "joint2_L_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint2_L_rig_ctrl_mainCorner_mm.o" "joint2_L_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint2_L_rig_ctrl.wtCorner" "joint2_L_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint2_L_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint2_L_rig_ctrl_offset.im" "joint2_L_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint2_L_rig_ctrl_jaw_mm.o" "joint2_L_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if5.out" "joint2_L_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if5.cond";
connectAttr "joint2_L_rig_ctrl.wtJaw" "mue_if5.ib";
connectAttr "joint2_L_rig_sdk_ctrl.m" "joint2_L_rig_ctrl_result_mm.i[0]";
connectAttr "joint2_L_rig_ctrl_lerpMatJaw_lm.output" "joint2_L_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint2_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint2_L_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint2_L_rig_ctrl_result_mm.o" "joint2_L_rig_ctrl_result_dm.imat";
connectAttr "joint2_L_rig_ctrl_jaw_R_mm1.tmat" "joint2_L_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint2_L_rig_ctrl_offset.im" "joint2_L_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint2_L_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint2_L_rig_ctrl_jaw_R_mm.o" "joint2_L_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if6.out" "joint2_L_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if6.cond";
connectAttr "joint2_L_rig_ctrl.wtJaw" "mue_if6.ib";
connectAttr "joint2_L_rig_sdk_ctrl.m" "joint2_L_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint2_L_rig_ctrl_lerpMatJaw_R_lm.output" "joint2_L_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint2_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint2_L_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint2_L_rig_ctrl_result_R_mm.o" "joint2_L_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint1_rig_main_ctrl.matrixSum" "joint3_L_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint3_L_rig_ctrl_offset.im" "joint3_L_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform3_main_ctrl.matrixSum" "joint3_L_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint3_L_rig_ctrl_offset.im" "joint3_L_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint3_L_rig_ctrl_mainTop_mm.o" "joint3_L_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint3_L_rig_ctrl_mainCorner_mm.o" "joint3_L_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint3_L_rig_ctrl.wtCorner" "joint3_L_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint3_L_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint3_L_rig_ctrl_offset.im" "joint3_L_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint3_L_rig_ctrl_jaw_mm.o" "joint3_L_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if7.out" "joint3_L_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if7.cond";
connectAttr "joint3_L_rig_ctrl.wtJaw" "mue_if7.ib";
connectAttr "joint3_L_rig_sdk_ctrl.m" "joint3_L_rig_ctrl_result_mm.i[0]";
connectAttr "joint3_L_rig_ctrl_lerpMatJaw_lm.output" "joint3_L_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint3_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint3_L_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint3_L_rig_ctrl_result_mm.o" "joint3_L_rig_ctrl_result_dm.imat";
connectAttr "joint3_L_rig_ctrl_jaw_R_mm1.tmat" "joint3_L_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint3_L_rig_ctrl_offset.im" "joint3_L_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint3_L_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint3_L_rig_ctrl_jaw_R_mm.o" "joint3_L_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if8.out" "joint3_L_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if8.cond";
connectAttr "joint3_L_rig_ctrl.wtJaw" "mue_if8.ib";
connectAttr "joint3_L_rig_sdk_ctrl.m" "joint3_L_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint3_L_rig_ctrl_lerpMatJaw_R_lm.output" "joint3_L_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint3_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint3_L_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint3_L_rig_ctrl_result_R_mm.o" "joint3_L_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint6_rig_main_ctrl.matrixSum" "joint7_L_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint7_L_rig_ctrl_offset.im" "joint7_L_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform3_main_ctrl.matrixSum" "joint7_L_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint7_L_rig_ctrl_offset.im" "joint7_L_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint7_L_rig_ctrl_mainTop_mm.o" "joint7_L_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint7_L_rig_ctrl_mainCorner_mm.o" "joint7_L_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint7_L_rig_ctrl.wtCorner" "joint7_L_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint7_L_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint7_L_rig_ctrl_offset.im" "joint7_L_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint7_L_rig_ctrl_jaw_mm.o" "joint7_L_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if9.out" "joint7_L_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if9.cond";
connectAttr "joint7_L_rig_ctrl.wtJaw" "mue_if9.ib";
connectAttr "joint7_L_rig_sdk_ctrl.m" "joint7_L_rig_ctrl_result_mm.i[0]";
connectAttr "joint7_L_rig_ctrl_lerpMatJaw_lm.output" "joint7_L_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint7_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint7_L_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint7_L_rig_ctrl_result_mm.o" "joint7_L_rig_ctrl_result_dm.imat";
connectAttr "joint7_L_rig_ctrl_jaw_R_mm1.tmat" "joint7_L_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint7_L_rig_ctrl_offset.im" "joint7_L_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint7_L_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint7_L_rig_ctrl_jaw_R_mm.o" "joint7_L_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if10.out" "joint7_L_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if10.cond";
connectAttr "joint7_L_rig_ctrl.wtJaw" "mue_if10.ib";
connectAttr "joint7_L_rig_sdk_ctrl.m" "joint7_L_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint7_L_rig_ctrl_lerpMatJaw_R_lm.output" "joint7_L_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint7_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint7_L_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint7_L_rig_ctrl_result_R_mm.o" "joint7_L_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint6_rig_main_ctrl.matrixSum" "joint8_L_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint8_L_rig_ctrl_offset.im" "joint8_L_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform3_main_ctrl.matrixSum" "joint8_L_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint8_L_rig_ctrl_offset.im" "joint8_L_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint8_L_rig_ctrl_mainTop_mm.o" "joint8_L_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint8_L_rig_ctrl_mainCorner_mm.o" "joint8_L_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint8_L_rig_ctrl.wtCorner" "joint8_L_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint8_L_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint8_L_rig_ctrl_offset.im" "joint8_L_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint8_L_rig_ctrl_jaw_mm.o" "joint8_L_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if11.out" "joint8_L_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if11.cond";
connectAttr "joint8_L_rig_ctrl.wtJaw" "mue_if11.ib";
connectAttr "joint8_L_rig_sdk_ctrl.m" "joint8_L_rig_ctrl_result_mm.i[0]";
connectAttr "joint8_L_rig_ctrl_lerpMatJaw_lm.output" "joint8_L_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint8_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint8_L_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint8_L_rig_ctrl_result_mm.o" "joint8_L_rig_ctrl_result_dm.imat";
connectAttr "joint8_L_rig_ctrl_jaw_R_mm1.tmat" "joint8_L_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint8_L_rig_ctrl_offset.im" "joint8_L_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint8_L_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint8_L_rig_ctrl_jaw_R_mm.o" "joint8_L_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if12.out" "joint8_L_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if12.cond";
connectAttr "joint8_L_rig_ctrl.wtJaw" "mue_if12.ib";
connectAttr "joint8_L_rig_sdk_ctrl.m" "joint8_L_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint8_L_rig_ctrl_lerpMatJaw_R_lm.output" "joint8_L_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint8_L_rig_ctrl_lerpMatTopCorner_lm.output" "joint8_L_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint8_L_rig_ctrl_result_R_mm.o" "joint8_L_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint1_rig_main_ctrl.matrixSum" "joint2_R_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint2_R_rig_ctrl_offset.im" "joint2_R_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform4_main_ctrl.matrixSum" "joint2_R_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint2_R_rig_ctrl_offset.im" "joint2_R_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint2_R_rig_ctrl_mainTop_mm.o" "joint2_R_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint2_R_rig_ctrl_mainCorner_mm.o" "joint2_R_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint2_R_rig_ctrl.wtCorner" "joint2_R_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint2_R_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint2_R_rig_ctrl_offset.im" "joint2_R_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint2_R_rig_ctrl_jaw_mm.o" "joint2_R_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if13.out" "joint2_R_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if13.cond";
connectAttr "joint2_R_rig_ctrl.wtJaw" "mue_if13.ib";
connectAttr "joint2_R_rig_sdk_ctrl.m" "joint2_R_rig_ctrl_result_mm.i[0]";
connectAttr "joint2_R_rig_ctrl_lerpMatJaw_lm.output" "joint2_R_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint2_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint2_R_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint2_R_rig_ctrl_result_mm.o" "joint2_R_rig_ctrl_result_dm.imat";
connectAttr "joint2_R_rig_ctrl_jaw_R_mm1.tmat" "joint2_R_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint2_R_rig_ctrl_offset.im" "joint2_R_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint2_R_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint2_R_rig_ctrl_jaw_R_mm.o" "joint2_R_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if14.out" "joint2_R_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if14.cond";
connectAttr "joint2_R_rig_ctrl.wtJaw" "mue_if14.ib";
connectAttr "joint2_R_rig_sdk_ctrl.m" "joint2_R_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint2_R_rig_ctrl_lerpMatJaw_R_lm.output" "joint2_R_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint2_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint2_R_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint2_R_rig_ctrl_result_R_mm.o" "joint2_R_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint1_rig_main_ctrl.matrixSum" "joint3_R_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint3_R_rig_ctrl_offset.im" "joint3_R_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform4_main_ctrl.matrixSum" "joint3_R_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint3_R_rig_ctrl_offset.im" "joint3_R_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint3_R_rig_ctrl_mainTop_mm.o" "joint3_R_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint3_R_rig_ctrl_mainCorner_mm.o" "joint3_R_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint3_R_rig_ctrl.wtCorner" "joint3_R_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint3_R_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint3_R_rig_ctrl_offset.im" "joint3_R_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint3_R_rig_ctrl_jaw_mm.o" "joint3_R_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if15.out" "joint3_R_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if15.cond";
connectAttr "joint3_R_rig_ctrl.wtJaw" "mue_if15.ib";
connectAttr "joint3_R_rig_sdk_ctrl.m" "joint3_R_rig_ctrl_result_mm.i[0]";
connectAttr "joint3_R_rig_ctrl_lerpMatJaw_lm.output" "joint3_R_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint3_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint3_R_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint3_R_rig_ctrl_result_mm.o" "joint3_R_rig_ctrl_result_dm.imat";
connectAttr "joint3_R_rig_ctrl_jaw_R_mm1.tmat" "joint3_R_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint3_R_rig_ctrl_offset.im" "joint3_R_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint3_R_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint3_R_rig_ctrl_jaw_R_mm.o" "joint3_R_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if16.out" "joint3_R_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if16.cond";
connectAttr "joint3_R_rig_ctrl.wtJaw" "mue_if16.ib";
connectAttr "joint3_R_rig_sdk_ctrl.m" "joint3_R_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint3_R_rig_ctrl_lerpMatJaw_R_lm.output" "joint3_R_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint3_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint3_R_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint3_R_rig_ctrl_result_R_mm.o" "joint3_R_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint6_rig_main_ctrl.matrixSum" "joint7_R_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint7_R_rig_ctrl_offset.im" "joint7_R_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform4_main_ctrl.matrixSum" "joint7_R_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint7_R_rig_ctrl_offset.im" "joint7_R_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint7_R_rig_ctrl_mainTop_mm.o" "joint7_R_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint7_R_rig_ctrl_mainCorner_mm.o" "joint7_R_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint7_R_rig_ctrl.wtCorner" "joint7_R_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint7_R_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint7_R_rig_ctrl_offset.im" "joint7_R_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint7_R_rig_ctrl_jaw_mm.o" "joint7_R_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if17.out" "joint7_R_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if17.cond";
connectAttr "joint7_R_rig_ctrl.wtJaw" "mue_if17.ib";
connectAttr "joint7_R_rig_sdk_ctrl.m" "joint7_R_rig_ctrl_result_mm.i[0]";
connectAttr "joint7_R_rig_ctrl_lerpMatJaw_lm.output" "joint7_R_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint7_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint7_R_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint7_R_rig_ctrl_result_mm.o" "joint7_R_rig_ctrl_result_dm.imat";
connectAttr "joint7_R_rig_ctrl_jaw_R_mm1.tmat" "joint7_R_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint7_R_rig_ctrl_offset.im" "joint7_R_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint7_R_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint7_R_rig_ctrl_jaw_R_mm.o" "joint7_R_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if18.out" "joint7_R_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if18.cond";
connectAttr "joint7_R_rig_ctrl.wtJaw" "mue_if18.ib";
connectAttr "joint7_R_rig_sdk_ctrl.m" "joint7_R_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint7_R_rig_ctrl_lerpMatJaw_R_lm.output" "joint7_R_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint7_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint7_R_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint7_R_rig_ctrl_result_R_mm.o" "joint7_R_rig_ctrl_result_R_dm.imat"
		;
connectAttr "joint6_rig_main_ctrl.matrixSum" "joint8_R_rig_ctrl_mainTop_mm.i[1]"
		;
connectAttr "joint8_R_rig_ctrl_offset.im" "joint8_R_rig_ctrl_mainTop_mm.i[2]";
connectAttr "transform4_main_ctrl.matrixSum" "joint8_R_rig_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "joint8_R_rig_ctrl_offset.im" "joint8_R_rig_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "joint8_R_rig_ctrl_mainTop_mm.o" "joint8_R_rig_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "joint8_R_rig_ctrl_mainCorner_mm.o" "joint8_R_rig_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "joint8_R_rig_ctrl.wtCorner" "joint8_R_rig_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint8_R_rig_ctrl_jaw_mm.i[1]";
connectAttr "joint8_R_rig_ctrl_offset.im" "joint8_R_rig_ctrl_jaw_mm.i[2]";
connectAttr "joint8_R_rig_ctrl_jaw_mm.o" "joint8_R_rig_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "mue_if19.out" "joint8_R_rig_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if19.cond";
connectAttr "joint8_R_rig_ctrl.wtJaw" "mue_if19.ib";
connectAttr "joint8_R_rig_sdk_ctrl.m" "joint8_R_rig_ctrl_result_mm.i[0]";
connectAttr "joint8_R_rig_ctrl_lerpMatJaw_lm.output" "joint8_R_rig_ctrl_result_mm.i[1]"
		;
connectAttr "joint8_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint8_R_rig_ctrl_result_mm.i[2]"
		;
connectAttr "joint8_R_rig_ctrl_result_mm.o" "joint8_R_rig_ctrl_result_dm.imat";
connectAttr "joint8_R_rig_ctrl_jaw_R_mm1.tmat" "joint8_R_rig_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "joint8_R_rig_ctrl_offset.im" "joint8_R_rig_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_rig_ctrl.matrixSum" "joint8_R_rig_ctrl_jaw_R_mm1.imat";
connectAttr "joint8_R_rig_ctrl_jaw_R_mm.o" "joint8_R_rig_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "mue_if20.out" "joint8_R_rig_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_rig_ctrl.fixLip" "mue_if20.cond";
connectAttr "joint8_R_rig_ctrl.wtJaw" "mue_if20.ib";
connectAttr "joint8_R_rig_sdk_ctrl.m" "joint8_R_rig_ctrl_result_R_mm.i[0]";
connectAttr "joint8_R_rig_ctrl_lerpMatJaw_R_lm.output" "joint8_R_rig_ctrl_result_R_mm.i[1]"
		;
connectAttr "joint8_R_rig_ctrl_lerpMatTopCorner_lm.output" "joint8_R_rig_ctrl_result_R_mm.i[2]"
		;
connectAttr "joint8_R_rig_ctrl_result_R_mm.o" "joint8_R_rig_ctrl_result_R_dm.imat"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint1_rig_ctrl_constrainS_mm.i[1]";
connectAttr "joint1_rig_ctrl_constrainS_mm.o" "joint1_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint1_rig_ctrl_constrainS_dm.os" "joint1_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint1_rig_ctrl.s" "joint1_rig_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "joint1_rig_ctrl_multiplyScaleJawTweak_md.o" "joint1_rig_ctrl_multiplyScaleJawTweakMain_md.i1"
		;
connectAttr "joint1_rig_main_ctrl.s" "joint1_rig_ctrl_multiplyScaleJawTweakMain_md.i2"
		;
connectAttr "joint1_rig_ctrl_multiplyScaleJawTweakMain_md.o" "joint1_rig_ctrl_constrainS_md.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint1_rig_ctrl_constrainS_md.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint6_rig_ctrl_constrainS_mm.i[1]";
connectAttr "joint6_rig_ctrl_constrainS_mm.o" "joint6_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint6_rig_ctrl_constrainS_dm.os" "joint6_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint6_rig_ctrl.s" "joint6_rig_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "joint6_rig_ctrl_multiplyScaleJawTweak_md.o" "joint6_rig_ctrl_multiplyScaleJawTweakMain_md.i1"
		;
connectAttr "joint6_rig_main_ctrl.s" "joint6_rig_ctrl_multiplyScaleJawTweakMain_md.i2"
		;
connectAttr "joint6_rig_ctrl_multiplyScaleJawTweakMain_md.o" "joint6_rig_ctrl_constrainS_md.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint6_rig_ctrl_constrainS_md.i2";
connectAttr "joint1_rig_ctrl.matrixSum" "joint1_rig_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_root_ctrl.matrixSum" "joint1_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint1_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint1_rig_ctrl_constrainR_mm.o" "joint1_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint6_rig_ctrl.matrixSum" "joint6_rig_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_root_ctrl.matrixSum" "joint6_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint6_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint6_rig_ctrl_constrainR_mm.o" "joint6_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint1_rig_ctrl.matrixSum" "joint1_rig_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_root_ctrl.matrixSum" "joint1_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint1_rig_ctrl_constrainT_mm.o" "joint1_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint6_rig_ctrl.matrixSum" "joint6_rig_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_root_ctrl.matrixSum" "joint6_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint6_rig_ctrl_constrainT_mm.o" "joint6_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "jaw_rig_ctrl.matrixSum" "joint2_L_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint2_L_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint2_L_rig_ctrl_constrainS_mm.o" "joint2_L_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint2_L_rig_ctrl_constrainS_dm.os" "joint2_L_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint2_L_rig_ctrl.s" "joint2_L_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint2_L_rig_ctrl.wtCorner" "joint2_L_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint1_rig_main_ctrl.s" "joint2_L_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform3_main_ctrl.s" "joint2_L_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint2_L_rig_ctrl_multiplyScaleJawTweak_md.o" "joint2_L_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint2_L_rig_ctrl_lerpScaleTopCorner_lv.output" "joint2_L_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint2_L_rig_ctrl_constrainS_md.o" "joint2_L_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint2_L_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint3_L_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint3_L_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint3_L_rig_ctrl_constrainS_mm.o" "joint3_L_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint3_L_rig_ctrl_constrainS_dm.os" "joint3_L_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint3_L_rig_ctrl.s" "joint3_L_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint3_L_rig_ctrl.wtCorner" "joint3_L_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint1_rig_main_ctrl.s" "joint3_L_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform3_main_ctrl.s" "joint3_L_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint3_L_rig_ctrl_multiplyScaleJawTweak_md.o" "joint3_L_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint3_L_rig_ctrl_lerpScaleTopCorner_lv.output" "joint3_L_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint3_L_rig_ctrl_constrainS_md.o" "joint3_L_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint3_L_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint7_L_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint7_L_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint7_L_rig_ctrl_constrainS_mm.o" "joint7_L_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint7_L_rig_ctrl_constrainS_dm.os" "joint7_L_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint7_L_rig_ctrl.s" "joint7_L_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint7_L_rig_ctrl.wtCorner" "joint7_L_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint6_rig_main_ctrl.s" "joint7_L_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform3_main_ctrl.s" "joint7_L_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint7_L_rig_ctrl_multiplyScaleJawTweak_md.o" "joint7_L_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint7_L_rig_ctrl_lerpScaleTopCorner_lv.output" "joint7_L_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint7_L_rig_ctrl_constrainS_md.o" "joint7_L_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint7_L_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint8_L_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint8_L_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint8_L_rig_ctrl_constrainS_mm.o" "joint8_L_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint8_L_rig_ctrl_constrainS_dm.os" "joint8_L_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint8_L_rig_ctrl.s" "joint8_L_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint8_L_rig_ctrl.wtCorner" "joint8_L_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint6_rig_main_ctrl.s" "joint8_L_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform3_main_ctrl.s" "joint8_L_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint8_L_rig_ctrl_multiplyScaleJawTweak_md.o" "joint8_L_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint8_L_rig_ctrl_lerpScaleTopCorner_lv.output" "joint8_L_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint8_L_rig_ctrl_constrainS_md.o" "joint8_L_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint8_L_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint2_R_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint2_R_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint2_R_rig_ctrl_constrainS_mm.o" "joint2_R_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint2_R_rig_ctrl_constrainS_dm.os" "joint2_R_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint2_R_rig_ctrl.s" "joint2_R_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint2_R_rig_ctrl.wtCorner" "joint2_R_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint1_rig_main_ctrl.s" "joint2_R_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform4_main_ctrl.s" "joint2_R_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint2_R_rig_ctrl_multiplyScaleJawTweak_md.o" "joint2_R_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint2_R_rig_ctrl_lerpScaleTopCorner_lv.output" "joint2_R_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint2_R_rig_ctrl_constrainS_md.o" "joint2_R_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint2_R_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint3_R_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint3_R_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint3_R_rig_ctrl_constrainS_mm.o" "joint3_R_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint3_R_rig_ctrl_constrainS_dm.os" "joint3_R_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint3_R_rig_ctrl.s" "joint3_R_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint3_R_rig_ctrl.wtCorner" "joint3_R_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint1_rig_main_ctrl.s" "joint3_R_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform4_main_ctrl.s" "joint3_R_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint3_R_rig_ctrl_multiplyScaleJawTweak_md.o" "joint3_R_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint3_R_rig_ctrl_lerpScaleTopCorner_lv.output" "joint3_R_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint3_R_rig_ctrl_constrainS_md.o" "joint3_R_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint3_R_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint7_R_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint7_R_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint7_R_rig_ctrl_constrainS_mm.o" "joint7_R_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint7_R_rig_ctrl_constrainS_dm.os" "joint7_R_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint7_R_rig_ctrl.s" "joint7_R_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint7_R_rig_ctrl.wtCorner" "joint7_R_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint6_rig_main_ctrl.s" "joint7_R_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform4_main_ctrl.s" "joint7_R_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint7_R_rig_ctrl_multiplyScaleJawTweak_md.o" "joint7_R_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint7_R_rig_ctrl_lerpScaleTopCorner_lv.output" "joint7_R_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint7_R_rig_ctrl_constrainS_md.o" "joint7_R_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint7_R_rig_ctrl_constrainS_md1.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "joint8_R_rig_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_root_ctrl.matrixSum" "joint8_R_rig_ctrl_constrainS_mm.i[2]";
connectAttr "joint8_R_rig_ctrl_constrainS_mm.o" "joint8_R_rig_ctrl_constrainS_dm.imat"
		;
connectAttr "joint8_R_rig_ctrl_constrainS_dm.os" "joint8_R_rig_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "joint8_R_rig_ctrl.s" "joint8_R_rig_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "joint8_R_rig_ctrl.wtCorner" "joint8_R_rig_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "joint6_rig_main_ctrl.s" "joint8_R_rig_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "transform4_main_ctrl.s" "joint8_R_rig_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "joint8_R_rig_ctrl_multiplyScaleJawTweak_md.o" "joint8_R_rig_ctrl_constrainS_md.i1"
		;
connectAttr "joint8_R_rig_ctrl_lerpScaleTopCorner_lv.output" "joint8_R_rig_ctrl_constrainS_md.i2"
		;
connectAttr "joint8_R_rig_ctrl_constrainS_md.o" "joint8_R_rig_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_root_ctrl.s" "joint8_R_rig_ctrl_constrainS_md1.i2";
connectAttr "joint2_L_rig_ctrl.matrixSum" "joint2_L_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint2_L_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint2_L_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint2_L_rig_ctrl_constrainR_mm.o" "joint2_L_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint3_L_rig_ctrl.matrixSum" "joint3_L_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint3_L_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint3_L_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint3_L_rig_ctrl_constrainR_mm.o" "joint3_L_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint7_L_rig_ctrl.matrixSum" "joint7_L_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint7_L_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint7_L_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint7_L_rig_ctrl_constrainR_mm.o" "joint7_L_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint8_L_rig_ctrl.matrixSum" "joint8_L_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint8_L_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint8_L_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint8_L_rig_ctrl_constrainR_mm.o" "joint8_L_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint2_R_rig_ctrl.matrixSum" "joint2_R_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint2_R_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint2_R_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint2_R_rig_ctrl_constrainR_mm.o" "joint2_R_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint3_R_rig_ctrl.matrixSum" "joint3_R_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint3_R_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint3_R_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint3_R_rig_ctrl_constrainR_mm.o" "joint3_R_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint7_R_rig_ctrl.matrixSum" "joint7_R_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint7_R_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint7_R_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint7_R_rig_ctrl_constrainR_mm.o" "joint7_R_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint8_R_rig_ctrl.matrixSum" "joint8_R_rig_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint8_R_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "joint8_R_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "joint8_R_rig_ctrl_constrainR_mm.o" "joint8_R_rig_ctrl_constrainR_dm.imat"
		;
connectAttr "joint2_L_rig_ctrl.matrixSum" "joint2_L_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint2_L_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint2_L_rig_ctrl_constrainT_mm.o" "joint2_L_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint3_L_rig_ctrl.matrixSum" "joint3_L_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint3_L_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint3_L_rig_ctrl_constrainT_mm.o" "joint3_L_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint7_L_rig_ctrl.matrixSum" "joint7_L_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint7_L_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint7_L_rig_ctrl_constrainT_mm.o" "joint7_L_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint8_L_rig_ctrl.matrixSum" "joint8_L_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint8_L_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint8_L_rig_ctrl_constrainT_mm.o" "joint8_L_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint2_R_rig_ctrl.matrixSum" "joint2_R_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint2_R_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint2_R_rig_ctrl_constrainT_mm.o" "joint2_R_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint3_R_rig_ctrl.matrixSum" "joint3_R_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint3_R_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint3_R_rig_ctrl_constrainT_mm.o" "joint3_R_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint7_R_rig_ctrl.matrixSum" "joint7_R_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint7_R_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint7_R_rig_ctrl_constrainT_mm.o" "joint7_R_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "joint8_R_rig_ctrl.matrixSum" "joint8_R_rig_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_root_ctrl.matrixSum" "joint8_R_rig_ctrl_constrainT_mm.i[1]";
connectAttr "joint8_R_rig_ctrl_constrainT_mm.o" "joint8_R_rig_ctrl_constrainT_dm.imat"
		;
connectAttr "mouth_root_ctrl.s" "multiplyDivide3.i1";
connectAttr "jaw_rig_ctrl.s" "multiplyDivide3.i2";
connectAttr "jaw_rig_ctrl.matrixSum" "jaw_rig_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_root_ctrl.matrixSum" "jaw_rig_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_root_ctrl_inverseScaleMatrix_im.omat" "jaw_rig_ctrl_constrainR_mm.i[2]"
		;
connectAttr "jaw_rig_ctrl_constrainR_mm.o" "jaw_rig_ctrl_constrainR_dm.imat";
connectAttr "jaw_rig_ctrl.matrixSum" "jaw_rig_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_root_ctrl.matrixSum" "jaw_rig_ctrl_constrainT_mm.i[1]";
connectAttr "jaw_rig_ctrl_constrainT_mm.o" "jaw_rig_ctrl_constrainT_dm.imat";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of mouth_worldAxis.ma
