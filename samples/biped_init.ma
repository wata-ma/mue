//Maya ASCII 2023 scene
//Name: biped_init.ma
//Last modified: Mon, Jul 06, 2026 03:31:27 PM
//Codeset: 932
file -rdi 1 -ns "biped" -rfn "bipedRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/biped.ma";
file -r -ns "biped" -dr 1 -rfn "bipedRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/biped.ma";
requires maya "2023";
requires "stereoCamera" "10.0";
requires "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "0AEC2DBD-48AA-F100-BC2F-7A820355E4F8";
createNode transform -s -n "persp";
	rename -uid "0DE135C8-45D6-F346-DA73-909BDDA28D83";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 179.4557551964761 88.928022491408058 93.506820035616499 ;
	setAttr ".r" -type "double3" -18.93835272960931 65.400000000000901 3.8202035027766249e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "EB3AA994-4A42-506A-F048-B7BF7F93FBD1";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 207.31331423116586;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 56.706473415792658 128.06541237918719 -2.9141409878804083 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "B05C4F2D-42A7-CE91-827D-0B809E2E54AE";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "C0524D02-43F7-2BCD-996A-69909E75A3E8";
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
	rename -uid "ECCD4273-4B57-BB9F-D33E-8A93B005B9B2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "5A474040-4F8A-F313-D58B-BB8DBC40C6A6";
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
	rename -uid "98550DAC-47A1-6540-42AC-05ABC26251DD";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "212ACB94-42D9-C02E-D606-CABCE3DCFCF4";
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
createNode lightLinker -s -n "lightLinker1";
	rename -uid "1E002096-49A6-BF51-EFEA-0691D8F5FF44";
	setAttr -s 93 ".lnk";
	setAttr -s 93 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "AE6282B3-4D4D-9A80-88C0-3C89CC8BAA18";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 1 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "F0BFE584-487D-F257-EAD4-579A04800AE3";
createNode displayLayerManager -n "layerManager";
	rename -uid "CADF2013-41C0-2379-044D-069C0264B35E";
createNode displayLayer -n "defaultLayer";
	rename -uid "944F349A-4B74-0FB0-BB29-30A7C0FBA035";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "53E3E989-4B0D-5183-661B-F48C318B889D";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "7D0FE69D-4102-7EEB-D16B-8B9576BFA05D";
	setAttr ".g" yes;
