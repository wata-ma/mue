//Maya ASCII 2023 scene
//Name: catmullRomSpline4Points.ma
//Last modified: Sun, Jun 21, 2026 03:13:55 AM
//Codeset: 932
file -rdi 1 -ns "chain" -rfn "chainRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/chain.ma";
file -r -ns "chain" -dr 1 -rfn "chainRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/chain.ma";
requires maya "2023";
requires -nodeType "math_Multiply" "mayaMathNodes" "1.6.0";
requires -nodeType "decomposeRotate" -nodeType "composeRotate" "rotationDriver.py" "1.1.20160920";
requires -nodeType "wm_catmullRomSplineInterpolation" "WMNodes" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "quatToEuler" -nodeType "eulerToQuat" -nodeType "axisAngleToQuat"
		 -nodeType "quatInvert" -nodeType "quatProd" "quatNodes" "1.0";
requires "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "7EC97154-4444-8C5D-FF4B-938FDAEDEF63";
createNode transform -s -n "persp";
	rename -uid "007695AF-4A45-88A3-E4BC-4093AE28FB4F";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 229.95262560485264 31.882699871472262 -71.622053769943037 ;
	setAttr ".r" -type "double3" -9.9383527295909388 110.19999999999216 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "A74FC3C4-4A92-1B8D-000D-1FAC069D93A3";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 214.75219576935817;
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
createNode transform -n "spine_setup_grp";
	rename -uid "5BB7C352-402B-B515-72EC-05BF5F58EFD1";
	setAttr ".t" -type "double3" 13.865388007503949 26.678691305304202 -5.8192453954286663 ;
	setAttr ".r" -type "double3" -14.928150669204843 -41.132153236948405 -11.84542999247804 ;
createNode transform -n "chain:joint1_point" -p "spine_setup_grp";
	rename -uid "158855E2-466E-A1C4-2654-00BBB710E034";
createNode transform -n "chain:joint2_point" -p "spine_setup_grp";
	rename -uid "AD3F0B28-440A-C5A0-B9F6-0A8A93D31B7F";
createNode transform -n "chain:joint3_point" -p "spine_setup_grp";
	rename -uid "69486DE8-4928-0CE3-8ECC-A0BC171F005C";
createNode transform -n "chain:joint4_point" -p "spine_setup_grp";
	rename -uid "D1FFD324-4EF5-BFF8-7B45-E7A25E640A53";
createNode transform -n "chain:joint5_point" -p "spine_setup_grp";
	rename -uid "B1BC3E38-4E04-DE01-D41A-C089BAAA8BD9";
createNode transform -n "chain:joint6_point" -p "spine_setup_grp";
	rename -uid "A4CB8045-419B-271E-32C0-2BAFBF29B381";
createNode transform -n "chain:joint7_point" -p "spine_setup_grp";
	rename -uid "8323A8B4-4D5A-8F40-828C-57904CB880A3";
createNode transform -n "chain:joint8_point" -p "spine_setup_grp";
	rename -uid "8CEF6CDD-4921-C63B-4CC2-5CA36B039742";
createNode fosterParent -n "chainRNfosterParent1";
	rename -uid "B127821D-49B7-33CA-8F5F-57ABEA7F9C96";
createNode transform -n "parent_ctrl" -p "chainRNfosterParent1";
	rename -uid "EA0FDD4F-409E-24FB-CCB7-BCA72BC15629";
	setAttr ".t" -type "double3" 18.79237491552545 40.801750210560762 24.022202443451881 ;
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
createNode joint -n "chain:joint1_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "3039C515-4688-D02A-E350-FE8277812EF9";
	setAttr ".t" -type "double3" 5.2223029505444067 7.3506323154239155 -3.3047221328844607 ;
	setAttr ".jo" -type "double3" 7.5626861815486564 2.5453798572938506 -44.11280970832415 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_ctrl_dst" -p "chain:joint1_ctrl_offset";
	rename -uid "FE1A71A1-4F7B-B982-63F2-B7BACBC177AA";
	setAttr ".t" -type "double3" 1.0658141036401503e-14 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_ctrl" -p "chain:joint1_ctrl_dst";
	rename -uid "6931A7BD-496D-335A-1D04-7CB850A6BBC2";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "rootTwist" -ln "rootTwist" -at "float";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr -k on ".rootTwist";
createNode joint -n "chain:joint3_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "F439810C-4480-C6C2-0E92-0DA8132193FB";
	setAttr ".t" -type "double3" 15.056004256879971 -4.3824820095945292 -6.2804405739481322 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0.8862778703429578 40.713233782638213 -78.656811514734514 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_ctrl_dst" -p "chain:joint3_ctrl_offset";
	rename -uid "E10DEBB4-4C8A-368E-B6DA-B0B7B6D2F412";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_ctrl" -p "chain:joint3_ctrl_dst";
	rename -uid "7FE79C14-4271-7EEE-6EEC-0A9FC1CDAB09";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 0 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 -3.5527136788005009e-15 0 ;
createNode joint -n "chain:joint6_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "3159D072-4F61-A00E-F78B-2493825DF45F";
	setAttr ".t" -type "double3" 11.330634602050186 -17.027146835626844 -26.756279975346786 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" -27.814648899145418 44.060745488428154 176.9959871241565 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint6_ctrl_dst" -p "chain:joint6_ctrl_offset";
	rename -uid "40EF1133-477E-CDFF-9F58-F4A9CDED6BE2";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint6_ctrl" -p "chain:joint6_ctrl_dst";
	rename -uid "D5562255-4E2D-EF0C-758E-F7B007D5CE0B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -4.4408920985006262e-16 -7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" 0 -4.4408920985006262e-16 -7.1054273576010019e-15 ;
createNode joint -n "chain:joint8_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "7A10F479-42F3-D732-5CA1-6593D67E6295";
	setAttr ".t" -type "double3" -2.0712199597325607 -13.937001944750104 -36.294794225927141 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" -23.20375904640192 21.317235910817804 156.76866781499567 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_ctrl_dst" -p "chain:joint8_ctrl_offset";
	rename -uid "FC21A819-45A3-98C1-2B2D-32B24CC19F1C";
	setAttr ".t" -type "double3" 0 -1.3322676295501878e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_ctrl" -p "chain:joint8_ctrl_dst";
	rename -uid "DC31EFDC-429D-CFB9-2EB1-8A87E6BD93BC";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "endTwist" -ln "endTwist" -at "float";
	setAttr ".rp" -type "double3" 0 1.1102230246251565e-15 0 ;
	setAttr ".sp" -type "double3" 0 1.1102230246251565e-15 0 ;
	setAttr -k on ".endTwist";
createNode parentConstraint -n "target_parent_parentConstraint1" -p "chainRNfosterParent1";
	rename -uid "EB4A2626-440C-D485-02F3-34A2F186FB6B";
	addAttr -dcb 0 -ci true -k true -sn "w0" -ln "parent_ctrlW0" -dv 1 -min 0 -at "double";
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
	setAttr ".tg[0].tot" -type "double3" 4.4408920985006262e-16 -3.5527136788005009e-15 
		1.7763568394002505e-15 ;
	setAttr ".tg[0].tor" -type "double3" -3.1805546814635176e-15 -3.1805546814635168e-15 
		1.5902773407317584e-15 ;
	setAttr ".rst" -type "double3" 13.865388007503947 26.678691305304199 -5.8192453954286636 ;
	setAttr -k on ".w0";
createNode scaleConstraint -n "target_parent_scaleConstraint1" -p "chainRNfosterParent1";
	rename -uid "F0EC40B9-45E5-273E-3652-C9B2B1716BAF";
	addAttr -dcb 0 -ci true -k true -sn "w0" -ln "parent_ctrlW0" -dv 1 -min 0 -at "double";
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
	setAttr -k on ".w0";
createNode lightLinker -s -n "lightLinker1";
	rename -uid "887AD7DE-4890-7ED1-DD32-F48905095B14";
	setAttr -s 8 ".lnk";
	setAttr -s 8 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "EBD0DAE0-4243-ED1F-D963-BF8976436DBC";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "2C9785C3-4679-AA4D-BE6C-4E8C34CEFBED";
createNode displayLayerManager -n "layerManager";
	rename -uid "C975D23D-42A8-10AF-3E8B-A3A8269E2ECB";
createNode displayLayer -n "defaultLayer";
	rename -uid "CAAFF122-49A0-8B7E-5970-69A5ED98FEAD";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "937001A8-4F02-CAA9-AABC-4EA0D6A542D9";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "44670EE8-40B3-3B50-FF2B-E0AD6C8602DF";
	setAttr ".g" yes;
