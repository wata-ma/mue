//Maya ASCII 2027 scene
//Name: control_shapes.ma
//Last modified: Sun, Dec 13, 2026 01:18:24 PM
//Codeset: 932
requires maya "2027";
requires -nodeType "UsdDefaultSettings" -dataType "pxrUsdStageData" "mayaUsdPlugin" "0.37.0";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.6.2";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26300)";
fileInfo "UUID" "020C5D15-44AE-17C9-0507-3DAE1D890DB7";
createNode transform -s -n "persp";
	rename -uid "FAA278FB-4B10-5A96-3EBD-66A9F9131695";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 3.4015066992345586 2.9168499517104753 9.98322661548859 ;
	setAttr ".r" -type "double3" 699.26164722144756 -6111.000000007678 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "FD148B2A-4541-6097-33D0-5299A840D0E4";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 12.231474810907903;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "AC496252-4709-C1BF-FA48-26AB34440053";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.22467899322509766 1000.1003190638352 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "D9A79FDB-42F4-61E1-8885-4E91FA078E69";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1003190638352;
	setAttr ".ow" 3.7375179089997945;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".tp" -type "double3" 0.22467899322509766 0 0 ;
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "A163C0CB-4D39-EAD2-4F7A-7498C256132A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.51666123171963718 0.00063332134345051028 1000.1045504338549 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "3513F996-4E5F-7C10-C0CF-7AAE5CD61062";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 999.90059291574335;
	setAttr ".ow" 5.5659795014151658;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".tp" -type "double3" 0.98075954293469958 0 0.2039575181116059 ;
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "683117C7-4F43-ECBC-AD46-52B7690A575D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1066476880151 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "3F26604E-4FFD-5822-C81C-119FC28CD0D3";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 999.88196869478998;
	setAttr ".ow" 9.2645095022101156;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 0.22467899322509766 0 0 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "world_axis";
	rename -uid "3B3514D4-434B-B87A-DF35-96898595A0B0";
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
createNode transform -n "eyelid_z" -p "world_axis";
	rename -uid "010413E9-4D77-933A-F917-399C5A326D24";
createNode nurbsCurve -n "eyelid_zShape" -p "eyelid_z";
	rename -uid "1BCDAD26-448E-C93B-EC6B-CAAC3BE51763";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 8 2 no 3
		13 -2 -1 0 1 2 3 4 5 6 7 8 9 10
		11
		0.87592570854342033 0.09540963300798655 9.035276194448595e-17
		6.7857323231109122e-17 0.74803775991200216 4.0005282096844104e-16
		-0.87592570854342033 0.09540963300798655 9.03527619444859e-17
		-1 5.6819198940150189e-17 2.599006425241052e-32
		-0.87592570854342033 -0.095409633007986439 -9.03527619444859e-17
		-1.1100856969603225e-16 -0.74803775991200261 -4.0005282096844124e-16
		0.87592570854342033 -0.095409633007986439 -9.03527619444859e-17
		1 -8.3968855830910392e-17 -4.9303806576313238e-32
		0.87592570854342033 0.09540963300798655 9.035276194448595e-17
		6.7857323231109122e-17 0.74803775991200216 4.0005282096844104e-16
		-0.87592570854342033 0.09540963300798655 9.03527619444859e-17
		;
createNode transform -n "eyelid_y" -p "world_axis";
	rename -uid "F9A9A10D-4FE9-E04F-976A-92914BB7A24A";
createNode nurbsCurve -n "eyelid_yShape" -p "eyelid_y";
	rename -uid "5893E818-4C5E-9C99-01CE-35BF7FE28054";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 8 2 no 3
		13 -2 -1 0 1 2 3 4 5 6 7 8 9 10
		11
		0.87592570854342033 -9.035276194448595e-17 0.09540963300798655
		6.7857323231109122e-17 -4.0005282096844104e-16 0.74803775991200216
		-0.87592570854342033 -9.03527619444859e-17 0.09540963300798655
		-1 -2.599006425241052e-32 5.6819198940150189e-17
		-0.87592570854342033 9.03527619444859e-17 -0.095409633007986439
		-1.1100856969603225e-16 4.0005282096844124e-16 -0.74803775991200261
		0.87592570854342033 9.03527619444859e-17 -0.095409633007986439
		1 4.9303806576313238e-32 -8.3968855830910392e-17
		0.87592570854342033 -9.035276194448595e-17 0.09540963300798655
		6.7857323231109122e-17 -4.0005282096844104e-16 0.74803775991200216
		-0.87592570854342033 -9.03527619444859e-17 0.09540963300798655
		;
createNode transform -n "eyelid" -p "world_axis";
	rename -uid "863607D0-4B1A-6618-5F48-91933288DE83";
createNode nurbsCurve -n "eyelidShape" -p "eyelid";
	rename -uid "B36ED51C-46ED-D6E1-8E9A-279DFAB91D35";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 8 2 no 3
		13 -2 -1 0 1 2 3 4 5 6 7 8 9 10
		11
		9.035276194448595e-17 0.09540963300798655 -0.87592570854342033
		4.0005282096844104e-16 0.74803775991200216 -6.7857323231109122e-17
		9.03527619444859e-17 0.09540963300798655 0.87592570854342033
		2.599006425241052e-32 5.6819198940150189e-17 1
		-9.03527619444859e-17 -0.095409633007986439 0.87592570854342033
		-4.0005282096844124e-16 -0.74803775991200261 1.1100856969603225e-16
		-9.03527619444859e-17 -0.095409633007986439 -0.87592570854342033
		-4.9303806576313238e-32 -8.3968855830910392e-17 -1
		9.035276194448595e-17 0.09540963300798655 -0.87592570854342033
		4.0005282096844104e-16 0.74803775991200216 -6.7857323231109122e-17
		9.03527619444859e-17 0.09540963300798655 0.87592570854342033
		;
createNode transform -n "maya";
	rename -uid "AB8B61F5-4266-ED00-E6A3-14BC31981C89";
createNode transform -n "square" -p "maya";
	rename -uid "6697FB6A-40A6-992D-4CF9-219C4F3459FD";
	setAttr ".t" -type "double3" 0 2.6094748753715331 7.266828885613787 ;
createNode nurbsCurve -n "squareShape" -p "square";
	rename -uid "E79679BF-4252-95B4-BE7C-33B489492F9E";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 4 0 no 3
		5 0 2 4 6 8
		5
		0 -1 -1
		0 -1 1
		0 1 1
		0 1 -1
		0 -1 -1
		;
createNode transform -n "square_y" -p "maya";
	rename -uid "A0244F53-4A63-23C7-4C5E-699D907E3E7B";
	setAttr ".t" -type "double3" 0 2.5891621705122851 4.1223702129700435 ;
createNode nurbsCurve -n "square_yShape" -p "square_y";
	rename -uid "3542B828-44A9-0C9D-EA33-85A86F8B3704";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 4 0 no 3
		5 0 2 4 6 8
		5
		1 0 -1
		1 0 1
		-1 0 1
		-1 0 -1
		1 0 -1
		;
createNode transform -n "octagon" -p "maya";
	rename -uid "E1DAF072-4E07-2230-28D0-4AA75C8EFE91";
	setAttr ".t" -type "double3" 0 3.0324955689310782 1.2674920402676872 ;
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
createNode transform -n "octagon_y" -p "maya";
	rename -uid "329609E3-415E-B479-09F4-00813F7205E1";
	setAttr ".t" -type "double3" 0 2.6264231726844107 -1.7992938432648362 ;
createNode nurbsCurve -n "octagon_yShape" -p "octagon_y";
	rename -uid "BA2BEE93-41F0-E7FF-A01B-EBA924039121";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 4.4408920985006262e-16 -1
		-0.70710678118654757 3.1401849173675503e-16 -0.70710678118654757
		-1 2.7192621468937821e-32 -6.123233995736766e-17
		-0.70710678118654757 -3.1401849173675498e-16 0.70710678118654746
		-1.2246467991473532e-16 -4.4408920985006262e-16 1
		0.70710678118654746 -3.1401849173675508e-16 0.70710678118654768
		1 -8.1577864406813458e-32 1.8369701987210297e-16
		0.70710678118654768 3.1401849173675493e-16 -0.70710678118654735
		0 4.4408920985006262e-16 -1
		;
createNode transform -n "cube" -p "maya";
	rename -uid "277FD7C3-47BD-9758-00AC-AD9C3CF898E6";
	setAttr ".t" -type "double3" 0 2.3866281473554656 -4.8741942256648754 ;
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
createNode transform -n "cuboid_tall" -p "maya";
	rename -uid "5A578D56-4234-0D97-9E48-71B89A454FE1";
	setAttr ".t" -type "double3" 0 2.6750517109661924 -8.0032047300205527 ;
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
createNode transform -n "cuboid_flat" -p "maya";
	rename -uid "98441A41-402C-EC00-B1E5-0B9FAAD7271B";
	setAttr ".t" -type "double3" 0 2.5099098149676253 -10.225633476717343 ;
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
createNode transform -n "bracketCross" -p "maya";
	rename -uid "3CBC6156-4963-8889-29B9-FFBB2EA65A02";
	setAttr ".v" no;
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
createNode transform -n "ik_effector" -p "maya";
	rename -uid "B635E941-42AD-52CB-D760-1B8B0B006D0F";
	setAttr ".t" -type "double3" 0 2.6110790819340748 -13.367880122713325 ;
createNode nurbsCurve -n "ik_effectorShape" -p "ik_effector";
	rename -uid "052E781A-4D3B-ABD8-BFE5-5CB97BD9F935";
	setAttr -k off ".v";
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
createNode transform -n "pole_vector" -p "maya";
	rename -uid "78B6EB48-49CB-75D9-A26E-E4ABFCE409D9";
	setAttr ".t" -type "double3" 0 3.0399156538541581 -14.847191574811712 ;
createNode nurbsCurve -n "pole_vectorShape" -p "pole_vector";
	rename -uid "38F557FB-4567-5F5A-A2C6-64AE56C5D9F5";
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
createNode transform -n "pos_x_arrow_z" -p "maya";
	rename -uid "A5709FF9-43F6-5F02-5369-8CBA9951DDD4";
	setAttr ".t" -type "double3" -1.7333333492279053 0 0 ;
	setAttr ".rp" -type "double3" 1.7333333492279053 0 0 ;
	setAttr ".sp" -type "double3" 1.7333333492279053 0 0 ;
createNode nurbsCurve -n "pos_x_arrow_zShape" -p "pos_x_arrow_z";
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
createNode transform -n "neg_x_arrow_z" -p "maya";
	rename -uid "0E078E42-4A8D-8529-9425-6688CA1BBCBB";
createNode nurbsCurve -n "neg_x_arrow_zShape" -p "neg_x_arrow_z";
	rename -uid "1933842A-4E2A-9872-87C1-F1AD4D271196";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 3 0 no 3
		4 0 1 2.0005554082040669 3.0011108164081337
		4
		1.7333333492279053 -1 0
		1.7333333492279053 1 0
		0 0 0
		1.7333333492279053 -1 0
		;
createNode transform -n "neg_y_arrow_z" -p "maya";
	rename -uid "00E082EC-40F2-59A5-7450-D7BEA0084400";
createNode nurbsCurve -n "neg_y_arrow_zShape" -p "neg_y_arrow_z";
	rename -uid "A344BCB0-4373-D76D-1287-0BB1C10E042C";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 3 0 no 3
		4 0 1 2.0005554082040669 3.0011108164081337
		4
		1 1.7333333492279053 0
		-1 1.7333333492279053 0
		0 0 0
		1 1.7333333492279053 0
		;
createNode transform -n "pos_y_arrow_z" -p "maya";
	rename -uid "236A28F0-4A8E-6BF7-EEBA-1E8C430B4FB0";
createNode nurbsCurve -n "pos_y_arrow_zShape" -p "pos_y_arrow_z";
	rename -uid "AB3FEE90-48FC-0095-2E65-82BE7A7814AD";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 3 0 no 3
		4 0 1 2.0005554082040669 3.0011108164081337
		4
		1 -1.7333333492279053 0
		-1 -1.7333333492279053 0
		0 0 0
		1 -1.7333333492279053 0
		;
createNode transform -n "ue";
	rename -uid "DEFCC322-4946-B4ED-898D-C58A4E4CD540";
	setAttr ".v" no;
createNode transform -n "square_mue" -p "ue";
	rename -uid "AB3BC22F-45F2-6F1E-1124-00B13F82E119";
createNode mesh -n "square_mueShape" -p "square_mue";
	rename -uid "C44592E4-4AB6-CD9D-131B-B48539281248";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:23]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 48 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 14 ".uvst[5].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr ".uvst[9].uvsn" -type "string" "map19";
	setAttr ".uvst[10].uvsn" -type "string" "map110";
	setAttr ".uvst[11].uvsn" -type "string" "map111";
	setAttr ".uvst[12].uvsn" -type "string" "map112";
	setAttr ".uvst[13].uvsn" -type "string" "map113";
	setAttr ".uvst[14].uvsn" -type "string" "map121";
	setAttr ".uvst[15].uvsn" -type "string" "map131";
	setAttr ".uvst[16].uvsn" -type "string" "map141";
	setAttr ".uvst[17].uvsn" -type "string" "map151";
	setAttr ".uvst[18].uvsn" -type "string" "map161";
	setAttr -s 14 ".uvst[18].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[19].uvsn" -type "string" "map171";
	setAttr ".uvst[20].uvsn" -type "string" "map181";
	setAttr ".uvst[21].uvsn" -type "string" "map191";
	setAttr ".uvst[22].uvsn" -type "string" "map1101";
	setAttr ".uvst[23].uvsn" -type "string" "map1111";
	setAttr ".uvst[24].uvsn" -type "string" "map114";
	setAttr ".uvst[25].uvsn" -type "string" "map115";
	setAttr ".uvst[26].uvsn" -type "string" "map122";
	setAttr ".uvst[27].uvsn" -type "string" "map132";
	setAttr ".uvst[28].uvsn" -type "string" "map142";
	setAttr ".uvst[29].uvsn" -type "string" "map152";
	setAttr ".uvst[30].uvsn" -type "string" "map162";
	setAttr ".uvst[31].uvsn" -type "string" "map172";
	setAttr ".uvst[32].uvsn" -type "string" "map182";
	setAttr ".uvst[33].uvsn" -type "string" "map192";
	setAttr -s 14 ".uvst[33].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[34].uvsn" -type "string" "map1102";
	setAttr ".uvst[35].uvsn" -type "string" "map1112";
	setAttr ".uvst[36].uvsn" -type "string" "map116";
	setAttr ".uvst[37].uvsn" -type "string" "map117";
	setAttr ".uvst[38].uvsn" -type "string" "map123";
	setAttr ".uvst[39].uvsn" -type "string" "map133";
	setAttr ".uvst[40].uvsn" -type "string" "map143";
	setAttr ".uvst[41].uvsn" -type "string" "map153";
	setAttr ".uvst[42].uvsn" -type "string" "map163";
	setAttr ".uvst[43].uvsn" -type "string" "map173";
	setAttr ".uvst[44].uvsn" -type "string" "map183";
	setAttr ".uvst[45].uvsn" -type "string" "map193";
	setAttr ".uvst[46].uvsn" -type "string" "map1103";
	setAttr -s 14 ".uvst[46].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[47].uvsn" -type "string" "map1113";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 32 ".pt[0:31]" -type "float3"  1.0000001 0 0 1.0000001 0 
		0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 
		0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 
		0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 
		0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 
		0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 0 0 1.0000001 
		0 0;
	setAttr -s 32 ".vt[0:31]"  -1.050000191 -1 -1.050000191 -0.95000005 -1 -1.050000191
		 -1.050000191 -1 -0.95000005 -0.95000005 -1 -0.95000005 -1.050000191 1 -0.94999981
		 -0.95000005 1 -0.94999981 -1.050000191 1 -1.050000191 -0.95000005 1 -1.050000191
		 -1.050000191 -1 0.94999981 -0.95000005 -1 0.94999981 -1.050000191 -1 1.050000191
		 -0.95000005 -1 1.050000191 -1.050000191 1 1.050000191 -0.95000005 1 1.050000191 -1.050000191 1 0.95000005
		 -0.95000005 1 0.95000005 -1.050000191 0.95000005 1.050000191 -0.95000005 0.95000005 1.050000191
		 -1.050000191 1.050000191 1.050000191 -0.95000005 1.050000191 1.050000191 -1.050000191 1.050000191 -1.050000191
		 -0.95000005 1.050000191 -1.050000191 -1.050000191 0.95000005 -1.050000191 -0.95000005 0.95000005 -1.050000191
		 -1.050000191 -1.050000191 1.050000191 -0.95000005 -1.050000191 1.050000191 -1.050000191 -0.95000005 1.050000191
		 -0.95000005 -0.95000005 1.050000191 -1.050000191 -0.95000005 -1.050000191 -0.95000005 -0.95000005 -1.050000191
		 -1.050000191 -1.050000191 -1.050000191 -0.95000005 -1.050000191 -1.050000191;
	setAttr -s 48 ".ed[0:47]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0 8 9 0 10 11 0 12 13 0 14 15 0 8 10 0 9 11 0 10 12 0
		 11 13 0 12 14 0 13 15 0 14 8 0 15 9 0 16 17 0 18 19 0 20 21 0 22 23 0 16 18 0 17 19 0
		 18 20 0 19 21 0 20 22 0 21 23 0 22 16 0 23 17 0 24 25 0 26 27 0 28 29 0 30 31 0 24 26 0
		 25 27 0 26 28 0 27 29 0 28 30 0 29 31 0 30 24 0 31 25 0;
	setAttr -s 24 -ch 96 ".fc[0:23]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 5 4 0 1 2 3
		f 4 1 7 -3 -7
		mu 5 4 3 2 4 5
		f 4 2 9 -4 -9
		mu 5 4 5 4 6 7
		f 4 3 11 -1 -11
		mu 5 4 7 6 8 9
		f 4 -12 -10 -8 -6
		mu 5 4 1 10 11 2
		f 4 10 4 6 8
		mu 5 4 12 0 3 13
		f 4 12 17 -14 -17
		mu 18 4 0 1 2 3
		f 4 13 19 -15 -19
		mu 18 4 3 2 4 5
		f 4 14 21 -16 -21
		mu 18 4 5 4 6 7
		f 4 15 23 -13 -23
		mu 18 4 7 6 8 9
		f 4 -24 -22 -20 -18
		mu 18 4 1 10 11 2
		f 4 22 16 18 20
		mu 18 4 12 0 3 13
		f 4 24 29 -26 -29
		mu 33 4 0 1 2 3
		f 4 25 31 -27 -31
		mu 33 4 3 2 4 5
		f 4 26 33 -28 -33
		mu 33 4 5 4 6 7
		f 4 27 35 -25 -35
		mu 33 4 7 6 8 9
		f 4 -36 -34 -32 -30
		mu 33 4 1 10 11 2
		f 4 34 28 30 32
		mu 33 4 12 0 3 13
		f 4 36 41 -38 -41
		mu 46 4 0 1 2 3
		f 4 37 43 -39 -43
		mu 46 4 3 2 4 5
		f 4 38 45 -40 -45
		mu 46 4 5 4 6 7
		f 4 39 47 -37 -47
		mu 46 4 7 6 8 9
		f 4 -48 -46 -44 -42
		mu 46 4 1 10 11 2
		f 4 46 40 42 44
		mu 46 4 12 0 3 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 48 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[12]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[13]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[14]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[15]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[16]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[17]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[18]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[19]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[20]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[21]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[22]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[23]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[24]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[25]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[26]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[27]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[28]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[29]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[30]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[31]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[32]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[33]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[34]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[35]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[36]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[37]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[38]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[39]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[40]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[41]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[42]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[43]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[44]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[45]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[46]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[47]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "square_y_mue" -p "ue";
	rename -uid "6B4DF322-42F3-E4FA-0221-41801632ECE2";
createNode mesh -n "square_y_mueShape" -p "square_y_mue";
	rename -uid "7B79B4B8-44C9-4874-5AC8-A4B16F767A67";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:23]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 48 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 14 ".uvst[5].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr ".uvst[9].uvsn" -type "string" "map19";
	setAttr ".uvst[10].uvsn" -type "string" "map110";
	setAttr ".uvst[11].uvsn" -type "string" "map111";
	setAttr ".uvst[12].uvsn" -type "string" "map112";
	setAttr ".uvst[13].uvsn" -type "string" "map113";
	setAttr ".uvst[14].uvsn" -type "string" "map121";
	setAttr ".uvst[15].uvsn" -type "string" "map131";
	setAttr ".uvst[16].uvsn" -type "string" "map141";
	setAttr ".uvst[17].uvsn" -type "string" "map151";
	setAttr ".uvst[18].uvsn" -type "string" "map161";
	setAttr -s 14 ".uvst[18].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[19].uvsn" -type "string" "map171";
	setAttr ".uvst[20].uvsn" -type "string" "map181";
	setAttr ".uvst[21].uvsn" -type "string" "map191";
	setAttr ".uvst[22].uvsn" -type "string" "map1101";
	setAttr ".uvst[23].uvsn" -type "string" "map1111";
	setAttr ".uvst[24].uvsn" -type "string" "map114";
	setAttr ".uvst[25].uvsn" -type "string" "map115";
	setAttr ".uvst[26].uvsn" -type "string" "map122";
	setAttr ".uvst[27].uvsn" -type "string" "map132";
	setAttr ".uvst[28].uvsn" -type "string" "map142";
	setAttr ".uvst[29].uvsn" -type "string" "map152";
	setAttr ".uvst[30].uvsn" -type "string" "map162";
	setAttr ".uvst[31].uvsn" -type "string" "map172";
	setAttr ".uvst[32].uvsn" -type "string" "map182";
	setAttr ".uvst[33].uvsn" -type "string" "map192";
	setAttr -s 14 ".uvst[33].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[34].uvsn" -type "string" "map1102";
	setAttr ".uvst[35].uvsn" -type "string" "map1112";
	setAttr ".uvst[36].uvsn" -type "string" "map116";
	setAttr ".uvst[37].uvsn" -type "string" "map117";
	setAttr ".uvst[38].uvsn" -type "string" "map123";
	setAttr ".uvst[39].uvsn" -type "string" "map133";
	setAttr ".uvst[40].uvsn" -type "string" "map143";
	setAttr ".uvst[41].uvsn" -type "string" "map153";
	setAttr ".uvst[42].uvsn" -type "string" "map163";
	setAttr ".uvst[43].uvsn" -type "string" "map173";
	setAttr ".uvst[44].uvsn" -type "string" "map183";
	setAttr ".uvst[45].uvsn" -type "string" "map193";
	setAttr ".uvst[46].uvsn" -type "string" "map1103";
	setAttr -s 14 ".uvst[46].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[47].uvsn" -type "string" "map1113";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 32 ".vt[0:31]"  1 -0.050000072 -1.050000191 1 0.050000072 -1.050000191
		 1 -0.050000072 -0.95000005 1 0.050000072 -0.95000005 -1 -0.050000072 -0.94999981
		 -1 0.050000072 -0.94999981 -1 -0.050000072 -1.050000191 -1 0.050000072 -1.050000191
		 1 -0.050000072 0.94999981 1 0.050000072 0.94999981 1 -0.050000072 1.050000191 1 0.050000072 1.050000191
		 -1 -0.050000072 1.050000191 -1 0.050000072 1.050000191 -1 -0.050000072 0.95000005
		 -1 0.050000072 0.95000005 -0.95000005 -0.050000072 1.050000191 -0.95000005 0.050000072 1.050000191
		 -1.050000191 -0.050000072 1.050000191 -1.050000191 0.050000072 1.050000191 -1.050000191 -0.050000072 -1.050000191
		 -1.050000191 0.050000072 -1.050000191 -0.95000005 -0.050000072 -1.050000191 -0.95000005 0.050000072 -1.050000191
		 1.050000191 -0.050000072 1.050000191 1.050000191 0.050000072 1.050000191 0.95000005 -0.050000072 1.050000191
		 0.95000005 0.050000072 1.050000191 0.95000005 -0.050000072 -1.050000191 0.95000005 0.050000072 -1.050000191
		 1.050000191 -0.050000072 -1.050000191 1.050000191 0.050000072 -1.050000191;
	setAttr -s 48 ".ed[0:47]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0 8 9 0 10 11 0 12 13 0 14 15 0 8 10 0 9 11 0 10 12 0
		 11 13 0 12 14 0 13 15 0 14 8 0 15 9 0 16 17 0 18 19 0 20 21 0 22 23 0 16 18 0 17 19 0
		 18 20 0 19 21 0 20 22 0 21 23 0 22 16 0 23 17 0 24 25 0 26 27 0 28 29 0 30 31 0 24 26 0
		 25 27 0 26 28 0 27 29 0 28 30 0 29 31 0 30 24 0 31 25 0;
	setAttr -s 24 -ch 96 ".fc[0:23]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 5 4 0 1 2 3
		f 4 1 7 -3 -7
		mu 5 4 3 2 4 5
		f 4 2 9 -4 -9
		mu 5 4 5 4 6 7
		f 4 3 11 -1 -11
		mu 5 4 7 6 8 9
		f 4 -12 -10 -8 -6
		mu 5 4 1 10 11 2
		f 4 10 4 6 8
		mu 5 4 12 0 3 13
		f 4 12 17 -14 -17
		mu 18 4 0 1 2 3
		f 4 13 19 -15 -19
		mu 18 4 3 2 4 5
		f 4 14 21 -16 -21
		mu 18 4 5 4 6 7
		f 4 15 23 -13 -23
		mu 18 4 7 6 8 9
		f 4 -24 -22 -20 -18
		mu 18 4 1 10 11 2
		f 4 22 16 18 20
		mu 18 4 12 0 3 13
		f 4 24 29 -26 -29
		mu 33 4 0 1 2 3
		f 4 25 31 -27 -31
		mu 33 4 3 2 4 5
		f 4 26 33 -28 -33
		mu 33 4 5 4 6 7
		f 4 27 35 -25 -35
		mu 33 4 7 6 8 9
		f 4 -36 -34 -32 -30
		mu 33 4 1 10 11 2
		f 4 34 28 30 32
		mu 33 4 12 0 3 13
		f 4 36 41 -38 -41
		mu 46 4 0 1 2 3
		f 4 37 43 -39 -43
		mu 46 4 3 2 4 5
		f 4 38 45 -40 -45
		mu 46 4 5 4 6 7
		f 4 39 47 -37 -47
		mu 46 4 7 6 8 9
		f 4 -48 -46 -44 -42
		mu 46 4 1 10 11 2
		f 4 46 40 42 44
		mu 46 4 12 0 3 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 48 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[12]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[13]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[14]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[15]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[16]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[17]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[18]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[19]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[20]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[21]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[22]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[23]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[24]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[25]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[26]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[27]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[28]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[29]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[30]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[31]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[32]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[33]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[34]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[35]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[36]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[37]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[38]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[39]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[40]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[41]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[42]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[43]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[44]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[45]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[46]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[47]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "octagon_mue" -p "ue";
	rename -uid "1B389DAB-4CC1-324B-3AE8-CE9AB21FDC00";