createNode reference -n "bipedRN";
	rename -uid "347028FA-412B-C65C-47D0-A2B87FF14B98";
	setAttr ".ed" -type "dataReferenceEdits" 
		"bipedRN"
		"bipedRN" 0
		"bipedRN" 104
		2 "|biped:root" "translate" " -type \"double3\" 0 0 0"
		2 "|biped:root" "rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root" "scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis" "translate" " -type \"double3\" 0 94.22032545952205851 1.54604609002550308"
		
		2 "|biped:root|biped:pelvis" "rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis" "scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01" "translate" " -type \"double3\" 0 0 0"
		
		2 "|biped:root|biped:pelvis|biped:spine_01" "rotate" " -type \"double3\" 0 0 0"
		
		2 "|biped:root|biped:pelvis|biped:spine_01" "scale" " -type \"double3\" 1 1 1"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02" "translate" " -type \"double3\" 2.91812340116837277 0 0"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02" "rotate" " -type \"double3\" 0 0 0"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02" "scale" " -type \"double3\" 1 1 1"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03" 
		"translate" " -type \"double3\" 9.71518586812453577 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"translate" " -type \"double3\" 8.5184919280250142 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck" 
		"translate" " -type \"double3\" 14.27701265715523959 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head" 
		"translate" " -type \"double3\" 10.10690652157693137 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:neck|biped:head" 
		"scale" " -type \"double3\" 1.00000000000001266 0.99999999999999156 0.99999999999997169"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l" 
		"translate" " -type \"double3\" 13.53799999999998249 -1.26900000000000057 0.86900000000002109"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l" 
		"translate" " -type \"double3\" 6.39757266814489078 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l" 
		"translate" " -type \"double3\" 22.79762608763462595 -6.0922897091586492e-06 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l" 
		"translate" " -type \"double3\" 22.83911383452573673 -1.0394984428785392e-08 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l" 
		"scale" " -type \"double3\" 0.99999999999999978 0.99999999999999978 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l" 
		"translate" " -type \"double3\" 0.80837103914600306 -0.22511156073971961 1.85019150669310761"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l" 
		"scale" " -type \"double3\" 0.99999999999999445 1.00000000000000155 1.00000000000001243"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l" 
		"translate" " -type \"double3\" 4.53705865051223611 0 9.9730357305816142e-10"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l" 
		"scale" " -type \"double3\" 0.99999999999998368 1.00000000000001554 1.00000000000002554"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l|biped:index_02_l" 
		"translate" " -type \"double3\" 3.53308581313245895 -6.8305356926146032e-09 7.7636741480091587e-10"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l|biped:index_02_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l|biped:index_02_l" 
		"scale" " -type \"double3\" 0.99999999999996225 1.00000000000004374 1.0000000000000524"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l|biped:index_02_l|biped:index_03_l" 
		"translate" " -type \"double3\" 1.80944676685498962 -1.8084909125803961e-09 3.9807446228223853e-10"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l|biped:index_02_l|biped:index_03_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:index_metacarpal_l|biped:index_01_l|biped:index_02_l|biped:index_03_l" 
		"scale" " -type \"double3\" 0.99999999999991873 1.00000000000009948 1.00000000000010614"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l" 
		"translate" " -type \"double3\" 0.79513284657880234 -0.061318373926695813 0.32716510694172674"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l" 
		"scale" " -type \"double3\" 0.99999999999999456 1.00000000000000178 1.00000000000001221"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l" 
		"translate" " -type \"double3\" 4.21319003556156702 0 9.2619245606329059e-10"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l" 
		"scale" " -type \"double3\" 0.9999999999999849 1.00000000000001665 1.00000000000002509"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l|biped:middle_02_l" 
		"translate" " -type \"double3\" 4.20644100978233126 -2.9422971337123016e-08 9.2461505118990317e-10"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l|biped:middle_02_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l|biped:middle_02_l" 
		"scale" " -type \"double3\" 0.99999999999996492 1.00000000000004641 1.00000000000005129"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l|biped:middle_02_l|biped:middle_03_l" 
		"translate" " -type \"double3\" 1.89795419949981437 0 4.1737280298548285e-10"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l|biped:middle_02_l|biped:middle_03_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:middle_metacarpal_l|biped:middle_01_l|biped:middle_02_l|biped:middle_03_l" 
		"scale" " -type \"double3\" 0.99999999999992428 1.00000000000010592 1.00000000000010503"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l" 
		"translate" " -type \"double3\" 0.78899024214676672 -0.27175822007168904 -2.02701619584983561"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l" 
		"scale" " -type \"double3\" 0.99999999999999456 1.000000000000002 1.00000000000001243"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l" 
		"translate" " -type \"double3\" 3.35484439169337634 0 7.3423223057034193e-10"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l" 
		"scale" " -type \"double3\" 0.99999999999998423 1.00000000000001643 1.00000000000002687"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l|biped:pinkey_02_l" 
		"translate" " -type \"double3\" 3.42075728617590613 0 7.5198158810962923e-10"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l|biped:pinkey_02_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l|biped:pinkey_02_l" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l|biped:pinkey_02_l|biped:pinkey_03_l" 
		"translate" " -type \"double3\" 1.59437744570408313 0 3.0566070563509129e-08"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l|biped:pinkey_02_l|biped:pinkey_03_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:pinkey_metacarpal_l|biped:pinkey_01_l|biped:pinkey_02_l|biped:pinkey_03_l" 
		"scale" " -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l" 
		"translate" " -type \"double3\" 0.78749095134214286 0.072195972919161022 -1.05521200738800092"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l" 
		"scale" " -type \"double3\" 0.99999999999999456 1.00000000000000178 1.00000000000001221"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l" 
		"translate" " -type \"double3\" 3.83074335897937601 0 8.4204998529457953e-10"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l" 
		"scale" " -type \"double3\" 0.99999999999998335 1.00000000000001688 1.0000000000000262"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l|biped:ring_02_l" 
		"translate" " -type \"double3\" 4.20577423728205702 2.0815607015833848e-09 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l|biped:ring_02_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l|biped:ring_02_l" 
		"scale" " -type \"double3\" 0.99999999999996103 1.00000000000004707 1.00000000000005551"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l|biped:ring_02_l|biped:ring_03_l" 
		"translate" " -type \"double3\" 1.92583514117364274 0 3.6920312140864553e-08"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l|biped:ring_02_l|biped:ring_03_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:ring_metacarpal_l|biped:ring_01_l|biped:ring_02_l|biped:ring_03_l" 
		"scale" " -type \"double3\" 0.9999999999999164 1.00000000000010747 1.00000000000011391"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l" 
		"translate" " -type \"double3\" 0.71090067392829326 -1.06194083429062403 1.01579656250405126"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l" 
		"scale" " -type \"double3\" 0.99999999999999423 1.00000000000000155 1.00000000000001199"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l|biped:thumb_02_l" 
		"translate" " -type \"double3\" 3.5593889321189085 -4.4900616558152251e-10 1.3092460449115606e-10"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l|biped:thumb_02_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l|biped:thumb_02_l" 
		"scale" " -type \"double3\" 0.99999999999999556 1.00000000000000466 1.0000000000000242"
		
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l|biped:thumb_02_l|biped:thumb_03_l" 
		"translate" " -type \"double3\" 2.69671679892449845 -3.9487687786277093e-08 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l|biped:thumb_02_l|biped:thumb_03_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:spine_01|biped:spine_02|biped:spine_03|biped:spine_04|biped:clavicle_l|biped:upperarm_l|biped:forearm_l|biped:hand_l|biped:thumb_01_l|biped:thumb_02_l|biped:thumb_03_l" 
		"scale" " -type \"double3\" 0.99999999999999378 1.0000000000000111 1.00000000000005307"
		
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l" "translate" " -type \"double3\" 7.33494726238419847 -2.91987423248725975 -1.27760718904869952"
		
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l" "rotate" " -type \"double3\" 0 0 0"
		
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l" "scale" " -type \"double3\" 1 1 1"
		
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l" "translate" 
		" -type \"double3\" 38.01692497277863225 0 0"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l" "rotate" 
		" -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l" "scale" 
		" -type \"double3\" 1 1 1"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l" 
		"translate" " -type \"double3\" 41.14048527607089056 0 0"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l" 
		"scale" " -type \"double3\" 0.99999999999999845 0.99999999999999967 1.00000000000000044"
		
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l" 
		"translate" " -type \"double3\" 13.87967527809091628 0 0"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l" 
		"rotate" " -type \"double3\" 0 0 0"
		2 "|biped:root|biped:pelvis|biped:lowerbody|biped:thigh_l|biped:calf_l|biped:foot_l|biped:ball_l" 
		"scale" " -type \"double3\" 0.99999999999998712 1.00000000000000133 1.00000000000000933";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "427C8B12-446C-45C5-DF3B-E192509C5F93";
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
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 938\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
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
		+ "\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n"
		+ "                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n"
		+ "                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n"
		+ "                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n"
		+ "                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n"
		+ "                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 938\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 938\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "DD3B2083-4E81-C7FD-B81D-E19DE960E732";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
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
	setAttr -s 45 ".dsm";
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".ren" -type "string" "arnold";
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
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of biped_init.ma