createNode reference -n "chainRN";
	rename -uid "F99C6B04-49BD-F608-B325-06BAA3018D38";
	setAttr -s 124 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"chainRN"
		"chainRN" 0
		"chainRN" 132
		0 "|chainRNfosterParent1|target_parent_scaleConstraint1" "|chain:root|chain:target_parent" 
		"-s -r "
		0 "|chainRNfosterParent1|target_parent_parentConstraint1" "|chain:root|chain:target_parent" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint8_ctrl_offset" "|chain:root|chain:target_parent" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint6_ctrl_offset" "|chain:root|chain:target_parent" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint3_ctrl_offset" "|chain:root|chain:target_parent" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint1_ctrl_offset" "|chain:root|chain:target_parent" 
		"-s -r "
		0 "|chainRNfosterParent1|parent_ctrl" "|chain:root" "-s -r "
		2 "|chain:root|chain:target_parent|chain:joint1" "scale" " -type \"double3\" 1 1 1"
		
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[1]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[2]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[3]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[4]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.scaleX" "chainRN.placeHolderList[5]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.scaleY" "chainRN.placeHolderList[6]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.scaleZ" "chainRN.placeHolderList[7]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.translateX" "chainRN.placeHolderList[8]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.translateY" "chainRN.placeHolderList[9]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.translateZ" "chainRN.placeHolderList[10]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.rotateX" "chainRN.placeHolderList[11]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.rotateY" "chainRN.placeHolderList[12]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent.rotateZ" "chainRN.placeHolderList[13]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.rotateOrder" "chainRN.placeHolderList[14]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.parentInverseMatrix" 
		"chainRN.placeHolderList[15]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent.parentInverseMatrix" 
		"chainRN.placeHolderList[16]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent.rotatePivot" "chainRN.placeHolderList[17]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.rotatePivotTranslate" 
		"chainRN.placeHolderList[18]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent.jointOrient" "chainRN.placeHolderList[19]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateX" 
		"chainRN.placeHolderList[20]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateY" 
		"chainRN.placeHolderList[21]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateZ" 
		"chainRN.placeHolderList[22]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateX" 
		"chainRN.placeHolderList[23]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateY" 
		"chainRN.placeHolderList[24]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateZ" 
		"chainRN.placeHolderList[25]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[26]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[27]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[28]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[29]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[30]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[31]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[32]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[33]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[34]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[35]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[36]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[37]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[38]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.inverseMatrix" 
		"chainRN.placeHolderList[39]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.message" 
		"chainRN.placeHolderList[40]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateX" 
		"chainRN.placeHolderList[41]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateY" 
		"chainRN.placeHolderList[42]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateZ" 
		"chainRN.placeHolderList[43]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateX" 
		"chainRN.placeHolderList[44]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateY" 
		"chainRN.placeHolderList[45]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateZ" 
		"chainRN.placeHolderList[46]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[47]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[48]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[49]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[50]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[51]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[52]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[53]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[54]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[55]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[56]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[57]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.inverseMatrix" 
		"chainRN.placeHolderList[58]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateX" 
		"chainRN.placeHolderList[59]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateY" 
		"chainRN.placeHolderList[60]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateZ" 
		"chainRN.placeHolderList[61]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateX" 
		"chainRN.placeHolderList[62]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateY" 
		"chainRN.placeHolderList[63]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateZ" 
		"chainRN.placeHolderList[64]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[65]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[66]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[67]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[68]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[69]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[70]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[71]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[72]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[73]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.inverseMatrix" 
		"chainRN.placeHolderList[74]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateX" 
		"chainRN.placeHolderList[75]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateY" 
		"chainRN.placeHolderList[76]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateZ" 
		"chainRN.placeHolderList[77]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateX" 
		"chainRN.placeHolderList[78]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateY" 
		"chainRN.placeHolderList[79]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateZ" 
		"chainRN.placeHolderList[80]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[81]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[82]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[83]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[84]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[85]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[86]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[87]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.inverseMatrix" 
		"chainRN.placeHolderList[88]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateX" 
		"chainRN.placeHolderList[89]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateY" 
		"chainRN.placeHolderList[90]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateZ" 
		"chainRN.placeHolderList[91]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateX" 
		"chainRN.placeHolderList[92]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateY" 
		"chainRN.placeHolderList[93]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateZ" 
		"chainRN.placeHolderList[94]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.inverseMatrix" 
		"chainRN.placeHolderList[95]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.inverseMatrix" 
		"chainRN.placeHolderList[96]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.inverseMatrix" 
		"chainRN.placeHolderList[97]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.inverseMatrix" 
		"chainRN.placeHolderList[98]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.inverseMatrix" 
		"chainRN.placeHolderList[99]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.inverseMatrix" 
		"chainRN.placeHolderList[100]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateX" 
		"chainRN.placeHolderList[101]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateY" 
		"chainRN.placeHolderList[102]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateZ" 
		"chainRN.placeHolderList[103]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateX" 
		"chainRN.placeHolderList[104]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateY" 
		"chainRN.placeHolderList[105]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateZ" 
		"chainRN.placeHolderList[106]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.inverseMatrix" 
		"chainRN.placeHolderList[107]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.inverseMatrix" 
		"chainRN.placeHolderList[108]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.inverseMatrix" 
		"chainRN.placeHolderList[109]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.inverseMatrix" 
		"chainRN.placeHolderList[110]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateX" 
		"chainRN.placeHolderList[111]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateY" 
		"chainRN.placeHolderList[112]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateZ" 
		"chainRN.placeHolderList[113]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateX" 
		"chainRN.placeHolderList[114]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateY" 
		"chainRN.placeHolderList[115]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateZ" 
		"chainRN.placeHolderList[116]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.inverseMatrix" 
		"chainRN.placeHolderList[117]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.inverseMatrix" 
		"chainRN.placeHolderList[118]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateX" 
		"chainRN.placeHolderList[119]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateY" 
		"chainRN.placeHolderList[120]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateZ" 
		"chainRN.placeHolderList[121]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateX" 
		"chainRN.placeHolderList[122]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateY" 
		"chainRN.placeHolderList[123]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateZ" 
		"chainRN.placeHolderList[124]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode multMatrix -n "chain:joint1_ctrl_matrixSum";
	rename -uid "4CCD9AD0-462A-93B2-675A-A6BA435976D2";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_ctrl_matrixSum";
	rename -uid "DA44E916-44C5-CECC-5CE8-9C8316522BB9";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint6_ctrl_matrixSum";
	rename -uid "8352B754-46FF-2977-BFCC-F2ADC487FDC0";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_ctrl_matrixSum";
	rename -uid "4282664F-460C-2D09-88BF-37996B13844E";
	setAttr -s 3 ".i";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation1";
	rename -uid "FA03BD4E-4C7D-227D-E2C3-0C9F27FFA986";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 0;
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "08D40CCB-41D3-65EC-AAA9-069752C4469E";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "AF0BEA0B-4F9B-7E99-091F-D0B2D43A8F9B";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "CB5CC1E3-4B87-1E0D-1B3D-0F9EC0092C23";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "10354539-4F86-E072-C512-3E8743D66372";
createNode eulerToQuat -n "eulerToQuat1";
	rename -uid "F4CCA353-4C7A-D01C-8978-47B08A1B35AF";
createNode eulerToQuat -n "eulerToQuat2";
	rename -uid "E18C52FE-4B9B-DC4B-9178-ABAAC24FC0F3";
	setAttr ".irt" -type "double3" 30.466229004828904 -35.058862703206209 -68.44320403752036 ;
createNode quatInvert -n "quatInvert1";
	rename -uid "C8603AC5-4FB0-C04F-BF60-6FAFDFBD9307";
createNode quatProd -n "quatProd1";
	rename -uid "7B9F5485-40B2-6059-467C-038571D51FD5";
createNode quatToEuler -n "quatToEuler1";
	rename -uid "B6C3EE11-44FA-9FFE-AC44-0F8431A26D33";
createNode decomposeRotate -n "decomposeRotate1";
	rename -uid "9CAD42E5-4FCE-BE70-9443-A4848D4816F3";
createNode composeRotate -n "composeRotate1";
	rename -uid "B76F51AF-445B-3449-5280-4283CB02A8EF";
createNode eulerToQuat -n "eulerToQuat3";
	rename -uid "8DE4058D-4295-ABB5-ACEF-8ABA1AC199B1";
createNode quatProd -n "quatProd2";
	rename -uid "26A56382-41EC-31EA-E45D-D68E4443C134";
createNode quatToEuler -n "quatToEuler2";
	rename -uid "18120F2B-41F8-65BF-E65A-D1A0ECFA636E";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation2";
	rename -uid "03D1E698-4F51-A06F-C8E7-49988CF2660A";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 0.57587474031067243;
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "01D2746F-46F0-AE9F-C205-55A324A96A20";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "9DBB75AD-4AA8-863C-D023-CEB39E8F4BEE";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "C3687CC8-4374-B4D2-4129-9BB787AE6046";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "3E4254FB-448D-8265-C048-A398EAEC4F88";
createNode eulerToQuat -n "eulerToQuat4";
	rename -uid "46774958-463C-C391-D5D3-429D5D5B35E9";
createNode eulerToQuat -n "eulerToQuat5";
	rename -uid "DBC1B69A-4CD8-36D2-1C92-7FB38D44CC6F";
	setAttr ".irt" -type "double3" 36.952076108041524 -11.124460241202915 -73.291121819757933 ;
createNode quatInvert -n "quatInvert2";
	rename -uid "BA622370-4B8B-DF0C-21B4-A4B41E5E3EA8";