createNode mesh -n "octagon_mueShape" -p "octagon_mue";
	rename -uid "0E1E699F-4066-E1B4-1091-B0A6A40400B6";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:95]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 42 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr ".uvst[5].uvsn" -type "string" "map111";
	setAttr ".uvst[6].uvsn" -type "string" "map121";
	setAttr ".uvst[7].uvsn" -type "string" "map15";
	setAttr ".uvst[8].uvsn" -type "string" "map112";
	setAttr ".uvst[9].uvsn" -type "string" "map122";
	setAttr ".uvst[10].uvsn" -type "string" "map131";
	setAttr -s 32 ".uvst[10].uvsp[0:31]" -type "float2" 0 0 1 0 1 0 0 0
		 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0
		 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[11].uvsn" -type "string" "map141";
	setAttr ".uvst[12].uvsn" -type "string" "map1111";
	setAttr -s 32 ".uvst[12].uvsp[0:31]" -type "float2" 0 0 0 0 1 0 1 0
		 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0
		 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[13].uvsn" -type "string" "map1211";
	setAttr ".uvst[14].uvsn" -type "string" "map16";
	setAttr ".uvst[15].uvsn" -type "string" "map113";
	setAttr ".uvst[16].uvsn" -type "string" "map123";
	setAttr ".uvst[17].uvsn" -type "string" "map132";
	setAttr ".uvst[18].uvsn" -type "string" "map142";
	setAttr ".uvst[19].uvsn" -type "string" "map1112";
	setAttr ".uvst[20].uvsn" -type "string" "map1212";
	setAttr ".uvst[21].uvsn" -type "string" "map17";
	setAttr ".uvst[22].uvsn" -type "string" "map114";
	setAttr ".uvst[23].uvsn" -type "string" "map124";
	setAttr ".uvst[24].uvsn" -type "string" "map133";
	setAttr ".uvst[25].uvsn" -type "string" "map143";
	setAttr ".uvst[26].uvsn" -type "string" "map1113";
	setAttr ".uvst[27].uvsn" -type "string" "map1213";
	setAttr ".uvst[28].uvsn" -type "string" "map151";
	setAttr ".uvst[29].uvsn" -type "string" "map1121";
	setAttr ".uvst[30].uvsn" -type "string" "map1221";
	setAttr ".uvst[31].uvsn" -type "string" "map1311";
	setAttr -s 32 ".uvst[31].uvsp[0:31]" -type "float2" 0 0 1 0 1 0 0 0
		 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0
		 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[32].uvsn" -type "string" "map1411";
	setAttr ".uvst[33].uvsn" -type "string" "map11111";
	setAttr -s 32 ".uvst[33].uvsp[0:31]" -type "float2" 0 0 0 0 1 0 1 0
		 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0
		 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[34].uvsn" -type "string" "map12111";
	setAttr ".uvst[35].uvsn" -type "string" "map161";
	setAttr ".uvst[36].uvsn" -type "string" "map1131";
	setAttr ".uvst[37].uvsn" -type "string" "map1231";
	setAttr ".uvst[38].uvsn" -type "string" "map1321";
	setAttr ".uvst[39].uvsn" -type "string" "map1421";
	setAttr ".uvst[40].uvsn" -type "string" "map11121";
	setAttr ".uvst[41].uvsn" -type "string" "map12121";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 112 ".pt[0:111]" -type "float3"  -2.9646065 -7.4505806e-09 
		0 -2.9646065 -7.4505806e-09 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 0 7.4505806e-09 
		-2.9646065 0 7.4505806e-09 -2.9646065 0 -3.7252903e-09 -2.9646065 0 -3.7252903e-09 
		-2.9646065 -7.4505806e-09 0 -2.9646065 -7.4505806e-09 0 -2.9646065 0 0 -2.9646065 
		0 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 3.7252903e-09 0 -2.9646065 3.7252903e-09 
		0 -2.9646065 0 -7.4505806e-09 -2.9646065 0 -7.4505806e-09 -2.9646065 0 3.7252903e-09 
		-2.9646065 0 3.7252903e-09 -2.9646065 -7.4505806e-09 0 -2.9646065 -7.4505806e-09 
		0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 3.7252903e-09 
		0 -2.9646065 3.7252903e-09 0 -2.9646065 7.4505806e-09 0 -2.9646065 7.4505806e-09 
		0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 0 7.4505806e-09 -2.9646065 0 7.4505806e-09 
		-2.9646065 0 -3.7252903e-09 -2.9646065 0 -3.7252903e-09 -2.9646065 7.4505806e-09 
		0 -2.9646065 7.4505806e-09 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 
		0 0 -2.9646065 -3.7252903e-09 0 -2.9646065 -3.7252903e-09 0 -2.9646065 0 -7.4505806e-09 
		-2.9646065 0 -7.4505806e-09 -2.9646065 0 3.7252903e-09 -2.9646065 0 3.7252903e-09 
		-2.9646065 7.4505806e-09 0 -2.9646065 7.4505806e-09 0 -2.9646065 0 0 -2.9646065 0 
		0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 -3.7252903e-09 0 -2.9646065 -3.7252903e-09 
		0 -2.9646065 0 7.4505806e-09 -2.9646065 0 7.4505806e-09 -2.9646065 0 0 -2.9646065 
		0 0 -2.9646065 -7.4505806e-09 0 -2.9646065 -7.4505806e-09 0 -2.9646065 -3.7252903e-09 
		3.7252903e-09 -2.9646065 -3.7252903e-09 3.7252903e-09 -2.9646065 7.2759576e-12 7.4505806e-09 
		-2.9646065 7.2759576e-12 7.4505806e-09 -2.9646065 7.2759576e-12 0 -2.9646065 7.2759576e-12 
		0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 -3.7252903e-09 0 -2.9646065 -3.7252903e-09 
		0 -2.9646065 7.4505806e-09 0 -2.9646065 7.4505806e-09 0 -2.9646065 3.7252903e-09 
		3.7252903e-09 -2.9646065 3.7252903e-09 3.7252903e-09 -2.9646065 -7.2759576e-12 7.4505806e-09 
		-2.9646065 -7.2759576e-12 7.4505806e-09 -2.9646065 -7.2759576e-12 0 -2.9646065 -7.2759576e-12 
		0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 3.7252903e-09 0 -2.9646065 3.7252903e-09 
		0 -2.9646065 0 -7.4505806e-09 -2.9646065 0 -7.4505806e-09 -2.9646065 0 0 -2.9646065 
		0 0 -2.9646065 -7.4505806e-09 0 -2.9646065 -7.4505806e-09 0 -2.9646065 -3.7252903e-09 
		-3.7252903e-09 -2.9646065 -3.7252903e-09 -3.7252903e-09 -2.9646065 7.2759576e-12 
		-7.4505806e-09 -2.9646065 7.2759576e-12 -7.4505806e-09 -2.9646065 7.2759576e-12 0 
		-2.9646065 7.2759576e-12 0 -2.9646065 0 0 -2.9646065 0 0 -2.9646065 -3.7252903e-09 
		0 -2.9646065 -3.7252903e-09 0 -2.9646065 7.4505806e-09 0 -2.9646065 7.4505806e-09 
		0 -2.9646065 3.7252903e-09 -3.7252903e-09 -2.9646065 3.7252903e-09 -3.7252903e-09 
		-2.9646065 -7.2759576e-12 -7.4505806e-09 -2.9646065 -7.2759576e-12 -7.4505806e-09 
		-2.9646065 -7.2759576e-12 0 -2.9646065 -7.2759576e-12 0 -2.9646065 0 0 -2.9646065 
		0 0 -2.9646065 3.7252903e-09 0 -2.9646065 3.7252903e-09 0;
	setAttr -s 112 ".vt[0:111]"  2.91460657 -1.049999952 0 3.014606476 -1.049999952 0
		 2.91460657 -0.94999999 0 3.014606476 -0.94999999 0 2.91460657 -0.7260496 0.75376278
		 3.014606476 -0.7260496 0.75376278 2.91460657 -0.68778116 0.66175747 3.014606476 -0.68778116 0.66175747
		 2.91460657 -1.049999952 0.0010000467 3.014606476 -1.049999952 0.0010000467 3.014606476 -0.94999999 0.0010000467
		 2.91460657 -0.94999999 0.0010000467 2.91460657 -0.7264322 0.75283873 3.014606476 -0.7264322 0.75283873
		 3.014606476 -0.68816388 0.66083348 2.91460657 -0.68816388 0.66083348 2.91460657 -0.7260496 -0.75376278
		 3.014606476 -0.7260496 -0.75376278 2.91460657 -0.68778116 -0.66175747 3.014606476 -0.68778116 -0.66175747
		 2.91460657 -1.049999952 -0.0010000467 3.014606476 -1.049999952 -0.0010000467 3.014606476 -0.94999999 -0.0010000467
		 2.91460657 -0.94999999 -0.0010000467 2.91460657 -0.7264322 -0.75283873 3.014606476 -0.7264322 -0.75283873
		 3.014606476 -0.68816388 -0.66083348 2.91460657 -0.68816388 -0.66083348 2.91460657 1.049999952 0
		 3.014606476 1.049999952 0 2.91460657 0.94999999 0 3.014606476 0.94999999 0 2.91460657 0.7260496 0.75376278
		 3.014606476 0.7260496 0.75376278 2.91460657 0.68778116 0.66175747 3.014606476 0.68778116 0.66175747
		 2.91460657 1.049999952 0.0010000467 3.014606476 1.049999952 0.0010000467 3.014606476 0.94999999 0.0010000467
		 2.91460657 0.94999999 0.0010000467 2.91460657 0.7264322 0.75283873 3.014606476 0.7264322 0.75283873
		 3.014606476 0.68816388 0.66083348 2.91460657 0.68816388 0.66083348 2.91460657 0.7260496 -0.75376278
		 3.014606476 0.7260496 -0.75376278 2.91460657 0.68778116 -0.66175747 3.014606476 0.68778116 -0.66175747
		 2.91460657 1.049999952 -0.0010000467 3.014606476 1.049999952 -0.0010000467 3.014606476 0.94999999 -0.0010000467
		 2.91460657 0.94999999 -0.0010000467 2.91460657 0.7264322 -0.75283873 3.014606476 0.7264322 -0.75283873
		 3.014606476 0.68816388 -0.66083348 2.91460657 0.68816388 -0.66083348 2.91460657 0 1.049999952
		 3.014606476 0 1.049999952 2.91460657 0 0.94999999 3.014606476 0 0.94999999 2.91460657 0.72624093 0.75330073
		 3.014606476 0.72624093 0.75330073 2.91460657 0.68797261 0.66091281 3.014606476 0.68797261 0.66091281
		 2.91460657 0.0010000597 1.049999952 3.014606476 0.0010000597 1.049999952 3.014606476 0.0010000597 0.94999999
		 2.91460657 0.0010000597 0.94999999 2.91460657 0.72531688 0.75368339 3.014606476 0.72531688 0.75368339
		 3.014606476 0.68704855 0.66129547 2.91460657 0.68704855 0.66129547 2.91460657 -0.72624093 0.75330073
		 3.014606476 -0.72624093 0.75330073 2.91460657 -0.68797261 0.66091281 3.014606476 -0.68797261 0.66091281
		 2.91460657 -0.0010000597 1.049999952 3.014606476 -0.0010000597 1.049999952 3.014606476 -0.0010000597 0.94999999
		 2.91460657 -0.0010000597 0.94999999 2.91460657 -0.72531688 0.75368339 3.014606476 -0.72531688 0.75368339
		 3.014606476 -0.68704855 0.66129547 2.91460657 -0.68704855 0.66129547 2.91460657 0 -1.049999952
		 3.014606476 0 -1.049999952 2.91460657 0 -0.94999999 3.014606476 0 -0.94999999 2.91460657 0.72624093 -0.75330073
		 3.014606476 0.72624093 -0.75330073 2.91460657 0.68797261 -0.66091281 3.014606476 0.68797261 -0.66091281
		 2.91460657 0.0010000597 -1.049999952 3.014606476 0.0010000597 -1.049999952 3.014606476 0.0010000597 -0.94999999
		 2.91460657 0.0010000597 -0.94999999 2.91460657 0.72531688 -0.75368339 3.014606476 0.72531688 -0.75368339
		 3.014606476 0.68704855 -0.66129547 2.91460657 0.68704855 -0.66129547 2.91460657 -0.72624093 -0.75330073
		 3.014606476 -0.72624093 -0.75330073 2.91460657 -0.68797261 -0.66091281 3.014606476 -0.68797261 -0.66091281
		 2.91460657 -0.0010000597 -1.049999952 3.014606476 -0.0010000597 -1.049999952 3.014606476 -0.0010000597 -0.94999999
		 2.91460657 -0.0010000597 -0.94999999 2.91460657 -0.72531688 -0.75368339 3.014606476 -0.72531688 -0.75368339
		 3.014606476 -0.68704855 -0.66129547 2.91460657 -0.68704855 -0.66129547;
	setAttr -s 208 ".ed";
	setAttr ".ed[0:165]"  0 1 1 0 2 1 1 3 1 2 3 1 4 5 0 4 6 0 5 7 0 6 7 0 0 8 0
		 1 9 0 8 9 0 3 10 0 9 10 0 2 11 0 11 10 0 8 11 0 4 12 0 5 13 0 12 13 0 7 14 0 13 14 0
		 6 15 0 15 14 0 12 15 0 9 13 0 10 14 0 11 15 0 8 12 0 1 21 0 20 21 0 0 20 0 3 22 0
		 21 22 0 2 23 0 23 22 0 20 23 0 16 24 0 24 25 0 17 25 0 16 17 0 25 26 0 19 26 0 17 19 0
		 27 26 0 18 27 0 18 19 0 24 27 0 16 18 0 22 26 0 21 25 0 23 27 0 20 24 0 28 29 1 29 37 0
		 36 37 0 28 36 0 29 31 1 31 38 0 37 38 0 30 31 1 30 39 0 39 38 0 28 30 1 36 39 0 32 40 0
		 40 41 0 33 41 0 32 33 0 41 42 0 35 42 0 33 35 0 43 42 0 34 43 0 34 35 0 40 43 0 32 34 0
		 38 42 0 37 41 0 39 43 0 36 40 0 28 48 0 48 49 0 29 49 0 49 50 0 31 50 0 51 50 0 30 51 0
		 48 51 0 44 45 0 45 53 0 52 53 0 44 52 0 45 47 0 47 54 0 53 54 0 46 47 0 46 55 0 55 54 0
		 44 46 0 52 55 0 49 53 0 50 54 0 51 55 0 48 52 0 56 57 1 56 58 1 57 59 1 58 59 1 60 61 0
		 60 62 0 61 63 0 62 63 0 56 64 0 57 65 0 64 65 0 59 66 0 65 66 0 58 67 0 67 66 0 64 67 0
		 60 68 0 61 69 0 68 69 0 63 70 0 69 70 0 62 71 0 71 70 0 68 71 0 65 69 0 66 70 0 67 71 0
		 64 68 0 57 77 0 76 77 0 56 76 0 59 78 0 77 78 0 58 79 0 79 78 0 76 79 0 72 80 0 80 81 0
		 73 81 0 72 73 0 81 82 0 75 82 0 73 75 0 83 82 0 74 83 0 74 75 0 80 83 0 72 74 0 78 82 0
		 77 81 0 79 83 0 76 80 0 84 85 1 85 93 0 92 93 0 84 92 0 85 87 1 87 94 0 93 94 0 86 87 1
		 86 95 0 95 94 0;
	setAttr ".ed[166:207]" 84 86 1 92 95 0 88 96 0 96 97 0 89 97 0 88 89 0 97 98 0
		 91 98 0 89 91 0 99 98 0 90 99 0 90 91 0 96 99 0 88 90 0 94 98 0 93 97 0 95 99 0 92 96 0
		 84 104 0 104 105 0 85 105 0 105 106 0 87 106 0 107 106 0 86 107 0 104 107 0 100 101 0
		 101 109 0 108 109 0 100 108 0 101 103 0 103 110 0 109 110 0 102 103 0 102 111 0 111 110 0
		 100 102 0 108 111 0 105 109 0 106 110 0 107 111 0 104 108 0;
	setAttr -s 96 -ch 384 ".fc[0:95]" -type "polyFaces" 
		f 4 0 9 -11 -9
		mu 10 4 0 1 2 3
		f 4 2 11 -13 -10
		mu 10 4 1 4 5 2
		f 4 -4 13 14 -12
		mu 10 4 4 6 7 5
		f 4 -2 8 15 -14
		mu 10 4 6 0 3 7
		f 4 16 18 -18 -5
		mu 12 4 0 1 2 3
		f 4 17 20 -20 -7
		mu 12 4 3 2 4 5
		f 4 19 -23 -22 7
		mu 12 4 5 4 6 7
		f 4 21 -24 -17 5
		mu 12 4 7 6 1 0
		f 4 12 25 -21 -25
		f 4 -15 26 22 -26
		f 4 -16 27 23 -27
		f 4 10 24 -19 -28
		f 4 30 29 -29 -1
		mu 10 4 8 11 10 9
		f 4 28 32 -32 -3
		mu 10 4 9 10 13 12
		f 4 31 -35 -34 3
		mu 10 4 12 13 15 14
		f 4 33 -36 -31 1
		mu 10 4 14 15 11 8
		f 4 39 38 -38 -37
		mu 12 4 8 11 10 9
		f 4 42 41 -41 -39
		mu 12 4 11 13 12 10
		f 4 -46 44 43 -42
		mu 12 4 13 15 14 12
		f 4 -48 36 46 -45
		mu 12 4 15 8 9 14
		f 4 49 40 -49 -33
		f 4 48 -44 -51 34
		f 4 50 -47 -52 35
		f 4 51 37 -50 -30
		f 4 55 54 -54 -53
		mu 10 4 16 19 18 17
		f 4 53 58 -58 -57
		mu 10 4 17 18 21 20
		f 4 57 -62 -61 59
		mu 10 4 20 21 23 22
		f 4 60 -64 -56 62
		mu 10 4 22 23 19 16
		f 4 67 66 -66 -65
		mu 12 4 16 19 18 17
		f 4 70 69 -69 -67
		mu 12 4 19 21 20 18
		f 4 -74 72 71 -70
		mu 12 4 21 23 22 20
		f 4 -76 64 74 -73
		mu 12 4 23 16 17 22
		f 4 77 68 -77 -59
		f 4 76 -72 -79 61
		f 4 78 -75 -80 63
		f 4 79 65 -78 -55
		f 4 52 82 -82 -81
		mu 10 4 24 27 26 25
		f 4 56 84 -84 -83
		mu 10 4 27 29 28 26
		f 4 -60 86 85 -85
		mu 10 4 29 31 30 28
		f 4 -63 80 87 -87
		mu 10 4 31 24 25 30
		f 4 91 90 -90 -89
		mu 12 4 24 27 26 25
		f 4 89 94 -94 -93
		mu 12 4 25 26 29 28
		f 4 93 -98 -97 95
		mu 12 4 28 29 31 30
		f 4 96 -100 -92 98
		mu 12 4 30 31 27 24
		f 4 83 101 -95 -101
		f 4 -86 102 97 -102
		f 4 -88 103 99 -103
		f 4 81 100 -91 -104
		f 4 104 113 -115 -113
		mu 31 4 0 1 2 3
		f 4 106 115 -117 -114
		mu 31 4 1 4 5 2
		f 4 -108 117 118 -116
		mu 31 4 4 6 7 5
		f 4 -106 112 119 -118
		mu 31 4 6 0 3 7
		f 4 120 122 -122 -109
		mu 33 4 0 1 2 3
		f 4 121 124 -124 -111
		mu 33 4 3 2 4 5
		f 4 123 -127 -126 111
		mu 33 4 5 4 6 7
		f 4 125 -128 -121 109
		mu 33 4 7 6 1 0
		f 4 116 129 -125 -129
		f 4 -119 130 126 -130
		f 4 -120 131 127 -131
		f 4 114 128 -123 -132
		f 4 134 133 -133 -105
		mu 31 4 8 9 10 11
		f 4 132 136 -136 -107
		mu 31 4 11 10 12 13
		f 4 135 -139 -138 107
		mu 31 4 13 12 14 15
		f 4 137 -140 -135 105
		mu 31 4 15 14 9 8
		f 4 143 142 -142 -141
		mu 33 4 8 9 10 11
		f 4 146 145 -145 -143
		mu 33 4 9 12 13 10
		f 4 -150 148 147 -146
		mu 33 4 12 14 15 13
		f 4 -152 140 150 -149
		mu 33 4 14 8 11 15
		f 4 153 144 -153 -137
		f 4 152 -148 -155 138
		f 4 154 -151 -156 139
		f 4 155 141 -154 -134
		f 4 159 158 -158 -157
		mu 31 4 16 17 18 19
		f 4 157 162 -162 -161
		mu 31 4 19 18 20 21
		f 4 161 -166 -165 163
		mu 31 4 21 20 22 23
		f 4 164 -168 -160 166
		mu 31 4 23 22 17 16
		f 4 171 170 -170 -169
		mu 33 4 16 17 18 19
		f 4 174 173 -173 -171
		mu 33 4 17 20 21 18
		f 4 -178 176 175 -174
		mu 33 4 20 22 23 21
		f 4 -180 168 178 -177
		mu 33 4 22 16 19 23
		f 4 181 172 -181 -163
		f 4 180 -176 -183 165
		f 4 182 -179 -184 167
		f 4 183 169 -182 -159
		f 4 156 186 -186 -185
		mu 31 4 24 25 26 27
		f 4 160 188 -188 -187
		mu 31 4 25 28 29 26
		f 4 -164 190 189 -189
		mu 31 4 28 30 31 29
		f 4 -167 184 191 -191
		mu 31 4 30 24 27 31
		f 4 195 194 -194 -193
		mu 33 4 24 25 26 27
		f 4 193 198 -198 -197
		mu 33 4 27 26 28 29
		f 4 197 -202 -201 199
		mu 33 4 29 28 30 31
		f 4 200 -204 -196 202
		mu 33 4 31 30 25 24
		f 4 187 205 -199 -205
		f 4 -190 206 201 -206
		f 4 -192 207 203 -207
		f 4 185 204 -195 -208;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 42 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[12]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[13]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[14]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[15]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[16]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[17]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[18]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[19]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[20]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[21]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[22]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[23]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[24]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[25]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[26]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[27]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[28]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[29]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[30]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[31]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[32]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[33]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[34]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[35]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[36]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[37]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[38]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[39]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[40]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[41]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "octagon_y_mue" -p "ue";
	rename -uid "86B917EA-4A58-2E91-3DDD-DDBC3734E370";
createNode mesh -n "octagon_y_mueShape" -p "octagon_y_mue";
	rename -uid "004D231D-42F1-068F-A7CF-51911AED66E0";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:95]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 42 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr ".uvst[5].uvsn" -type "string" "map111";
	setAttr ".uvst[6].uvsn" -type "string" "map121";
	setAttr ".uvst[7].uvsn" -type "string" "map15";
	setAttr ".uvst[8].uvsn" -type "string" "map112";
	setAttr ".uvst[9].uvsn" -type "string" "map122";
	setAttr ".uvst[10].uvsn" -type "string" "map131";
	setAttr -s 32 ".uvst[10].uvsp[0:31]" -type "float2" 0 0 1 0 1 0 0 0
		 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0
		 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[11].uvsn" -type "string" "map141";
	setAttr ".uvst[12].uvsn" -type "string" "map1111";
	setAttr -s 32 ".uvst[12].uvsp[0:31]" -type "float2" 0 0 0 0 1 0 1 0
		 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0
		 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[13].uvsn" -type "string" "map1211";
	setAttr ".uvst[14].uvsn" -type "string" "map16";
	setAttr ".uvst[15].uvsn" -type "string" "map113";
	setAttr ".uvst[16].uvsn" -type "string" "map123";
	setAttr ".uvst[17].uvsn" -type "string" "map132";
	setAttr ".uvst[18].uvsn" -type "string" "map142";
	setAttr ".uvst[19].uvsn" -type "string" "map1112";
	setAttr ".uvst[20].uvsn" -type "string" "map1212";
	setAttr ".uvst[21].uvsn" -type "string" "map17";
	setAttr ".uvst[22].uvsn" -type "string" "map114";
	setAttr ".uvst[23].uvsn" -type "string" "map124";
	setAttr ".uvst[24].uvsn" -type "string" "map133";
	setAttr ".uvst[25].uvsn" -type "string" "map143";
	setAttr ".uvst[26].uvsn" -type "string" "map1113";
	setAttr ".uvst[27].uvsn" -type "string" "map1213";
	setAttr ".uvst[28].uvsn" -type "string" "map151";
	setAttr ".uvst[29].uvsn" -type "string" "map1121";
	setAttr ".uvst[30].uvsn" -type "string" "map1221";
	setAttr ".uvst[31].uvsn" -type "string" "map1311";
	setAttr -s 32 ".uvst[31].uvsp[0:31]" -type "float2" 0 0 1 0 1 0 0 0
		 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0
		 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[32].uvsn" -type "string" "map1411";
	setAttr ".uvst[33].uvsn" -type "string" "map11111";
	setAttr -s 32 ".uvst[33].uvsp[0:31]" -type "float2" 0 0 0 0 1 0 1 0
		 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0
		 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[34].uvsn" -type "string" "map12111";
	setAttr ".uvst[35].uvsn" -type "string" "map161";
	setAttr ".uvst[36].uvsn" -type "string" "map1131";
	setAttr ".uvst[37].uvsn" -type "string" "map1231";
	setAttr ".uvst[38].uvsn" -type "string" "map1321";
	setAttr ".uvst[39].uvsn" -type "string" "map1421";
	setAttr ".uvst[40].uvsn" -type "string" "map11121";
	setAttr ".uvst[41].uvsn" -type "string" "map12121";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 112 ".pt[0:111]" -type "float3"  -1.8646066 1 0 -1.9646065 
		1.0999999 0 -1.9646065 0.90000004 0 -2.0646064 0.99999994 0 -2.1885569 0.67604965 
		7.4505806e-09 -2.2885568 0.77604955 7.4505806e-09 -2.2268255 0.6377812 -3.7252903e-09 
		-2.3268254 0.73778111 -3.7252903e-09 -1.8646066 1 0 -1.9646065 1.0999999 0 -2.0646064 
		0.99999994 0 -1.9646065 0.90000004 0 -2.1881742 0.67643225 0 -2.2881742 0.77643216 
		0 -2.3264427 0.73816383 0 -2.2264428 0.63816392 0 -2.1885569 0.67604965 -7.4505806e-09 
		-2.2885568 0.77604955 -7.4505806e-09 -2.2268255 0.6377812 3.7252903e-09 -2.3268254 
		0.73778111 3.7252903e-09 -1.8646066 1 0 -1.9646065 1.0999999 0 -2.0646064 0.99999994 
		0 -1.9646065 0.90000004 0 -2.1881742 0.67643225 0 -2.2881742 0.77643216 0 -2.3264427 
		0.73816383 0 -2.2264428 0.63816392 0 -3.9646065 -1.0999999 0 -4.0646067 -1 0 -3.8646066 
		-0.99999994 0 -3.9646065 -0.90000004 0 -3.6406562 -0.77604955 7.4505806e-09 -3.7406561 
		-0.67604965 7.4505806e-09 -3.6023877 -0.73778111 -3.7252903e-09 -3.7023876 -0.6377812 
		-3.7252903e-09 -3.9646065 -1.0999999 0 -4.0646067 -1 0 -3.9646065 -0.90000004 0 -3.8646066 
		-0.99999994 0 -3.6410389 -0.77643216 0 -3.7410388 -0.67643225 0 -3.7027702 -0.63816392 
		0 -3.6027703 -0.73816383 0 -3.6406562 -0.77604955 -7.4505806e-09 -3.7406561 -0.67604965 
		-7.4505806e-09 -3.6023877 -0.73778111 3.7252903e-09 -3.7023876 -0.6377812 3.7252903e-09 
		-3.9646065 -1.0999999 0 -4.0646067 -1 0 -3.9646065 -0.90000004 0 -3.8646066 -0.99999994 
		0 -3.6410389 -0.77643216 0 -3.7410388 -0.67643225 0 -3.7027702 -0.63816392 0 -3.6027703 
		-0.73816383 0 -2.9146066 -0.049999952 7.4505806e-09 -3.0146065 0.049999952 7.4505806e-09 
		-2.9146066 -0.049999952 0 -3.0146065 0.049999952 0 -3.6408474 -0.77624089 0 -3.7408473 
		-0.67624098 0 -3.6025791 -0.73797256 3.7252903e-09 -3.702579 -0.63797265 3.7252903e-09 
		-2.9156067 -0.05100001 7.4505806e-09 -3.0156066 0.048999894 7.4505806e-09 -3.0156066 
		0.048999894 0 -2.9156067 -0.05100001 0 -3.6399236 -0.77531683 0 -3.7399235 -0.67531693 
		0 -3.7016549 -0.6370486 0 -3.601655 -0.73704851 0 -2.1883657 0.67624098 0 -2.2883656 
		0.77624089 0 -2.226634 0.63797265 3.7252903e-09 -2.3266339 0.73797256 3.7252903e-09 
		-2.9136064 -0.048999894 7.4505806e-09 -3.0136063 0.05100001 7.4505806e-09 -3.0136063 
		0.05100001 0 -2.9136064 -0.048999894 0 -2.1892896 0.67531693 0 -2.2892895 0.77531683 
		0 -2.327558 0.73704851 0 -2.2275581 0.6370486 0 -2.9146066 -0.049999952 -7.4505806e-09 
		-3.0146065 0.049999952 -7.4505806e-09 -2.9146066 -0.049999952 0 -3.0146065 0.049999952 
		0 -3.6408474 -0.77624089 0 -3.7408473 -0.67624098 0 -3.6025791 -0.73797256 -3.7252903e-09 
		-3.702579 -0.63797265 -3.7252903e-09 -2.9156067 -0.05100001 -7.4505806e-09 -3.0156066 
		0.048999894 -7.4505806e-09 -3.0156066 0.048999894 0 -2.9156067 -0.05100001 0 -3.6399236 
		-0.77531683 0 -3.7399235 -0.67531693 0 -3.7016549 -0.6370486 0 -3.601655 -0.73704851 
		0 -2.1883657 0.67624098 0 -2.2883656 0.77624089 0 -2.226634 0.63797265 -3.7252903e-09 
		-2.3266339 0.73797256 -3.7252903e-09 -2.9136064 -0.048999894 -7.4505806e-09 -3.0136063 
		0.05100001 -7.4505806e-09 -3.0136063 0.05100001 0 -2.9136064 -0.048999894 0 -2.1892896 
		0.67531693 0 -2.2892895 0.77531683 0 -2.327558 0.73704851 0 -2.2275581 0.6370486 
		0;
	setAttr -s 112 ".vt[0:111]"  2.91460657 -1.049999952 0 3.014606476 -1.049999952 0
		 2.91460657 -0.94999999 0 3.014606476 -0.94999999 0 2.91460657 -0.7260496 0.75376278
		 3.014606476 -0.7260496 0.75376278 2.91460657 -0.68778116 0.66175747 3.014606476 -0.68778116 0.66175747
		 2.91460657 -1.049999952 0.0010000467 3.014606476 -1.049999952 0.0010000467 3.014606476 -0.94999999 0.0010000467
		 2.91460657 -0.94999999 0.0010000467 2.91460657 -0.7264322 0.75283873 3.014606476 -0.7264322 0.75283873
		 3.014606476 -0.68816388 0.66083348 2.91460657 -0.68816388 0.66083348 2.91460657 -0.7260496 -0.75376278
		 3.014606476 -0.7260496 -0.75376278 2.91460657 -0.68778116 -0.66175747 3.014606476 -0.68778116 -0.66175747
		 2.91460657 -1.049999952 -0.0010000467 3.014606476 -1.049999952 -0.0010000467 3.014606476 -0.94999999 -0.0010000467
		 2.91460657 -0.94999999 -0.0010000467 2.91460657 -0.7264322 -0.75283873 3.014606476 -0.7264322 -0.75283873
		 3.014606476 -0.68816388 -0.66083348 2.91460657 -0.68816388 -0.66083348 2.91460657 1.049999952 0
		 3.014606476 1.049999952 0 2.91460657 0.94999999 0 3.014606476 0.94999999 0 2.91460657 0.7260496 0.75376278
		 3.014606476 0.7260496 0.75376278 2.91460657 0.68778116 0.66175747 3.014606476 0.68778116 0.66175747
		 2.91460657 1.049999952 0.0010000467 3.014606476 1.049999952 0.0010000467 3.014606476 0.94999999 0.0010000467
		 2.91460657 0.94999999 0.0010000467 2.91460657 0.7264322 0.75283873 3.014606476 0.7264322 0.75283873
		 3.014606476 0.68816388 0.66083348 2.91460657 0.68816388 0.66083348 2.91460657 0.7260496 -0.75376278
		 3.014606476 0.7260496 -0.75376278 2.91460657 0.68778116 -0.66175747 3.014606476 0.68778116 -0.66175747
		 2.91460657 1.049999952 -0.0010000467 3.014606476 1.049999952 -0.0010000467 3.014606476 0.94999999 -0.0010000467
		 2.91460657 0.94999999 -0.0010000467 2.91460657 0.7264322 -0.75283873 3.014606476 0.7264322 -0.75283873
		 3.014606476 0.68816388 -0.66083348 2.91460657 0.68816388 -0.66083348 2.91460657 0 1.049999952
		 3.014606476 0 1.049999952 2.91460657 0 0.94999999 3.014606476 0 0.94999999 2.91460657 0.72624093 0.75330073
		 3.014606476 0.72624093 0.75330073 2.91460657 0.68797261 0.66091281 3.014606476 0.68797261 0.66091281
		 2.91460657 0.0010000597 1.049999952 3.014606476 0.0010000597 1.049999952 3.014606476 0.0010000597 0.94999999
		 2.91460657 0.0010000597 0.94999999 2.91460657 0.72531688 0.75368339 3.014606476 0.72531688 0.75368339
		 3.014606476 0.68704855 0.66129547 2.91460657 0.68704855 0.66129547 2.91460657 -0.72624093 0.75330073
		 3.014606476 -0.72624093 0.75330073 2.91460657 -0.68797261 0.66091281 3.014606476 -0.68797261 0.66091281
		 2.91460657 -0.0010000597 1.049999952 3.014606476 -0.0010000597 1.049999952 3.014606476 -0.0010000597 0.94999999
		 2.91460657 -0.0010000597 0.94999999 2.91460657 -0.72531688 0.75368339 3.014606476 -0.72531688 0.75368339
		 3.014606476 -0.68704855 0.66129547 2.91460657 -0.68704855 0.66129547 2.91460657 0 -1.049999952
		 3.014606476 0 -1.049999952 2.91460657 0 -0.94999999 3.014606476 0 -0.94999999 2.91460657 0.72624093 -0.75330073
		 3.014606476 0.72624093 -0.75330073 2.91460657 0.68797261 -0.66091281 3.014606476 0.68797261 -0.66091281
		 2.91460657 0.0010000597 -1.049999952 3.014606476 0.0010000597 -1.049999952 3.014606476 0.0010000597 -0.94999999
		 2.91460657 0.0010000597 -0.94999999 2.91460657 0.72531688 -0.75368339 3.014606476 0.72531688 -0.75368339
		 3.014606476 0.68704855 -0.66129547 2.91460657 0.68704855 -0.66129547 2.91460657 -0.72624093 -0.75330073
		 3.014606476 -0.72624093 -0.75330073 2.91460657 -0.68797261 -0.66091281 3.014606476 -0.68797261 -0.66091281
		 2.91460657 -0.0010000597 -1.049999952 3.014606476 -0.0010000597 -1.049999952 3.014606476 -0.0010000597 -0.94999999
		 2.91460657 -0.0010000597 -0.94999999 2.91460657 -0.72531688 -0.75368339 3.014606476 -0.72531688 -0.75368339
		 3.014606476 -0.68704855 -0.66129547 2.91460657 -0.68704855 -0.66129547;
	setAttr -s 208 ".ed";
	setAttr ".ed[0:165]"  0 1 1 0 2 1 1 3 1 2 3 1 4 5 0 4 6 0 5 7 0 6 7 0 0 8 0
		 1 9 0 8 9 0 3 10 0 9 10 0 2 11 0 11 10 0 8 11 0 4 12 0 5 13 0 12 13 0 7 14 0 13 14 0
		 6 15 0 15 14 0 12 15 0 9 13 0 10 14 0 11 15 0 8 12 0 1 21 0 20 21 0 0 20 0 3 22 0
		 21 22 0 2 23 0 23 22 0 20 23 0 16 24 0 24 25 0 17 25 0 16 17 0 25 26 0 19 26 0 17 19 0
		 27 26 0 18 27 0 18 19 0 24 27 0 16 18 0 22 26 0 21 25 0 23 27 0 20 24 0 28 29 1 29 37 0
		 36 37 0 28 36 0 29 31 1 31 38 0 37 38 0 30 31 1 30 39 0 39 38 0 28 30 1 36 39 0 32 40 0
		 40 41 0 33 41 0 32 33 0 41 42 0 35 42 0 33 35 0 43 42 0 34 43 0 34 35 0 40 43 0 32 34 0
		 38 42 0 37 41 0 39 43 0 36 40 0 28 48 0 48 49 0 29 49 0 49 50 0 31 50 0 51 50 0 30 51 0
		 48 51 0 44 45 0 45 53 0 52 53 0 44 52 0 45 47 0 47 54 0 53 54 0 46 47 0 46 55 0 55 54 0
		 44 46 0 52 55 0 49 53 0 50 54 0 51 55 0 48 52 0 56 57 1 56 58 1 57 59 1 58 59 1 60 61 0
		 60 62 0 61 63 0 62 63 0 56 64 0 57 65 0 64 65 0 59 66 0 65 66 0 58 67 0 67 66 0 64 67 0
		 60 68 0 61 69 0 68 69 0 63 70 0 69 70 0 62 71 0 71 70 0 68 71 0 65 69 0 66 70 0 67 71 0
		 64 68 0 57 77 0 76 77 0 56 76 0 59 78 0 77 78 0 58 79 0 79 78 0 76 79 0 72 80 0 80 81 0
		 73 81 0 72 73 0 81 82 0 75 82 0 73 75 0 83 82 0 74 83 0 74 75 0 80 83 0 72 74 0 78 82 0
		 77 81 0 79 83 0 76 80 0 84 85 1 85 93 0 92 93 0 84 92 0 85 87 1 87 94 0 93 94 0 86 87 1
		 86 95 0 95 94 0;
	setAttr ".ed[166:207]" 84 86 1 92 95 0 88 96 0 96 97 0 89 97 0 88 89 0 97 98 0
		 91 98 0 89 91 0 99 98 0 90 99 0 90 91 0 96 99 0 88 90 0 94 98 0 93 97 0 95 99 0 92 96 0
		 84 104 0 104 105 0 85 105 0 105 106 0 87 106 0 107 106 0 86 107 0 104 107 0 100 101 0
		 101 109 0 108 109 0 100 108 0 101 103 0 103 110 0 109 110 0 102 103 0 102 111 0 111 110 0
		 100 102 0 108 111 0 105 109 0 106 110 0 107 111 0 104 108 0;
	setAttr -s 96 -ch 384 ".fc[0:95]" -type "polyFaces" 
		f 4 0 9 -11 -9
		mu 10 4 0 1 2 3
		f 4 2 11 -13 -10
		mu 10 4 1 4 5 2
		f 4 -4 13 14 -12
		mu 10 4 4 6 7 5
		f 4 -2 8 15 -14
		mu 10 4 6 0 3 7
		f 4 16 18 -18 -5
		mu 12 4 0 1 2 3
		f 4 17 20 -20 -7
		mu 12 4 3 2 4 5
		f 4 19 -23 -22 7
		mu 12 4 5 4 6 7
		f 4 21 -24 -17 5
		mu 12 4 7 6 1 0
		f 4 12 25 -21 -25
		f 4 -15 26 22 -26
		f 4 -16 27 23 -27
		f 4 10 24 -19 -28
		f 4 30 29 -29 -1
		mu 10 4 8 11 10 9
		f 4 28 32 -32 -3
		mu 10 4 9 10 13 12
		f 4 31 -35 -34 3
		mu 10 4 12 13 15 14
		f 4 33 -36 -31 1
		mu 10 4 14 15 11 8
		f 4 39 38 -38 -37
		mu 12 4 8 11 10 9
		f 4 42 41 -41 -39
		mu 12 4 11 13 12 10
		f 4 -46 44 43 -42
		mu 12 4 13 15 14 12
		f 4 -48 36 46 -45
		mu 12 4 15 8 9 14
		f 4 49 40 -49 -33
		f 4 48 -44 -51 34
		f 4 50 -47 -52 35
		f 4 51 37 -50 -30
		f 4 55 54 -54 -53
		mu 10 4 16 19 18 17
		f 4 53 58 -58 -57
		mu 10 4 17 18 21 20
		f 4 57 -62 -61 59
		mu 10 4 20 21 23 22
		f 4 60 -64 -56 62
		mu 10 4 22 23 19 16
		f 4 67 66 -66 -65
		mu 12 4 16 19 18 17
		f 4 70 69 -69 -67
		mu 12 4 19 21 20 18
		f 4 -74 72 71 -70
		mu 12 4 21 23 22 20
		f 4 -76 64 74 -73
		mu 12 4 23 16 17 22
		f 4 77 68 -77 -59
		f 4 76 -72 -79 61
		f 4 78 -75 -80 63
		f 4 79 65 -78 -55
		f 4 52 82 -82 -81
		mu 10 4 24 27 26 25
		f 4 56 84 -84 -83
		mu 10 4 27 29 28 26
		f 4 -60 86 85 -85
		mu 10 4 29 31 30 28
		f 4 -63 80 87 -87
		mu 10 4 31 24 25 30
		f 4 91 90 -90 -89
		mu 12 4 24 27 26 25
		f 4 89 94 -94 -93
		mu 12 4 25 26 29 28
		f 4 93 -98 -97 95
		mu 12 4 28 29 31 30
		f 4 96 -100 -92 98
		mu 12 4 30 31 27 24
		f 4 83 101 -95 -101
		f 4 -86 102 97 -102
		f 4 -88 103 99 -103
		f 4 81 100 -91 -104
		f 4 104 113 -115 -113
		mu 31 4 0 1 2 3
		f 4 106 115 -117 -114
		mu 31 4 1 4 5 2
		f 4 -108 117 118 -116
		mu 31 4 4 6 7 5
		f 4 -106 112 119 -118
		mu 31 4 6 0 3 7
		f 4 120 122 -122 -109
		mu 33 4 0 1 2 3
		f 4 121 124 -124 -111
		mu 33 4 3 2 4 5
		f 4 123 -127 -126 111
		mu 33 4 5 4 6 7
		f 4 125 -128 -121 109
		mu 33 4 7 6 1 0
		f 4 116 129 -125 -129
		f 4 -119 130 126 -130
		f 4 -120 131 127 -131
		f 4 114 128 -123 -132
		f 4 134 133 -133 -105
		mu 31 4 8 9 10 11
		f 4 132 136 -136 -107
		mu 31 4 11 10 12 13
		f 4 135 -139 -138 107
		mu 31 4 13 12 14 15
		f 4 137 -140 -135 105
		mu 31 4 15 14 9 8
		f 4 143 142 -142 -141
		mu 33 4 8 9 10 11
		f 4 146 145 -145 -143
		mu 33 4 9 12 13 10
		f 4 -150 148 147 -146
		mu 33 4 12 14 15 13
		f 4 -152 140 150 -149
		mu 33 4 14 8 11 15
		f 4 153 144 -153 -137
		f 4 152 -148 -155 138
		f 4 154 -151 -156 139
		f 4 155 141 -154 -134
		f 4 159 158 -158 -157
		mu 31 4 16 17 18 19
		f 4 157 162 -162 -161
		mu 31 4 19 18 20 21
		f 4 161 -166 -165 163
		mu 31 4 21 20 22 23
		f 4 164 -168 -160 166
		mu 31 4 23 22 17 16
		f 4 171 170 -170 -169
		mu 33 4 16 17 18 19
		f 4 174 173 -173 -171
		mu 33 4 17 20 21 18
		f 4 -178 176 175 -174
		mu 33 4 20 22 23 21
		f 4 -180 168 178 -177
		mu 33 4 22 16 19 23
		f 4 181 172 -181 -163
		f 4 180 -176 -183 165
		f 4 182 -179 -184 167
		f 4 183 169 -182 -159
		f 4 156 186 -186 -185
		mu 31 4 24 25 26 27
		f 4 160 188 -188 -187
		mu 31 4 25 28 29 26
		f 4 -164 190 189 -189
		mu 31 4 28 30 31 29
		f 4 -167 184 191 -191
		mu 31 4 30 24 27 31
		f 4 195 194 -194 -193
		mu 33 4 24 25 26 27
		f 4 193 198 -198 -197
		mu 33 4 27 26 28 29
		f 4 197 -202 -201 199
		mu 33 4 29 28 30 31
		f 4 200 -204 -196 202
		mu 33 4 31 30 25 24
		f 4 187 205 -199 -205
		f 4 -190 206 201 -206
		f 4 -192 207 203 -207
		f 4 185 204 -195 -208;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 42 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[12]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[13]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[14]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[15]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[16]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[17]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[18]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[19]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[20]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[21]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[22]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[23]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[24]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[25]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[26]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[27]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[28]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[29]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[30]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[31]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[32]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[33]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[34]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[35]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[36]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[37]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[38]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[39]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[40]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[41]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "cube_mue" -p "ue";
	rename -uid "88E59F57-4210-C210-8D05-9AADAB617492";
	setAttr ".s" -type "double3" 4 4 4 ;
createNode mesh -n "cube_mueShape" -p "cube_mue";
	rename -uid "6392AE1E-4654-6733-4AFA-23B510906618";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:71]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 12 "f[2]" "f[8]" "f[14]" "f[20]" "f[26]" "f[32]" "f[38]" "f[44]" "f[50]" "f[56]" "f[62]" "f[68]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 12 "f[3]" "f[9]" "f[15]" "f[21]" "f[27]" "f[33]" "f[39]" "f[45]" "f[51]" "f[57]" "f[63]" "f[69]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 12 "f[0]" "f[6]" "f[12]" "f[18]" "f[24]" "f[30]" "f[36]" "f[42]" "f[48]" "f[54]" "f[60]" "f[66]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 12 "f[5]" "f[11]" "f[17]" "f[23]" "f[29]" "f[35]" "f[41]" "f[47]" "f[53]" "f[59]" "f[65]" "f[71]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 12 "f[4]" "f[10]" "f[16]" "f[22]" "f[28]" "f[34]" "f[40]" "f[46]" "f[52]" "f[58]" "f[64]" "f[70]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 12 "f[1]" "f[7]" "f[13]" "f[19]" "f[25]" "f[31]" "f[37]" "f[43]" "f[49]" "f[55]" "f[61]" "f[67]";
	setAttr ".pv" -type "double2" 0.4375 0.5 ;
	setAttr -s 12 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.375
		 0.25 0.625 0.25 0.375 0.5 0.625 0.5 0.375 0.75 0.625 0.75 0.375 1 0.625 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr -s 14 ".uvst[1].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr -s 14 ".uvst[2].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr -s 14 ".uvst[3].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr -s 14 ".uvst[4].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 14 ".uvst[5].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr -s 14 ".uvst[6].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr -s 14 ".uvst[7].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr -s 14 ".uvst[8].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[9].uvsn" -type "string" "map19";
	setAttr -s 14 ".uvst[9].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[10].uvsn" -type "string" "map110";
	setAttr -s 14 ".uvst[10].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[11].uvsn" -type "string" "map111";
	setAttr -s 14 ".uvst[11].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 96 ".pt[0:95]" -type "float3"  -0.7874999 0.7874999 0.71250004 
		-0.7874999 0.7874999 0.7874999 -0.78749967 0.71250004 0.7125001 -0.78749967 0.71250004 
		0.78749996 0.78749967 0.71250004 0.7125001 0.78749967 0.71250004 0.78749996 0.7874999 
		0.7874999 0.71250004 0.7874999 0.7874999 0.7874999 -0.7874999 0.7874999 -0.7874999 
		-0.7874999 0.7874999 -0.71250004 -0.78749967 0.71250004 -0.78749996 -0.78749967 0.71250004 
		-0.7125001 0.78749967 0.71250004 -0.78749996 0.78749967 0.71250004 -0.7125001 0.7874999 
		0.7874999 -0.7874999 0.7874999 0.7874999 -0.71250004 -0.78749967 -0.71250004 -0.78749996 
		-0.78749967 -0.71250004 -0.7125001 -0.7874999 -0.7874999 -0.7874999 -0.7874999 -0.7874999 
		-0.71250004 0.7874999 -0.7874999 -0.7874999 0.7874999 -0.7874999 -0.71250004 0.78749967 
		-0.71250004 -0.78749996 0.78749967 -0.71250004 -0.7125001 -0.78749967 -0.71250004 
		0.7125001 -0.78749967 -0.71250004 0.78749996 -0.7874999 -0.7874999 0.71250004 -0.7874999 
		-0.7874999 0.7874999 0.7874999 -0.7874999 0.71250004 0.7874999 -0.7874999 0.7874999 
		0.78749967 -0.71250004 0.7125001 0.78749967 -0.71250004 0.78749996 -0.71250004 0.75 
		0.7874999 -0.7874999 0.75 0.7874999 -0.71250004 0.75 0.71250004 -0.7874999 0.75 0.71250004 
		-0.71250004 -0.75 0.71250004 -0.7874999 -0.75 0.71250004 -0.71250004 -0.75 0.7874999 
		-0.7874999 -0.75 0.7874999 0.7874999 0.75 0.7874999 0.71250004 0.75 0.7874999 0.7874999 
		0.75 0.71250004 0.71250004 0.75 0.71250004 0.7874999 -0.75 0.71250004 0.71250004 
		-0.75 0.71250004 0.7874999 -0.75 0.7874999 0.71250004 -0.75 0.7874999 0.7874999 0.75 
		-0.71250004 0.71250004 0.75 -0.71250004 0.7874999 0.75 -0.7874999 0.71250004 0.75 
		-0.7874999 0.7874999 -0.75 -0.7874999 0.71250004 -0.75 -0.7874999 0.7874999 -0.75 
		-0.71250004 0.71250004 -0.75 -0.71250004 -0.71250004 0.75 -0.71250004 -0.7874999 
		0.75 -0.71250004 -0.71250004 0.75 -0.7874999 -0.7874999 0.75 -0.7874999 -0.71250004 
		-0.75 -0.7874999 -0.7874999 -0.75 -0.7874999 -0.71250004 -0.75 -0.71250004 -0.7874999 
		-0.75 -0.71250004 -0.71250015 -0.71250004 -0.78749996 -0.78749967 -0.71250004 -0.78749996 
		-0.71250004 -0.7874999 -0.7874999 -0.7874999 -0.7874999 -0.7874999 -0.71250004 -0.7874999 
		0.7874999 -0.7874999 -0.7874999 0.7874999 -0.71250015 -0.71250004 0.78749996 -0.78749967 
		-0.71250004 0.78749996 0.78749967 -0.71250004 -0.78749996 0.71250015 -0.71250004 
		-0.78749996 0.7874999 -0.7874999 -0.7874999 0.71250004 -0.7874999 -0.7874999 0.7874999 
		-0.7874999 0.7874999 0.71250004 -0.7874999 0.7874999 0.78749967 -0.71250004 0.78749996 
		0.71250015 -0.71250004 0.78749996 0.7874999 0.7874999 -0.7874999 0.71250004 0.7874999 
		-0.7874999 0.78749967 0.71250004 -0.78749996 0.71250015 0.71250004 -0.78749996 0.78749967 
		0.71250004 0.78749996 0.71250015 0.71250004 0.78749996 0.7874999 0.7874999 0.7874999 
		0.71250004 0.7874999 0.7874999 -0.71250004 0.7874999 -0.7874999 -0.7874999 0.7874999 
		-0.7874999 -0.71250015 0.71250004 -0.78749996 -0.78749967 0.71250004 -0.78749996 
		-0.71250015 0.71250004 0.78749996 -0.78749967 0.71250004 0.78749996 -0.71250004 0.7874999 
		0.7874999 -0.7874999 0.7874999 0.7874999;
	setAttr -s 96 ".vt[0:95]"  1.049999952 -1.049999952 -0.95000005 1.049999952 -1.049999952 -1.049999952
		 1.049999952 -0.95000005 -0.95000005 1.049999952 -0.95000005 -1.049999952 -1.049999952 -0.95000005 -0.94999999
		 -1.049999952 -0.95000005 -1.049999952 -1.049999952 -1.049999952 -0.94999999 -1.049999952 -1.049999952 -1.049999952
		 1.049999952 -1.049999952 1.049999952 1.049999952 -1.049999952 0.94999999 1.049999952 -0.95000005 1.049999952
		 1.049999952 -0.95000005 0.94999999 -1.049999952 -0.95000005 1.049999952 -1.049999952 -0.95000005 0.95000005
		 -1.049999952 -1.049999952 1.049999952 -1.049999952 -1.049999952 0.95000005 1.049999952 0.95000005 1.049999952
		 1.049999952 0.95000005 0.94999999 1.049999952 1.049999952 1.049999952 1.049999952 1.049999952 0.94999999
		 -1.049999952 1.049999952 1.049999952 -1.049999952 1.049999952 0.95000005 -1.049999952 0.95000005 1.049999952
		 -1.049999952 0.95000005 0.95000005 1.049999952 0.95000005 -0.95000005 1.049999952 0.95000005 -1.049999952
		 1.049999952 1.049999952 -0.95000005 1.049999952 1.049999952 -1.049999952 -1.049999952 1.049999952 -0.94999999
		 -1.049999952 1.049999952 -1.049999952 -1.049999952 0.95000005 -0.94999999 -1.049999952 0.95000005 -1.049999952
		 0.95000005 -1 -1.049999952 1.049999952 -1 -1.049999952 0.95000005 -1 -0.95000005
		 1.049999952 -1 -0.95000005 0.95000005 1 -0.94999999 1.049999952 1 -0.94999999 0.95000005 1 -1.049999952
		 1.049999952 1 -1.049999952 -1.049999952 -1 -1.049999952 -0.95000005 -1 -1.049999952
		 -1.049999952 -1 -0.95000005 -0.95000005 -1 -0.95000005 -1.049999952 1 -0.94999999
		 -0.95000005 1 -0.94999999 -1.049999952 1 -1.049999952 -0.95000005 1 -1.049999952
		 -1.049999952 -1 0.94999999 -0.95000005 -1 0.94999999 -1.049999952 -1 1.049999952
		 -0.95000005 -1 1.049999952 -1.049999952 1 1.049999952 -0.95000005 1 1.049999952 -1.049999952 1 0.95000005
		 -0.95000005 1 0.95000005 0.95000005 -1 0.94999999 1.049999952 -1 0.94999999 0.95000005 -1 1.049999952
		 1.049999952 -1 1.049999952 0.95000005 1 1.049999952 1.049999952 1 1.049999952 0.95000005 1 0.95000005
		 1.049999952 1 0.95000005 0.95000005 0.95000005 1.049999952 1.049999952 0.95000005 1.049999952
		 0.95000005 1.049999952 1.049999952 1.049999952 1.049999952 1.049999952 0.95000005 1.049999952 -1.049999952
		 1.049999952 1.049999952 -1.049999952 0.95000005 0.95000005 -1.049999952 1.049999952 0.95000005 -1.049999952
		 -1.049999952 0.95000005 1.049999952 -0.95000005 0.95000005 1.049999952 -1.049999952 1.049999952 1.049999952
		 -0.95000005 1.049999952 1.049999952 -1.049999952 1.049999952 -1.049999952 -0.95000005 1.049999952 -1.049999952
		 -1.049999952 0.95000005 -1.049999952 -0.95000005 0.95000005 -1.049999952 -1.049999952 -1.049999952 1.049999952
		 -0.95000005 -1.049999952 1.049999952 -1.049999952 -0.95000005 1.049999952 -0.95000005 -0.95000005 1.049999952
		 -1.049999952 -0.95000005 -1.049999952 -0.95000005 -0.95000005 -1.049999952 -1.049999952 -1.049999952 -1.049999952
		 -0.95000005 -1.049999952 -1.049999952 0.95000005 -1.049999952 1.049999952 1.049999952 -1.049999952 1.049999952
		 0.95000005 -0.95000005 1.049999952 1.049999952 -0.95000005 1.049999952 0.95000005 -0.95000005 -1.049999952
		 1.049999952 -0.95000005 -1.049999952 0.95000005 -1.049999952 -1.049999952 1.049999952 -1.049999952 -1.049999952;
	setAttr -s 144 ".ed[0:143]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0 8 9 0 10 11 0 12 13 0 14 15 0 8 10 0 9 11 0 10 12 0
		 11 13 0 12 14 0 13 15 0 14 8 0 15 9 0 16 17 0 18 19 0 20 21 0 22 23 0 16 18 0 17 19 0
		 18 20 0 19 21 0 20 22 0 21 23 0 22 16 0 23 17 0 24 25 0 26 27 0 28 29 0 30 31 0 24 26 0
		 25 27 0 26 28 0 27 29 0 28 30 0 29 31 0 30 24 0 31 25 0 32 33 0 34 35 0 36 37 0 38 39 0
		 32 34 0 33 35 0 34 36 0 35 37 0 36 38 0 37 39 0 38 32 0 39 33 0 40 41 0 42 43 0 44 45 0
		 46 47 0 40 42 0 41 43 0 42 44 0 43 45 0 44 46 0 45 47 0 46 40 0 47 41 0 48 49 0 50 51 0
		 52 53 0 54 55 0 48 50 0 49 51 0 50 52 0 51 53 0 52 54 0 53 55 0 54 48 0 55 49 0 56 57 0
		 58 59 0 60 61 0 62 63 0 56 58 0 57 59 0 58 60 0 59 61 0 60 62 0 61 63 0 62 56 0 63 57 0
		 64 65 0 66 67 0 68 69 0 70 71 0 64 66 0 65 67 0 66 68 0 67 69 0 68 70 0 69 71 0 70 64 0
		 71 65 0 72 73 0 74 75 0 76 77 0 78 79 0 72 74 0 73 75 0 74 76 0 75 77 0 76 78 0 77 79 0
		 78 72 0 79 73 0 80 81 0 82 83 0 84 85 0 86 87 0 80 82 0 81 83 0 82 84 0 83 85 0 84 86 0
		 85 87 0 86 80 0 87 81 0 88 89 0 90 91 0 92 93 0 94 95 0 88 90 0 89 91 0 90 92 0 91 93 0
		 92 94 0 93 95 0 94 88 0 95 89 0;
	setAttr -s 72 -ch 288 ".fc[0:71]" -type "polyFaces" 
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
		mu 0 4 12 0 2 13
		f 4 12 17 -14 -17
		mu 1 4 0 1 2 3
		f 4 13 19 -15 -19
		mu 1 4 3 2 4 5
		f 4 14 21 -16 -21
		mu 1 4 5 4 6 7
		f 4 15 23 -13 -23
		mu 1 4 7 6 8 9
		f 4 -24 -22 -20 -18
		mu 1 4 1 10 11 2
		f 4 22 16 18 20
		mu 1 4 12 0 3 13
		f 4 24 29 -26 -29
		mu 2 4 0 1 2 3
		f 4 25 31 -27 -31
		mu 2 4 3 2 4 5
		f 4 26 33 -28 -33
		mu 2 4 5 4 6 7
		f 4 27 35 -25 -35
		mu 2 4 7 6 8 9
		f 4 -36 -34 -32 -30
		mu 2 4 1 10 11 2
		f 4 34 28 30 32
		mu 2 4 12 0 3 13
		f 4 36 41 -38 -41
		mu 3 4 0 1 2 3
		f 4 37 43 -39 -43
		mu 3 4 3 2 4 5
		f 4 38 45 -40 -45
		mu 3 4 5 4 6 7
		f 4 39 47 -37 -47
		mu 3 4 7 6 8 9
		f 4 -48 -46 -44 -42
		mu 3 4 1 10 11 2
		f 4 46 40 42 44
		mu 3 4 12 0 3 13
		f 4 48 53 -50 -53
		mu 4 4 0 1 2 3
		f 4 49 55 -51 -55
		mu 4 4 3 2 4 5
		f 4 50 57 -52 -57
		mu 4 4 5 4 6 7
		f 4 51 59 -49 -59
		mu 4 4 7 6 8 9
		f 4 -60 -58 -56 -54
		mu 4 4 1 10 11 2
		f 4 58 52 54 56
		mu 4 4 12 0 3 13
		f 4 60 65 -62 -65
		mu 5 4 0 1 2 3
		f 4 61 67 -63 -67
		mu 5 4 3 2 4 5
		f 4 62 69 -64 -69
		mu 5 4 5 4 6 7
		f 4 63 71 -61 -71
		mu 5 4 7 6 8 9
		f 4 -72 -70 -68 -66
		mu 5 4 1 10 11 2
		f 4 70 64 66 68
		mu 5 4 12 0 3 13
		f 4 72 77 -74 -77
		mu 6 4 0 1 2 3
		f 4 73 79 -75 -79
		mu 6 4 3 2 4 5
		f 4 74 81 -76 -81
		mu 6 4 5 4 6 7
		f 4 75 83 -73 -83
		mu 6 4 7 6 8 9
		f 4 -84 -82 -80 -78
		mu 6 4 1 10 11 2
		f 4 82 76 78 80
		mu 6 4 12 0 3 13
		f 4 84 89 -86 -89
		mu 7 4 0 1 2 3
		f 4 85 91 -87 -91
		mu 7 4 3 2 4 5
		f 4 86 93 -88 -93
		mu 7 4 5 4 6 7
		f 4 87 95 -85 -95
		mu 7 4 7 6 8 9
		f 4 -96 -94 -92 -90
		mu 7 4 1 10 11 2
		f 4 94 88 90 92
		mu 7 4 12 0 3 13
		f 4 96 101 -98 -101
		mu 8 4 0 1 2 3
		f 4 97 103 -99 -103
		mu 8 4 3 2 4 5
		f 4 98 105 -100 -105
		mu 8 4 5 4 6 7
		f 4 99 107 -97 -107
		mu 8 4 7 6 8 9
		f 4 -108 -106 -104 -102
		mu 8 4 1 10 11 2
		f 4 106 100 102 104
		mu 8 4 12 0 3 13
		f 4 108 113 -110 -113
		mu 9 4 0 1 2 3
		f 4 109 115 -111 -115
		mu 9 4 3 2 4 5
		f 4 110 117 -112 -117
		mu 9 4 5 4 6 7
		f 4 111 119 -109 -119
		mu 9 4 7 6 8 9
		f 4 -120 -118 -116 -114
		mu 9 4 1 10 11 2
		f 4 118 112 114 116
		mu 9 4 12 0 3 13
		f 4 120 125 -122 -125
		mu 10 4 0 1 2 3
		f 4 121 127 -123 -127
		mu 10 4 3 2 4 5
		f 4 122 129 -124 -129
		mu 10 4 5 4 6 7
		f 4 123 131 -121 -131
		mu 10 4 7 6 8 9
		f 4 -132 -130 -128 -126
		mu 10 4 1 10 11 2
		f 4 130 124 126 128
		mu 10 4 12 0 3 13
		f 4 132 137 -134 -137
		mu 11 4 0 1 2 3
		f 4 133 139 -135 -139
		mu 11 4 3 2 4 5
		f 4 134 141 -136 -141
		mu 11 4 5 4 6 7
		f 4 135 143 -133 -143
		mu 11 4 7 6 8 9
		f 4 -144 -142 -140 -138
		mu 11 4 1 10 11 2
		f 4 142 136 138 140
		mu 11 4 12 0 3 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 12 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "cuboid_tall_mue" -p "ue";
	rename -uid "A8C86F2A-4133-4003-478F-9BA82120168C";
	setAttr ".s" -type "double3" 4 4 4 ;