createNode quatProd -n "quatProd3";
	rename -uid "5F4F7FA6-44A0-B9A6-F2DB-2CADCAFAB826";
createNode quatToEuler -n "quatToEuler3";
	rename -uid "3CD90C03-486F-104C-2CCC-429C567BACE9";
createNode decomposeRotate -n "decomposeRotate2";
	rename -uid "FE0C3DC7-4214-2858-E8A1-C591002B1568";
createNode composeRotate -n "composeRotate2";
	rename -uid "95A64FF3-44CA-91ED-FB93-5D82F90F3B1D";
createNode eulerToQuat -n "eulerToQuat6";
	rename -uid "C37B39B7-4AB9-462E-F078-50B4EFE593E6";
createNode quatProd -n "quatProd4";
	rename -uid "1E4BF517-4503-E442-45A0-549892381A83";
createNode quatToEuler -n "quatToEuler4";
	rename -uid "CCF05EBB-452A-C2DB-BC35-D586974FA671";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation3";
	rename -uid "4A9AE706-4A5A-1C94-670D-5CA4D8D5B148";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "953BD1E0-4625-2C57-C7D2-3B8950317AFC";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "520BFC7A-49CE-4E26-35DE-B3A7CF57D4BB";
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "D1B9DCCC-41DD-1361-8DF4-5BB20589E013";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "52FC2F98-4691-4643-7F57-ECB6B2CAFA70";
createNode eulerToQuat -n "eulerToQuat7";
	rename -uid "93739612-414E-1CEB-04CB-4BA84645512D";
createNode eulerToQuat -n "eulerToQuat8";
	rename -uid "B4E76770-4A44-8022-D161-DF832569BAFF";
	setAttr ".irt" -type "double3" 39.485891226538826 13.440916190268704 -77.500484407910506 ;
createNode quatInvert -n "quatInvert3";
	rename -uid "A9DF0821-4206-1C55-C635-43B5340C97BD";
createNode quatProd -n "quatProd5";
	rename -uid "796CA501-4F9C-5ED8-5F5C-63BC00230679";
createNode quatToEuler -n "quatToEuler5";
	rename -uid "48FF1778-49FE-A261-32FC-BD89F8B2A3E5";
createNode decomposeRotate -n "decomposeRotate3";
	rename -uid "6790A980-47DA-F82B-E5A9-3C912536EA5A";
createNode composeRotate -n "composeRotate3";
	rename -uid "173AD4B2-43EA-7001-5CAD-83854297227F";
createNode eulerToQuat -n "eulerToQuat9";
	rename -uid "59724938-4449-49C5-020D-7391813CACE6";
createNode quatProd -n "quatProd6";
	rename -uid "E4144291-4D39-3AA6-1A98-7A992CA7DB99";
createNode quatToEuler -n "quatToEuler6";
	rename -uid "2DB18916-4924-D1DB-6901-27966550BE39";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation4";
	rename -uid "83D5082A-4101-7A15-715E-D480085F17C0";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 1.3608150206882039;
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "AC9C3351-4701-F13E-5D48-21B525E10BE2";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "62BAC89E-4182-2184-6C4A-3B9D4513AC44";
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "B53E169D-485D-C4BD-5631-038EAC249FFD";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "9DCC7704-4BB1-272F-C3AC-09A0A31D572E";
createNode eulerToQuat -n "eulerToQuat10";
	rename -uid "2BA48763-4B2B-CF60-90BE-43AFF89102CD";
createNode eulerToQuat -n "eulerToQuat11";
	rename -uid "7E40325C-4F2C-5548-E0BA-96888ED5558D";
	setAttr ".irt" -type "double3" 60.059800043741419 39.680173707268736 -75.094927578375732 ;
createNode quatInvert -n "quatInvert4";
	rename -uid "25309C80-48F7-3715-787E-089385C832A6";
createNode quatProd -n "quatProd7";
	rename -uid "98CD8664-458E-AA5C-DC82-46AC32CD6F84";
createNode quatToEuler -n "quatToEuler7";
	rename -uid "76B25019-4323-8589-DE8A-60A07CC862AF";
createNode decomposeRotate -n "decomposeRotate4";
	rename -uid "0EE0D54D-44D9-23B7-F508-C8A80F831D4C";
createNode composeRotate -n "composeRotate4";
	rename -uid "2D103B4B-4499-AA1C-D3FF-81BD364C3D70";
createNode eulerToQuat -n "eulerToQuat12";
	rename -uid "8525EB3D-496B-8FC7-6735-549102A4551B";
createNode quatProd -n "quatProd8";
	rename -uid "5EBCD1F1-4323-CF50-729B-E7B6783028CD";
createNode quatToEuler -n "quatToEuler8";
	rename -uid "3D2DE3C6-4AA6-B4D4-8B20-E2A4D7B6CE88";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation5";
	rename -uid "B3D712B5-417A-EA7F-F535-07A74581E312";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 1.6984175287479508;
createNode decomposeMatrix -n "decomposeMatrix17";
	rename -uid "341C5918-4B2C-394C-DF84-B5816E75FF2D";
createNode decomposeMatrix -n "decomposeMatrix18";
	rename -uid "F1CD6AB9-425E-79EA-9099-DD990BC86F7F";
createNode decomposeMatrix -n "decomposeMatrix19";
	rename -uid "9E8921EA-4E02-98DA-F682-0BB72F31557A";
createNode decomposeMatrix -n "decomposeMatrix20";
	rename -uid "2BB10119-46AF-4783-50AB-588E5980BF0A";
createNode eulerToQuat -n "eulerToQuat13";
	rename -uid "8AEF6261-41E8-A51E-9C16-4ABA9E6827D0";
createNode eulerToQuat -n "eulerToQuat14";
	rename -uid "DE007C95-4555-707A-4172-5390EAF7C577";
	setAttr ".irt" -type "double3" 73.73375667311916 64.656657172875569 -79.99714904875384 ;
createNode quatInvert -n "quatInvert5";
	rename -uid "54483354-4CD7-C1A2-6562-F4802F6AA356";
createNode quatProd -n "quatProd9";
	rename -uid "DF5CEEEE-416C-DE0E-9D17-4982BD528C8E";
createNode quatToEuler -n "quatToEuler9";
	rename -uid "0672CA25-4A39-3E05-3672-1DBF2F1CD0B0";
createNode decomposeRotate -n "decomposeRotate5";
	rename -uid "5C05FC6B-4B4F-5627-BB96-DBA2B8033AF6";
createNode composeRotate -n "composeRotate5";
	rename -uid "2989106A-4A0E-6639-6945-459AC33EA08C";
createNode eulerToQuat -n "eulerToQuat15";
	rename -uid "EAB00DD7-4109-0238-B8BE-28B5D767DD5C";
createNode quatProd -n "quatProd10";
	rename -uid "C1E9554F-4C41-05E2-B3A6-42A10A945581";
createNode quatToEuler -n "quatToEuler10";
	rename -uid "5AA268CB-4FC9-9DA7-5554-A89E57693564";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation6";
	rename -uid "DCBFABA5-4C55-FB2E-87B5-15867D51B1D8";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2;
createNode decomposeMatrix -n "decomposeMatrix21";
	rename -uid "E4C81A60-4FB3-9430-2155-6EBACD84A3A4";
createNode decomposeMatrix -n "decomposeMatrix22";
	rename -uid "317E28BB-427F-27B2-1657-5084AC093CAB";
createNode decomposeMatrix -n "decomposeMatrix23";
	rename -uid "26E30A3F-479F-ADD4-A470-3B9AF54CEE0F";
createNode decomposeMatrix -n "decomposeMatrix24";
	rename -uid "0630634D-45FA-B096-E968-2D8CB730F5B1";
createNode eulerToQuat -n "eulerToQuat16";
	rename -uid "EB01DE2E-4B4F-1979-8823-26AC9EBC5AFA";
createNode eulerToQuat -n "eulerToQuat17";
	rename -uid "C01BFF51-49C9-38F6-BD1D-76AA5F443A55";
	setAttr ".irt" -type "double3" 41.832065456730511 80.218180734666106 -134.67778356468781 ;
createNode quatInvert -n "quatInvert6";
	rename -uid "05B8BFF7-4A2D-E7F8-ED90-F79D30505959";
createNode quatProd -n "quatProd11";
	rename -uid "5AC46A7D-43B7-007A-0194-DCA3FF24B48D";
createNode quatToEuler -n "quatToEuler11";
	rename -uid "A28F80E1-4336-5A13-8573-30B871BFEDB4";
createNode decomposeRotate -n "decomposeRotate6";
	rename -uid "EA3310D2-4D50-09D1-8A01-E18BD952A9CE";
createNode composeRotate -n "composeRotate6";
	rename -uid "4608B85A-4C94-81F7-5C2B-43804934AE24";
createNode eulerToQuat -n "eulerToQuat18";
	rename -uid "594419D1-4DF1-9ED1-1320-8CAB9AFAC4B1";
createNode quatProd -n "quatProd12";
	rename -uid "553F0626-4339-338E-EE88-419249B615E9";
createNode quatToEuler -n "quatToEuler12";
	rename -uid "0D86CA82-4162-D870-EE41-5DA599CD02EC";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation7";
	rename -uid "E89F9071-4861-6B9F-2C74-C492F5B63F93";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2.5709470289058509;