createNode mesh -n "cuboid_tall_mueShape" -p "cuboid_tall_mue";
	rename -uid "17A26D98-4D17-CD88-03EC-939A896E84CD";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:71]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 12 "f[2]" "f[8]" "f[14]" "f[20]" "f[26]" "f[32]" "f[38]" "f[44]" "f[50]" "f[56]" "f[62]" "f[68]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 12 "f[3]" "f[9]" "f[15]" "f[21]" "f[27]" "f[33]" "f[39]" "f[45]" "f[51]" "f[57]" "f[63]" "f[69]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 12 "f[0]" "f[6]" "f[12]" "f[18]" "f[24]" "f[30]" "f[36]" "f[42]" "f[48]" "f[54]" "f[60]" "f[66]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 12 "f[5]" "f[11]" "f[17]" "f[23]" "f[29]" "f[35]" "f[41]" "f[47]" "f[53]" "f[59]" "f[65]" "f[71]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 12 "f[4]" "f[10]" "f[16]" "f[22]" "f[28]" "f[34]" "f[40]" "f[46]" "f[52]" "f[58]" "f[64]" "f[70]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 12 "f[1]" "f[7]" "f[13]" "f[19]" "f[25]" "f[31]" "f[37]" "f[43]" "f[49]" "f[55]" "f[61]" "f[67]";
	setAttr ".pv" -type "double2" 0.5 0.5 ;
	setAttr -s 12 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.375
		 0.25 0.625 0.25 0.375 0.5 0.625 0.5 0.375 0.75 0.625 0.75 0.375 1 0.625 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr -s 14 ".uvst[1].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr -s 14 ".uvst[2].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr -s 14 ".uvst[3].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr -s 14 ".uvst[4].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 14 ".uvst[5].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr -s 14 ".uvst[6].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr -s 14 ".uvst[7].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr -s 14 ".uvst[8].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[9].uvsn" -type "string" "map19";
	setAttr -s 14 ".uvst[9].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[10].uvsn" -type "string" "map110";
	setAttr -s 14 ".uvst[10].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[11].uvsn" -type "string" "map111";
	setAttr -s 14 ".uvst[11].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 96 ".pt[0:95]" -type "float3"  -0.79374999 0.91874993 0.83124995 
		-0.79374999 0.91874993 0.91874993 -0.79374999 0.83124995 0.83124995 -0.79374999 0.83124995 
		0.91874993 0.79374999 0.83124995 0.83125001 0.79374999 0.83124995 0.91874993 0.79374999 
		0.91874993 0.83125001 0.79374999 0.91874993 0.91874993 -0.79374999 0.91874993 -0.91874993 
		-0.79374999 0.91874993 -0.83125001 -0.79374999 0.83124995 -0.91874993 -0.79374999 
		0.83124995 -0.83125001 0.79374999 0.83124995 -0.91874993 0.79374999 0.83124995 -0.83124995 
		0.79374999 0.91874993 -0.91874993 0.79374999 0.91874993 -0.83124995 -0.79374999 -0.83124995 
		-0.91874993 -0.79374999 -0.83124995 -0.83125001 -0.79374999 -0.91874993 -0.91874993 
		-0.79374999 -0.91874993 -0.83125001 0.79374999 -0.91874993 -0.91874993 0.79374999 
		-0.91874993 -0.83124995 0.79374999 -0.83124995 -0.91874993 0.79374999 -0.83124995 
		-0.83124995 -0.79374999 -0.83124995 0.83124995 -0.79374999 -0.83124995 0.91874993 
		-0.79374999 -0.91874993 0.83124995 -0.79374999 -0.91874993 0.91874993 0.79374999 
		-0.91874993 0.83125001 0.79374999 -0.91874993 0.91874993 0.79374999 -0.83124995 0.83125001 
		0.79374999 -0.83124995 0.91874993 -0.70625001 0.875 0.91874993 -0.79374999 0.875 
		0.91874993 -0.70625001 0.875 0.83124995 -0.79374999 0.875 0.83124995 -0.70625001 
		-0.875 0.83125001 -0.79374999 -0.875 0.83125001 -0.70625001 -0.875 0.91874993 -0.79374999 
		-0.875 0.91874993 0.79374999 0.875 0.91874993 0.70625001 0.875 0.91874993 0.79374999 
		0.875 0.83124995 0.70625001 0.875 0.83124995 0.79374999 -0.875 0.83125001 0.70625001 
		-0.875 0.83125001 0.79374999 -0.875 0.91874993 0.70625001 -0.875 0.91874993 0.79374999 
		0.875 -0.83125001 0.70625001 0.875 -0.83125001 0.79374999 0.875 -0.91874993 0.70625001 
		0.875 -0.91874993 0.79374999 -0.875 -0.91874993 0.70625001 -0.875 -0.91874993 0.79374999 
		-0.875 -0.83124995 0.70625001 -0.875 -0.83124995 -0.70625001 0.875 -0.83125001 -0.79374999 
		0.875 -0.83125001 -0.70625001 0.875 -0.91874993 -0.79374999 0.875 -0.91874993 -0.70625001 
		-0.875 -0.91874993 -0.79374999 -0.875 -0.91874993 -0.70625001 -0.875 -0.83124995 
		-0.79374999 -0.875 -0.83124995 -0.70625001 -0.83124995 -0.91874993 -0.79374999 -0.83124995 
		-0.91874993 -0.70625001 -0.91874993 -0.91874993 -0.79374999 -0.91874993 -0.91874993 
		-0.70625001 -0.91874993 0.91874993 -0.79374999 -0.91874993 0.91874993 -0.70625001 
		-0.83124995 0.91874993 -0.79374999 -0.83124995 0.91874993 0.79374999 -0.83124995 
		-0.91874993 0.70625001 -0.83124995 -0.91874993 0.79374999 -0.91874993 -0.91874993 
		0.70625001 -0.91874993 -0.91874993 0.79374999 -0.91874993 0.91874993 0.70625001 -0.91874993 
		0.91874993 0.79374999 -0.83124995 0.91874993 0.70625001 -0.83124995 0.91874993 0.79374999 
		0.91874993 -0.91874993 0.70625001 0.91874993 -0.91874993 0.79374999 0.83124995 -0.91874993 
		0.70625001 0.83124995 -0.91874993 0.79374999 0.83124995 0.91874993 0.70625001 0.83124995 
		0.91874993 0.79374999 0.91874993 0.91874993 0.70625001 0.91874993 0.91874993 -0.70625001 
		0.91874993 -0.91874993 -0.79374999 0.91874993 -0.91874993 -0.70625001 0.83124995 
		-0.91874993 -0.79374999 0.83124995 -0.91874993 -0.70625001 0.83124995 0.91874993 
		-0.79374999 0.83124995 0.91874993 -0.70625001 0.91874993 0.91874993 -0.79374999 0.91874993 
		0.91874993;
	setAttr -s 96 ".vt[0:95]"  1.049999952 -1.049999952 -0.95000005 1.049999952 -1.049999952 -1.049999952
		 1.049999952 -0.95000005 -0.95000005 1.049999952 -0.95000005 -1.049999952 -1.049999952 -0.95000005 -0.94999999
		 -1.049999952 -0.95000005 -1.049999952 -1.049999952 -1.049999952 -0.94999999 -1.049999952 -1.049999952 -1.049999952
		 1.049999952 -1.049999952 1.049999952 1.049999952 -1.049999952 0.94999999 1.049999952 -0.95000005 1.049999952
		 1.049999952 -0.95000005 0.94999999 -1.049999952 -0.95000005 1.049999952 -1.049999952 -0.95000005 0.95000005
		 -1.049999952 -1.049999952 1.049999952 -1.049999952 -1.049999952 0.95000005 1.049999952 0.95000005 1.049999952
		 1.049999952 0.95000005 0.94999999 1.049999952 1.049999952 1.049999952 1.049999952 1.049999952 0.94999999
		 -1.049999952 1.049999952 1.049999952 -1.049999952 1.049999952 0.95000005 -1.049999952 0.95000005 1.049999952
		 -1.049999952 0.95000005 0.95000005 1.049999952 0.95000005 -0.95000005 1.049999952 0.95000005 -1.049999952
		 1.049999952 1.049999952 -0.95000005 1.049999952 1.049999952 -1.049999952 -1.049999952 1.049999952 -0.94999999
		 -1.049999952 1.049999952 -1.049999952 -1.049999952 0.95000005 -0.94999999 -1.049999952 0.95000005 -1.049999952
		 0.95000005 -1 -1.049999952 1.049999952 -1 -1.049999952 0.95000005 -1 -0.95000005
		 1.049999952 -1 -0.95000005 0.95000005 1 -0.94999999 1.049999952 1 -0.94999999 0.95000005 1 -1.049999952
		 1.049999952 1 -1.049999952 -1.049999952 -1 -1.049999952 -0.95000005 -1 -1.049999952
		 -1.049999952 -1 -0.95000005 -0.95000005 -1 -0.95000005 -1.049999952 1 -0.94999999
		 -0.95000005 1 -0.94999999 -1.049999952 1 -1.049999952 -0.95000005 1 -1.049999952
		 -1.049999952 -1 0.94999999 -0.95000005 -1 0.94999999 -1.049999952 -1 1.049999952
		 -0.95000005 -1 1.049999952 -1.049999952 1 1.049999952 -0.95000005 1 1.049999952 -1.049999952 1 0.95000005
		 -0.95000005 1 0.95000005 0.95000005 -1 0.94999999 1.049999952 -1 0.94999999 0.95000005 -1 1.049999952
		 1.049999952 -1 1.049999952 0.95000005 1 1.049999952 1.049999952 1 1.049999952 0.95000005 1 0.95000005
		 1.049999952 1 0.95000005 0.95000005 0.95000005 1.049999952 1.049999952 0.95000005 1.049999952
		 0.95000005 1.049999952 1.049999952 1.049999952 1.049999952 1.049999952 0.95000005 1.049999952 -1.049999952
		 1.049999952 1.049999952 -1.049999952 0.95000005 0.95000005 -1.049999952 1.049999952 0.95000005 -1.049999952
		 -1.049999952 0.95000005 1.049999952 -0.95000005 0.95000005 1.049999952 -1.049999952 1.049999952 1.049999952
		 -0.95000005 1.049999952 1.049999952 -1.049999952 1.049999952 -1.049999952 -0.95000005 1.049999952 -1.049999952
		 -1.049999952 0.95000005 -1.049999952 -0.95000005 0.95000005 -1.049999952 -1.049999952 -1.049999952 1.049999952
		 -0.95000005 -1.049999952 1.049999952 -1.049999952 -0.95000005 1.049999952 -0.95000005 -0.95000005 1.049999952
		 -1.049999952 -0.95000005 -1.049999952 -0.95000005 -0.95000005 -1.049999952 -1.049999952 -1.049999952 -1.049999952
		 -0.95000005 -1.049999952 -1.049999952 0.95000005 -1.049999952 1.049999952 1.049999952 -1.049999952 1.049999952
		 0.95000005 -0.95000005 1.049999952 1.049999952 -0.95000005 1.049999952 0.95000005 -0.95000005 -1.049999952
		 1.049999952 -0.95000005 -1.049999952 0.95000005 -1.049999952 -1.049999952 1.049999952 -1.049999952 -1.049999952;
	setAttr -s 144 ".ed[0:143]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0 8 9 0 10 11 0 12 13 0 14 15 0 8 10 0 9 11 0 10 12 0
		 11 13 0 12 14 0 13 15 0 14 8 0 15 9 0 16 17 0 18 19 0 20 21 0 22 23 0 16 18 0 17 19 0
		 18 20 0 19 21 0 20 22 0 21 23 0 22 16 0 23 17 0 24 25 0 26 27 0 28 29 0 30 31 0 24 26 0
		 25 27 0 26 28 0 27 29 0 28 30 0 29 31 0 30 24 0 31 25 0 32 33 0 34 35 0 36 37 0 38 39 0
		 32 34 0 33 35 0 34 36 0 35 37 0 36 38 0 37 39 0 38 32 0 39 33 0 40 41 0 42 43 0 44 45 0
		 46 47 0 40 42 0 41 43 0 42 44 0 43 45 0 44 46 0 45 47 0 46 40 0 47 41 0 48 49 0 50 51 0
		 52 53 0 54 55 0 48 50 0 49 51 0 50 52 0 51 53 0 52 54 0 53 55 0 54 48 0 55 49 0 56 57 0
		 58 59 0 60 61 0 62 63 0 56 58 0 57 59 0 58 60 0 59 61 0 60 62 0 61 63 0 62 56 0 63 57 0
		 64 65 0 66 67 0 68 69 0 70 71 0 64 66 0 65 67 0 66 68 0 67 69 0 68 70 0 69 71 0 70 64 0
		 71 65 0 72 73 0 74 75 0 76 77 0 78 79 0 72 74 0 73 75 0 74 76 0 75 77 0 76 78 0 77 79 0
		 78 72 0 79 73 0 80 81 0 82 83 0 84 85 0 86 87 0 80 82 0 81 83 0 82 84 0 83 85 0 84 86 0
		 85 87 0 86 80 0 87 81 0 88 89 0 90 91 0 92 93 0 94 95 0 88 90 0 89 91 0 90 92 0 91 93 0
		 92 94 0 93 95 0 94 88 0 95 89 0;
	setAttr -s 72 -ch 288 ".fc[0:71]" -type "polyFaces" 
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
		mu 0 4 12 0 2 13
		f 4 12 17 -14 -17
		mu 1 4 0 1 2 3
		f 4 13 19 -15 -19
		mu 1 4 3 2 4 5
		f 4 14 21 -16 -21
		mu 1 4 5 4 6 7
		f 4 15 23 -13 -23
		mu 1 4 7 6 8 9
		f 4 -24 -22 -20 -18
		mu 1 4 1 10 11 2
		f 4 22 16 18 20
		mu 1 4 12 0 3 13
		f 4 24 29 -26 -29
		mu 2 4 0 1 2 3
		f 4 25 31 -27 -31
		mu 2 4 3 2 4 5
		f 4 26 33 -28 -33
		mu 2 4 5 4 6 7
		f 4 27 35 -25 -35
		mu 2 4 7 6 8 9
		f 4 -36 -34 -32 -30
		mu 2 4 1 10 11 2
		f 4 34 28 30 32
		mu 2 4 12 0 3 13
		f 4 36 41 -38 -41
		mu 3 4 0 1 2 3
		f 4 37 43 -39 -43
		mu 3 4 3 2 4 5
		f 4 38 45 -40 -45
		mu 3 4 5 4 6 7
		f 4 39 47 -37 -47
		mu 3 4 7 6 8 9
		f 4 -48 -46 -44 -42
		mu 3 4 1 10 11 2
		f 4 46 40 42 44
		mu 3 4 12 0 3 13
		f 4 48 53 -50 -53
		mu 4 4 0 1 2 3
		f 4 49 55 -51 -55
		mu 4 4 3 2 4 5
		f 4 50 57 -52 -57
		mu 4 4 5 4 6 7
		f 4 51 59 -49 -59
		mu 4 4 7 6 8 9
		f 4 -60 -58 -56 -54
		mu 4 4 1 10 11 2
		f 4 58 52 54 56
		mu 4 4 12 0 3 13
		f 4 60 65 -62 -65
		mu 5 4 0 1 2 3
		f 4 61 67 -63 -67
		mu 5 4 3 2 4 5
		f 4 62 69 -64 -69
		mu 5 4 5 4 6 7
		f 4 63 71 -61 -71
		mu 5 4 7 6 8 9
		f 4 -72 -70 -68 -66
		mu 5 4 1 10 11 2
		f 4 70 64 66 68
		mu 5 4 12 0 3 13
		f 4 72 77 -74 -77
		mu 6 4 0 1 2 3
		f 4 73 79 -75 -79
		mu 6 4 3 2 4 5
		f 4 74 81 -76 -81
		mu 6 4 5 4 6 7
		f 4 75 83 -73 -83
		mu 6 4 7 6 8 9
		f 4 -84 -82 -80 -78
		mu 6 4 1 10 11 2
		f 4 82 76 78 80
		mu 6 4 12 0 3 13
		f 4 84 89 -86 -89
		mu 7 4 0 1 2 3
		f 4 85 91 -87 -91
		mu 7 4 3 2 4 5
		f 4 86 93 -88 -93
		mu 7 4 5 4 6 7
		f 4 87 95 -85 -95
		mu 7 4 7 6 8 9
		f 4 -96 -94 -92 -90
		mu 7 4 1 10 11 2
		f 4 94 88 90 92
		mu 7 4 12 0 3 13
		f 4 96 101 -98 -101
		mu 8 4 0 1 2 3
		f 4 97 103 -99 -103
		mu 8 4 3 2 4 5
		f 4 98 105 -100 -105
		mu 8 4 5 4 6 7
		f 4 99 107 -97 -107
		mu 8 4 7 6 8 9
		f 4 -108 -106 -104 -102
		mu 8 4 1 10 11 2
		f 4 106 100 102 104
		mu 8 4 12 0 3 13
		f 4 108 113 -110 -113
		mu 9 4 0 1 2 3
		f 4 109 115 -111 -115
		mu 9 4 3 2 4 5
		f 4 110 117 -112 -117
		mu 9 4 5 4 6 7
		f 4 111 119 -109 -119
		mu 9 4 7 6 8 9
		f 4 -120 -118 -116 -114
		mu 9 4 1 10 11 2
		f 4 118 112 114 116
		mu 9 4 12 0 3 13
		f 4 120 125 -122 -125
		mu 10 4 0 1 2 3
		f 4 121 127 -123 -127
		mu 10 4 3 2 4 5
		f 4 122 129 -124 -129
		mu 10 4 5 4 6 7
		f 4 123 131 -121 -131
		mu 10 4 7 6 8 9
		f 4 -132 -130 -128 -126
		mu 10 4 1 10 11 2
		f 4 130 124 126 128
		mu 10 4 12 0 3 13
		f 4 132 137 -134 -137
		mu 11 4 0 1 2 3
		f 4 133 139 -135 -139
		mu 11 4 3 2 4 5
		f 4 134 141 -136 -141
		mu 11 4 5 4 6 7
		f 4 135 143 -133 -143
		mu 11 4 7 6 8 9
		f 4 -144 -142 -140 -138
		mu 11 4 1 10 11 2
		f 4 142 136 138 140
		mu 11 4 12 0 3 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 12 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "pole_vector_mue" -p "ue";
	rename -uid "AFABF458-4FF5-8D8D-E9BC-A2A8362AF85B";
createNode mesh -n "pole_vector_mueShape" -p "pole_vector_mue";
	rename -uid "9ED08417-4BBB-1561-3006-7B8D9FD94A4A";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 2 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[1].gtagnm" -type "string" "sides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[1:8]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 18 ".uvst[0].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.5 2.9802322e-08 0.32322332 0.073223323 0.25000003 0.25 0.32322332 0.42677668 0.5
		 0.5 0.67677671 0.42677671 0.75 0.25 0.25 0.5 0.3125 0.5 0.375 0.5 0.4375 0.5 0.5
		 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5 0.5 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 9 ".vt[0:8]"  0.70710671 0.70710671 -2 0 0.99999988 -2
		 -0.70710671 0.70710671 -2 -0.99999988 0 -2 -0.70710671 -0.70710671 -2 0 -0.99999994 -2
		 0.70710677 -0.70710677 -2 1 0 -2 0 0 0;
	setAttr -s 16 ".ed[0:15]"  0 1 0 1 2 0 2 3 0 3 4 0 4 5 0 5 6 0 6 7 0
		 7 0 0 0 8 0 1 8 0 2 8 0 3 8 0 4 8 0 5 8 0 6 8 0 7 8 0;
	setAttr -s 9 -ch 32 ".fc[0:8]" -type "polyFaces" 
		f 8 -8 -7 -6 -5 -4 -3 -2 -1
		mu 0 8 0 7 6 5 4 3 2 1
		f 3 0 9 -9
		mu 0 3 8 9 17
		f 3 1 10 -10
		mu 0 3 9 10 17
		f 3 2 11 -11
		mu 0 3 10 11 17
		f 3 3 12 -12
		mu 0 3 11 12 17
		f 3 4 13 -13
		mu 0 3 12 13 17
		f 3 5 14 -14
		mu 0 3 13 14 17
		f 3 6 15 -15
		mu 0 3 14 15 17
		f 3 7 8 -16
		mu 0 3 15 16 17;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "circle_z_mue" -p "ue";
	rename -uid "3B9B28B6-4306-E109-CBF3-B08C56741B4F";
	addAttr -is true -ci true -k true -sn "currentUVSet" -ln "currentUVSet" -dt "string";
	setAttr -k on ".currentUVSet" -type "string" "map1";