createNode decomposeMatrix -n "decomposeMatrix25";
	rename -uid "684C6575-4346-6A61-F2A6-CCB4CA54DE27";
createNode decomposeMatrix -n "decomposeMatrix26";
	rename -uid "581BAEB4-49F3-2A44-13CE-AC961F9B900E";
createNode decomposeMatrix -n "decomposeMatrix27";
	rename -uid "C0D86E36-437E-BDC1-3FB0-FDBCFF697280";
createNode decomposeMatrix -n "decomposeMatrix28";
	rename -uid "EA58FD98-4E5B-74C1-7089-7EA260C4BF88";
createNode eulerToQuat -n "eulerToQuat19";
	rename -uid "FF710199-4AA5-4573-3475-AF90EE6A3850";
createNode eulerToQuat -n "eulerToQuat20";
	rename -uid "30240BFB-4D3F-E166-06BF-7887A96C1EBD";
	setAttr ".irt" -type "double3" -33.883190454023925 64.023435319179171 131.51244050532301 ;
createNode quatInvert -n "quatInvert7";
	rename -uid "2318EB1D-46E4-E141-D3C3-D78FDD19F91B";
createNode quatProd -n "quatProd13";
	rename -uid "3E44C09F-4263-6983-6805-B59C4297DB03";
createNode quatToEuler -n "quatToEuler13";
	rename -uid "CB761238-4403-CCE9-3DB1-0FAB461C7969";
createNode decomposeRotate -n "decomposeRotate7";
	rename -uid "89CC6E87-410E-900A-7F0A-A398EBC68CE7";
createNode composeRotate -n "composeRotate7";
	rename -uid "C3ED8503-42D6-B188-DFD3-2BA2261E9908";
createNode eulerToQuat -n "eulerToQuat21";
	rename -uid "90C30A9B-40C3-AF4C-5DD3-69B47CC018E1";
createNode quatProd -n "quatProd14";
	rename -uid "25B69DB8-4D43-C110-681A-A6997B6AA485";
createNode quatToEuler -n "quatToEuler14";
	rename -uid "CC7E851F-4090-D6C2-9317-70ABCE74D0A5";
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation8";
	rename -uid "ADC81B2C-45B9-229F-37D7-B58B8146809E";
	setAttr -s 4 ".p1t";
	setAttr -s 4 ".p1t";
	setAttr ".t" 2.999;
createNode decomposeMatrix -n "decomposeMatrix29";
	rename -uid "ED6FBBA0-4360-A7CD-942B-75AB8A4103AB";
createNode decomposeMatrix -n "decomposeMatrix30";
	rename -uid "8662C1E9-40A9-BD45-AFAB-E8BE447B9994";
createNode decomposeMatrix -n "decomposeMatrix31";
	rename -uid "2EA6D9EA-494E-02C8-DE8C-E4905AC7DDF5";
createNode decomposeMatrix -n "decomposeMatrix32";
	rename -uid "0806C49F-4A68-8F0F-6DD4-078F6E1B2BF4";
createNode eulerToQuat -n "eulerToQuat22";
	rename -uid "5B778635-478B-204B-9B74-70A79E356392";
createNode eulerToQuat -n "eulerToQuat23";
	rename -uid "05463752-4C15-16F8-400D-20BEE96B942F";
	setAttr ".irt" -type "double3" -33.883190454023925 64.023435319179171 131.51244050532301 ;
createNode quatInvert -n "quatInvert8";
	rename -uid "6C503A78-4D50-2E38-17BB-8E89A0CF7A62";
createNode quatProd -n "quatProd15";
	rename -uid "5BEA8277-49CF-38B1-13DF-20B57561495D";
createNode quatToEuler -n "quatToEuler15";
	rename -uid "955DA8D3-4CD1-DCC4-A657-A69FADB9EED1";
createNode decomposeRotate -n "decomposeRotate8";
	rename -uid "D17C2A93-43EE-B9AC-9475-E79A94C10DD4";
createNode composeRotate -n "composeRotate8";
	rename -uid "F616B016-4655-B61C-507F-C8B281537D93";
createNode eulerToQuat -n "eulerToQuat24";
	rename -uid "5CCF8EC3-49CD-7AE0-6AE9-088E3196D651";
createNode quatProd -n "quatProd16";
	rename -uid "A5E92F32-4594-3579-6346-11BC779E374E";
createNode quatToEuler -n "quatToEuler16";
	rename -uid "32202B78-44AF-631B-4521-C6A4E6030717";
createNode math_Multiply -n "math_Multiply1";
	rename -uid "70CA4D1A-4E2C-28DF-3F2D-F1983A5E5351";
	setAttr ".input2" 1;
createNode axisAngleToQuat -n "axisAngleToQuat1";
	rename -uid "260F323B-4129-5224-D273-999CB8FD04FE";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion1";
	rename -uid "DF3B58C5-41DE-5416-18ED-8F84A363505C";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply2";
	rename -uid "193D7A24-4E87-4A27-134E-689C6CD6D47A";
createNode axisAngleToQuat -n "axisAngleToQuat2";
	rename -uid "1735C4A6-461C-8A84-BCF7-AB9CB3609FB2";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion2";
	rename -uid "435444DE-42A2-0122-2A0A-C89C00039509";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd17";
	rename -uid "8A1D08C2-48F2-AF4F-1094-76955C436FA3";
createNode math_Multiply -n "math_Multiply3";
	rename -uid "B947B5A9-4C70-2D12-AFBE-669575EADAAE";
	setAttr ".input2" 0.84499583181368709;
createNode axisAngleToQuat -n "axisAngleToQuat3";
	rename -uid "37D111C7-41FD-2E16-3D8E-AD92F9161009";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion3";
	rename -uid "6CE21FBA-4964-C32E-9C6A-1C99A7B4A206";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply4";
	rename -uid "9B29A3BA-48B1-5E48-EFFC-D191059A5E66";
	setAttr ".input2" 0.15500416818631291;
createNode axisAngleToQuat -n "axisAngleToQuat4";
	rename -uid "E472C706-4EA8-0752-A097-F39254D56A8A";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion4";
	rename -uid "79E2C637-47E7-8C06-2545-ABAF5B25BB4A";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd18";
	rename -uid "30526216-431D-8F69-A59E-32AE13FF54CB";
createNode math_Multiply -n "math_Multiply5";
	rename -uid "F6DFABDB-4113-1E48-87D0-95A5EB6357DB";
	setAttr ".input2" 0.73083700788353489;
createNode axisAngleToQuat -n "axisAngleToQuat5";
	rename -uid "F36DA12B-4143-997E-4BC9-9390E8687484";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion5";
	rename -uid "3E10B353-48D2-D739-DF6F-CC8960B80230";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply6";
	rename -uid "51F0A7D2-4DE2-2F55-0D01-0D8E0ABBC8CD";
	setAttr ".input2" 0.26916299211646511;
createNode axisAngleToQuat -n "axisAngleToQuat6";
	rename -uid "36102228-4841-1876-DE74-72B6C14C3C2C";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion6";
	rename -uid "FE1ADD8B-4CA1-379A-5B40-E4936564A8B1";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd19";
	rename -uid "C5A5CE53-4C40-6EC7-7244-2DB1C05F384A";
createNode math_Multiply -n "math_Multiply7";
	rename -uid "4EFCEE4C-4EC0-044F-B84D-308293728588";
	setAttr ".input2" 0.57219079719598498;
createNode axisAngleToQuat -n "axisAngleToQuat7";
	rename -uid "916D07D4-4418-6537-CEF3-8291EC2014F3";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion7";
	rename -uid "5BBCA57E-43F0-4DB8-3900-F5A544C667B1";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply8";
	rename -uid "14FFB91A-4740-5141-D570-DBADBDEDD6B0";
	setAttr ".input2" 0.42780920280401502;
createNode axisAngleToQuat -n "axisAngleToQuat8";
	rename -uid "743007C1-415E-DE6B-41C7-208DAD1D882F";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion8";
	rename -uid "62A41A22-4610-B71A-4E1E-588D2E247392";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd20";
	rename -uid "74D4C16A-4B90-E12B-7CA1-D5BCC81E1EA9";
createNode math_Multiply -n "math_Multiply9";
	rename -uid "9ED97407-4C2D-54E0-9806-4B84028130A5";
	setAttr ".input2" 0.42375086107543519;
createNode axisAngleToQuat -n "axisAngleToQuat9";
	rename -uid "21AF7E24-46E8-0C2D-C92A-3D91098AD98D";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion9";
	rename -uid "51492EE2-4044-E64C-1F51-7DA8FBCA385F";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply10";
	rename -uid "ECAC4D70-40A3-F02D-3CEB-90873AC828B5";
	setAttr ".input2" 0.57624913892456475;
createNode axisAngleToQuat -n "axisAngleToQuat10";
	rename -uid "51BF4A0D-4162-3E91-3D29-EDA6D020FF8F";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion10";
	rename -uid "3314490C-4045-2EC3-3F4C-C2A18C6083A2";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd21";
	rename -uid "E1A71DB8-4A21-6236-751C-C0BEE7D18F12";