createNode mesh -n "circle_z_mueShape" -p "circle_z_mue";
	rename -uid "955A79B0-4CDB-7EED-3FB9-67B626FBE79D";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 108 ".uvst[0].uvsp[0:107]" -type "float2" 0 0 0 2 0 4 0 6 0.013888889
		 0 0.013888889 2 0.013888889 4 0.013888889 6 0.041666668 0 0.041666668 2 0.041666668
		 4 0.041666668 6 0.083333336 0 0.083333336 2 0.083333336 4 0.083333336 6 0.125 0 0.125
		 2 0.125 4 0.125 6 0.16666667 0 0.16666667 2 0.16666667 4 0.16666667 6 0.20833333
		 0 0.20833333 2 0.20833333 4 0.20833333 6 0.25 0 0.25 2 0.25 4 0.25 6 0.29166666 0
		 0.29166666 2 0.29166666 4 0.29166666 6 0.33333334 0 0.33333334 2 0.33333334 4 0.33333334
		 6 0.375 0 0.375 2 0.375 4 0.375 6 0.41666666 0 0.41666666 2 0.41666666 4 0.41666666
		 6 0.45833334 0 0.45833334 2 0.45833334 4 0.45833334 6 0.5 0 0.5 2 0.5 4 0.5 6 0.54166669
		 0 0.54166669 2 0.54166669 4 0.54166669 6 0.58333331 0 0.58333331 2 0.58333331 4 0.58333331
		 6 0.625 0 0.625 2 0.625 4 0.625 6 0.66666669 0 0.66666669 2 0.66666669 4 0.66666669
		 6 0.70833331 0 0.70833331 2 0.70833331 4 0.70833331 6 0.75 0 0.75 2 0.75 4 0.75 6
		 0.79166669 0 0.79166669 2 0.79166669 4 0.79166669 6 0.83333331 0 0.83333331 2 0.83333331
		 4 0.83333331 6 0.875 0 0.875 2 0.875 4 0.875 6 0.91666669 0 0.91666669 2 0.91666669
		 4 0.91666669 6 0.95833331 0 0.95833331 2 0.95833331 4 0.95833331 6 0.9861111 0 0.9861111
		 2 0.9861111 4 0.9861111 6 1 0 1 2 1 4 1 6;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr -s 108 ".pt[0:107]" -type "float3"  -167.87825 2.6412599e-06 
		0.00044021106 -168.97981 1.1081969 -0.0062059164 -170.08139 2.6765629e-06 0.00044609245 
		-168.97981 -1.1081915 0.0070923567 -167.23941 0.088321686 14.720307 -168.33676 1.1970959 
		14.810246 -169.43411 0.089481354 14.913484 -168.33676 -1.0192928 14.823545 -162.15784 
		0.2622757 43.712776 -163.22188 1.3721886 43.99295 -164.28586 0.26572037 44.286427 
		-163.22188 -0.84419632 44.006248 -145.38664 0.50667572 84.446167 -146.34062 1.6182022 
		84.993622 -147.2946 0.51332855 85.554359 -146.34062 -0.59819794 85.00692 -118.7076 
		0.7165451 119.42471 -119.48652 1.8294525 120.20166 -120.26542 0.72595215 120.99192 
		-119.48652 -0.38694763 120.21496 -83.938835 0.87759399 146.26465 -84.489624 1.9915466 
		147.21771 -85.04039 0.88909912 148.1841 -84.489624 -0.22485352 147.23103 -43.449772 
		0.9788208 163.13693 -43.734879 2.0934296 164.2007 -44.019962 0.9916687 165.27782 
		-43.734879 -0.12294006 164.21402 0.00032230376 1.0133514 168.89172 0.00032230376 
		2.1281891 169.99324 0.00032230376 1.0266418 171.10809 0.00032230376 -0.088180542 
		170.00656 43.450386 0.9788208 163.1368 43.735485 2.0934296 164.20059 44.020592 0.9916687 
		165.27769 43.735485 -0.12294006 164.21391 83.9394 0.87759399 146.26445 84.490166 
		1.9915466 147.21751 85.040939 0.88909912 148.18388 84.490166 -0.22485352 147.23083 
		118.70811 0.7165451 119.42439 119.48701 1.8294449 120.20135 120.26592 0.72595215 
		120.99161 119.48701 -0.38695526 120.21465 145.38704 0.50667572 84.445801 146.34103 
		1.6182022 84.993248 147.29498 0.51332092 85.553986 146.34103 -0.59819794 85.006546 
		162.15814 0.2622757 43.712357 163.22217 1.3721886 43.992527 164.28618 0.26571655 
		44.285999 163.22217 -0.84419632 44.005825 167.87845 -2.0039783e-16 -2.2089777e-14 
		168.98 1.1081942 -0.0066491365 170.08156 -2.3271383e-17 -2.2380742e-14 168.98 -1.1081942 
		0.0066491365 162.15814 -0.2622757 -43.712357 163.22217 0.84419632 -44.005825 164.28618 
		-0.26571655 -44.285999 163.22217 -1.3721886 -43.992527 145.38704 -0.50667572 -84.445801 
		146.34103 0.59819794 -85.006546 147.29498 -0.51332092 -85.553986 146.34103 -1.6182022 
		-84.993248 118.70811 -0.7165451 -119.42439 119.48701 0.38695526 -120.21465 120.26592 
		-0.72595215 -120.99161 119.48701 -1.8294449 -120.20135 83.9394 -0.87759399 -146.26445 
		84.490166 0.22485352 -147.23083 85.040939 -0.88909912 -148.18388 84.490166 -1.9915466 
		-147.21751 43.450386 -0.9788208 -163.1368 43.735485 0.12294006 -164.21391 44.020592 
		-0.9916687 -165.27769 43.735485 -2.0934296 -164.20059 0.00032230376 -1.0133514 -168.89172 
		0.00032230376 0.088180542 -170.00656 0.00032230376 -1.0266418 -171.10809 0.00032230376 
		-2.1281891 -169.99324 -43.449772 -0.9788208 -163.13693 -43.734879 0.12294006 -164.21402 
		-44.019962 -0.9916687 -165.27782 -43.734879 -2.0934296 -164.2007 -83.938835 -0.87759399 
		-146.26465 -84.489624 0.22485352 -147.23103 -85.04039 -0.88909912 -148.1841 -84.489624 
		-1.9915466 -147.21771 -118.7076 -0.7165451 -119.42471 -119.48652 0.38694763 -120.21496 
		-120.26542 -0.72595215 -120.99192 -119.48652 -1.8294525 -120.20166 -145.38664 -0.50667572 
		-84.446167 -146.34062 0.59819794 -85.00692 -147.2946 -0.51332855 -85.554359 -146.34062 
		-1.6182022 -84.993622 -162.15784 -0.2622757 -43.712776 -163.22188 0.84419632 -44.006248 
		-164.28586 -0.26572037 -44.286427 -163.22188 -1.3721886 -43.99295 -167.23941 -0.088321686 
		-14.720307 -168.33676 1.0192928 -14.823545 -169.43411 -0.089481354 -14.913484 -168.33676 
		-1.1970959 -14.810246 -167.87825 -2.6412599e-06 -0.00044021106 -168.97981 1.1081915 
		-0.0070923567 -170.08139 -2.6765629e-06 -0.00044609245 -168.97981 -1.1081969 0.0062059164;
	setAttr -s 108 ".vt[0:107]"  168.89160156 0 -0.00044021106 169.99981689 -1.10819423 -0.00044316053
		 171.10803223 0 -0.00044609245 169.99981689 1.10819411 -0.00044316053 168.24890137 0 -14.72030735
		 169.35287476 -1.10819459 -14.81689548 170.45684814 0 -14.91348362 169.35287476 1.10819471 -14.81689548
		 163.13665771 0 -43.71277618 164.2071228 -1.1081934 -43.99959946 165.27752686 0 -44.28642654
		 164.2071228 1.1081934 -43.99959946 146.26422119 0 -84.44616699 147.22396851 -1.10819817 -85.0002746582
		 148.18370056 0 -85.55435944 147.22396851 1.10819817 -85.00026702881 119.42414856 0 -119.42471313
		 120.20776367 -1.10819817 -120.20831299 120.99136353 0 -120.99192047 120.20776367 1.10819817 -120.20830536
		 84.44551086 0 -146.26464844 84.99961853 -1.10819817 -147.22436523 85.55371094 0 -148.18409729
		 84.99961853 1.10819817 -147.22438049 43.71204376 0 -163.13693237 43.99887085 -1.10818863 -164.20735168
		 44.28567505 0 -165.27781677 43.99887085 1.10818863 -164.20736694 -0.00032424927 0 -168.89172363
		 -0.00032424927 -1.10818863 -169.99989319 -0.00032424927 0 -171.10809326 -0.00032424927 1.10818863 -169.99990845
		 -43.71266174 0 -163.13679504 -43.9994812 -1.10818863 -164.20724487 -44.28630829 0 -165.2776947
		 -43.9994812 1.10818863 -164.20726013 -84.44607544 0 -146.26445007 -85.00016784668 -1.10819817 -147.22416687
		 -85.55426788 0 -148.18388367 -85.00016784668 1.10819817 -147.22418213 -119.4246521 0 -119.42438507
		 -120.20826721 -1.10819817 -120.20800781 -120.99187469 0 -120.99160767 -120.20826721 1.10819817 -120.20800018
		 -146.26463318 0 -84.44580078 -147.22438049 -1.10819817 -84.99990082 -148.18408203 0 -85.5539856
		 -147.22438049 1.10819817 -84.99989319 -163.13696289 0 -43.71235657 -164.20741272 -1.1081934 -43.99917603
		 -165.27784729 0 -44.2859993 -164.20741272 1.1081934 -43.99917603 -168.89179993 6.7857927e-17 2.2090184e-14
		 -170 -1.10819423 0 -171.10820007 -1.110079e-16 2.2380076e-14 -170 1.10819423 0 -163.13696289 0 43.71235657
		 -164.20741272 -1.1081934 43.99917603 -165.27784729 0 44.2859993 -164.20741272 1.1081934 43.99917603
		 -146.26463318 0 84.44580078 -147.22438049 -1.10819817 84.99989319 -148.18408203 0 85.5539856
		 -147.22438049 1.10819817 84.99990082 -119.4246521 0 119.42438507 -120.20826721 -1.10819817 120.20800018
		 -120.99187469 0 120.99160767 -120.20826721 1.10819817 120.20800781 -84.44607544 0 146.26445007
		 -85.00016784668 -1.10819817 147.22418213 -85.55426788 0 148.18388367 -85.00016784668 1.10819817 147.22416687
		 -43.71266174 0 163.13679504 -43.9994812 -1.10818863 164.20726013 -44.28630829 0 165.2776947
		 -43.9994812 1.10818863 164.20724487 -0.00032424927 0 168.89172363 -0.00032424927 -1.10818863 169.99990845
		 -0.00032424927 0 171.10809326 -0.00032424927 1.10818863 169.99989319 43.71204376 0 163.13693237
		 43.99887085 -1.10818863 164.20736694 44.28567505 0 165.27781677 43.99887085 1.10818863 164.20735168
		 84.44551086 0 146.26464844 84.99961853 -1.10819817 147.22438049 85.55371094 0 148.18409729
		 84.99961853 1.10819817 147.22436523 119.42414856 0 119.42471313 120.20776367 -1.10819817 120.20830536
		 120.99136353 0 120.99192047 120.20776367 1.10819817 120.20831299 146.26422119 0 84.44616699
		 147.22396851 -1.10819817 85.00026702881 148.18370056 0 85.55435944 147.22396851 1.10819817 85.0002746582
		 163.13665771 0 43.71277618 164.2071228 -1.1081934 43.99959946 165.27752686 0 44.28642654
		 164.2071228 1.1081934 43.99959946 168.24890137 0 14.72030735 169.35287476 -1.10819471 14.81689548
		 170.45684814 0 14.91348362 169.35287476 1.10819459 14.81689548 168.89160156 0 0.00044021106
		 169.99981689 -1.10819411 0.00044316053 171.10803223 0 0.00044609245 169.99981689 1.10819423 0.00044316053;
	setAttr -s 212 ".ed";
	setAttr ".ed[0:165]"  4 0 1 0 3 0 3 7 1 7 4 1 1 0 0 4 5 1 5 1 1 2 1 0 5 6 1
		 6 2 1 3 2 0 6 7 1 8 4 1 7 11 1 11 8 1 8 9 1 9 5 1 9 10 1 10 6 1 10 11 1 12 8 1 11 15 1
		 15 12 1 12 13 1 13 9 1 13 14 1 14 10 1 14 15 1 16 12 1 15 19 1 19 16 1 16 17 1 17 13 1
		 17 18 1 18 14 1 18 19 1 20 16 1 19 23 1 23 20 1 20 21 1 21 17 1 21 22 1 22 18 1 22 23 1
		 24 20 1 23 27 1 27 24 1 24 25 1 25 21 1 25 26 1 26 22 1 26 27 1 28 24 1 27 31 1 31 28 1
		 28 29 1 29 25 1 29 30 1 30 26 1 30 31 1 32 28 1 31 35 1 35 32 1 32 33 1 33 29 1 33 34 1
		 34 30 1 34 35 1 36 32 1 35 39 1 39 36 1 36 37 1 37 33 1 37 38 1 38 34 1 38 39 1 40 36 1
		 39 43 1 43 40 1 40 41 1 41 37 1 41 42 1 42 38 1 42 43 1 44 40 1 43 47 1 47 44 1 44 45 1
		 45 41 1 45 46 1 46 42 1 46 47 1 48 44 1 47 51 1 51 48 1 48 49 1 49 45 1 49 50 1 50 46 1
		 50 51 1 52 48 1 51 55 1 55 52 1 52 53 1 53 49 1 53 54 1 54 50 1 54 55 1 56 52 1 55 59 1
		 59 56 1 56 57 1 57 53 1 57 58 1 58 54 1 58 59 1 60 56 1 59 63 1 63 60 1 60 61 1 61 57 1
		 61 62 1 62 58 1 62 63 1 64 60 1 63 67 1 67 64 1 64 65 1 65 61 1 65 66 1 66 62 1 66 67 1
		 68 64 1 67 71 1 71 68 1 68 69 1 69 65 1 69 70 1 70 66 1 70 71 1 72 68 1 71 75 1 75 72 1
		 72 73 1 73 69 1 73 74 1 74 70 1 74 75 1 76 72 1 75 79 1 79 76 1 76 77 1 77 73 1 77 78 1
		 78 74 1 78 79 1 80 76 1 79 83 1 83 80 1 80 81 1 81 77 1 81 82 1 82 78 1 82 83 1 84 80 1
		 83 87 1;
	setAttr ".ed[166:211]" 87 84 1 84 85 1 85 81 1 85 86 1 86 82 1 86 87 1 88 84 1
		 87 91 1 91 88 1 88 89 1 89 85 1 89 90 1 90 86 1 90 91 1 92 88 1 91 95 1 95 92 1 92 93 1
		 93 89 1 93 94 1 94 90 1 94 95 1 96 92 1 95 99 1 99 96 1 96 97 1 97 93 1 97 98 1 98 94 1
		 98 99 1 100 96 1 99 103 1 103 100 1 100 101 1 101 97 1 101 102 1 102 98 1 102 103 1
		 107 104 0 104 100 1 103 107 1 104 105 0 105 101 1 105 106 0 106 102 1 106 107 0;
	setAttr -s 108 ".n[0:107]" -type "float3"  -165.22871399 -21.8461628 3.9975998e-06
		 -166.50804138 -7.27023077 1.2115935e-05 3.81543803 0.16673146 166.62290955 5.93503952
		 0.87747711 166.55863953 3.81525397 0.16672572 -166.6229248 5.93511343 0.87749869
		 -166.55863953 166.50801086 7.27050209 0 165.25358582 21.65715981 4.2403799e-06 -158.90351868
		 -50.27372742 7.1064685e-05 8.57098484 2.8821919 166.4211731 8.57080841 2.8821044
		 -166.42120361 159.0069580078 49.94566345 -0.00031278023 -144.33732605 -83.3337326
		 1.9663208e-05 8.94445705 5.16419029 166.34635925 8.94450855 5.16429281 -166.34634399
		 144.33743286 83.33357239 0.00038241991 -117.85082245 -117.85146332 4.3259057e-05
		 7.30300474 7.30314302 166.34634399 7.30323553 7.30333328 -166.34634399 117.85084534
		 117.8514328 0.00067692611 -83.33304596 -144.33773804 0.00057809963 5.16415977 8.94466114
		 166.34634399 5.16411257 8.94460392 -166.34634399 83.33312225 144.33769226 -0.00047912399
		 -43.13626099 -160.98771667 0.0010814827 2.67319727 9.97633171 166.34634399 2.67317533
		 9.97630501 -166.34635925 43.13611221 160.98774719 -0.0010813317 0.0002231792 -166.66667175
		 0.001179802 -2.6921094e-05 10.32813644 166.34634399 -3.8310733e-05 10.32809734 -166.34635925
		 -0.0002071457 166.66667175 -0.0011033119 43.13678741 -160.98754883 0.0011011455 -2.67319298
		 9.97630692 166.34634399 -2.67318058 9.97632408 -166.34634399 -43.13671112 160.9875946
		 -0.00098902301 83.33353424 -144.33746338 0.0005584358 -5.16410875 8.94449329 166.34634399
		 -5.16407633 8.9445076 -166.34635925 -83.33356476 144.33744812 -0.00022857294 117.85124207
		 -117.85102081 -3.9326373e-05 -7.30316162 7.30315542 166.34635925 -7.3029213 7.30297136
		 -166.34635925 -117.85118866 117.85107422 0.00044395891 144.33755493 -83.33338928
		 -0.00049551268 -8.94452763 5.16415262 166.34635925 -8.94427299 5.16396427 -166.34635925
		 -144.33758545 83.3332901 0.00066374062 160.98762512 -43.13653183 -0.00042865871 -9.97632599
		 2.67317677 166.34635925 -9.97630692 2.67316508 -166.34634399 -160.98765564 43.13650894
		 0.00041319008 166.66667175 0 7.8653075e-06 -10.32805061 6.2124909e-06 166.34635925
		 -10.32807541 2.5885381e-06 -166.34635925 -166.66667175 7.6923807e-06 0 160.98762512
		 43.13654327 0.00036180357 -9.97627258 -2.67316628 166.34634399 -9.97625923 -2.67315269
		 -166.34634399 -160.98764038 -43.1365242 -0.00035165128 144.33755493 83.33337402 0.00039719677
		 -8.94471073 -5.16428995 166.34631348 -8.9443779 -5.16405916 -166.34634399 -144.33757019
		 -83.33332825 -0.00057143124 117.85123444 117.85103607 6.2922227e-05 -7.30338764 -7.30335665
		 166.34632874 -7.30302286 -7.30302286 -166.34634399 -117.85123444 -117.8510437 -0.00035604558
		 83.33353424 144.33746338 -0.00056236843 -5.16411638 -8.94452 166.34635925 -5.16405296
		 -8.94444752 -166.34634399 -83.33356476 -144.33743286 0.00035165073 43.1367836 160.98756409
		 -0.0011562029 -2.67317271 -9.97628021 166.34635925 -2.67318511 -9.97630501 -166.34632874
		 -43.13670731 -160.98757935 0.0010593537 0.00022563709 166.66667175 -0.0011876671
		 -3.8310733e-05 -10.32810593 166.34635925 -2.3814813e-05 -10.32812405 -166.34634399
		 -0.00020769515 -166.66667175 0.0011164988 -43.1362648 160.98770142 -0.0010500209
		 2.67317247 -9.97627831 166.34635925 2.6731708 -9.97629261 -166.34634399 43.13611221
		 -160.98774719 0.0010373752 -83.3330307 144.3377533 -0.00039719752 5.1641078 -8.94456673
		 166.34634399 5.16411161 -8.9445858 -166.34634399 83.33311462 -144.33769226 0.00049670669
		 -117.85080719 117.85146332 0.00014157516 7.30317926 -7.30329514 166.34632874 7.30306196
		 -7.30316973 -166.34634399 117.85084534 -117.85141754 -0.00065055268 -144.33734131
		 83.33370972 5.5056993e-05 8.94458103 -5.16430426 166.34634399 8.94439888 -5.16419411
		 -166.34635925 144.33743286 -83.33355713 -0.00025934225 -158.90353394 50.27373886
		 -2.1319398e-05 8.57103348 -2.88217902 166.42118835 8.57100773 -2.8821528 -166.4211731
		 159.0069580078 -49.94562912 0.00050566037 -165.22869873 21.84615898 1.1992797e-05
		 5.93517923 -0.87751806 166.55863953 5.93524981 -0.87752753 -166.55863953 165.25357056
		 -21.65719032 0 3.81504917 -0.16671631 166.62290955 -166.50802612 7.27023125 6.0579634e-05
		 3.81511235 -0.16671714 -166.6229248 166.50801086 -7.27050161 0;
	setAttr -s 104 -ch 416 ".fc[0:103]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 4 0 3 7
		f 4 4 -1 5 6
		mu 0 4 1 0 4 5
		f 4 7 -7 8 9
		mu 0 4 2 1 5 6
		f 4 10 -10 11 -3
		mu 0 4 3 2 6 7
		f 4 12 -4 13 14
		mu 0 4 8 4 7 11
		f 4 -6 -13 15 16
		mu 0 4 5 4 8 9
		f 4 -9 -17 17 18
		mu 0 4 6 5 9 10
		f 4 -12 -19 19 -14
		mu 0 4 7 6 10 11
		f 4 20 -15 21 22
		mu 0 4 12 8 11 15
		f 4 -16 -21 23 24
		mu 0 4 9 8 12 13
		f 4 -18 -25 25 26
		mu 0 4 10 9 13 14
		f 4 -20 -27 27 -22
		mu 0 4 11 10 14 15
		f 4 28 -23 29 30
		mu 0 4 16 12 15 19
		f 4 -24 -29 31 32
		mu 0 4 13 12 16 17
		f 4 -26 -33 33 34
		mu 0 4 14 13 17 18
		f 4 -28 -35 35 -30
		mu 0 4 15 14 18 19
		f 4 36 -31 37 38
		mu 0 4 20 16 19 23
		f 4 -32 -37 39 40
		mu 0 4 17 16 20 21
		f 4 -34 -41 41 42
		mu 0 4 18 17 21 22
		f 4 -36 -43 43 -38
		mu 0 4 19 18 22 23
		f 4 44 -39 45 46
		mu 0 4 24 20 23 27
		f 4 -40 -45 47 48
		mu 0 4 21 20 24 25
		f 4 -42 -49 49 50
		mu 0 4 22 21 25 26
		f 4 -44 -51 51 -46
		mu 0 4 23 22 26 27
		f 4 52 -47 53 54
		mu 0 4 28 24 27 31
		f 4 -48 -53 55 56
		mu 0 4 25 24 28 29
		f 4 -50 -57 57 58
		mu 0 4 26 25 29 30
		f 4 -52 -59 59 -54
		mu 0 4 27 26 30 31
		f 4 60 -55 61 62
		mu 0 4 32 28 31 35
		f 4 -56 -61 63 64
		mu 0 4 29 28 32 33
		f 4 -58 -65 65 66
		mu 0 4 30 29 33 34
		f 4 -60 -67 67 -62
		mu 0 4 31 30 34 35
		f 4 68 -63 69 70
		mu 0 4 36 32 35 39
		f 4 -64 -69 71 72
		mu 0 4 33 32 36 37
		f 4 -66 -73 73 74
		mu 0 4 34 33 37 38
		f 4 -68 -75 75 -70
		mu 0 4 35 34 38 39
		f 4 76 -71 77 78
		mu 0 4 40 36 39 43
		f 4 -72 -77 79 80
		mu 0 4 37 36 40 41
		f 4 -74 -81 81 82
		mu 0 4 38 37 41 42
		f 4 -76 -83 83 -78
		mu 0 4 39 38 42 43
		f 4 84 -79 85 86
		mu 0 4 44 40 43 47
		f 4 -80 -85 87 88
		mu 0 4 41 40 44 45
		f 4 -82 -89 89 90
		mu 0 4 42 41 45 46
		f 4 -84 -91 91 -86
		mu 0 4 43 42 46 47
		f 4 92 -87 93 94
		mu 0 4 48 44 47 51
		f 4 -88 -93 95 96
		mu 0 4 45 44 48 49
		f 4 -90 -97 97 98
		mu 0 4 46 45 49 50
		f 4 -92 -99 99 -94
		mu 0 4 47 46 50 51
		f 4 100 -95 101 102
		mu 0 4 52 48 51 55
		f 4 -96 -101 103 104
		mu 0 4 49 48 52 53
		f 4 -98 -105 105 106
		mu 0 4 50 49 53 54
		f 4 -100 -107 107 -102
		mu 0 4 51 50 54 55
		f 4 108 -103 109 110
		mu 0 4 56 52 55 59
		f 4 -104 -109 111 112
		mu 0 4 53 52 56 57
		f 4 -106 -113 113 114
		mu 0 4 54 53 57 58
		f 4 -108 -115 115 -110
		mu 0 4 55 54 58 59
		f 4 116 -111 117 118
		mu 0 4 60 56 59 63
		f 4 -112 -117 119 120
		mu 0 4 57 56 60 61
		f 4 -114 -121 121 122
		mu 0 4 58 57 61 62
		f 4 -116 -123 123 -118
		mu 0 4 59 58 62 63
		f 4 124 -119 125 126
		mu 0 4 64 60 63 67
		f 4 -120 -125 127 128
		mu 0 4 61 60 64 65
		f 4 -122 -129 129 130
		mu 0 4 62 61 65 66
		f 4 -124 -131 131 -126
		mu 0 4 63 62 66 67
		f 4 132 -127 133 134
		mu 0 4 68 64 67 71
		f 4 -128 -133 135 136
		mu 0 4 65 64 68 69
		f 4 -130 -137 137 138
		mu 0 4 66 65 69 70
		f 4 -132 -139 139 -134
		mu 0 4 67 66 70 71
		f 4 140 -135 141 142
		mu 0 4 72 68 71 75
		f 4 -136 -141 143 144
		mu 0 4 69 68 72 73
		f 4 -138 -145 145 146
		mu 0 4 70 69 73 74
		f 4 -140 -147 147 -142
		mu 0 4 71 70 74 75
		f 4 148 -143 149 150
		mu 0 4 76 72 75 79
		f 4 -144 -149 151 152
		mu 0 4 73 72 76 77
		f 4 -146 -153 153 154
		mu 0 4 74 73 77 78
		f 4 -148 -155 155 -150
		mu 0 4 75 74 78 79
		f 4 156 -151 157 158
		mu 0 4 80 76 79 83
		f 4 -152 -157 159 160
		mu 0 4 77 76 80 81
		f 4 -154 -161 161 162
		mu 0 4 78 77 81 82
		f 4 -156 -163 163 -158
		mu 0 4 79 78 82 83
		f 4 164 -159 165 166
		mu 0 4 84 80 83 87
		f 4 -160 -165 167 168
		mu 0 4 81 80 84 85
		f 4 -162 -169 169 170
		mu 0 4 82 81 85 86
		f 4 -164 -171 171 -166
		mu 0 4 83 82 86 87
		f 4 172 -167 173 174
		mu 0 4 88 84 87 91
		f 4 -168 -173 175 176
		mu 0 4 85 84 88 89
		f 4 -170 -177 177 178
		mu 0 4 86 85 89 90
		f 4 -172 -179 179 -174
		mu 0 4 87 86 90 91
		f 4 180 -175 181 182
		mu 0 4 92 88 91 95
		f 4 -176 -181 183 184
		mu 0 4 89 88 92 93
		f 4 -178 -185 185 186
		mu 0 4 90 89 93 94
		f 4 -180 -187 187 -182
		mu 0 4 91 90 94 95
		f 4 188 -183 189 190
		mu 0 4 96 92 95 99
		f 4 -184 -189 191 192
		mu 0 4 93 92 96 97
		f 4 -186 -193 193 194
		mu 0 4 94 93 97 98
		f 4 -188 -195 195 -190
		mu 0 4 95 94 98 99
		f 4 196 -191 197 198
		mu 0 4 100 96 99 103
		f 4 -192 -197 199 200
		mu 0 4 97 96 100 101
		f 4 -194 -201 201 202
		mu 0 4 98 97 101 102
		f 4 -196 -203 203 -198
		mu 0 4 99 98 102 103
		f 4 204 205 -199 206
		mu 0 4 107 104 100 103
		f 4 -200 -206 207 208
		mu 0 4 101 100 104 105
		f 4 -202 -209 209 210
		mu 0 4 102 101 105 106
		f 4 -204 -211 211 -207
		mu 0 4 103 102 106 107;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "square_z_mue" -p "ue";
	rename -uid "F48CF309-446A-A666-4883-639640A88D76";
createNode mesh -n "square_z_mueShape" -p "square_z_mue";
	rename -uid "B6CDAE23-4A3D-7077-E1EC-C3B7D156E118";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:23]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 48 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 14 ".uvst[5].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr ".uvst[9].uvsn" -type "string" "map19";
	setAttr ".uvst[10].uvsn" -type "string" "map110";
	setAttr ".uvst[11].uvsn" -type "string" "map111";
	setAttr ".uvst[12].uvsn" -type "string" "map112";
	setAttr ".uvst[13].uvsn" -type "string" "map113";
	setAttr ".uvst[14].uvsn" -type "string" "map121";
	setAttr ".uvst[15].uvsn" -type "string" "map131";
	setAttr ".uvst[16].uvsn" -type "string" "map141";
	setAttr ".uvst[17].uvsn" -type "string" "map151";
	setAttr ".uvst[18].uvsn" -type "string" "map161";
	setAttr -s 14 ".uvst[18].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[19].uvsn" -type "string" "map171";
	setAttr ".uvst[20].uvsn" -type "string" "map181";
	setAttr ".uvst[21].uvsn" -type "string" "map191";
	setAttr ".uvst[22].uvsn" -type "string" "map1101";
	setAttr ".uvst[23].uvsn" -type "string" "map1111";
	setAttr ".uvst[24].uvsn" -type "string" "map114";
	setAttr ".uvst[25].uvsn" -type "string" "map115";
	setAttr ".uvst[26].uvsn" -type "string" "map122";
	setAttr ".uvst[27].uvsn" -type "string" "map132";
	setAttr ".uvst[28].uvsn" -type "string" "map142";
	setAttr ".uvst[29].uvsn" -type "string" "map152";
	setAttr ".uvst[30].uvsn" -type "string" "map162";
	setAttr ".uvst[31].uvsn" -type "string" "map172";
	setAttr ".uvst[32].uvsn" -type "string" "map182";
	setAttr ".uvst[33].uvsn" -type "string" "map192";
	setAttr -s 14 ".uvst[33].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[34].uvsn" -type "string" "map1102";
	setAttr ".uvst[35].uvsn" -type "string" "map1112";
	setAttr ".uvst[36].uvsn" -type "string" "map116";
	setAttr ".uvst[37].uvsn" -type "string" "map117";
	setAttr ".uvst[38].uvsn" -type "string" "map123";
	setAttr ".uvst[39].uvsn" -type "string" "map133";
	setAttr ".uvst[40].uvsn" -type "string" "map143";
	setAttr ".uvst[41].uvsn" -type "string" "map153";
	setAttr ".uvst[42].uvsn" -type "string" "map163";
	setAttr ".uvst[43].uvsn" -type "string" "map173";
	setAttr ".uvst[44].uvsn" -type "string" "map183";
	setAttr ".uvst[45].uvsn" -type "string" "map193";
	setAttr ".uvst[46].uvsn" -type "string" "map1103";
	setAttr -s 14 ".uvst[46].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[47].uvsn" -type "string" "map1113";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 32 ".pt[0:31]" -type "float3"  0 1.1000003 1.0000001 0 1.0000001 
		1.1000003 0 1.0000001 0.89999998 0 0.89999998 1.0000001 0 0.99999988 0.89999974 0 
		0.89999974 0.99999988 0 1.1000003 1.0000001 0 1.0000001 1.1000003 0 -0.89999974 -0.99999988 
		0 -0.99999988 -0.89999974 0 -1.0000001 -1.1000003 0 -1.1000003 -1.0000001 0 -1.0000001 
		-1.1000003 0 -1.1000003 -1.0000001 0 -0.89999998 -1.0000001 0 -1.0000001 -0.89999998 
		0 -1.0000001 -1.1000003 0 -1.1000003 -1.0000001 0 -1.0000001 -1.1000003 0 -1.1000003 
		-1.0000001 0 1.1000003 1.0000001 0 1.0000001 1.1000003 0 1.1000003 1.0000001 0 1.0000001 
		1.1000003 0 -1.0000001 -1.1000003 0 -1.1000003 -1.0000001 0 -1.0000001 -1.1000003 
		0 -1.1000003 -1.0000001 0 1.1000003 1.0000001 0 1.0000001 1.1000003 0 1.1000003 1.0000001 
		0 1.0000001 1.1000003;
	setAttr -s 32 ".vt[0:31]"  1 -0.050000072 -1.050000191 1 0.050000072 -1.050000191
		 1 -0.050000072 -0.95000005 1 0.050000072 -0.95000005 -1 -0.050000072 -0.94999981
		 -1 0.050000072 -0.94999981 -1 -0.050000072 -1.050000191 -1 0.050000072 -1.050000191
		 1 -0.050000072 0.94999981 1 0.050000072 0.94999981 1 -0.050000072 1.050000191 1 0.050000072 1.050000191
		 -1 -0.050000072 1.050000191 -1 0.050000072 1.050000191 -1 -0.050000072 0.95000005
		 -1 0.050000072 0.95000005 -0.95000005 -0.050000072 1.050000191 -0.95000005 0.050000072 1.050000191
		 -1.050000191 -0.050000072 1.050000191 -1.050000191 0.050000072 1.050000191 -1.050000191 -0.050000072 -1.050000191
		 -1.050000191 0.050000072 -1.050000191 -0.95000005 -0.050000072 -1.050000191 -0.95000005 0.050000072 -1.050000191
		 1.050000191 -0.050000072 1.050000191 1.050000191 0.050000072 1.050000191 0.95000005 -0.050000072 1.050000191
		 0.95000005 0.050000072 1.050000191 0.95000005 -0.050000072 -1.050000191 0.95000005 0.050000072 -1.050000191
		 1.050000191 -0.050000072 -1.050000191 1.050000191 0.050000072 -1.050000191;
	setAttr -s 48 ".ed[0:47]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0 8 9 0 10 11 0 12 13 0 14 15 0 8 10 0 9 11 0 10 12 0
		 11 13 0 12 14 0 13 15 0 14 8 0 15 9 0 16 17 0 18 19 0 20 21 0 22 23 0 16 18 0 17 19 0
		 18 20 0 19 21 0 20 22 0 21 23 0 22 16 0 23 17 0 24 25 0 26 27 0 28 29 0 30 31 0 24 26 0
		 25 27 0 26 28 0 27 29 0 28 30 0 29 31 0 30 24 0 31 25 0;
	setAttr -s 24 -ch 96 ".fc[0:23]" -type "polyFaces" 
		f 4 0 5 -2 -5
		mu 5 4 0 1 2 3
		f 4 1 7 -3 -7
		mu 5 4 3 2 4 5
		f 4 2 9 -4 -9
		mu 5 4 5 4 6 7
		f 4 3 11 -1 -11
		mu 5 4 7 6 8 9
		f 4 -12 -10 -8 -6
		mu 5 4 1 10 11 2
		f 4 10 4 6 8
		mu 5 4 12 0 3 13
		f 4 12 17 -14 -17
		mu 18 4 0 1 2 3
		f 4 13 19 -15 -19
		mu 18 4 3 2 4 5
		f 4 14 21 -16 -21
		mu 18 4 5 4 6 7
		f 4 15 23 -13 -23
		mu 18 4 7 6 8 9
		f 4 -24 -22 -20 -18
		mu 18 4 1 10 11 2
		f 4 22 16 18 20
		mu 18 4 12 0 3 13
		f 4 24 29 -26 -29
		mu 33 4 0 1 2 3
		f 4 25 31 -27 -31
		mu 33 4 3 2 4 5
		f 4 26 33 -28 -33
		mu 33 4 5 4 6 7
		f 4 27 35 -25 -35
		mu 33 4 7 6 8 9
		f 4 -36 -34 -32 -30
		mu 33 4 1 10 11 2
		f 4 34 28 30 32
		mu 33 4 12 0 3 13
		f 4 36 41 -38 -41
		mu 46 4 0 1 2 3
		f 4 37 43 -39 -43
		mu 46 4 3 2 4 5
		f 4 38 45 -40 -45
		mu 46 4 5 4 6 7
		f 4 39 47 -37 -47
		mu 46 4 7 6 8 9
		f 4 -48 -46 -44 -42
		mu 46 4 1 10 11 2
		f 4 46 40 42 44
		mu 46 4 12 0 3 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 48 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[12]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[13]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[14]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[15]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[16]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[17]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[18]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[19]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[20]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[21]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[22]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[23]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[24]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[25]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[26]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[27]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[28]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[29]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[30]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[31]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[32]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[33]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[34]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[35]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[36]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[37]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[38]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[39]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[40]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[41]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[42]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[43]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[44]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[45]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[46]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[47]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "octagon_z_mue" -p "ue";
	rename -uid "4EE9B35B-4050-9D95-38B7-B7AB968D5E6C";
createNode mesh -n "octagon_z_mueShape" -p "octagon_z_mue";
	rename -uid "476E012D-4CC1-F178-8258-8C8B1B72398F";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:95]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 42 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr ".uvst[5].uvsn" -type "string" "map111";
	setAttr ".uvst[6].uvsn" -type "string" "map121";
	setAttr ".uvst[7].uvsn" -type "string" "map15";
	setAttr ".uvst[8].uvsn" -type "string" "map112";
	setAttr ".uvst[9].uvsn" -type "string" "map122";
	setAttr ".uvst[10].uvsn" -type "string" "map131";
	setAttr -s 32 ".uvst[10].uvsp[0:31]" -type "float2" 0 0 1 0 1 0 0 0
		 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0
		 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[11].uvsn" -type "string" "map141";
	setAttr ".uvst[12].uvsn" -type "string" "map1111";
	setAttr -s 32 ".uvst[12].uvsp[0:31]" -type "float2" 0 0 0 0 1 0 1 0
		 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0
		 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[13].uvsn" -type "string" "map1211";
	setAttr ".uvst[14].uvsn" -type "string" "map16";
	setAttr ".uvst[15].uvsn" -type "string" "map113";
	setAttr ".uvst[16].uvsn" -type "string" "map123";
	setAttr ".uvst[17].uvsn" -type "string" "map132";
	setAttr ".uvst[18].uvsn" -type "string" "map142";
	setAttr ".uvst[19].uvsn" -type "string" "map1112";
	setAttr ".uvst[20].uvsn" -type "string" "map1212";
	setAttr ".uvst[21].uvsn" -type "string" "map17";
	setAttr ".uvst[22].uvsn" -type "string" "map114";
	setAttr ".uvst[23].uvsn" -type "string" "map124";
	setAttr ".uvst[24].uvsn" -type "string" "map133";
	setAttr ".uvst[25].uvsn" -type "string" "map143";
	setAttr ".uvst[26].uvsn" -type "string" "map1113";
	setAttr ".uvst[27].uvsn" -type "string" "map1213";
	setAttr ".uvst[28].uvsn" -type "string" "map151";
	setAttr ".uvst[29].uvsn" -type "string" "map1121";
	setAttr ".uvst[30].uvsn" -type "string" "map1221";
	setAttr ".uvst[31].uvsn" -type "string" "map1311";
	setAttr -s 32 ".uvst[31].uvsp[0:31]" -type "float2" 0 0 1 0 1 0 0 0
		 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1 0
		 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[32].uvsn" -type "string" "map1411";
	setAttr ".uvst[33].uvsn" -type "string" "map11111";
	setAttr -s 32 ".uvst[33].uvsp[0:31]" -type "float2" 0 0 0 0 1 0 1 0
		 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0 0 1 0 1 0 0 0 1 1 1 1 0 1 0 1 0
		 0 0 0 1 0 1 0 1 1 1 1 0 1 0 1;
	setAttr ".uvst[34].uvsn" -type "string" "map12111";
	setAttr ".uvst[35].uvsn" -type "string" "map161";
	setAttr ".uvst[36].uvsn" -type "string" "map1131";
	setAttr ".uvst[37].uvsn" -type "string" "map1231";
	setAttr ".uvst[38].uvsn" -type "string" "map1321";
	setAttr ".uvst[39].uvsn" -type "string" "map1421";
	setAttr ".uvst[40].uvsn" -type "string" "map11121";
	setAttr ".uvst[41].uvsn" -type "string" "map12121";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 112 ".pt[0:111]" -type "float3"  -1.8646066 1.05 -0.049999952 
		-1.9646065 1.05 0.049999952 -1.9646065 0.94999999 -0.049999952 -2.0646064 0.94999999 
		0.049999952 -2.1885569 -0.02771318 -0.80376273 -2.2885568 -0.02771318 -0.70376283 
		-2.2268255 0.026023686 -0.71175742 -2.3268254 0.026023686 -0.61175752 -1.8646066 
		1.0489999 -0.050999999 -1.9646065 1.0489999 0.048999906 -2.0646064 0.94899994 0.048999906 
		-1.9646065 0.94899994 -0.050999999 -2.1881742 -0.026406527 -0.80283868 -2.2881742 
		-0.026406527 -0.70283878 -2.3264427 0.027330399 -0.61083353 -2.2264428 0.027330399 
		-0.71083343 -2.1885569 1.4798124 0.70376283 -2.2885568 1.4798124 0.80376273 -2.2268255 
		1.3495386 0.61175752 -2.3268254 1.3495386 0.71175742 -1.8646066 1.051 -0.048999906 
		-1.9646065 1.051 0.050999999 -2.0646064 0.95100003 0.050999999 -1.9646065 0.95100003 
		-0.048999906 -2.1881742 1.4792709 0.70283878 -2.2881742 1.4792709 0.80283868 -2.3264427 
		1.3489974 0.71083343 -2.2264428 1.3489974 0.61083353 -3.9646065 -1.05 -0.049999952 
		-4.0646067 -1.05 0.049999952 -3.8646066 -0.94999999 -0.049999952 -3.9646065 -0.94999999 
		0.049999952 -3.6406562 -1.4798124 -0.80376273 -3.7406561 -1.4798124 -0.70376283 -3.6023877 
		-1.3495386 -0.71175742 -3.7023876 -1.3495386 -0.61175752 -3.9646065 -1.051 -0.050999999 
		-4.0646067 -1.051 0.048999906 -3.9646065 -0.95100003 0.048999906 -3.8646066 -0.95100003 
		-0.050999999 -3.6410389 -1.4792709 -0.80283868 -3.7410388 -1.4792709 -0.70283878 
		-3.7027702 -1.3489974 -0.61083353 -3.6027703 -1.3489974 -0.71083343 -3.6406562 0.02771318 
		0.70376283 -3.7406561 0.02771318 0.80376273 -3.6023877 -0.026023686 0.61175752 -3.7023876 
		-0.026023686 0.71175742 -3.9646065 -1.0489999 -0.048999906 -4.0646067 -1.0489999 
		0.050999999 -3.9646065 -0.94899994 0.050999999 -3.8646066 -0.94899994 -0.048999906 
		-3.6410389 0.026406527 0.70283878 -3.7410388 0.026406527 0.80283868 -3.7027702 -0.027330399 
		0.71083343 -3.6027703 -0.027330399 0.61083353 -2.9146066 -1.05 -1.0999999 -3.0146065 
		-1.05 -1 -2.9146066 -0.94999999 -0.99999994 -3.0146065 -0.94999999 -0.90000004 -3.6408474 
		-1.4795417 -0.80330068 -3.7408473 -1.4795417 -0.70330077 -3.6025791 -1.3488854 -0.71091276 
		-3.702579 -1.3488854 -0.61091286 -2.9156067 -1.051 -1.0999999 -3.0156066 -1.051 -1 
		-3.0156066 -0.95100003 -0.90000004 -2.9156067 -0.95100003 -0.99999994 -3.6399236 
		-1.4790003 -0.80368334 -3.7399235 -1.4790003 -0.70368344 -3.7016549 -1.3483441 -0.61129552 
		-3.601655 -1.3483441 -0.71129543 -2.1883657 -0.027059793 -0.80330068 -2.2883656 -0.027059793 
		-0.70330077 -2.226634 0.027059793 -0.71091276 -2.3266339 0.027059793 -0.61091286 
		-2.9136064 -1.0489999 -1.0999999 -3.0136063 -1.0489999 -1 -3.0136063 -0.94899994 
		-0.90000004 -2.9136064 -0.94899994 -0.99999994 -2.1892896 -0.028366506 -0.80368334 
		-2.2892895 -0.028366506 -0.70368344 -2.327558 0.025753081 -0.61129552 -2.2275581 
		0.025753081 -0.71129543 -2.9146066 1.05 1 -3.0146065 1.05 1.0999999 -2.9146066 0.94999999 
		0.90000004 -3.0146065 0.94999999 0.99999994 -3.6408474 0.027059793 0.70330077 -3.7408473 
		0.027059793 0.80330068 -3.6025791 -0.027059793 0.61091286 -3.702579 -0.027059793 
		0.71091276 -2.9156067 1.0489999 1 -3.0156066 1.0489999 1.0999999 -3.0156066 0.94899994 
		0.99999994 -2.9156067 0.94899994 0.90000004 -3.6399236 0.028366506 0.70368344 -3.7399235 
		0.028366506 0.80368334 -3.7016549 -0.025753081 0.71129543 -3.601655 -0.025753081 
		0.61129552 -2.1883657 1.4795417 0.70330077 -2.2883656 1.4795417 0.80330068 -2.226634 
		1.3488854 0.61091286 -2.3266339 1.3488854 0.71091276 -2.9136064 1.051 1 -3.0136063 
		1.051 1.0999999 -3.0136063 0.95100003 0.99999994 -2.9136064 0.95100003 0.90000004 
		-2.1892896 1.4790003 0.70368344 -2.2892895 1.4790003 0.80368334 -2.327558 1.3483441 
		0.71129543 -2.2275581 1.3483441 0.61129552;
	setAttr -s 112 ".vt[0:111]"  2.91460657 -1.049999952 0 3.014606476 -1.049999952 0
		 2.91460657 -0.94999999 0 3.014606476 -0.94999999 0 2.91460657 -0.7260496 0.75376278
		 3.014606476 -0.7260496 0.75376278 2.91460657 -0.68778116 0.66175747 3.014606476 -0.68778116 0.66175747
		 2.91460657 -1.049999952 0.0010000467 3.014606476 -1.049999952 0.0010000467 3.014606476 -0.94999999 0.0010000467
		 2.91460657 -0.94999999 0.0010000467 2.91460657 -0.7264322 0.75283873 3.014606476 -0.7264322 0.75283873
		 3.014606476 -0.68816388 0.66083348 2.91460657 -0.68816388 0.66083348 2.91460657 -0.7260496 -0.75376278
		 3.014606476 -0.7260496 -0.75376278 2.91460657 -0.68778116 -0.66175747 3.014606476 -0.68778116 -0.66175747
		 2.91460657 -1.049999952 -0.0010000467 3.014606476 -1.049999952 -0.0010000467 3.014606476 -0.94999999 -0.0010000467
		 2.91460657 -0.94999999 -0.0010000467 2.91460657 -0.7264322 -0.75283873 3.014606476 -0.7264322 -0.75283873
		 3.014606476 -0.68816388 -0.66083348 2.91460657 -0.68816388 -0.66083348 2.91460657 1.049999952 0
		 3.014606476 1.049999952 0 2.91460657 0.94999999 0 3.014606476 0.94999999 0 2.91460657 0.7260496 0.75376278
		 3.014606476 0.7260496 0.75376278 2.91460657 0.68778116 0.66175747 3.014606476 0.68778116 0.66175747
		 2.91460657 1.049999952 0.0010000467 3.014606476 1.049999952 0.0010000467 3.014606476 0.94999999 0.0010000467
		 2.91460657 0.94999999 0.0010000467 2.91460657 0.7264322 0.75283873 3.014606476 0.7264322 0.75283873
		 3.014606476 0.68816388 0.66083348 2.91460657 0.68816388 0.66083348 2.91460657 0.7260496 -0.75376278
		 3.014606476 0.7260496 -0.75376278 2.91460657 0.68778116 -0.66175747 3.014606476 0.68778116 -0.66175747
		 2.91460657 1.049999952 -0.0010000467 3.014606476 1.049999952 -0.0010000467 3.014606476 0.94999999 -0.0010000467
		 2.91460657 0.94999999 -0.0010000467 2.91460657 0.7264322 -0.75283873 3.014606476 0.7264322 -0.75283873
		 3.014606476 0.68816388 -0.66083348 2.91460657 0.68816388 -0.66083348 2.91460657 0 1.049999952
		 3.014606476 0 1.049999952 2.91460657 0 0.94999999 3.014606476 0 0.94999999 2.91460657 0.72624093 0.75330073
		 3.014606476 0.72624093 0.75330073 2.91460657 0.68797261 0.66091281 3.014606476 0.68797261 0.66091281
		 2.91460657 0.0010000597 1.049999952 3.014606476 0.0010000597 1.049999952 3.014606476 0.0010000597 0.94999999
		 2.91460657 0.0010000597 0.94999999 2.91460657 0.72531688 0.75368339 3.014606476 0.72531688 0.75368339
		 3.014606476 0.68704855 0.66129547 2.91460657 0.68704855 0.66129547 2.91460657 -0.72624093 0.75330073
		 3.014606476 -0.72624093 0.75330073 2.91460657 -0.68797261 0.66091281 3.014606476 -0.68797261 0.66091281
		 2.91460657 -0.0010000597 1.049999952 3.014606476 -0.0010000597 1.049999952 3.014606476 -0.0010000597 0.94999999
		 2.91460657 -0.0010000597 0.94999999 2.91460657 -0.72531688 0.75368339 3.014606476 -0.72531688 0.75368339
		 3.014606476 -0.68704855 0.66129547 2.91460657 -0.68704855 0.66129547 2.91460657 0 -1.049999952
		 3.014606476 0 -1.049999952 2.91460657 0 -0.94999999 3.014606476 0 -0.94999999 2.91460657 0.72624093 -0.75330073
		 3.014606476 0.72624093 -0.75330073 2.91460657 0.68797261 -0.66091281 3.014606476 0.68797261 -0.66091281
		 2.91460657 0.0010000597 -1.049999952 3.014606476 0.0010000597 -1.049999952 3.014606476 0.0010000597 -0.94999999
		 2.91460657 0.0010000597 -0.94999999 2.91460657 0.72531688 -0.75368339 3.014606476 0.72531688 -0.75368339
		 3.014606476 0.68704855 -0.66129547 2.91460657 0.68704855 -0.66129547 2.91460657 -0.72624093 -0.75330073
		 3.014606476 -0.72624093 -0.75330073 2.91460657 -0.68797261 -0.66091281 3.014606476 -0.68797261 -0.66091281
		 2.91460657 -0.0010000597 -1.049999952 3.014606476 -0.0010000597 -1.049999952 3.014606476 -0.0010000597 -0.94999999
		 2.91460657 -0.0010000597 -0.94999999 2.91460657 -0.72531688 -0.75368339 3.014606476 -0.72531688 -0.75368339
		 3.014606476 -0.68704855 -0.66129547 2.91460657 -0.68704855 -0.66129547;
	setAttr -s 208 ".ed";
	setAttr ".ed[0:165]"  0 1 1 0 2 1 1 3 1 2 3 1 4 5 0 4 6 0 5 7 0 6 7 0 0 8 0
		 1 9 0 8 9 0 3 10 0 9 10 0 2 11 0 11 10 0 8 11 0 4 12 0 5 13 0 12 13 0 7 14 0 13 14 0
		 6 15 0 15 14 0 12 15 0 9 13 0 10 14 0 11 15 0 8 12 0 1 21 0 20 21 0 0 20 0 3 22 0
		 21 22 0 2 23 0 23 22 0 20 23 0 16 24 0 24 25 0 17 25 0 16 17 0 25 26 0 19 26 0 17 19 0
		 27 26 0 18 27 0 18 19 0 24 27 0 16 18 0 22 26 0 21 25 0 23 27 0 20 24 0 28 29 1 29 37 0
		 36 37 0 28 36 0 29 31 1 31 38 0 37 38 0 30 31 1 30 39 0 39 38 0 28 30 1 36 39 0 32 40 0
		 40 41 0 33 41 0 32 33 0 41 42 0 35 42 0 33 35 0 43 42 0 34 43 0 34 35 0 40 43 0 32 34 0
		 38 42 0 37 41 0 39 43 0 36 40 0 28 48 0 48 49 0 29 49 0 49 50 0 31 50 0 51 50 0 30 51 0
		 48 51 0 44 45 0 45 53 0 52 53 0 44 52 0 45 47 0 47 54 0 53 54 0 46 47 0 46 55 0 55 54 0
		 44 46 0 52 55 0 49 53 0 50 54 0 51 55 0 48 52 0 56 57 1 56 58 1 57 59 1 58 59 1 60 61 0
		 60 62 0 61 63 0 62 63 0 56 64 0 57 65 0 64 65 0 59 66 0 65 66 0 58 67 0 67 66 0 64 67 0
		 60 68 0 61 69 0 68 69 0 63 70 0 69 70 0 62 71 0 71 70 0 68 71 0 65 69 0 66 70 0 67 71 0
		 64 68 0 57 77 0 76 77 0 56 76 0 59 78 0 77 78 0 58 79 0 79 78 0 76 79 0 72 80 0 80 81 0
		 73 81 0 72 73 0 81 82 0 75 82 0 73 75 0 83 82 0 74 83 0 74 75 0 80 83 0 72 74 0 78 82 0
		 77 81 0 79 83 0 76 80 0 84 85 1 85 93 0 92 93 0 84 92 0 85 87 1 87 94 0 93 94 0 86 87 1
		 86 95 0 95 94 0;
	setAttr ".ed[166:207]" 84 86 1 92 95 0 88 96 0 96 97 0 89 97 0 88 89 0 97 98 0
		 91 98 0 89 91 0 99 98 0 90 99 0 90 91 0 96 99 0 88 90 0 94 98 0 93 97 0 95 99 0 92 96 0
		 84 104 0 104 105 0 85 105 0 105 106 0 87 106 0 107 106 0 86 107 0 104 107 0 100 101 0
		 101 109 0 108 109 0 100 108 0 101 103 0 103 110 0 109 110 0 102 103 0 102 111 0 111 110 0
		 100 102 0 108 111 0 105 109 0 106 110 0 107 111 0 104 108 0;
	setAttr -s 96 -ch 384 ".fc[0:95]" -type "polyFaces" 
		f 4 0 9 -11 -9
		mu 10 4 0 1 2 3
		f 4 2 11 -13 -10
		mu 10 4 1 4 5 2
		f 4 -4 13 14 -12
		mu 10 4 4 6 7 5
		f 4 -2 8 15 -14
		mu 10 4 6 0 3 7
		f 4 16 18 -18 -5
		mu 12 4 0 1 2 3
		f 4 17 20 -20 -7
		mu 12 4 3 2 4 5
		f 4 19 -23 -22 7
		mu 12 4 5 4 6 7
		f 4 21 -24 -17 5
		mu 12 4 7 6 1 0
		f 4 12 25 -21 -25
		f 4 -15 26 22 -26
		f 4 -16 27 23 -27
		f 4 10 24 -19 -28
		f 4 30 29 -29 -1
		mu 10 4 8 11 10 9
		f 4 28 32 -32 -3
		mu 10 4 9 10 13 12
		f 4 31 -35 -34 3
		mu 10 4 12 13 15 14
		f 4 33 -36 -31 1
		mu 10 4 14 15 11 8
		f 4 39 38 -38 -37
		mu 12 4 8 11 10 9
		f 4 42 41 -41 -39
		mu 12 4 11 13 12 10
		f 4 -46 44 43 -42
		mu 12 4 13 15 14 12
		f 4 -48 36 46 -45
		mu 12 4 15 8 9 14
		f 4 49 40 -49 -33
		f 4 48 -44 -51 34
		f 4 50 -47 -52 35
		f 4 51 37 -50 -30
		f 4 55 54 -54 -53
		mu 10 4 16 19 18 17
		f 4 53 58 -58 -57
		mu 10 4 17 18 21 20
		f 4 57 -62 -61 59
		mu 10 4 20 21 23 22
		f 4 60 -64 -56 62
		mu 10 4 22 23 19 16
		f 4 67 66 -66 -65
		mu 12 4 16 19 18 17
		f 4 70 69 -69 -67
		mu 12 4 19 21 20 18
		f 4 -74 72 71 -70
		mu 12 4 21 23 22 20
		f 4 -76 64 74 -73
		mu 12 4 23 16 17 22
		f 4 77 68 -77 -59
		f 4 76 -72 -79 61
		f 4 78 -75 -80 63
		f 4 79 65 -78 -55
		f 4 52 82 -82 -81
		mu 10 4 24 27 26 25
		f 4 56 84 -84 -83
		mu 10 4 27 29 28 26
		f 4 -60 86 85 -85
		mu 10 4 29 31 30 28
		f 4 -63 80 87 -87
		mu 10 4 31 24 25 30
		f 4 91 90 -90 -89
		mu 12 4 24 27 26 25
		f 4 89 94 -94 -93
		mu 12 4 25 26 29 28
		f 4 93 -98 -97 95
		mu 12 4 28 29 31 30
		f 4 96 -100 -92 98
		mu 12 4 30 31 27 24
		f 4 83 101 -95 -101
		f 4 -86 102 97 -102
		f 4 -88 103 99 -103
		f 4 81 100 -91 -104
		f 4 104 113 -115 -113
		mu 31 4 0 1 2 3
		f 4 106 115 -117 -114
		mu 31 4 1 4 5 2
		f 4 -108 117 118 -116
		mu 31 4 4 6 7 5
		f 4 -106 112 119 -118
		mu 31 4 6 0 3 7
		f 4 120 122 -122 -109
		mu 33 4 0 1 2 3
		f 4 121 124 -124 -111
		mu 33 4 3 2 4 5
		f 4 123 -127 -126 111
		mu 33 4 5 4 6 7
		f 4 125 -128 -121 109
		mu 33 4 7 6 1 0
		f 4 116 129 -125 -129
		f 4 -119 130 126 -130
		f 4 -120 131 127 -131
		f 4 114 128 -123 -132
		f 4 134 133 -133 -105
		mu 31 4 8 9 10 11
		f 4 132 136 -136 -107
		mu 31 4 11 10 12 13
		f 4 135 -139 -138 107
		mu 31 4 13 12 14 15
		f 4 137 -140 -135 105
		mu 31 4 15 14 9 8
		f 4 143 142 -142 -141
		mu 33 4 8 9 10 11
		f 4 146 145 -145 -143
		mu 33 4 9 12 13 10
		f 4 -150 148 147 -146
		mu 33 4 12 14 15 13
		f 4 -152 140 150 -149
		mu 33 4 14 8 11 15
		f 4 153 144 -153 -137
		f 4 152 -148 -155 138
		f 4 154 -151 -156 139
		f 4 155 141 -154 -134
		f 4 159 158 -158 -157
		mu 31 4 16 17 18 19
		f 4 157 162 -162 -161
		mu 31 4 19 18 20 21
		f 4 161 -166 -165 163
		mu 31 4 21 20 22 23
		f 4 164 -168 -160 166
		mu 31 4 23 22 17 16
		f 4 171 170 -170 -169
		mu 33 4 16 17 18 19
		f 4 174 173 -173 -171
		mu 33 4 17 20 21 18
		f 4 -178 176 175 -174
		mu 33 4 20 22 23 21
		f 4 -180 168 178 -177
		mu 33 4 22 16 19 23
		f 4 181 172 -181 -163
		f 4 180 -176 -183 165
		f 4 182 -179 -184 167
		f 4 183 169 -182 -159
		f 4 156 186 -186 -185
		mu 31 4 24 25 26 27
		f 4 160 188 -188 -187
		mu 31 4 25 28 29 26
		f 4 -164 190 189 -189
		mu 31 4 28 30 31 29
		f 4 -167 184 191 -191
		mu 31 4 30 24 27 31
		f 4 195 194 -194 -193
		mu 33 4 24 25 26 27
		f 4 193 198 -198 -197
		mu 33 4 27 26 28 29
		f 4 197 -202 -201 199
		mu 33 4 29 28 30 31
		f 4 200 -204 -196 202
		mu 33 4 31 30 25 24
		f 4 187 205 -199 -205
		f 4 -190 206 201 -206
		f 4 -192 207 203 -207
		f 4 185 204 -195 -208;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 42 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[12]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[13]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[14]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[15]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[16]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[17]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[18]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[19]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[20]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[21]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[22]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[23]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[24]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[25]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[26]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[27]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[28]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[29]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[30]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[31]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[32]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[33]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[34]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[35]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[36]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[37]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[38]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[39]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[40]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[41]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "circle_y_mue" -p "ue";
	rename -uid "0DB30530-4A99-7CDA-C258-10B2B47F1B8D";
	addAttr -is true -ci true -k true -sn "currentUVSet" -ln "currentUVSet" -dt "string";
	setAttr -k on ".currentUVSet" -type "string" "map1";