createNode math_Multiply -n "math_Multiply11";
	rename -uid "5B89A11E-4CF1-D3C1-2D91-D9AEC4FC9D0B";
	setAttr ".input2" 0.29114852045594791;
createNode axisAngleToQuat -n "axisAngleToQuat11";
	rename -uid "B7FB0F13-4706-8BC5-92B5-48BEAF701986";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion11";
	rename -uid "73635A4F-4F5A-7294-683A-A78A1A22751F";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply12";
	rename -uid "913ED107-41FC-D4A2-6674-B79B8BE7F1AA";
	setAttr ".input2" 0.70885147954405214;
createNode axisAngleToQuat -n "axisAngleToQuat12";
	rename -uid "70617CD4-4CAF-C62F-E138-99998DED50A3";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion12";
	rename -uid "A04F7CFC-4790-D746-778C-B3BCA52CA45F";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd22";
	rename -uid "EA469010-453E-04F2-A3AD-15B6365D7453";
createNode math_Multiply -n "math_Multiply13";
	rename -uid "E3DF07A0-4013-99AD-20BD-88BDD7298C40";
	setAttr ".input2" 0.12491813773129003;
createNode axisAngleToQuat -n "axisAngleToQuat13";
	rename -uid "8857A16C-45AF-4C51-0380-8F97E2D58DCB";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion13";
	rename -uid "F4BA1AC5-4844-3616-66EC-32B428451B85";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply14";
	rename -uid "AA8D6C3D-46EF-81A8-C988-2C9EB8C36E27";
	setAttr ".input2" 0.87508186226870999;
createNode axisAngleToQuat -n "axisAngleToQuat14";
	rename -uid "4AB2C9D0-4F8F-B291-329A-7680EC7C5BFB";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion14";
	rename -uid "9900CCC8-4C4D-22FA-A680-A7918B439FE1";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd23";
	rename -uid "EE6A83A8-4F64-FC56-2151-13BF48B20138";
createNode math_Multiply -n "math_Multiply15";
	rename -uid "9F3A490C-48C7-22CA-FA57-56A3A8F59D53";
createNode axisAngleToQuat -n "axisAngleToQuat15";
	rename -uid "F0BE718A-483D-32A2-4432-F18243FC8028";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion15";
	rename -uid "672DD325-40CF-D8DC-ACB7-65A70AFA5194";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply16";
	rename -uid "FFDC80A7-4BAC-19AF-2B36-D4865EBDCE08";
	setAttr ".input2" 1;
createNode axisAngleToQuat -n "axisAngleToQuat16";
	rename -uid "93DA8257-45DB-145C-42F5-27906886438D";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion16";
	rename -uid "05B64BEC-490F-99F1-A341-1484F6173405";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd24";
	rename -uid "E59A238C-47E7-6BD3-9299-B1886199E96F";
createNode multMatrix -n "multMatrix1";
	rename -uid "2340F29F-4743-38A6-7EB0-7A9D0C8C68FC";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 0.9839026908300692 0.15701209086312265 0.085338726848596419 0
		 -0.11974964409781788 0.93374152710697711 -0.33732296585672294 0 -0.13264809729428745 0.32167369161732906 0.93751294306024613 0
		 0 -1.0658141036401503e-14 3.5527136788005009e-15 1;
createNode decomposeMatrix -n "decomposeMatrix33";
	rename -uid "3A7B00B7-4656-586E-2FD3-77B90065B534";
createNode multMatrix -n "multMatrix2";
	rename -uid "8CEAE148-428D-9931-DA1F-C89D79FF8A71";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 0.9839026908300692 0.15701209086312265 0.085338726848596419 0
		 -0.11974964409781788 0.93374152710697711 -0.33732296585672294 0 -0.13264809729428745 0.32167369161732906 0.93751294306024613 0
		 3.5527136788005009e-15 -1.4210854715202004e-14 3.5527136788005009e-15 1;
createNode multMatrix -n "multMatrix3";
	rename -uid "628DD6A4-43B7-DA54-AF22-7BAB8F882769";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.71726231521214734 0.69421499440691636 -0.060002605919373508 0
		 -0.69538655836036001 0.70765690344669852 -0.12513689086741617 0 -0.044410647689985774 0.1314809816849388 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix34";
	rename -uid "593C3F67-43A5-3F27-708E-6FB2E558D2AB";
createNode quatProd -n "quatProd25";
	rename -uid "B6169FB1-4D75-FE1E-368A-3EB6142C345F";
createNode quatToEuler -n "quatToEuler17";
	rename -uid "95AA2E9E-4CF9-DF6D-41A6-C8ABC7C8AC44";
createNode multMatrix -n "multMatrix4";
	rename -uid "00684FB1-4101-6126-4173-838B8D043582";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.93900359672300282 -0.32111185436999912 -0.1231236058776916 0
		 0.243750538092739 0.87397947736163339 -0.42041116580103649 0 0.24260651376408857 0.36475615160507813 0.8989410599953086 0
		 -0.25137264590690123 0.18176706857657265 -0.068660106124855957 1;
createNode decomposeMatrix -n "decomposeMatrix35";
	rename -uid "FEA2FF75-45D7-E9D2-ABF8-9C975D435164";
createNode multMatrix -n "multMatrix5";
	rename -uid "C3A10BD1-4102-96AA-C77D-5C9E1E74F0D5";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0.93900359672300282 -0.32111185436999912 -0.1231236058776916 0
		 0.243750538092739 0.87397947736163339 -0.42041116580103649 0 0.24260651376408857 0.36475615160507813 0.8989410599953086 0
		 -0.25137264590690123 0.1817670685765691 -0.068660106124855957 1;
createNode multMatrix -n "multMatrix6";
	rename -uid "5807FE00-48DF-24EF-942D-67900F3E517F";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.91113716892427332 0.29950174227226678 0.28306848249237621 0
		 -0.27614895720743082 0.95358419362431579 -0.12007888699980503 0 -0.30589346648450755 0.031239270890020539 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix36";
	rename -uid "B33B02A2-42FD-8F4B-D691-5EB29F20CF42";
createNode quatProd -n "quatProd26";
	rename -uid "CECFED18-49CC-3EF4-87A0-E4952692878B";
createNode quatToEuler -n "quatToEuler18";
	rename -uid "11A85569-49FA-FD2B-ED00-8F8A5232F87B";
createNode multMatrix -n "multMatrix7";
	rename -uid "DD067B08-4A53-3175-9DA5-809DC2747C98";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.99856379578419885 -0.0018638963391857111 0.053543175470732014 0
		 0.034108436082113475 0.79281032207308055 -0.60851327660323928 0 -0.041315376521159741 0.60946560124818761 0.79173525913533738 0
		 3.5527136788005009e-15 -4.4408920985006262e-15 -3.5527136788005009e-15 1;
createNode decomposeMatrix -n "decomposeMatrix37";
	rename -uid "27C1B8F9-49D5-21CE-B78C-80BBC628D076";
createNode multMatrix -n "multMatrix8";
	rename -uid "276E3FA7-48B1-99F1-5DE1-989FD02EA561";
	setAttr -s 4 ".i";
	setAttr ".i[0]" -type "matrix" 0.99856379578419885 -0.0018638963391857111 0.053543175470732014 0
		 0.034108436082113475 0.79281032207308055 -0.60851327660323928 0 -0.041315376521159741 0.60946560124818761 0.79173525913533738 0
		 7.1054273576010019e-15 -8.8817841970012523e-16 -1.0658141036401503e-14 1;
createNode multMatrix -n "multMatrix9";
	rename -uid "41A287DF-4694-E4FA-5270-83BEA4E21332";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.90691317680357608 0.31955259969759819 0.27458081827861169 0
		 -0.30666230209077977 0.94756473286442933 -0.089884979323276729 0 -0.28890607853838707 -0.0026857136982925025 0.95735367797147042 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix38";
	rename -uid "F0ECDE07-4E8A-7E4F-7D13-9182D4E49993";
createNode quatProd -n "quatProd27";
	rename -uid "1CBD23BA-4666-2662-3831-EDAD60A83526";
createNode quatToEuler -n "quatToEuler19";
	rename -uid "805001CB-4B03-051B-1E88-CBBD051BFE15";
createNode multMatrix -n "multMatrix10";
	rename -uid "A08CF1E9-4412-17E6-7874-11B0E95F7F1B";
	setAttr -s 5 ".i";
	setAttr ".i[0]" -type "matrix" 0.99429505981273492 -0.10666237306359366 0.00068717132660723462 0
		 0.085440922744339121 0.79258134744209507 -0.60375049184863439 0 0.063852821022921363 0.60036484395683543 0.79717304983805048 0
		 0.54783414647190587 2.2458305063130828 0.076765857510189051 1;
createNode decomposeMatrix -n "decomposeMatrix39";
	rename -uid "99718468-4162-74B3-E50A-A18CD5E2608A";
createNode multMatrix -n "multMatrix11";
	rename -uid "D22779D5-4981-42DC-EF1D-10983E638CCA";
	setAttr -s 5 ".i";
	setAttr ".i[0]" -type "matrix" 0.99429505981273492 -0.10666237306359366 0.00068717132660723462 0
		 0.085440922744339121 0.79258134744209507 -0.60375049184863439 0 0.063852821022921363 0.60036484395683543 0.79717304983805048 0
		 0.54783414647190343 2.2458305063130828 0.076765857510185498 1;
createNode multMatrix -n "multMatrix12";
	rename -uid "EE4C000B-4B52-CEB8-E272-29A6C575BB5B";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.89629601024570915 0.36226934005782319 0.25576236484614551 0
		 -0.25630866688615656 0.89385473891707357 -0.36787168006593229 0 -0.36188303261781263 0.26416780835211479 0.89401120783454113 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix40";
	rename -uid "D646880A-4E0A-F9EB-F9F2-419F648BB498";
createNode quatProd -n "quatProd28";
	rename -uid "2302391C-41C6-2ABB-BCC9-688BE9E97ACA";
createNode quatToEuler -n "quatToEuler20";
	rename -uid "0E03A25C-4C0C-D626-CD76-0A8640C90EF2";
createNode multMatrix -n "multMatrix13";
	rename -uid "2933AE7E-46AB-58EF-BB0B-06A8A3665A66";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.93306797879304226 -0.33481779933999889 0.13145793318087029 0
		 0.35111963878957536 0.76845603193489165 -0.53496759363456625 0 0.078097030720406385 0.54531859332687427 0.83458282127339212 0
		 -0.48673947578823196 1.9568042191620947 -0.60020110722000553 1;
createNode decomposeMatrix -n "decomposeMatrix41";
	rename -uid "08490C30-4360-7005-8351-02B5F873BA6B";
createNode multMatrix -n "multMatrix14";
	rename -uid "108051AC-4DAB-43F1-67DF-E0BDA25568EE";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.93306797879304226 -0.33481779933999889 0.13145793318087029 0
		 0.35111963878957536 0.76845603193489165 -0.53496759363456625 0 0.078097030720406385 0.54531859332687427 0.83458282127339212 0
		 -0.48673947578823018 1.9568042191620965 -0.60020110722000908 1;
createNode multMatrix -n "multMatrix15";
	rename -uid "1EB299DF-4FB5-BFB0-C46A-2292CB59D1E9";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.90527611148124687 0.42132322983090387 0.054423322080226773 0
		 -0.38501865280165998 0.86783571860084041 -0.3140410841201477 0 -0.17954330668723784 0.26333989732932278 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix42";
	rename -uid "F2E89723-4EBD-A795-65A9-EDB1BA911E35";
createNode quatProd -n "quatProd29";
	rename -uid "BBCD21BB-4453-FAB1-02DE-E1A8A8CDB42E";
createNode quatToEuler -n "quatToEuler21";
	rename -uid "50A10E35-4D05-8B33-F27E-2599D732157B";
createNode multMatrix -n "multMatrix16";
	rename -uid "F4B513DD-44ED-DA5D-A427-AEA5EA88DA5F";
	setAttr -s 7 ".i";
	setAttr ".i[0]" -type "matrix" 0.91492629695147232 -0.28501016777681937 0.2857955132791542 0
		 0.38794859006589405 0.81637158127847631 -0.42782395064648343 0 -0.11138115914530117 0.50230134933594339 0.85748912053899518 0
		 8.8817841970012523e-15 -3.5527136788005009e-15 -1.0658141036401503e-14 1;
createNode decomposeMatrix -n "decomposeMatrix43";
	rename -uid "8192EE25-4771-FCEA-8097-D690E71372DC";
createNode multMatrix -n "multMatrix17";
	rename -uid "3D787477-4C41-6D46-6517-5880F511CECC";
	setAttr -s 7 ".i";
	setAttr ".i[0]" -type "matrix" 0.91492629695147232 -0.28501016777681937 0.2857955132791542 0
		 0.38794859006589405 0.81637158127847631 -0.42782395064648343 0 -0.11138115914530117 0.50230134933594339 0.85748912053899518 0
		 7.1054273576010019e-15 -3.5527136788005009e-15 -1.0658141036401503e-14 1;
createNode multMatrix -n "multMatrix18";
	rename -uid "15126DCB-4FBD-FAD5-35D7-F69F6D64BB13";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.93266357584955195 0.32047263371828238 -0.16563799479948668 0
		 -0.35854630175353464 0.8741268071287146 -0.32763832888998534 0 0.039789493366847541 0.36496522587313246 0.93017051131552375 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix44";
	rename -uid "64AEAF2C-4085-2039-B1B9-36873D19B6FE";
createNode quatProd -n "quatProd30";
	rename -uid "7495091B-43D8-8580-2492-23BC2B9F296E";
createNode quatToEuler -n "quatToEuler22";
	rename -uid "588E6935-415C-4722-B899-63BF18BD2B54";
createNode multMatrix -n "multMatrix19";
	rename -uid "F2EFE45A-48F1-BD31-B9B2-C49EBC799D36";
	setAttr -s 8 ".i";
	setAttr ".i[0]" -type "matrix" 0.99499482680760687 -0.065980655577560735 0.075045637552461297 0
		 0.077420985287329241 0.98383170481798676 -0.1614966489809406 0 -0.063176622759049172 0.16649843748362728 0.98401574410792414 0
		 0.12753797099448505 0.67980734684429045 -0.73020707405323293 1;
createNode decomposeMatrix -n "decomposeMatrix45";
	rename -uid "D4BE5C89-469D-9B1A-8DCC-3B9298CB4613";
createNode multMatrix -n "multMatrix20";
	rename -uid "99BB3E90-4454-8846-C167-31A2FCE9172B";
	setAttr -s 8 ".i";
	setAttr ".i[0]" -type "matrix" 0.99499482680760687 -0.065980655577560735 0.075045637552461297 0
		 0.077420985287329241 0.98383170481798676 -0.1614966489809406 0 -0.063176622759049172 0.16649843748362728 0.98401574410792414 0
		 0.12753797099448683 0.67980734684428334 -0.73020707405323293 1;
createNode multMatrix -n "multMatrix21";
	rename -uid "C8A28BE3-4661-4109-C54C-CA886A352D35";
	setAttr -s 2 ".i";
	setAttr ".i[2]" -type "matrix" 0.88095940739608247 0.38702777487591417 -0.27224992928363045 0
		 -0.44662933755348 0.87015196053599231 -0.20822535967530165 0 0.15630981209406739 0.30503289502931952 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix46";
	rename -uid "24D25105-4006-6DE8-9E48-718DDC7DD769";
createNode quatProd -n "quatProd31";
	rename -uid "D043F149-4A51-7B32-8B83-0C9BECB6E4FE";
createNode quatToEuler -n "quatToEuler23";
	rename -uid "0B627AC5-4E27-9AB4-337C-808926BA0D68";
createNode multMatrix -n "multMatrix22";
	rename -uid "2AF43320-4030-6825-A6C8-E88A6B47B1BC";
	setAttr -s 9 ".i";
	setAttr ".i[0]" -type "matrix" 0.96081067076630222 -0.18630414555436361 0.20526475657274221 0
		 0.22670043944635249 0.95423201579025874 -0.19505940324857629 0 -0.15952982698053464 0.23394876659242847 0.95907153482597007 0
		 0.016739649526687828 7.3440684449366245e-06 -7.47612635265682e-06 1;
createNode decomposeMatrix -n "decomposeMatrix47";
	rename -uid "163E3450-4776-DBC0-6403-E79076C0BB6F";
createNode multMatrix -n "multMatrix23";
	rename -uid "A7FB3A66-4A76-4C88-DBB2-25AB625CA42F";
	setAttr -s 9 ".i";
	setAttr ".i[0]" -type "matrix" 0.96081067076630222 -0.18630414555436361 0.20526475657274221 0
		 0.22670043944635249 0.95423201579025874 -0.19505940324857629 0 -0.15952982698053464 0.23394876659242847 0.95907153482597007 0
		 0.016739649526684275 7.3440684484893382e-06 -7.4761263562095337e-06 1;
createNode multMatrix -n "multMatrix24";
	rename -uid "5E539601-46BB-9C53-D678-F79BCAA4A9FA";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "decomposeMatrix48";
	rename -uid "453F3156-4D66-E427-0514-4DBD801CB1BF";
createNode quatProd -n "quatProd32";
	rename -uid "97D214DC-4B66-7312-A92C-2E9FB2BC1FCA";