createNode mesh -n "circle_y_mueShape" -p "circle_y_mue";
	rename -uid "92784175-43D2-7B15-574C-D0A4C0F8311F";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 108 ".uvst[0].uvsp[0:107]" -type "float2" 0 0 0 2 0 4 0 6 0.013888889
		 0 0.013888889 2 0.013888889 4 0.013888889 6 0.041666668 0 0.041666668 2 0.041666668
		 4 0.041666668 6 0.083333336 0 0.083333336 2 0.083333336 4 0.083333336 6 0.125 0 0.125
		 2 0.125 4 0.125 6 0.16666667 0 0.16666667 2 0.16666667 4 0.16666667 6 0.20833333
		 0 0.20833333 2 0.20833333 4 0.20833333 6 0.25 0 0.25 2 0.25 4 0.25 6 0.29166666 0
		 0.29166666 2 0.29166666 4 0.29166666 6 0.33333334 0 0.33333334 2 0.33333334 4 0.33333334
		 6 0.375 0 0.375 2 0.375 4 0.375 6 0.41666666 0 0.41666666 2 0.41666666 4 0.41666666
		 6 0.45833334 0 0.45833334 2 0.45833334 4 0.45833334 6 0.5 0 0.5 2 0.5 4 0.5 6 0.54166669
		 0 0.54166669 2 0.54166669 4 0.54166669 6 0.58333331 0 0.58333331 2 0.58333331 4 0.58333331
		 6 0.625 0 0.625 2 0.625 4 0.625 6 0.66666669 0 0.66666669 2 0.66666669 4 0.66666669
		 6 0.70833331 0 0.70833331 2 0.70833331 4 0.70833331 6 0.75 0 0.75 2 0.75 4 0.75 6
		 0.79166669 0 0.79166669 2 0.79166669 4 0.79166669 6 0.83333331 0 0.83333331 2 0.83333331
		 4 0.83333331 6 0.875 0 0.875 2 0.875 4 0.875 6 0.91666669 0 0.91666669 2 0.91666669
		 4 0.91666669 6 0.95833331 0 0.95833331 2 0.95833331 4 0.95833331 6 0.9861111 0 0.9861111
		 2 0.9861111 4 0.9861111 6 1 0 1 2 1 4 1 6;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr -s 108 ".pt[0:107]" -type "float3"  -167.87825 0 0.00044285232 
		-168.97981 1.1148434 0.00044578314 -170.08139 0 0.00044876902 -168.97981 -1.1148434 
		0.00044578314 -167.23941 0 14.808629 -168.33676 1.1148436 14.905797 -169.43411 0 
		15.002965 -168.33676 -1.1148447 14.905797 -162.15784 0 43.975052 -163.22188 1.1148424 
		44.263596 -164.28586 0 44.552147 -163.22188 -1.1148424 44.263596 -145.38664 0 84.952843 
		-146.34062 1.114851 85.510277 -147.2946 0 86.067688 -146.34062 -1.114851 85.510269 
		-118.7076 0 120.14126 -119.48652 1.114851 120.92957 -120.26542 0 121.71787 -119.48652 
		-1.114851 120.92956 -83.938835 0 147.14224 -84.489624 1.114851 148.10771 -85.04039 
		0 149.0732 -84.489624 -1.114851 148.10773 -43.449772 0 164.11575 -43.734879 1.1148415 
		165.1926 -44.019962 0 166.26949 -43.734879 -1.1148415 165.19261 0.00032230376 0 169.90508 
		0.00032230376 1.1148415 171.0199 0.00032230376 0 172.13474 0.00032230376 -1.1148415 
		171.01991 43.450386 0 164.11562 43.735485 1.1148415 165.19249 44.020592 0 166.26936 
		43.735485 -1.1148415 165.1925 83.9394 0 147.14204 84.490166 1.114851 148.10751 85.040939 
		0 149.07298 84.490166 -1.114851 148.10753 118.70811 -7.6293945e-06 120.14093 119.48701 
		1.1148586 120.92925 120.26592 0 121.71756 119.48701 -1.114851 120.92924 145.38704 
		0 84.952477 146.34103 1.114851 85.509903 147.29498 0 86.067307 146.34103 -1.114851 
		85.509895 162.15814 0 43.974632 163.22217 1.1148424 44.263172 164.28618 0 44.551716 
		163.22217 -1.1148424 44.263172 167.87845 -6.8264503e-17 -2.2222724e-14 168.98 1.1148434 
		0 170.08156 1.1167367e-16 -2.2514356e-14 168.98 -1.1148434 0 162.15814 0 -43.974632 
		163.22217 1.1148424 -44.263172 164.28618 0 -44.551716 163.22217 -1.1148424 -44.263172 
		145.38704 0 -84.952477 146.34103 1.114851 -85.509895 147.29498 0 -86.067307 146.34103 
		-1.114851 -85.509903 118.70811 7.6293945e-06 -120.14093 119.48701 1.114851 -120.92924 
		120.26592 0 -121.71756 119.48701 -1.1148586 -120.92925 83.9394 0 -147.14204 84.490166 
		1.114851 -148.10753 85.040939 0 -149.07298 84.490166 -1.114851 -148.10751 43.450386 
		0 -164.11562 43.735485 1.1148415 -165.1925 44.020592 0 -166.26936 43.735485 -1.1148415 
		-165.19249 0.00032230376 0 -169.90508 0.00032230376 1.1148415 -171.01991 0.00032230376 
		0 -172.13474 0.00032230376 -1.1148415 -171.0199 -43.449772 0 -164.11575 -43.734879 
		1.1148415 -165.19261 -44.019962 0 -166.26949 -43.734879 -1.1148415 -165.1926 -83.938835 
		0 -147.14224 -84.489624 1.114851 -148.10773 -85.04039 0 -149.0732 -84.489624 -1.114851 
		-148.10771 -118.7076 0 -120.14126 -119.48652 1.114851 -120.92956 -120.26542 0 -121.71787 
		-119.48652 -1.114851 -120.92957 -145.38664 0 -84.952843 -146.34062 1.114851 -85.510269 
		-147.2946 0 -86.067688 -146.34062 -1.114851 -85.510277 -162.15784 0 -43.975052 -163.22188 
		1.1148424 -44.263596 -164.28586 0 -44.552147 -163.22188 -1.1148424 -44.263596 -167.23941 
		0 -14.808629 -168.33676 1.1148447 -14.905797 -169.43411 0 -15.002965 -168.33676 -1.1148436 
		-14.905797 -167.87825 0 -0.00044285232 -168.97981 1.1148434 -0.00044578314 -170.08139 
		0 -0.00044876902 -168.97981 -1.1148434 -0.00044578314;
	setAttr -s 108 ".vt[0:107]"  168.89160156 0 -0.00044021106 169.99981689 -1.10819423 -0.00044316053
		 171.10803223 0 -0.00044609245 169.99981689 1.10819411 -0.00044316053 168.24890137 0 -14.72030735
		 169.35287476 -1.10819459 -14.81689548 170.45684814 0 -14.91348362 169.35287476 1.10819471 -14.81689548
		 163.13665771 0 -43.71277618 164.2071228 -1.1081934 -43.99959946 165.27752686 0 -44.28642654
		 164.2071228 1.1081934 -43.99959946 146.26422119 0 -84.44616699 147.22396851 -1.10819817 -85.0002746582
		 148.18370056 0 -85.55435944 147.22396851 1.10819817 -85.00026702881 119.42414856 0 -119.42471313
		 120.20776367 -1.10819817 -120.20831299 120.99136353 0 -120.99192047 120.20776367 1.10819817 -120.20830536
		 84.44551086 0 -146.26464844 84.99961853 -1.10819817 -147.22436523 85.55371094 0 -148.18409729
		 84.99961853 1.10819817 -147.22438049 43.71204376 0 -163.13693237 43.99887085 -1.10818863 -164.20735168
		 44.28567505 0 -165.27781677 43.99887085 1.10818863 -164.20736694 -0.00032424927 0 -168.89172363
		 -0.00032424927 -1.10818863 -169.99989319 -0.00032424927 0 -171.10809326 -0.00032424927 1.10818863 -169.99990845
		 -43.71266174 0 -163.13679504 -43.9994812 -1.10818863 -164.20724487 -44.28630829 0 -165.2776947
		 -43.9994812 1.10818863 -164.20726013 -84.44607544 0 -146.26445007 -85.00016784668 -1.10819817 -147.22416687
		 -85.55426788 0 -148.18388367 -85.00016784668 1.10819817 -147.22418213 -119.4246521 0 -119.42438507
		 -120.20826721 -1.10819817 -120.20800781 -120.99187469 0 -120.99160767 -120.20826721 1.10819817 -120.20800018
		 -146.26463318 0 -84.44580078 -147.22438049 -1.10819817 -84.99990082 -148.18408203 0 -85.5539856
		 -147.22438049 1.10819817 -84.99989319 -163.13696289 0 -43.71235657 -164.20741272 -1.1081934 -43.99917603
		 -165.27784729 0 -44.2859993 -164.20741272 1.1081934 -43.99917603 -168.89179993 6.7857927e-17 2.2090184e-14
		 -170 -1.10819423 0 -171.10820007 -1.110079e-16 2.2380076e-14 -170 1.10819423 0 -163.13696289 0 43.71235657
		 -164.20741272 -1.1081934 43.99917603 -165.27784729 0 44.2859993 -164.20741272 1.1081934 43.99917603
		 -146.26463318 0 84.44580078 -147.22438049 -1.10819817 84.99989319 -148.18408203 0 85.5539856
		 -147.22438049 1.10819817 84.99990082 -119.4246521 0 119.42438507 -120.20826721 -1.10819817 120.20800018
		 -120.99187469 0 120.99160767 -120.20826721 1.10819817 120.20800781 -84.44607544 0 146.26445007
		 -85.00016784668 -1.10819817 147.22418213 -85.55426788 0 148.18388367 -85.00016784668 1.10819817 147.22416687
		 -43.71266174 0 163.13679504 -43.9994812 -1.10818863 164.20726013 -44.28630829 0 165.2776947
		 -43.9994812 1.10818863 164.20724487 -0.00032424927 0 168.89172363 -0.00032424927 -1.10818863 169.99990845
		 -0.00032424927 0 171.10809326 -0.00032424927 1.10818863 169.99989319 43.71204376 0 163.13693237
		 43.99887085 -1.10818863 164.20736694 44.28567505 0 165.27781677 43.99887085 1.10818863 164.20735168
		 84.44551086 0 146.26464844 84.99961853 -1.10819817 147.22438049 85.55371094 0 148.18409729
		 84.99961853 1.10819817 147.22436523 119.42414856 0 119.42471313 120.20776367 -1.10819817 120.20830536
		 120.99136353 0 120.99192047 120.20776367 1.10819817 120.20831299 146.26422119 0 84.44616699
		 147.22396851 -1.10819817 85.00026702881 148.18370056 0 85.55435944 147.22396851 1.10819817 85.0002746582
		 163.13665771 0 43.71277618 164.2071228 -1.1081934 43.99959946 165.27752686 0 44.28642654
		 164.2071228 1.1081934 43.99959946 168.24890137 0 14.72030735 169.35287476 -1.10819471 14.81689548
		 170.45684814 0 14.91348362 169.35287476 1.10819459 14.81689548 168.89160156 0 0.00044021106
		 169.99981689 -1.10819411 0.00044316053 171.10803223 0 0.00044609245 169.99981689 1.10819423 0.00044316053;
	setAttr -s 212 ".ed";
	setAttr ".ed[0:165]"  4 0 1 0 3 0 3 7 1 7 4 1 1 0 0 4 5 1 5 1 1 2 1 0 5 6 1
		 6 2 1 3 2 0 6 7 1 8 4 1 7 11 1 11 8 1 8 9 1 9 5 1 9 10 1 10 6 1 10 11 1 12 8 1 11 15 1
		 15 12 1 12 13 1 13 9 1 13 14 1 14 10 1 14 15 1 16 12 1 15 19 1 19 16 1 16 17 1 17 13 1
		 17 18 1 18 14 1 18 19 1 20 16 1 19 23 1 23 20 1 20 21 1 21 17 1 21 22 1 22 18 1 22 23 1
		 24 20 1 23 27 1 27 24 1 24 25 1 25 21 1 25 26 1 26 22 1 26 27 1 28 24 1 27 31 1 31 28 1
		 28 29 1 29 25 1 29 30 1 30 26 1 30 31 1 32 28 1 31 35 1 35 32 1 32 33 1 33 29 1 33 34 1
		 34 30 1 34 35 1 36 32 1 35 39 1 39 36 1 36 37 1 37 33 1 37 38 1 38 34 1 38 39 1 40 36 1
		 39 43 1 43 40 1 40 41 1 41 37 1 41 42 1 42 38 1 42 43 1 44 40 1 43 47 1 47 44 1 44 45 1
		 45 41 1 45 46 1 46 42 1 46 47 1 48 44 1 47 51 1 51 48 1 48 49 1 49 45 1 49 50 1 50 46 1
		 50 51 1 52 48 1 51 55 1 55 52 1 52 53 1 53 49 1 53 54 1 54 50 1 54 55 1 56 52 1 55 59 1
		 59 56 1 56 57 1 57 53 1 57 58 1 58 54 1 58 59 1 60 56 1 59 63 1 63 60 1 60 61 1 61 57 1
		 61 62 1 62 58 1 62 63 1 64 60 1 63 67 1 67 64 1 64 65 1 65 61 1 65 66 1 66 62 1 66 67 1
		 68 64 1 67 71 1 71 68 1 68 69 1 69 65 1 69 70 1 70 66 1 70 71 1 72 68 1 71 75 1 75 72 1
		 72 73 1 73 69 1 73 74 1 74 70 1 74 75 1 76 72 1 75 79 1 79 76 1 76 77 1 77 73 1 77 78 1
		 78 74 1 78 79 1 80 76 1 79 83 1 83 80 1 80 81 1 81 77 1 81 82 1 82 78 1 82 83 1 84 80 1
		 83 87 1;
	setAttr ".ed[166:211]" 87 84 1 84 85 1 85 81 1 85 86 1 86 82 1 86 87 1 88 84 1
		 87 91 1 91 88 1 88 89 1 89 85 1 89 90 1 90 86 1 90 91 1 92 88 1 91 95 1 95 92 1 92 93 1
		 93 89 1 93 94 1 94 90 1 94 95 1 96 92 1 95 99 1 99 96 1 96 97 1 97 93 1 97 98 1 98 94 1
		 98 99 1 100 96 1 99 103 1 103 100 1 100 101 1 101 97 1 101 102 1 102 98 1 102 103 1
		 107 104 0 104 100 1 103 107 1 104 105 0 105 101 1 105 106 0 106 102 1 106 107 0;
	setAttr -s 108 ".n[0:107]" -type "float3"  -165.22871399 -3.9975998e-06
		 -21.8461628 -166.50804138 -1.2115935e-05 -7.27023077 3.81543803 -166.62290955 0.16673146
		 5.93503952 -166.55863953 0.87747711 3.81525397 166.6229248 0.16672572 5.93511343
		 166.55863953 0.87749869 166.50801086 0 7.27050209 165.25358582 -4.2403799e-06 21.65715981
		 -158.90351868 -7.1064685e-05 -50.27372742 8.57098484 -166.4211731 2.8821919 8.57080841
		 166.42120361 2.8821044 159.0069580078 0.00031278023 49.94566345 -144.33732605 -1.9663208e-05
		 -83.3337326 8.94445705 -166.34635925 5.16419029 8.94450855 166.34634399 5.16429281
		 144.33743286 -0.00038241991 83.33357239 -117.85082245 -4.3259057e-05 -117.85146332
		 7.30300474 -166.34634399 7.30314302 7.30323553 166.34634399 7.30333328 117.85084534
		 -0.00067692611 117.8514328 -83.33304596 -0.00057809963 -144.33773804 5.16415977 -166.34634399
		 8.94466114 5.16411257 166.34634399 8.94460392 83.33312225 0.00047912399 144.33769226
		 -43.13626099 -0.0010814827 -160.98771667 2.67319727 -166.34634399 9.97633171 2.67317533
		 166.34635925 9.97630501 43.13611221 0.0010813317 160.98774719 0.0002231792 -0.001179802
		 -166.66667175 -2.6921094e-05 -166.34634399 10.32813644 -3.8310733e-05 166.34635925
		 10.32809734 -0.0002071457 0.0011033119 166.66667175 43.13678741 -0.0011011455 -160.98754883
		 -2.67319298 -166.34634399 9.97630692 -2.67318058 166.34634399 9.97632408 -43.13671112
		 0.00098902301 160.9875946 83.33353424 -0.0005584358 -144.33746338 -5.16410875 -166.34634399
		 8.94449329 -5.16407633 166.34635925 8.9445076 -83.33356476 0.00022857294 144.33744812
		 117.85124207 3.9326373e-05 -117.85102081 -7.30316162 -166.34635925 7.30315542 -7.3029213
		 166.34635925 7.30297136 -117.85118866 -0.00044395891 117.85107422 144.33755493 0.00049551268
		 -83.33338928 -8.94452763 -166.34635925 5.16415262 -8.94427299 166.34635925 5.16396427
		 -144.33758545 -0.00066374062 83.3332901 160.98762512 0.00042865871 -43.13653183 -9.97632599
		 -166.34635925 2.67317677 -9.97630692 166.34634399 2.67316508 -160.98765564 -0.00041319008
		 43.13650894 166.66667175 -7.8653075e-06 0 -10.32805061 -166.34635925 6.2124909e-06
		 -10.32807541 166.34635925 2.5885381e-06 -166.66667175 0 7.6923807e-06 160.98762512
		 -0.00036180357 43.13654327 -9.97627258 -166.34634399 -2.67316628 -9.97625923 166.34634399
		 -2.67315269 -160.98764038 0.00035165128 -43.1365242 144.33755493 -0.00039719677 83.33337402
		 -8.94471073 -166.34631348 -5.16428995 -8.9443779 166.34634399 -5.16405916 -144.33757019
		 0.00057143124 -83.33332825 117.85123444 -6.2922227e-05 117.85103607 -7.30338764 -166.34632874
		 -7.30335665 -7.30302286 166.34634399 -7.30302286 -117.85123444 0.00035604558 -117.8510437
		 83.33353424 0.00056236843 144.33746338 -5.16411638 -166.34635925 -8.94452 -5.16405296
		 166.34634399 -8.94444752 -83.33356476 -0.00035165073 -144.33743286 43.1367836 0.0011562029
		 160.98756409 -2.67317271 -166.34635925 -9.97628021 -2.67318511 166.34632874 -9.97630501
		 -43.13670731 -0.0010593537 -160.98757935 0.00022563709 0.0011876671 166.66667175
		 -3.8310733e-05 -166.34635925 -10.32810593 -2.3814813e-05 166.34634399 -10.32812405
		 -0.00020769515 -0.0011164988 -166.66667175 -43.1362648 0.0010500209 160.98770142
		 2.67317247 -166.34635925 -9.97627831 2.6731708 166.34634399 -9.97629261 43.13611221
		 -0.0010373752 -160.98774719 -83.3330307 0.00039719752 144.3377533 5.1641078 -166.34634399
		 -8.94456673 5.16411161 166.34634399 -8.9445858 83.33311462 -0.00049670669 -144.33769226
		 -117.85080719 -0.00014157516 117.85146332 7.30317926 -166.34632874 -7.30329514 7.30306196
		 166.34634399 -7.30316973 117.85084534 0.00065055268 -117.85141754 -144.33734131 -5.5056993e-05
		 83.33370972 8.94458103 -166.34634399 -5.16430426 8.94439888 166.34635925 -5.16419411
		 144.33743286 0.00025934225 -83.33355713 -158.90353394 2.1319398e-05 50.27373886 8.57103348
		 -166.42118835 -2.88217902 8.57100773 166.4211731 -2.8821528 159.0069580078 -0.00050566037
		 -49.94562912 -165.22869873 -1.1992797e-05 21.84615898 5.93517923 -166.55863953 -0.87751806
		 5.93524981 166.55863953 -0.87752753 165.25357056 0 -21.65719032 3.81504917 -166.62290955
		 -0.16671631 -166.50802612 -6.0579634e-05 7.27023125 3.81511235 166.6229248 -0.16671714
		 166.50801086 0 -7.27050161;
	setAttr -s 104 -ch 416 ".fc[0:103]" -type "polyFaces" 
		f 4 0 1 2 3
		mu 0 4 4 0 3 7
		f 4 4 -1 5 6
		mu 0 4 1 0 4 5
		f 4 7 -7 8 9
		mu 0 4 2 1 5 6
		f 4 10 -10 11 -3
		mu 0 4 3 2 6 7
		f 4 12 -4 13 14
		mu 0 4 8 4 7 11
		f 4 -6 -13 15 16
		mu 0 4 5 4 8 9
		f 4 -9 -17 17 18
		mu 0 4 6 5 9 10
		f 4 -12 -19 19 -14
		mu 0 4 7 6 10 11
		f 4 20 -15 21 22
		mu 0 4 12 8 11 15
		f 4 -16 -21 23 24
		mu 0 4 9 8 12 13
		f 4 -18 -25 25 26
		mu 0 4 10 9 13 14
		f 4 -20 -27 27 -22
		mu 0 4 11 10 14 15
		f 4 28 -23 29 30
		mu 0 4 16 12 15 19
		f 4 -24 -29 31 32
		mu 0 4 13 12 16 17
		f 4 -26 -33 33 34
		mu 0 4 14 13 17 18
		f 4 -28 -35 35 -30
		mu 0 4 15 14 18 19
		f 4 36 -31 37 38
		mu 0 4 20 16 19 23
		f 4 -32 -37 39 40
		mu 0 4 17 16 20 21
		f 4 -34 -41 41 42
		mu 0 4 18 17 21 22
		f 4 -36 -43 43 -38
		mu 0 4 19 18 22 23
		f 4 44 -39 45 46
		mu 0 4 24 20 23 27
		f 4 -40 -45 47 48
		mu 0 4 21 20 24 25
		f 4 -42 -49 49 50
		mu 0 4 22 21 25 26
		f 4 -44 -51 51 -46
		mu 0 4 23 22 26 27
		f 4 52 -47 53 54
		mu 0 4 28 24 27 31
		f 4 -48 -53 55 56
		mu 0 4 25 24 28 29
		f 4 -50 -57 57 58
		mu 0 4 26 25 29 30
		f 4 -52 -59 59 -54
		mu 0 4 27 26 30 31
		f 4 60 -55 61 62
		mu 0 4 32 28 31 35
		f 4 -56 -61 63 64
		mu 0 4 29 28 32 33
		f 4 -58 -65 65 66
		mu 0 4 30 29 33 34
		f 4 -60 -67 67 -62
		mu 0 4 31 30 34 35
		f 4 68 -63 69 70
		mu 0 4 36 32 35 39
		f 4 -64 -69 71 72
		mu 0 4 33 32 36 37
		f 4 -66 -73 73 74
		mu 0 4 34 33 37 38
		f 4 -68 -75 75 -70
		mu 0 4 35 34 38 39
		f 4 76 -71 77 78
		mu 0 4 40 36 39 43
		f 4 -72 -77 79 80
		mu 0 4 37 36 40 41
		f 4 -74 -81 81 82
		mu 0 4 38 37 41 42
		f 4 -76 -83 83 -78
		mu 0 4 39 38 42 43
		f 4 84 -79 85 86
		mu 0 4 44 40 43 47
		f 4 -80 -85 87 88
		mu 0 4 41 40 44 45
		f 4 -82 -89 89 90
		mu 0 4 42 41 45 46
		f 4 -84 -91 91 -86
		mu 0 4 43 42 46 47
		f 4 92 -87 93 94
		mu 0 4 48 44 47 51
		f 4 -88 -93 95 96
		mu 0 4 45 44 48 49
		f 4 -90 -97 97 98
		mu 0 4 46 45 49 50
		f 4 -92 -99 99 -94
		mu 0 4 47 46 50 51
		f 4 100 -95 101 102
		mu 0 4 52 48 51 55
		f 4 -96 -101 103 104
		mu 0 4 49 48 52 53
		f 4 -98 -105 105 106
		mu 0 4 50 49 53 54
		f 4 -100 -107 107 -102
		mu 0 4 51 50 54 55
		f 4 108 -103 109 110
		mu 0 4 56 52 55 59
		f 4 -104 -109 111 112
		mu 0 4 53 52 56 57
		f 4 -106 -113 113 114
		mu 0 4 54 53 57 58
		f 4 -108 -115 115 -110
		mu 0 4 55 54 58 59
		f 4 116 -111 117 118
		mu 0 4 60 56 59 63
		f 4 -112 -117 119 120
		mu 0 4 57 56 60 61
		f 4 -114 -121 121 122
		mu 0 4 58 57 61 62
		f 4 -116 -123 123 -118
		mu 0 4 59 58 62 63
		f 4 124 -119 125 126
		mu 0 4 64 60 63 67
		f 4 -120 -125 127 128
		mu 0 4 61 60 64 65
		f 4 -122 -129 129 130
		mu 0 4 62 61 65 66
		f 4 -124 -131 131 -126
		mu 0 4 63 62 66 67
		f 4 132 -127 133 134
		mu 0 4 68 64 67 71
		f 4 -128 -133 135 136
		mu 0 4 65 64 68 69
		f 4 -130 -137 137 138
		mu 0 4 66 65 69 70
		f 4 -132 -139 139 -134
		mu 0 4 67 66 70 71
		f 4 140 -135 141 142
		mu 0 4 72 68 71 75
		f 4 -136 -141 143 144
		mu 0 4 69 68 72 73
		f 4 -138 -145 145 146
		mu 0 4 70 69 73 74
		f 4 -140 -147 147 -142
		mu 0 4 71 70 74 75
		f 4 148 -143 149 150
		mu 0 4 76 72 75 79
		f 4 -144 -149 151 152
		mu 0 4 73 72 76 77
		f 4 -146 -153 153 154
		mu 0 4 74 73 77 78
		f 4 -148 -155 155 -150
		mu 0 4 75 74 78 79
		f 4 156 -151 157 158
		mu 0 4 80 76 79 83
		f 4 -152 -157 159 160
		mu 0 4 77 76 80 81
		f 4 -154 -161 161 162
		mu 0 4 78 77 81 82
		f 4 -156 -163 163 -158
		mu 0 4 79 78 82 83
		f 4 164 -159 165 166
		mu 0 4 84 80 83 87
		f 4 -160 -165 167 168
		mu 0 4 81 80 84 85
		f 4 -162 -169 169 170
		mu 0 4 82 81 85 86
		f 4 -164 -171 171 -166
		mu 0 4 83 82 86 87
		f 4 172 -167 173 174
		mu 0 4 88 84 87 91
		f 4 -168 -173 175 176
		mu 0 4 85 84 88 89
		f 4 -170 -177 177 178
		mu 0 4 86 85 89 90
		f 4 -172 -179 179 -174
		mu 0 4 87 86 90 91
		f 4 180 -175 181 182
		mu 0 4 92 88 91 95
		f 4 -176 -181 183 184
		mu 0 4 89 88 92 93
		f 4 -178 -185 185 186
		mu 0 4 90 89 93 94
		f 4 -180 -187 187 -182
		mu 0 4 91 90 94 95
		f 4 188 -183 189 190
		mu 0 4 96 92 95 99
		f 4 -184 -189 191 192
		mu 0 4 93 92 96 97
		f 4 -186 -193 193 194
		mu 0 4 94 93 97 98
		f 4 -188 -195 195 -190
		mu 0 4 95 94 98 99
		f 4 196 -191 197 198
		mu 0 4 100 96 99 103
		f 4 -192 -197 199 200
		mu 0 4 97 96 100 101
		f 4 -194 -201 201 202
		mu 0 4 98 97 101 102
		f 4 -196 -203 203 -198
		mu 0 4 99 98 102 103
		f 4 204 205 -199 206
		mu 0 4 107 104 100 103
		f 4 -200 -206 207 208
		mu 0 4 101 100 104 105
		f 4 -202 -209 209 210
		mu 0 4 102 101 105 106
		f 4 -204 -211 211 -207
		mu 0 4 103 102 106 107;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "ik_effector_mue" -p "ue";
	rename -uid "7078C862-4359-A81D-5EAD-5AA32971F03D";
createNode mesh -n "ik_effector_mueShape" -p "ik_effector_mue";
	rename -uid "24115596-4F98-AEC7-3595-8A8D4CBCCB8F";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:80]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 10 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 9 "f[3:5]" "f[12:14]" "f[21:23]" "f[27]" "f[36]" "f[45]" "f[54]" "f[63]" "f[72]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottomRing";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 3 "e[0:2]" "e[15:17]" "e[30:32]";
	setAttr ".gtag[2].gtagnm" -type "string" "cylBottomCap";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 6 "vtx[0:2]" "vtx[6]" "vtx[8:10]" "vtx[14]" "vtx[16:18]" "vtx[22]";
	setAttr ".gtag[3].gtagnm" -type "string" "cylBottomRing";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 3 "vtx[0:2]" "vtx[8:10]" "vtx[16:18]";
	setAttr ".gtag[4].gtagnm" -type "string" "cylSides";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 3 "vtx[0:5]" "vtx[8:13]" "vtx[16:21]";
	setAttr ".gtag[5].gtagnm" -type "string" "cylTopCap";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 6 "vtx[3:5]" "vtx[7]" "vtx[11:13]" "vtx[15]" "vtx[19:21]" "vtx[23]";
	setAttr ".gtag[6].gtagnm" -type "string" "cylTopRing";
	setAttr ".gtag[6].gtagcmp" -type "componentList" 3 "vtx[3:5]" "vtx[11:13]" "vtx[19:21]";
	setAttr ".gtag[7].gtagnm" -type "string" "sides";
	setAttr ".gtag[7].gtagcmp" -type "componentList" 9 "f[0:2]" "f[9:11]" "f[18:20]" "f[28:35]" "f[37:44]" "f[46:53]" "f[55:62]" "f[64:71]" "f[73:80]";
	setAttr ".gtag[8].gtagnm" -type "string" "top";
	setAttr ".gtag[8].gtagcmp" -type "componentList" 3 "f[6:8]" "f[15:17]" "f[24:26]";
	setAttr ".gtag[9].gtagnm" -type "string" "topRing";
	setAttr ".gtag[9].gtagcmp" -type "componentList" 3 "e[3:5]" "e[18:20]" "e[33:35]";
	setAttr -s 9 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 16 ".uvst[0].uvsp[0:15]" -type "float2" 0.421875 0.020933509
		 0.421875 0.29156646 0.65625 0.15625 0.375 0.3125 0.45833334 0.3125 0.54166669 0.3125
		 0.625 0.3125 0.375 0.6875 0.45833334 0.6875 0.54166669 0.6875 0.625 0.6875 0.421875
		 0.70843351 0.421875 0.97906649 0.65625 0.84375 0.5 0.15625 0.5 0.84375;
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr -s 16 ".uvst[1].uvsp[0:15]" -type "float2" 0.375 0.3125 0.45833334
		 0.3125 0.45833334 0.6875 0.375 0.6875 0.54166669 0.3125 0.54166669 0.6875 0.625 0.3125
		 0.625 0.6875 0.421875 0.29156646 0.421875 0.020933509 0.5 0.15625 0.65625 0.15625
		 0.421875 0.97906649 0.421875 0.70843351 0.5 0.84375 0.65625 0.84375;
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr -s 16 ".uvst[2].uvsp[0:15]" -type "float2" 0.375 0.3125 0.45833334
		 0.3125 0.45833334 0.6875 0.375 0.6875 0.54166669 0.3125 0.54166669 0.6875 0.625 0.3125
		 0.625 0.6875 0.421875 0.29156646 0.421875 0.020933509 0.5 0.15625 0.65625 0.15625
		 0.421875 0.97906649 0.421875 0.70843351 0.5 0.84375 0.65625 0.84375;
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr -s 18 ".uvst[3].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.75 0.25 0.67677671 0.42677671 0.5 0.5 0.32322332 0.42677668 0.25000003 0.25 0.32322332
		 0.073223323 0.5 2.9802322e-08 0.25 0.5 0.3125 0.5 0.5 1 0.375 0.5 0.4375 0.5 0.5
		 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5;
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr -s 18 ".uvst[4].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.5 2.9802322e-08 0.32322332 0.073223323 0.25000003 0.25 0.32322332 0.42677668 0.5
		 0.5 0.67677671 0.42677671 0.75 0.25 0.25 0.5 0.5 1 0.3125 0.5 0.375 0.5 0.4375 0.5
		 0.5 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5;
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 18 ".uvst[5].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.5 2.9802322e-08 0.32322332 0.073223323 0.25000003 0.25 0.32322332 0.42677668 0.5
		 0.5 0.67677671 0.42677671 0.75 0.25 0.25 0.5 0.5 1 0.3125 0.5 0.375 0.5 0.4375 0.5
		 0.5 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr -s 18 ".uvst[6].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.5 2.9802322e-08 0.32322332 0.073223323 0.25000003 0.25 0.32322332 0.42677668 0.5
		 0.5 0.67677671 0.42677671 0.75 0.25 0.25 0.5 0.5 1 0.3125 0.5 0.375 0.5 0.4375 0.5
		 0.5 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5;
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr -s 18 ".uvst[7].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.75 0.25 0.67677671 0.42677671 0.5 0.5 0.32322332 0.42677668 0.25000003 0.25 0.32322332
		 0.073223323 0.5 2.9802322e-08 0.25 0.5 0.3125 0.5 0.5 1 0.375 0.5 0.4375 0.5 0.5
		 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5;
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr -s 18 ".uvst[8].uvsp[0:17]" -type "float2" 0.67677665 0.073223323
		 0.75 0.25 0.67677671 0.42677671 0.5 0.5 0.32322332 0.42677668 0.25000003 0.25 0.32322332
		 0.073223323 0.5 2.9802322e-08 0.25 0.5 0.3125 0.5 0.5 1 0.375 0.5 0.4375 0.5 0.5
		 0.5 0.5625 0.5 0.625 0.5 0.6875 0.5 0.75 0.5;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 78 ".vt[0:77]"  -0.008660255 -0.0049999952 -0.5 0.0086602531 -0.0049999952 -0.5
		 0 0.0099999905 -0.5 -0.008660255 -0.0049999952 0.5 0.0086602531 -0.0049999952 0.5
		 0 0.0099999905 0.5 0 0 -0.5 0 0 0.5 0.5 -0.0049999952 -0.008660255 0.5 -0.0049999952 0.0086602541
		 0.5 0.0099999905 0 -0.5 -0.0049999952 -0.008660255 -0.5 -0.0049999952 0.0086602541
		 -0.5 0.0099999905 0 0.5 0 0 -0.5 0 0 -0.0049999994 -0.5 -0.008660255 -0.0050000004 -0.5 0.0086602541
		 0.0099999998 -0.5 0 -0.0049999994 0.5 -0.008660255 -0.0050000004 0.5 0.0086602541
		 0.0099999998 0.5 0 0 -0.5 0 0 0.5 0 -0.5 0.084852815 0.08485283 -0.5 0.11999997 2.2351742e-08
		 -0.5 0.084852815 -0.0848528 -0.5 0 -0.12 -0.5 -0.084852815 -0.08485283 -0.5 -0.12 -1.4901161e-08
		 -0.5 -0.084852815 0.084852807 -0.5 0 0.12 -1 0 0 0.5 0.084852815 0.08485283 0.5 0.11999997 -7.4505806e-09
		 0.5 0.084852815 -0.0848528 0.5 0 -0.11999997 0.5 -0.084852815 -0.08485283 0.5 -0.12 -1.4901161e-08
		 0.5 -0.084852815 0.084852807 0.5 0 0.12 1 0 0 0.0848528 -0.5 -0.0848528 0 -0.5 -0.11999998
		 -0.0848528 -0.5 -0.0848528 -0.11999998 -0.5 0 -0.0848528 -0.5 0.0848528 0 -0.5 0.11999999
		 0.084852807 -0.5 0.084852807 0.12 -0.5 0 0 -1 0 0.0848528 0.084852815 -0.5 0 0.11999997 -0.5
		 -0.0848528 0.084852815 -0.5 -0.11999998 0 -0.5 -0.0848528 -0.084852815 -0.5 0 -0.12 -0.5
		 0.084852807 -0.084852815 -0.5 0.12 0 -0.5 0 0 -1 0.0848528 0.084852815 0.5 0 0.11999997 0.5
		 -0.0848528 0.084852815 0.5 -0.11999998 0 0.5 -0.0848528 -0.084852815 0.5 0 -0.12 0.5
		 0.084852807 -0.084852815 0.5 0.12 0 0.5 0 0 1 0.0848528 0.5 -0.0848528 0 0.5 -0.11999998
		 -0.0848528 0.5 -0.0848528 -0.11999998 0.5 0 -0.0848528 0.5 0.0848528 0 0.5 0.11999999
		 0.084852807 0.5 0.084852807 0.12 0.5 0 0 1 0;
	setAttr -s 141 ".ed[0:140]"  0 1 0 1 2 0 2 0 0 3 4 0 4 5 0 5 3 0 0 3 0
		 1 4 0 2 5 0 6 0 1 6 1 1 6 2 1 3 7 1 4 7 1 5 7 1 8 9 0 9 10 0 10 8 0 11 12 0 12 13 0
		 13 11 0 8 11 0 9 12 0 10 13 0 14 8 1 14 9 1 14 10 1 11 15 1 12 15 1 13 15 1 16 17 0
		 17 18 0 18 16 0 19 20 0 20 21 0 21 19 0 16 19 0 17 20 0 18 21 0 22 16 1 22 17 1 22 18 1
		 19 23 1 20 23 1 21 23 1 24 25 0 25 26 0 26 27 0 27 28 0 28 29 0 29 30 0 30 31 0 31 24 0
		 24 32 0 25 32 0 26 32 0 27 32 0 28 32 0 29 32 0 30 32 0 31 32 0 33 34 0 34 35 0 35 36 0
		 36 37 0 37 38 0 38 39 0 39 40 0 40 33 0 33 41 0 34 41 0 35 41 0 36 41 0 37 41 0 38 41 0
		 39 41 0 40 41 0 42 43 0 43 44 0 44 45 0 45 46 0 46 47 0 47 48 0 48 49 0 49 42 0 42 50 0
		 43 50 0 44 50 0 45 50 0 46 50 0 47 50 0 48 50 0 49 50 0 51 52 0 52 53 0 53 54 0 54 55 0
		 55 56 0 56 57 0 57 58 0 58 51 0 51 59 0 52 59 0 53 59 0 54 59 0 55 59 0 56 59 0 57 59 0
		 58 59 0 60 61 0 61 62 0 62 63 0 63 64 0 64 65 0 65 66 0 66 67 0 67 60 0 60 68 0 61 68 0
		 62 68 0 63 68 0 64 68 0 65 68 0 66 68 0 67 68 0 69 70 0 70 71 0 71 72 0 72 73 0 73 74 0
		 74 75 0 75 76 0 76 69 0 69 77 0 70 77 0 71 77 0 72 77 0 73 77 0 74 77 0 75 77 0 76 77 0;
	setAttr -s 81 -ch 282 ".fc[0:80]" -type "polyFaces" 
		f 4 0 7 -4 -7
		mu 0 4 3 4 8 7
		f 4 1 8 -5 -8
		mu 0 4 4 5 9 8
		f 4 2 6 -6 -9
		mu 0 4 5 6 10 9
		f 3 -1 -10 10
		mu 0 3 1 0 14
		f 3 -2 -11 11
		mu 0 3 2 1 14
		f 3 -3 -12 9
		mu 0 3 0 2 14
		f 3 3 13 -13
		mu 0 3 12 11 15
		f 3 4 14 -14
		mu 0 3 11 13 15
		f 3 5 12 -15
		mu 0 3 13 12 15
		f 4 15 22 -19 -22
		mu 1 4 0 1 2 3
		f 4 16 23 -20 -23
		mu 1 4 1 4 5 2
		f 4 17 21 -21 -24
		mu 1 4 4 6 7 5
		f 3 -16 -25 25
		mu 1 3 8 9 10
		f 3 -17 -26 26
		mu 1 3 11 8 10
		f 3 -18 -27 24
		mu 1 3 9 11 10
		f 3 18 28 -28
		mu 1 3 12 13 14
		f 3 19 29 -29
		mu 1 3 13 15 14
		f 3 20 27 -30
		mu 1 3 15 12 14
		f 4 30 37 -34 -37
		mu 2 4 0 1 2 3
		f 4 31 38 -35 -38
		mu 2 4 1 4 5 2
		f 4 32 36 -36 -39
		mu 2 4 4 6 7 5
		f 3 -31 -40 40
		mu 2 3 8 9 10
		f 3 -32 -41 41
		mu 2 3 11 8 10
		f 3 -33 -42 39
		mu 2 3 9 11 10
		f 3 33 43 -43
		mu 2 3 12 13 14
		f 3 34 44 -44
		mu 2 3 13 15 14
		f 3 35 42 -45
		mu 2 3 15 12 14
		f 8 -53 -52 -51 -50 -49 -48 -47 -46
		mu 3 8 0 1 2 3 4 5 6 7
		f 3 45 54 -54
		mu 3 3 8 9 10
		f 3 46 55 -55
		mu 3 3 9 11 10
		f 3 47 56 -56
		mu 3 3 11 12 10
		f 3 48 57 -57
		mu 3 3 12 13 10
		f 3 49 58 -58
		mu 3 3 13 14 10
		f 3 50 59 -59
		mu 3 3 14 15 10
		f 3 51 60 -60
		mu 3 3 15 16 10
		f 3 52 53 -61
		mu 3 3 16 17 10
		f 8 61 62 63 64 65 66 67 68
		mu 4 8 0 1 2 3 4 5 6 7
		f 3 69 -71 -62
		mu 4 3 8 9 10
		f 3 70 -72 -63
		mu 4 3 10 9 11
		f 3 71 -73 -64
		mu 4 3 11 9 12
		f 3 72 -74 -65
		mu 4 3 12 9 13
		f 3 73 -75 -66
		mu 4 3 13 9 14
		f 3 74 -76 -67
		mu 4 3 14 9 15
		f 3 75 -77 -68
		mu 4 3 15 9 16
		f 3 76 -70 -69
		mu 4 3 16 9 17
		f 8 77 78 79 80 81 82 83 84
		mu 5 8 0 1 2 3 4 5 6 7
		f 3 85 -87 -78
		mu 5 3 8 9 10
		f 3 86 -88 -79
		mu 5 3 10 9 11
		f 3 87 -89 -80
		mu 5 3 11 9 12
		f 3 88 -90 -81
		mu 5 3 12 9 13
		f 3 89 -91 -82
		mu 5 3 13 9 14
		f 3 90 -92 -83
		mu 5 3 14 9 15
		f 3 91 -93 -84
		mu 5 3 15 9 16
		f 3 92 -86 -85
		mu 5 3 16 9 17
		f 8 93 94 95 96 97 98 99 100
		mu 6 8 0 1 2 3 4 5 6 7
		f 3 101 -103 -94
		mu 6 3 8 9 10
		f 3 102 -104 -95
		mu 6 3 10 9 11
		f 3 103 -105 -96
		mu 6 3 11 9 12
		f 3 104 -106 -97
		mu 6 3 12 9 13
		f 3 105 -107 -98
		mu 6 3 13 9 14
		f 3 106 -108 -99
		mu 6 3 14 9 15
		f 3 107 -109 -100
		mu 6 3 15 9 16
		f 3 108 -102 -101
		mu 6 3 16 9 17
		f 8 -117 -116 -115 -114 -113 -112 -111 -110
		mu 7 8 0 1 2 3 4 5 6 7
		f 3 109 118 -118
		mu 7 3 8 9 10
		f 3 110 119 -119
		mu 7 3 9 11 10
		f 3 111 120 -120
		mu 7 3 11 12 10
		f 3 112 121 -121
		mu 7 3 12 13 10
		f 3 113 122 -122
		mu 7 3 13 14 10
		f 3 114 123 -123
		mu 7 3 14 15 10
		f 3 115 124 -124
		mu 7 3 15 16 10
		f 3 116 117 -125
		mu 7 3 16 17 10
		f 8 -133 -132 -131 -130 -129 -128 -127 -126
		mu 8 8 0 1 2 3 4 5 6 7
		f 3 125 134 -134
		mu 8 3 8 9 10
		f 3 126 135 -135
		mu 8 3 9 11 10
		f 3 127 136 -136
		mu 8 3 11 12 10
		f 3 128 137 -137
		mu 8 3 12 13 10
		f 3 129 138 -138
		mu 8 3 13 14 10
		f 3 130 139 -139
		mu 8 3 14 15 10
		f 3 131 140 -140
		mu 8 3 15 16 10
		f 3 132 133 -141
		mu 8 3 16 17 10;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 9 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "cuboid_flat_mue" -p "ue";
	rename -uid "3E893089-45FC-1A88-5A34-848F5975DADC";