createNode quatToEuler -n "quatToEuler24";
	rename -uid "828B4F6B-4EDA-C976-4B54-D0BFED23A1AA";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "00E60571-42A5-1FEF-8B8C-C59549C82530";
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
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n"
		+ "            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n"
		+ "            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n"
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1126\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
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
		+ "\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 0\n                -settingsChangedCallback \"nodeEdSyncControls\" \n"
		+ "                -traversalDepthLimit 3\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n"
		+ "                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 0\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 3\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1126\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1126\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "E12EE27B-4658-D829-67E3-6BA646DF4016";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "247A516D-4718-501F-C5D8-6F83D48EA7AB";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 2808.705500352195 321.05558601333701 ;
	setAttr ".tgi[0].vh" -type "double2" 3538.117244598629 609.40678047528934 ;
	setAttr ".tgi[0].ni[0].x" 2767.384033203125;
	setAttr ".tgi[0].ni[0].y" 463.88375854492188;
	setAttr ".tgi[0].ni[0].nvs" 18304;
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
	setAttr -s 8 ".st";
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
	setAttr -s 8 ".s";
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
	setAttr -s 18 ".dsm";
	setAttr -k on ".mwc";
	setAttr -av -cb on ".an";
	setAttr -cb on ".il";
	setAttr -cb on ".vo";
	setAttr -cb on ".eo";
	setAttr -cb on ".fo";
	setAttr -cb on ".epo";
	setAttr ".ro" yes;
	setAttr -s 18 ".gn";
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
connectAttr "chainRN.phl[1]" "chain:joint1_ctrl_offset.is";
connectAttr "chainRN.phl[2]" "chain:joint3_ctrl_offset.is";
connectAttr "chainRN.phl[3]" "chain:joint6_ctrl_offset.is";
connectAttr "chainRN.phl[4]" "chain:joint8_ctrl_offset.is";
connectAttr "target_parent_scaleConstraint1.csx" "chainRN.phl[5]";
connectAttr "target_parent_scaleConstraint1.csy" "chainRN.phl[6]";
connectAttr "target_parent_scaleConstraint1.csz" "chainRN.phl[7]";
connectAttr "target_parent_parentConstraint1.ctx" "chainRN.phl[8]";
connectAttr "target_parent_parentConstraint1.cty" "chainRN.phl[9]";
connectAttr "target_parent_parentConstraint1.ctz" "chainRN.phl[10]";
connectAttr "target_parent_parentConstraint1.crx" "chainRN.phl[11]";
connectAttr "target_parent_parentConstraint1.cry" "chainRN.phl[12]";
connectAttr "target_parent_parentConstraint1.crz" "chainRN.phl[13]";
connectAttr "chainRN.phl[14]" "target_parent_parentConstraint1.cro";
connectAttr "chainRN.phl[15]" "target_parent_scaleConstraint1.cpim";
connectAttr "chainRN.phl[16]" "target_parent_parentConstraint1.cpim";
connectAttr "chainRN.phl[17]" "target_parent_parentConstraint1.crp";
connectAttr "chainRN.phl[18]" "target_parent_parentConstraint1.crt";
connectAttr "chainRN.phl[19]" "target_parent_parentConstraint1.cjo";
connectAttr "quatToEuler17.orx" "chainRN.phl[20]";
connectAttr "quatToEuler17.ory" "chainRN.phl[21]";
connectAttr "quatToEuler17.orz" "chainRN.phl[22]";
connectAttr "decomposeMatrix33.otx" "chainRN.phl[23]";
connectAttr "decomposeMatrix33.oty" "chainRN.phl[24]";
connectAttr "decomposeMatrix33.otz" "chainRN.phl[25]";
connectAttr "chainRN.phl[26]" "multMatrix5.i[2]";
connectAttr "chainRN.phl[27]" "multMatrix4.i[2]";
connectAttr "chainRN.phl[28]" "multMatrix7.i[2]";
connectAttr "chainRN.phl[29]" "multMatrix8.i[2]";
connectAttr "chainRN.phl[30]" "multMatrix10.i[2]";
connectAttr "chainRN.phl[31]" "multMatrix11.i[2]";
connectAttr "chainRN.phl[32]" "multMatrix13.i[2]";
connectAttr "chainRN.phl[33]" "multMatrix14.i[2]";
connectAttr "chainRN.phl[34]" "multMatrix16.i[2]";
connectAttr "chainRN.phl[35]" "multMatrix17.i[2]";
connectAttr "chainRN.phl[36]" "multMatrix19.i[2]";
connectAttr "chainRN.phl[37]" "multMatrix20.i[2]";
connectAttr "chainRN.phl[38]" "multMatrix22.i[2]";
connectAttr "chainRN.phl[39]" "multMatrix23.i[2]";
connectAttr "chainRN.phl[40]" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "quatToEuler18.orx" "chainRN.phl[41]";
connectAttr "quatToEuler18.ory" "chainRN.phl[42]";
connectAttr "quatToEuler18.orz" "chainRN.phl[43]";
connectAttr "decomposeMatrix35.otx" "chainRN.phl[44]";
connectAttr "decomposeMatrix35.oty" "chainRN.phl[45]";
connectAttr "decomposeMatrix35.otz" "chainRN.phl[46]";
connectAttr "chainRN.phl[47]" "multMatrix8.i[3]";
connectAttr "chainRN.phl[48]" "multMatrix7.i[3]";
connectAttr "chainRN.phl[49]" "multMatrix10.i[3]";
connectAttr "chainRN.phl[50]" "multMatrix11.i[3]";
connectAttr "chainRN.phl[51]" "multMatrix13.i[3]";
connectAttr "chainRN.phl[52]" "multMatrix14.i[3]";
connectAttr "chainRN.phl[53]" "multMatrix16.i[3]";
connectAttr "chainRN.phl[54]" "multMatrix17.i[3]";
connectAttr "chainRN.phl[55]" "multMatrix19.i[3]";
connectAttr "chainRN.phl[56]" "multMatrix20.i[3]";
connectAttr "chainRN.phl[57]" "multMatrix22.i[3]";
connectAttr "chainRN.phl[58]" "multMatrix23.i[3]";
connectAttr "quatToEuler19.orx" "chainRN.phl[59]";
connectAttr "quatToEuler19.ory" "chainRN.phl[60]";
connectAttr "quatToEuler19.orz" "chainRN.phl[61]";
connectAttr "decomposeMatrix37.otx" "chainRN.phl[62]";
connectAttr "decomposeMatrix37.oty" "chainRN.phl[63]";
connectAttr "decomposeMatrix37.otz" "chainRN.phl[64]";
connectAttr "chainRN.phl[65]" "multMatrix11.i[4]";
connectAttr "chainRN.phl[66]" "multMatrix10.i[4]";
connectAttr "chainRN.phl[67]" "multMatrix13.i[4]";
connectAttr "chainRN.phl[68]" "multMatrix14.i[4]";
connectAttr "chainRN.phl[69]" "multMatrix16.i[4]";
connectAttr "chainRN.phl[70]" "multMatrix17.i[4]";
connectAttr "chainRN.phl[71]" "multMatrix19.i[4]";
connectAttr "chainRN.phl[72]" "multMatrix20.i[4]";
connectAttr "chainRN.phl[73]" "multMatrix22.i[4]";
connectAttr "chainRN.phl[74]" "multMatrix23.i[4]";
connectAttr "quatToEuler20.orx" "chainRN.phl[75]";
connectAttr "quatToEuler20.ory" "chainRN.phl[76]";
connectAttr "quatToEuler20.orz" "chainRN.phl[77]";
connectAttr "decomposeMatrix39.otx" "chainRN.phl[78]";
connectAttr "decomposeMatrix39.oty" "chainRN.phl[79]";
connectAttr "decomposeMatrix39.otz" "chainRN.phl[80]";
connectAttr "chainRN.phl[81]" "multMatrix14.i[5]";
connectAttr "chainRN.phl[82]" "multMatrix13.i[5]";
connectAttr "chainRN.phl[83]" "multMatrix16.i[5]";
connectAttr "chainRN.phl[84]" "multMatrix17.i[5]";
connectAttr "chainRN.phl[85]" "multMatrix19.i[5]";
connectAttr "chainRN.phl[86]" "multMatrix20.i[5]";
connectAttr "chainRN.phl[87]" "multMatrix22.i[5]";
connectAttr "chainRN.phl[88]" "multMatrix23.i[5]";
connectAttr "quatToEuler21.orx" "chainRN.phl[89]";
connectAttr "quatToEuler21.ory" "chainRN.phl[90]";
connectAttr "quatToEuler21.orz" "chainRN.phl[91]";
connectAttr "decomposeMatrix41.otx" "chainRN.phl[92]";
connectAttr "decomposeMatrix41.oty" "chainRN.phl[93]";
connectAttr "decomposeMatrix41.otz" "chainRN.phl[94]";
connectAttr "chainRN.phl[95]" "multMatrix17.i[6]";
connectAttr "chainRN.phl[96]" "multMatrix16.i[6]";
connectAttr "chainRN.phl[97]" "multMatrix19.i[6]";
connectAttr "chainRN.phl[98]" "multMatrix20.i[6]";
connectAttr "chainRN.phl[99]" "multMatrix22.i[6]";
connectAttr "chainRN.phl[100]" "multMatrix23.i[6]";
connectAttr "quatToEuler22.orx" "chainRN.phl[101]";
connectAttr "quatToEuler22.ory" "chainRN.phl[102]";
connectAttr "quatToEuler22.orz" "chainRN.phl[103]";
connectAttr "decomposeMatrix43.otx" "chainRN.phl[104]";
connectAttr "decomposeMatrix43.oty" "chainRN.phl[105]";
connectAttr "decomposeMatrix43.otz" "chainRN.phl[106]";
connectAttr "chainRN.phl[107]" "multMatrix20.i[7]";
connectAttr "chainRN.phl[108]" "multMatrix19.i[7]";
connectAttr "chainRN.phl[109]" "multMatrix22.i[7]";
connectAttr "chainRN.phl[110]" "multMatrix23.i[7]";
connectAttr "quatToEuler23.orx" "chainRN.phl[111]";
connectAttr "quatToEuler23.ory" "chainRN.phl[112]";
connectAttr "quatToEuler23.orz" "chainRN.phl[113]";
connectAttr "decomposeMatrix45.otx" "chainRN.phl[114]";
connectAttr "decomposeMatrix45.oty" "chainRN.phl[115]";
connectAttr "decomposeMatrix45.otz" "chainRN.phl[116]";
connectAttr "chainRN.phl[117]" "multMatrix23.i[8]";
connectAttr "chainRN.phl[118]" "multMatrix22.i[8]";
connectAttr "quatToEuler24.orx" "chainRN.phl[119]";
connectAttr "quatToEuler24.ory" "chainRN.phl[120]";
connectAttr "quatToEuler24.orz" "chainRN.phl[121]";
connectAttr "decomposeMatrix47.otx" "chainRN.phl[122]";
connectAttr "decomposeMatrix47.oty" "chainRN.phl[123]";
connectAttr "decomposeMatrix47.otz" "chainRN.phl[124]";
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
connectAttr "chain:joint1_ctrl_offset.s" "chain:joint1_ctrl_dst.is";
connectAttr "chain:joint1_ctrl_matrixSum.o" "chain:joint1_ctrl.matrixSum";
connectAttr "chain:joint3_ctrl_offset.s" "chain:joint3_ctrl_dst.is";
connectAttr "chain:joint3_ctrl_matrixSum.o" "chain:joint3_ctrl.matrixSum";
connectAttr "chain:joint6_ctrl_offset.s" "chain:joint6_ctrl_dst.is";
connectAttr "chain:joint6_ctrl_matrixSum.o" "chain:joint6_ctrl.matrixSum";
connectAttr "chain:joint8_ctrl_offset.s" "chain:joint8_ctrl_dst.is";
connectAttr "chain:joint8_ctrl_matrixSum.o" "chain:joint8_ctrl.matrixSum";
connectAttr "parent_ctrl.t" "target_parent_parentConstraint1.tg[0].tt";
connectAttr "parent_ctrl.rp" "target_parent_parentConstraint1.tg[0].trp";
connectAttr "parent_ctrl.rpt" "target_parent_parentConstraint1.tg[0].trt";
connectAttr "parent_ctrl.r" "target_parent_parentConstraint1.tg[0].tr";
connectAttr "parent_ctrl.ro" "target_parent_parentConstraint1.tg[0].tro";
connectAttr "parent_ctrl.s" "target_parent_parentConstraint1.tg[0].ts";
connectAttr "parent_ctrl.pm" "target_parent_parentConstraint1.tg[0].tpm";
connectAttr "target_parent_parentConstraint1.w0" "target_parent_parentConstraint1.tg[0].tw"
		;