createNode mesh -n "cuboid_flat_mueShape" -p "cuboid_flat_mue";
	rename -uid "E897B61A-466E-5C99-B2C5-C49A25C9DDE4";
	setAttr -k off ".v";
	setAttr ".iog[0].og[0].gcl" -type "componentList" 1 "f[0:71]";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 6 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 12 "f[2]" "f[8]" "f[14]" "f[20]" "f[26]" "f[32]" "f[38]" "f[44]" "f[50]" "f[56]" "f[62]" "f[68]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottom";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 12 "f[3]" "f[9]" "f[15]" "f[21]" "f[27]" "f[33]" "f[39]" "f[45]" "f[51]" "f[57]" "f[63]" "f[69]";
	setAttr ".gtag[2].gtagnm" -type "string" "front";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 12 "f[0]" "f[6]" "f[12]" "f[18]" "f[24]" "f[30]" "f[36]" "f[42]" "f[48]" "f[54]" "f[60]" "f[66]";
	setAttr ".gtag[3].gtagnm" -type "string" "left";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 12 "f[5]" "f[11]" "f[17]" "f[23]" "f[29]" "f[35]" "f[41]" "f[47]" "f[53]" "f[59]" "f[65]" "f[71]";
	setAttr ".gtag[4].gtagnm" -type "string" "right";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 12 "f[4]" "f[10]" "f[16]" "f[22]" "f[28]" "f[34]" "f[40]" "f[46]" "f[52]" "f[58]" "f[64]" "f[70]";
	setAttr ".gtag[5].gtagnm" -type "string" "top";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 12 "f[1]" "f[7]" "f[13]" "f[19]" "f[25]" "f[31]" "f[37]" "f[43]" "f[49]" "f[55]" "f[61]" "f[67]";
	setAttr ".pv" -type "double2" 0.5 0.5 ;
	setAttr -s 12 ".uvst";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 14 ".uvst[0].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.375
		 0.25 0.625 0.25 0.375 0.5 0.625 0.5 0.375 0.75 0.625 0.75 0.375 1 0.625 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[1].uvsn" -type "string" "map11";
	setAttr -s 14 ".uvst[1].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[2].uvsn" -type "string" "map12";
	setAttr -s 14 ".uvst[2].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[3].uvsn" -type "string" "map13";
	setAttr -s 14 ".uvst[3].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[4].uvsn" -type "string" "map14";
	setAttr -s 14 ".uvst[4].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[5].uvsn" -type "string" "map15";
	setAttr -s 14 ".uvst[5].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[6].uvsn" -type "string" "map16";
	setAttr -s 14 ".uvst[6].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[7].uvsn" -type "string" "map17";
	setAttr -s 14 ".uvst[7].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[8].uvsn" -type "string" "map18";
	setAttr -s 14 ".uvst[8].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[9].uvsn" -type "string" "map19";
	setAttr -s 14 ".uvst[9].uvsp[0:13]" -type "float2" 0.375 0 0.625 0 0.625
		 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875 0
		 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[10].uvsn" -type "string" "map110";
	setAttr -s 14 ".uvst[10].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".uvst[11].uvsn" -type "string" "map111";
	setAttr -s 14 ".uvst[11].uvsp[0:13]" -type "float2" 0.375 0 0.625 0
		 0.625 0.25 0.375 0.25 0.625 0.5 0.375 0.5 0.625 0.75 0.375 0.75 0.625 1 0.375 1 0.875
		 0 0.875 0.25 0.125 0 0.125 0.25;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 96 ".pt[0:95]" -type "float3"  -0.49999976 -2.3841858e-07 
		0 -0.49999976 -2.3841858e-07 -2.3841858e-07 -0.49999976 0 0 -0.49999976 0 -2.3841858e-07 
		0.49999976 0 1.7881393e-07 0.49999976 0 -2.3841858e-07 0.49999976 -2.3841858e-07 
		1.7881393e-07 0.49999976 -2.3841858e-07 -2.3841858e-07 -0.49999976 -2.3841858e-07 
		2.3841858e-07 -0.49999976 -2.3841858e-07 -1.7881393e-07 -0.49999976 0 2.3841858e-07 
		-0.49999976 0 -1.7881393e-07 0.49999976 0 2.3841858e-07 0.49999976 0 0 0.49999976 
		-2.3841858e-07 2.3841858e-07 0.49999976 -2.3841858e-07 0 -0.49999976 0 2.3841858e-07 
		-0.49999976 0 -1.7881393e-07 -0.49999976 2.3841858e-07 2.3841858e-07 -0.49999976 
		2.3841858e-07 -1.7881393e-07 0.49999976 2.3841858e-07 2.3841858e-07 0.49999976 2.3841858e-07 
		0 0.49999976 0 2.3841858e-07 0.49999976 0 0 -0.49999976 0 0 -0.49999976 0 -2.3841858e-07 
		-0.49999976 2.3841858e-07 0 -0.49999976 2.3841858e-07 -2.3841858e-07 0.49999976 2.3841858e-07 
		1.7881393e-07 0.49999976 2.3841858e-07 -2.3841858e-07 0.49999976 0 1.7881393e-07 
		0.49999976 0 -2.3841858e-07 -0.5 0 -2.3841858e-07 -0.49999976 0 -2.3841858e-07 -0.5 
		0 0 -0.49999976 0 0 -0.5 0 1.7881393e-07 -0.49999976 0 1.7881393e-07 -0.5 0 -2.3841858e-07 
		-0.49999976 0 -2.3841858e-07 0.49999976 0 -2.3841858e-07 0.5 0 -2.3841858e-07 0.49999976 
		0 0 0.5 0 0 0.49999976 0 1.7881393e-07 0.5 0 1.7881393e-07 0.49999976 0 -2.3841858e-07 
		0.5 0 -2.3841858e-07 0.49999976 0 -1.7881393e-07 0.5 0 -1.7881393e-07 0.49999976 
		0 2.3841858e-07 0.5 0 2.3841858e-07 0.49999976 0 2.3841858e-07 0.5 0 2.3841858e-07 
		0.49999976 0 0 0.5 0 0 -0.5 0 -1.7881393e-07 -0.49999976 0 -1.7881393e-07 -0.5 0 
		2.3841858e-07 -0.49999976 0 2.3841858e-07 -0.5 0 2.3841858e-07 -0.49999976 0 2.3841858e-07 
		-0.5 0 0 -0.49999976 0 0 -0.5 0 2.3841858e-07 -0.49999976 0 2.3841858e-07 -0.5 2.3841858e-07 
		2.3841858e-07 -0.49999976 2.3841858e-07 2.3841858e-07 -0.5 2.3841858e-07 -2.3841858e-07 
		-0.49999976 2.3841858e-07 -2.3841858e-07 -0.5 0 -2.3841858e-07 -0.49999976 0 -2.3841858e-07 
		0.49999976 0 2.3841858e-07 0.5 0 2.3841858e-07 0.49999976 2.3841858e-07 2.3841858e-07 
		0.5 2.3841858e-07 2.3841858e-07 0.49999976 2.3841858e-07 -2.3841858e-07 0.5 2.3841858e-07 
		-2.3841858e-07 0.49999976 0 -2.3841858e-07 0.5 0 -2.3841858e-07 0.49999976 -2.3841858e-07 
		2.3841858e-07 0.5 -2.3841858e-07 2.3841858e-07 0.49999976 0 2.3841858e-07 0.5 0 2.3841858e-07 
		0.49999976 0 -2.3841858e-07 0.5 0 -2.3841858e-07 0.49999976 -2.3841858e-07 -2.3841858e-07 
		0.5 -2.3841858e-07 -2.3841858e-07 -0.5 -2.3841858e-07 2.3841858e-07 -0.49999976 -2.3841858e-07 
		2.3841858e-07 -0.5 0 2.3841858e-07 -0.49999976 0 2.3841858e-07 -0.5 0 -2.3841858e-07 
		-0.49999976 0 -2.3841858e-07 -0.5 -2.3841858e-07 -2.3841858e-07 -0.49999976 -2.3841858e-07 
		-2.3841858e-07;
	setAttr -s 96 ".vt[0:95]"  1.049999952 -1.049999952 -0.95000005 1.049999952 -1.049999952 -1.049999952
		 1.049999952 -0.95000005 -0.95000005 1.049999952 -0.95000005 -1.049999952 -1.049999952 -0.95000005 -0.94999999
		 -1.049999952 -0.95000005 -1.049999952 -1.049999952 -1.049999952 -0.94999999 -1.049999952 -1.049999952 -1.049999952
		 1.049999952 -1.049999952 1.049999952 1.049999952 -1.049999952 0.94999999 1.049999952 -0.95000005 1.049999952
		 1.049999952 -0.95000005 0.94999999 -1.049999952 -0.95000005 1.049999952 -1.049999952 -0.95000005 0.95000005
		 -1.049999952 -1.049999952 1.049999952 -1.049999952 -1.049999952 0.95000005 1.049999952 0.95000005 1.049999952
		 1.049999952 0.95000005 0.94999999 1.049999952 1.049999952 1.049999952 1.049999952 1.049999952 0.94999999
		 -1.049999952 1.049999952 1.049999952 -1.049999952 1.049999952 0.95000005 -1.049999952 0.95000005 1.049999952
		 -1.049999952 0.95000005 0.95000005 1.049999952 0.95000005 -0.95000005 1.049999952 0.95000005 -1.049999952
		 1.049999952 1.049999952 -0.95000005 1.049999952 1.049999952 -1.049999952 -1.049999952 1.049999952 -0.94999999
		 -1.049999952 1.049999952 -1.049999952 -1.049999952 0.95000005 -0.94999999 -1.049999952 0.95000005 -1.049999952
		 0.95000005 -1 -1.049999952 1.049999952 -1 -1.049999952 0.95000005 -1 -0.95000005
		 1.049999952 -1 -0.95000005 0.95000005 1 -0.94999999 1.049999952 1 -0.94999999 0.95000005 1 -1.049999952
		 1.049999952 1 -1.049999952 -1.049999952 -1 -1.049999952 -0.95000005 -1 -1.049999952
		 -1.049999952 -1 -0.95000005 -0.95000005 -1 -0.95000005 -1.049999952 1 -0.94999999
		 -0.95000005 1 -0.94999999 -1.049999952 1 -1.049999952 -0.95000005 1 -1.049999952
		 -1.049999952 -1 0.94999999 -0.95000005 -1 0.94999999 -1.049999952 -1 1.049999952
		 -0.95000005 -1 1.049999952 -1.049999952 1 1.049999952 -0.95000005 1 1.049999952 -1.049999952 1 0.95000005
		 -0.95000005 1 0.95000005 0.95000005 -1 0.94999999 1.049999952 -1 0.94999999 0.95000005 -1 1.049999952
		 1.049999952 -1 1.049999952 0.95000005 1 1.049999952 1.049999952 1 1.049999952 0.95000005 1 0.95000005
		 1.049999952 1 0.95000005 0.95000005 0.95000005 1.049999952 1.049999952 0.95000005 1.049999952
		 0.95000005 1.049999952 1.049999952 1.049999952 1.049999952 1.049999952 0.95000005 1.049999952 -1.049999952
		 1.049999952 1.049999952 -1.049999952 0.95000005 0.95000005 -1.049999952 1.049999952 0.95000005 -1.049999952
		 -1.049999952 0.95000005 1.049999952 -0.95000005 0.95000005 1.049999952 -1.049999952 1.049999952 1.049999952
		 -0.95000005 1.049999952 1.049999952 -1.049999952 1.049999952 -1.049999952 -0.95000005 1.049999952 -1.049999952
		 -1.049999952 0.95000005 -1.049999952 -0.95000005 0.95000005 -1.049999952 -1.049999952 -1.049999952 1.049999952
		 -0.95000005 -1.049999952 1.049999952 -1.049999952 -0.95000005 1.049999952 -0.95000005 -0.95000005 1.049999952
		 -1.049999952 -0.95000005 -1.049999952 -0.95000005 -0.95000005 -1.049999952 -1.049999952 -1.049999952 -1.049999952
		 -0.95000005 -1.049999952 -1.049999952 0.95000005 -1.049999952 1.049999952 1.049999952 -1.049999952 1.049999952
		 0.95000005 -0.95000005 1.049999952 1.049999952 -0.95000005 1.049999952 0.95000005 -0.95000005 -1.049999952
		 1.049999952 -0.95000005 -1.049999952 0.95000005 -1.049999952 -1.049999952 1.049999952 -1.049999952 -1.049999952;
	setAttr -s 144 ".ed[0:143]"  0 1 0 2 3 0 4 5 0 6 7 0 0 2 0 1 3 0 2 4 0
		 3 5 0 4 6 0 5 7 0 6 0 0 7 1 0 8 9 0 10 11 0 12 13 0 14 15 0 8 10 0 9 11 0 10 12 0
		 11 13 0 12 14 0 13 15 0 14 8 0 15 9 0 16 17 0 18 19 0 20 21 0 22 23 0 16 18 0 17 19 0
		 18 20 0 19 21 0 20 22 0 21 23 0 22 16 0 23 17 0 24 25 0 26 27 0 28 29 0 30 31 0 24 26 0
		 25 27 0 26 28 0 27 29 0 28 30 0 29 31 0 30 24 0 31 25 0 32 33 0 34 35 0 36 37 0 38 39 0
		 32 34 0 33 35 0 34 36 0 35 37 0 36 38 0 37 39 0 38 32 0 39 33 0 40 41 0 42 43 0 44 45 0
		 46 47 0 40 42 0 41 43 0 42 44 0 43 45 0 44 46 0 45 47 0 46 40 0 47 41 0 48 49 0 50 51 0
		 52 53 0 54 55 0 48 50 0 49 51 0 50 52 0 51 53 0 52 54 0 53 55 0 54 48 0 55 49 0 56 57 0
		 58 59 0 60 61 0 62 63 0 56 58 0 57 59 0 58 60 0 59 61 0 60 62 0 61 63 0 62 56 0 63 57 0
		 64 65 0 66 67 0 68 69 0 70 71 0 64 66 0 65 67 0 66 68 0 67 69 0 68 70 0 69 71 0 70 64 0
		 71 65 0 72 73 0 74 75 0 76 77 0 78 79 0 72 74 0 73 75 0 74 76 0 75 77 0 76 78 0 77 79 0
		 78 72 0 79 73 0 80 81 0 82 83 0 84 85 0 86 87 0 80 82 0 81 83 0 82 84 0 83 85 0 84 86 0
		 85 87 0 86 80 0 87 81 0 88 89 0 90 91 0 92 93 0 94 95 0 88 90 0 89 91 0 90 92 0 91 93 0
		 92 94 0 93 95 0 94 88 0 95 89 0;
	setAttr -s 72 -ch 288 ".fc[0:71]" -type "polyFaces" 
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
		mu 0 4 12 0 2 13
		f 4 12 17 -14 -17
		mu 1 4 0 1 2 3
		f 4 13 19 -15 -19
		mu 1 4 3 2 4 5
		f 4 14 21 -16 -21
		mu 1 4 5 4 6 7
		f 4 15 23 -13 -23
		mu 1 4 7 6 8 9
		f 4 -24 -22 -20 -18
		mu 1 4 1 10 11 2
		f 4 22 16 18 20
		mu 1 4 12 0 3 13
		f 4 24 29 -26 -29
		mu 2 4 0 1 2 3
		f 4 25 31 -27 -31
		mu 2 4 3 2 4 5
		f 4 26 33 -28 -33
		mu 2 4 5 4 6 7
		f 4 27 35 -25 -35
		mu 2 4 7 6 8 9
		f 4 -36 -34 -32 -30
		mu 2 4 1 10 11 2
		f 4 34 28 30 32
		mu 2 4 12 0 3 13
		f 4 36 41 -38 -41
		mu 3 4 0 1 2 3
		f 4 37 43 -39 -43
		mu 3 4 3 2 4 5
		f 4 38 45 -40 -45
		mu 3 4 5 4 6 7
		f 4 39 47 -37 -47
		mu 3 4 7 6 8 9
		f 4 -48 -46 -44 -42
		mu 3 4 1 10 11 2
		f 4 46 40 42 44
		mu 3 4 12 0 3 13
		f 4 48 53 -50 -53
		mu 4 4 0 1 2 3
		f 4 49 55 -51 -55
		mu 4 4 3 2 4 5
		f 4 50 57 -52 -57
		mu 4 4 5 4 6 7
		f 4 51 59 -49 -59
		mu 4 4 7 6 8 9
		f 4 -60 -58 -56 -54
		mu 4 4 1 10 11 2
		f 4 58 52 54 56
		mu 4 4 12 0 3 13
		f 4 60 65 -62 -65
		mu 5 4 0 1 2 3
		f 4 61 67 -63 -67
		mu 5 4 3 2 4 5
		f 4 62 69 -64 -69
		mu 5 4 5 4 6 7
		f 4 63 71 -61 -71
		mu 5 4 7 6 8 9
		f 4 -72 -70 -68 -66
		mu 5 4 1 10 11 2
		f 4 70 64 66 68
		mu 5 4 12 0 3 13
		f 4 72 77 -74 -77
		mu 6 4 0 1 2 3
		f 4 73 79 -75 -79
		mu 6 4 3 2 4 5
		f 4 74 81 -76 -81
		mu 6 4 5 4 6 7
		f 4 75 83 -73 -83
		mu 6 4 7 6 8 9
		f 4 -84 -82 -80 -78
		mu 6 4 1 10 11 2
		f 4 82 76 78 80
		mu 6 4 12 0 3 13
		f 4 84 89 -86 -89
		mu 7 4 0 1 2 3
		f 4 85 91 -87 -91
		mu 7 4 3 2 4 5
		f 4 86 93 -88 -93
		mu 7 4 5 4 6 7
		f 4 87 95 -85 -95
		mu 7 4 7 6 8 9
		f 4 -96 -94 -92 -90
		mu 7 4 1 10 11 2
		f 4 94 88 90 92
		mu 7 4 12 0 3 13
		f 4 96 101 -98 -101
		mu 8 4 0 1 2 3
		f 4 97 103 -99 -103
		mu 8 4 3 2 4 5
		f 4 98 105 -100 -105
		mu 8 4 5 4 6 7
		f 4 99 107 -97 -107
		mu 8 4 7 6 8 9
		f 4 -108 -106 -104 -102
		mu 8 4 1 10 11 2
		f 4 106 100 102 104
		mu 8 4 12 0 3 13
		f 4 108 113 -110 -113
		mu 9 4 0 1 2 3
		f 4 109 115 -111 -115
		mu 9 4 3 2 4 5
		f 4 110 117 -112 -117
		mu 9 4 5 4 6 7
		f 4 111 119 -109 -119
		mu 9 4 7 6 8 9
		f 4 -120 -118 -116 -114
		mu 9 4 1 10 11 2
		f 4 118 112 114 116
		mu 9 4 12 0 3 13
		f 4 120 125 -122 -125
		mu 10 4 0 1 2 3
		f 4 121 127 -123 -127
		mu 10 4 3 2 4 5
		f 4 122 129 -124 -129
		mu 10 4 5 4 6 7
		f 4 123 131 -121 -131
		mu 10 4 7 6 8 9
		f 4 -132 -130 -128 -126
		mu 10 4 1 10 11 2
		f 4 130 124 126 128
		mu 10 4 12 0 3 13
		f 4 132 137 -134 -137
		mu 11 4 0 1 2 3
		f 4 133 139 -135 -139
		mu 11 4 3 2 4 5
		f 4 134 141 -136 -141
		mu 11 4 5 4 6 7
		f 4 135 143 -133 -143
		mu 11 4 7 6 8 9
		f 4 -144 -142 -140 -138
		mu 11 4 1 10 11 2
		f 4 142 136 138 140
		mu 11 4 12 0 3 13;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr -s 12 ".pd";
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[1]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[2]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[3]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[4]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[5]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[6]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[7]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[8]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[9]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[10]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".pd[11]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode UsdDefaultSettings -n "UsdDefaultRenderSettings";
	rename -uid "FD35676D-4E20-4B5C-D859-46807F63D879";
	setAttr ".srl" -type "string" "#usda 1.0\n(\n    renderSettingsPrimPath = \"/Render/SceneRenderSettings\"\n)\n\ndef Scope \"Render\"\n{\n    def RenderSettings \"SceneRenderSettings\"\n    {\n        custom string adskUsd:externalCamera = \"|persp\" (\n            displayName = \"External Camera\"\n        )\n        rel products = </Render/BeautyProduct>\n    }\n\n    def RenderVar \"color\"\n    {\n        uniform string sourceName = \"color\"\n    }\n\n    def RenderProduct \"BeautyProduct\"\n    {\n        rel orderedVars = </Render/color>\n        token productName = \"./default.png\"\n    }\n}\n\n";
	setAttr ".ssl" -type "string" "#usda 1.0\n\n";
	setAttr ".asp" -type "string" "UsdDefaultRenderSettings,/Render/SceneRenderSettings";
lockNode -l 1 ;
createNode UsdDefaultSettings -n "UsdDefaultRenderSettings1";
	rename -uid "1BB1B8A7-4DF7-2051-A061-0AB2792B8838";
	setAttr ".srl" -type "string" "#usda 1.0\n(\n    renderSettingsPrimPath = \"/Render/SceneRenderSettings\"\n)\n\ndef Scope \"Render\"\n{\n    def RenderSettings \"SceneRenderSettings\"\n    {\n        custom string adskUsd:externalCamera = \"|persp\" (\n            displayName = \"External Camera\"\n        )\n        rel products = </Render/BeautyProduct>\n    }\n\n    def RenderVar \"color\"\n    {\n        uniform string sourceName = \"color\"\n    }\n\n    def RenderProduct \"BeautyProduct\"\n    {\n        rel orderedVars = </Render/color>\n        token productName = \"./default.png\"\n    }\n}\n\n";
	setAttr ".ssl" -type "string" "#usda 1.0\n\n";
	setAttr ".asp" -type "string" "UsdDefaultRenderSettings,/Render/SceneRenderSettings";
lockNode -l 1 ;
createNode UsdDefaultSettings -n "UsdDefaultRenderSettings2";
	rename -uid "C2174D5D-49DB-33C8-AFE7-C69FB747EFEC";
	setAttr ".srl" -type "string" "#usda 1.0\n(\n    renderSettingsPrimPath = \"/Render/SceneRenderSettings\"\n)\n\ndef Scope \"Render\"\n{\n    def RenderSettings \"SceneRenderSettings\"\n    {\n        custom string adskUsd:externalCamera = \"|persp\" (\n            displayName = \"External Camera\"\n        )\n        rel products = </Render/BeautyProduct>\n    }\n\n    def RenderVar \"color\"\n    {\n        uniform string sourceName = \"color\"\n    }\n\n    def RenderProduct \"BeautyProduct\"\n    {\n        rel orderedVars = </Render/color>\n        token productName = \"./default.png\"\n    }\n}\n\n";
	setAttr ".ssl" -type "string" "#usda 1.0\n\n";
	setAttr ".asp" -type "string" "UsdDefaultRenderSettings,/Render/SceneRenderSettings";
lockNode -l 1 ;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "F622929D-4620-4025-1C34-5EA3501F49C1";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "34B460C4-4B3B-BD7B-9E2B-4A882D31CA84";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "F0034442-43FF-38D4-234D-0881A28ED6B7";
createNode displayLayerManager -n "layerManager";
	rename -uid "160CF6D7-46BB-9AD1-8E0D-1BA9D783A64C";
createNode displayLayer -n "defaultLayer";
	rename -uid "948CD898-403B-3B8D-CBFB-FEB876C16854";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F5C2CE5D-42C8-99CB-29B8-2AA90FA305E3";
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
	setAttr ".ai_translator" -type "string" "maya";
	setAttr ".output_mode" 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "17AD13F9-477C-88A1-0525-F5A844616B3D";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n"
		+ "            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n"
		+ "            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n"
		+ "            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n"
		+ "            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n"
		+ "            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n"
		+ "            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n"
		+ "            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1055\n            -height 649\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n"
		+ "            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 0\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n"
		+ "            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n"
		+ "            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
		+ "            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n"
		+ "                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n"
		+ "                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -showRowButtons 1\n                -tangentScale 1\n                -tangentLineThickness 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -limitToSelectedCurves 0\n                -constrainDrag 0\n                -valueLinesToggle 1\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n"
		+ "                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n"
		+ "                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n"
		+ "                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -hierarchyBelow 0\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            cameraSequencer -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -showThumbnail 1\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n"
		+ "                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -showNamespace 1\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n"
		+ "                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n"
		+ "                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n"
		+ "                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"motionMakerEditorPanel\" (localizedPanelLabel(\"MotionMaker エディタ\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"MotionMaker エディタ\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n"
		+ "                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n"
		+ "                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n"
		+ "                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -excludeObjectPreset \"All\" \n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName;\n            stereoCameraView -e \n                -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n                $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n"
		+ "\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.png\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -excludeObjectPreset \\\"All\\\" \\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1055\\n    -height 649\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"mayaUsdProxyShapeBaseDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -excludeObjectPreset \\\"All\\\" \\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1055\\n    -height 649\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"mayaUsdProxyShapeBaseDisplayFilter\\\" 1 \\n    $editorName\"\n"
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
createNode groupId -n "groupId1";
	rename -uid "2016BC06-48BD-A932-2CBA-7CADE7A4FDF0";
	setAttr ".ihi" 0;
createNode groupId -n "groupId8";
	rename -uid "EBA0CC0D-4EEE-5866-8446-5CA8B69AD57C";
	setAttr ".ihi" 0;
createNode groupId -n "groupId9";
	rename -uid "9FC82FBB-49B6-7F9A-70F7-BBA836C6697A";
	setAttr ".ihi" 0;
createNode groupId -n "groupId10";
	rename -uid "1780E3D7-42EF-4A6E-449C-57B6C0F65AB8";
	setAttr ".ihi" 0;
createNode groupId -n "groupId16";
	rename -uid "815AB8E6-4230-2FE7-ED5A-8BB255A657E0";
	setAttr ".ihi" 0;
createNode lambert -n "lambert2";
	rename -uid "D5FC0CD7-4708-2DBF-BC51-E1A1FA43F424";
createNode shadingEngine -n "root_mueSG";
	rename -uid "1A5B2123-4282-4F07-38BD-E08CD0CAC676";
	setAttr ".ihi" 0;
	setAttr -s 2 ".dsm";
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "983536AF-4F9C-41DF-CEB9-639A49C1B807";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "4A2AF480-4EEB-44B1-41AB-A3A74786F497";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" -782.14282606329368 -726.99323552291196 ;
	setAttr ".tgi[0].vh" -type "double2" 782.14282606329368 725.80275937974113 ;
createNode groupId -n "groupId18";
	rename -uid "518665D9-4F9E-AB42-4C10-718F019AE4BB";
	setAttr ".ihi" 0;
createNode groupId -n "groupId19";
	rename -uid "0AA19304-4011-C073-EC60-928E1D053639";
	setAttr ".ihi" 0;
createNode groupId -n "groupId20";
	rename -uid "25FEF330-432C-D785-AF55-EE9C24C9F859";
	setAttr ".ihi" 0;
createNode groupId -n "groupId21";
	rename -uid "C8C4285C-4149-5AEE-C59B-7999021232CF";
	setAttr ".ihi" 0;
createNode groupId -n "groupId22";
	rename -uid "36FA2542-4D23-D0B3-6FB6-4081C9C851D3";
	setAttr ".ihi" 0;
createNode UsdDefaultSettings -n "UsdDefaultRenderSettings3";
	rename -uid "CA3A83E6-4A4C-B5A1-DCD3-D98AF386AC54";
	setAttr ".srl" -type "string" "#usda 1.0\n(\n    renderSettingsPrimPath = \"/Render/SceneRenderSettings\"\n)\n\ndef Scope \"Render\"\n{\n    def RenderSettings \"SceneRenderSettings\"\n    {\n        custom string adskUsd:externalCamera = \"|persp\" (\n            displayName = \"External Camera\"\n        )\n        rel products = </Render/BeautyProduct>\n    }\n\n    def RenderVar \"color\"\n    {\n        uniform string sourceName = \"color\"\n    }\n\n    def RenderProduct \"BeautyProduct\"\n    {\n        rel orderedVars = </Render/color>\n        token productName = \"./default.png\"\n    }\n}\n\n";
	setAttr ".ssl" -type "string" "#usda 1.0\n\n";
	setAttr ".asp" -type "string" "UsdDefaultRenderSettings,/Render/SceneRenderSettings";
lockNode -l 1 ;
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
	setAttr ".dli" 1;
	setAttr ".fprt" yes;
	setAttr -k on ".rtfm" 1;
select -ne :renderPartition;
	setAttr -av -k on ".cch";
	setAttr -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -s 3 ".st";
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
	setAttr -s 7 ".s";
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
select -ne :standardSurface1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.40000000596046448;
select -ne :openPBR_shader1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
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
	setAttr -s 11 ".dsm";
	setAttr -k on ".mwc";
	setAttr -av -cb on ".an";
	setAttr -cb on ".il";
	setAttr -cb on ".vo";
	setAttr -cb on ".eo";
	setAttr -cb on ".fo";
	setAttr -cb on ".epo";
	setAttr ".ro" yes;
	setAttr -s 10 ".gn";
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
connectAttr "groupId8.id" "square_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "square_mueShape.iog.og[0].gco";
connectAttr "groupId20.id" "square_y_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "square_y_mueShape.iog.og[0].gco";
connectAttr "groupId16.id" "octagon_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "octagon_mueShape.iog.og[0].gco";
connectAttr "groupId18.id" "octagon_y_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "octagon_y_mueShape.iog.og[0].gco";
connectAttr "groupId1.id" "cube_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "cube_mueShape.iog.og[0].gco";
connectAttr "groupId10.id" "cuboid_tall_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "cuboid_tall_mueShape.iog.og[0].gco";
connectAttr "groupId21.id" "square_z_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "square_z_mueShape.iog.og[0].gco";
connectAttr "groupId22.id" "octagon_z_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "octagon_z_mueShape.iog.og[0].gco";
connectAttr "groupId19.id" "ik_effector_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "ik_effector_mueShape.iog.og[0].gco";
connectAttr "groupId9.id" "cuboid_flat_mueShape.iog.og[0].gid";
connectAttr ":initialShadingGroup.mwc" "cuboid_flat_mueShape.iog.og[0].gco";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "root_mueSG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "root_mueSG.message" ":defaultLightSet.message";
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
connectAttr "lambert2.oc" "root_mueSG.ss";
connectAttr "circle_z_mueShape.iog" "root_mueSG.dsm" -na;
connectAttr "circle_y_mueShape.iog" "root_mueSG.dsm" -na;
connectAttr "root_mueSG.msg" "materialInfo1.sg";
connectAttr "lambert2.msg" "materialInfo1.m";
connectAttr "root_mueSG.pa" ":renderPartition.st" -na;
connectAttr "lambert2.msg" ":defaultShaderList1.s" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "cube_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "square_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "cuboid_flat_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "cuboid_tall_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "octagon_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "octagon_y_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "ik_effector_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "pole_vector_mueShape.iog" ":initialShadingGroup.dsm" -na;
connectAttr "square_y_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "square_z_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "octagon_z_mueShape.iog.og[0]" ":initialShadingGroup.dsm" -na;
connectAttr "groupId1.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId8.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId9.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId10.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId16.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId18.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId19.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId20.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId21.msg" ":initialShadingGroup.gn" -na;
connectAttr "groupId22.msg" ":initialShadingGroup.gn" -na;
// End of control_shapes.ma