connectAttr "parent_ctrl.s" "target_parent_scaleConstraint1.tg[0].ts";
connectAttr "parent_ctrl.pm" "target_parent_scaleConstraint1.tg[0].tpm";
connectAttr "target_parent_scaleConstraint1.w0" "target_parent_scaleConstraint1.tg[0].tw"
		;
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
connectAttr "chain:joint6_ctrl.m" "chain:joint6_ctrl_matrixSum.i[0]";
connectAttr "chain:joint6_ctrl_dst.m" "chain:joint6_ctrl_matrixSum.i[1]";
connectAttr "chain:joint6_ctrl_offset.m" "chain:joint6_ctrl_matrixSum.i[2]";
connectAttr "chain:joint8_ctrl.m" "chain:joint8_ctrl_matrixSum.i[0]";
connectAttr "chain:joint8_ctrl_dst.m" "chain:joint8_ctrl_matrixSum.i[1]";
connectAttr "chain:joint8_ctrl_offset.m" "chain:joint8_ctrl_matrixSum.i[2]";
connectAttr "decomposeMatrix1.ot" "wm_catmullRomSplineInterpolation1.p1t[0]";
connectAttr "decomposeMatrix2.ot" "wm_catmullRomSplineInterpolation1.p1t[1]";
connectAttr "decomposeMatrix3.ot" "wm_catmullRomSplineInterpolation1.p1t[2]";
connectAttr "decomposeMatrix4.ot" "wm_catmullRomSplineInterpolation1.p1t[3]";
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix3.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix7.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix11.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix15.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix19.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix23.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix27.imat";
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
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix31.imat";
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
connectAttr "chain:joint1_point.m" "multMatrix1.i[1]";
connectAttr "multMatrix1.o" "decomposeMatrix33.imat";
connectAttr "chain:joint1_point.m" "multMatrix2.i[1]";
connectAttr "multMatrix2.o" "multMatrix3.i[0]";
connectAttr "multMatrix3.o" "decomposeMatrix34.imat";
connectAttr "quatProd17.oq" "quatProd25.iq1";
connectAttr "decomposeMatrix34.oq" "quatProd25.iq2";
connectAttr "quatProd25.oq" "quatToEuler17.iq";
connectAttr "chain:joint2_point.m" "multMatrix4.i[1]";
connectAttr "multMatrix4.o" "decomposeMatrix35.imat";
connectAttr "chain:joint2_point.m" "multMatrix5.i[1]";
connectAttr "multMatrix5.o" "multMatrix6.i[0]";
connectAttr "multMatrix6.o" "decomposeMatrix36.imat";
connectAttr "quatProd18.oq" "quatProd26.iq1";
connectAttr "decomposeMatrix36.oq" "quatProd26.iq2";
connectAttr "quatProd26.oq" "quatToEuler18.iq";
connectAttr "chain:joint3_point.m" "multMatrix7.i[1]";
connectAttr "multMatrix7.o" "decomposeMatrix37.imat";
connectAttr "chain:joint3_point.m" "multMatrix8.i[1]";
connectAttr "multMatrix8.o" "multMatrix9.i[0]";
connectAttr "multMatrix9.o" "decomposeMatrix38.imat";
connectAttr "quatProd19.oq" "quatProd27.iq1";
connectAttr "decomposeMatrix38.oq" "quatProd27.iq2";
connectAttr "quatProd27.oq" "quatToEuler19.iq";
connectAttr "chain:joint4_point.m" "multMatrix10.i[1]";
connectAttr "multMatrix10.o" "decomposeMatrix39.imat";
connectAttr "chain:joint4_point.m" "multMatrix11.i[1]";
connectAttr "multMatrix11.o" "multMatrix12.i[0]";
connectAttr "multMatrix12.o" "decomposeMatrix40.imat";
connectAttr "quatProd20.oq" "quatProd28.iq1";
connectAttr "decomposeMatrix40.oq" "quatProd28.iq2";
connectAttr "quatProd28.oq" "quatToEuler20.iq";
connectAttr "chain:joint5_point.m" "multMatrix13.i[1]";
connectAttr "multMatrix13.o" "decomposeMatrix41.imat";
connectAttr "chain:joint5_point.m" "multMatrix14.i[1]";
connectAttr "multMatrix14.o" "multMatrix15.i[0]";
connectAttr "multMatrix15.o" "decomposeMatrix42.imat";
connectAttr "quatProd21.oq" "quatProd29.iq1";
connectAttr "decomposeMatrix42.oq" "quatProd29.iq2";
connectAttr "quatProd29.oq" "quatToEuler21.iq";
connectAttr "chain:joint6_point.m" "multMatrix16.i[1]";
connectAttr "multMatrix16.o" "decomposeMatrix43.imat";
connectAttr "chain:joint6_point.m" "multMatrix17.i[1]";
connectAttr "multMatrix17.o" "multMatrix18.i[0]";
connectAttr "multMatrix18.o" "decomposeMatrix44.imat";
connectAttr "quatProd22.oq" "quatProd30.iq1";
connectAttr "decomposeMatrix44.oq" "quatProd30.iq2";
connectAttr "quatProd30.oq" "quatToEuler22.iq";
connectAttr "chain:joint7_point.m" "multMatrix19.i[1]";
connectAttr "multMatrix19.o" "decomposeMatrix45.imat";
connectAttr "chain:joint7_point.m" "multMatrix20.i[1]";
connectAttr "multMatrix20.o" "multMatrix21.i[0]";
connectAttr "multMatrix21.o" "decomposeMatrix46.imat";
connectAttr "quatProd23.oq" "quatProd31.iq1";
connectAttr "decomposeMatrix46.oq" "quatProd31.iq2";
connectAttr "quatProd31.oq" "quatToEuler23.iq";
connectAttr "chain:joint8_point.m" "multMatrix22.i[1]";
connectAttr "multMatrix22.o" "decomposeMatrix47.imat";
connectAttr "chain:joint8_point.m" "multMatrix23.i[1]";
connectAttr "multMatrix23.o" "multMatrix24.i[0]";
connectAttr "multMatrix24.o" "decomposeMatrix48.imat";
connectAttr "quatProd24.oq" "quatProd32.iq1";
connectAttr "decomposeMatrix48.oq" "quatProd32.iq2";
connectAttr "quatProd32.oq" "quatToEuler24.iq";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of catmullRomSpline4Points.ma
