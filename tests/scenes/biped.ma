//Maya ASCII 2023 scene
//Name: biped.ma
//Last modified: Fri, Jul 10, 2026 08:02:18 PM
//Codeset: 932
requires maya "2023";
requires -nodeType "math_Multiply" -nodeType "math_SubtractVector" "mayaMathNodes" "1.6.0";
requires -nodeType "mue_choiceTransform" -nodeType "mue_ikTwoBone" "mue_maya_plugins" "1.0";
requires -nodeType "decomposeRotate" -nodeType "composeRotate" "rotationDriver.py" "1.1.20160920";
requires "stereoCamera" "10.0";
requires -nodeType "quatToEuler" -nodeType "eulerToQuat" -nodeType "axisAngleToQuat"
		 -nodeType "quatProd" "quatNodes" "1.0";
requires "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "03E7DA32-48B3-B6B8-D1E6-DFAD39A56A76";
createNode transform -s -n "persp";
	rename -uid "B539BFF6-4180-CC1B-9986-8B94CADB6576";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 5.4920952307356385 137.07146356966771 105.42445436351581 ;
	setAttr ".r" -type "double3" 11867.661647083023 -3250.5999999866717 4.0447150009368706e-16 ;
	setAttr ".rp" -type "double3" 8.8817841970012523e-16 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".rpt" -type "double3" 1.1730485431923231e-15 -5.8273181769709332e-17 5.2621481053348897e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "22254778-41A8-DB45-468E-D28CE408093D";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999979;
	setAttr ".coi" 141.16951177366479;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 20.193490203299401 61.776808284961334 9.4920289715307504 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "C6ED9DB8-41E1-963A-9B27-D093555A027A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 20.193490203299401 1002.0425170546168 9.4920289715307504 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "57E45863-4FB0-6B4D-5FC0-A5935CCF2BCB";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 940.26570876965548;
	setAttr ".ow" 153.15507380433371;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".tp" -type "double3" 20.193490203299401 61.776808284961334 9.4920289715307504 ;
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "0C2868FC-41A5-78D5-D954-26B0C2EBE756";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 20.193490203299401 61.776808284961334 1011.5150324808776 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "86247B75-44C2-0D9B-008F-3A93A0770FEE";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1002.0230035093468;
	setAttr ".ow" 232.31624887238434;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".tp" -type "double3" 20.193490203299401 61.776808284961334 9.4920289715307504 ;
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "6A7A81F3-4CA1-A5FA-3961-A29EF136FB95";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1009.0549168362229 61.776808284961334 9.4920289715307504 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "FE18EED4-463A-80A9-5C20-24A55AB31EF0";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 988.86142663292355;
	setAttr ".ow" 232.31624887238434;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 20.193490203299401 61.776808284961334 9.4920289715307504 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "root";
	rename -uid "AD64D26B-4AD7-B317-56D3-DEB8BDA40B4D";
	setAttr ".r" -type "double3" -1.4033418597069752e-14 -1.4033418597069752e-14 -1.4033418597069752e-14 ;
createNode joint -n "pelvis" -p "root";
	rename -uid "EAA8FF4B-42CA-F7F5-DF92-41B09C92EABA";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 94.220325459522059 1.5460460900255031 1;
	setAttr ".ds" 3;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_hips_inf";
createNode joint -n "spine_01" -p "pelvis";
	rename -uid "7B1D67F1-441F-D0EB-4052-49BA297C7234";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 2.2698651918628319e-14 0 -2.3092638912203256e-14 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 0.611 90 ;
	setAttr ".bps" -type "matrix" 0 0.99994314049895594 -0.010663759613071495 0 -1 0 0 0
		 0 0.010663759613071495 0.99994314049895583 0 2.2698651918628319e-14 94.220325459522059 1.54604609002548 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_upperBody_inf";
createNode joint -n "spine_02" -p "spine_01";
	rename -uid "326A1D71-4E00-684E-61F6-488544C7E47E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 2.9181234011683728 -7.2231520972034915e-16 1.1546319456101628e-14 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -11.198 0 ;
	setAttr ".bps" -type "matrix" 0 0.98297706108578331 0.18372832492339466 0 -1 0 0 0
		 0 -0.18372832492339466 0.9829770610857832 0 2.3420967128348669e-14 97.138282937649862 1.5149279235541526 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_spine01_inf";
createNode joint -n "spine_03" -p "spine_02";
	rename -uid "C0414EBC-436B-6921-E675-C9992F3A63FF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 9.7151858681245358 -1.9018397462068966e-15 -1.4210854715202004e-14 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 9.975 0 ;
	setAttr ".bps" -type "matrix" 0 0.9999429542289402 0.01068121191158089 0 -1 0 0 0
		 0 -0.010681211911580862 0.99994295422893997 0 2.5322806874555559e-14 106.68808779020108 3.2998827494240972 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_spine02_inf";
createNode joint -n "spine_04" -p "spine_03";
	rename -uid "C03E7760-4EC8-775F-76A7-8F8AF93DE707";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 8.5184919280250142 -2.0640241648250748e-15 -8.4376949871511897e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 19.820000000000014 -1.5849702028531486e-30 ;
	setAttr ".bps" -type "matrix" 0 0.94433044258579402 -0.32899850334875214 0 -1 0 0 0
		 0 0.32899850334875225 0.94433044258579379 0 2.738683103938064e-14 115.20609377428576 3.3908705668744141 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_spine03_inf";
createNode joint -n "neck" -p "spine_04";
	rename -uid "1185390F-4942-5BB5-73B4-9DA89E1CEB84";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 14.27701265715524 -2.8487428100035713e-16 -8.5265128291212022e-14 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -25.855000000000011 -1.2167726997952662e-30 ;
	setAttr ".bps" -type "matrix" 0 0.99327814790046065 0.11575198012747429 0 -1 0 0 0
		 0 -0.11575198012747423 0.99327814790046043 0 2.7671705320380985e-14 128.68831145562012 -1.3062452296209313 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_neck_inf";
createNode joint -n "head" -p "neck";
	rename -uid "3AD054E5-40A7-A10F-200A-2187411D356F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".t" -type "double3" 10.106906521576931 -1.3854652458494763e-16 -1.4921397450962104e-13 ;
	setAttr ".s" -type "double3" 1.0000000000000127 0.99999999999999156 0.99999999999997169 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 6.645999999999999 0 ;
	setAttr ".bps" -type "matrix" 0 0.99999999984770427 1.7453292519120644e-05 0 -0.99999999999999156 0 0 0
		 0 -1.7453292519051256e-05 0.99999999984766319 0 2.7810251844965938e-14 138.72728084637515 -0.13635078678527135 1;
	setAttr ".ds" 3;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_head_inf";
createNode transform -n "pCube7" -p "head";
	rename -uid "EE304A74-4318-3408-53B4-B2A931D23BE7";
	setAttr ".rp" -type "double3" 0 0 2.7755575615628914e-17 ;
	setAttr ".sp" -type "double3" 0 0 2.7755575615628914e-17 ;
createNode mesh -n "pCubeShape7" -p "pCube7";
	rename -uid "1BCAE3D1-41D8-3496-8CF6-2BBF98ABAD06";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.2237542 -6.5980449 7.2963443 
		11.746412 -6.5980449 7.2963443 -2.2237542 6.5980449 7.2963443 11.746412 6.5980449 
		7.2963443 -2.2237542 6.5980449 -7.2963443 11.746412 6.5980449 -7.2963443 -2.2237542 
		-6.5980449 -7.2963443 11.746412 -6.5980449 -7.2963443;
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
createNode joint -n "neck_twist" -p "neck";
	rename -uid "31B09C36-459F-3905-0C7A-849CD35E1A2D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".t" -type "double3" 4.5959615855105795 6.3108872417680944e-30 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr -av ".is" -type "double3" 1 1 1 ;
	setAttr -av ".is";
	setAttr ".bps" -type "matrix" 0 0.99327814790046065 0.11575198012747429 0 -1 0 0 0
		 0 -0.11575198012747423 0.99327814790046043 0 2.7671705320380985e-14 133.25337966709773 -0.77425357550827423 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "C_neck_twist_inf";
createNode transform -n "pCube8" -p "neck_twist";
	rename -uid "D6691D86-40BE-DF77-5D4E-C3B84C82491A";
createNode mesh -n "pCubeShape8" -p "pCube8";
	rename -uid "4C32DABB-4DA5-6704-4B0B-6ABAD7309FF8";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.8019097 -2.5743117 1.6423368 
		-3.5586209 -2.5743117 1.6423368 -2.8019097 2.5743117 1.6423368 -3.5586209 2.5743117 
		1.6423368 -2.8019097 2.5743117 -1.6423368 -3.5586209 2.5743117 -1.6423368 -2.8019097 
		-2.5743117 -1.6423368 -3.5586209 -2.5743117 -1.6423368;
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
createNode transform -n "pCube6" -p "neck";
	rename -uid "569F7D58-4410-42E9-B978-CFAC509B37AD";
createNode mesh -n "pCubeShape6" -p "pCube6";
	rename -uid "CBA0D5D0-4384-64D9-FE85-FFB3A80B0D93";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -0.57279181 -1.2854153 0.73003358 
		3.5734842 -1.2854153 0.73003358 -0.57279181 1.2854153 0.73003358 3.5734842 1.2854153 
		0.73003358 -0.57279181 1.2854153 -0.73003358 3.5734842 1.2854153 -0.73003358 -0.57279181 
		-1.2854153 -0.73003358 3.5734842 -1.2854153 -0.73003358;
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
createNode joint -n "clavicle_l" -p "spine_04";
	rename -uid "C99F18F1-4163-CDEF-821F-34BC5A46B512";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".s" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 19.303502947629507 5.5981263733395039 -88.046824926964774 ;
	setAttr ".bps" -type "matrix" 0.99465259533973449 -6.2061571690259776e-05 -0.10327734859247586 0
		 6.2060732929136814e-05 0.9999999980690456 -3.2214468938529528e-06 0 0.10327734859297773 -3.2052474348565063e-06 0.99465259727066957 0
		 1.2690000000000279 128.2763390054223 -0.24248801685393095 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "clavicle_inf";
createNode joint -n "upperarm_l" -p "clavicle_l";
	rename -uid "523770BE-47CB-60C7-5379-2498EC1BC0EC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0010687366966717037 -4.8032644764633066 0.0043035429590311319 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "forearm_l" -p "upperarm_l";
	rename -uid "9164DBCB-4B47-D5C6-9C75-17A9CB2C46E9";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.7497327303668706e-06 -3.0545350655088321 5.9326734872839011e-24 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "hand_l" -p "forearm_l";
	rename -uid "626D60C5-4A18-E315-B69E-D3BDFF76CEA0";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0013123775517940364 1.9296188613996825 -0.004888141670178996 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "index_metacarpal_l" -p "hand_l";
	rename -uid "9A449736-491D-6D04-04B4-17BDA953B269";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.80837103914600306 -0.22511156073971961 1.8501915066931076 ;
	setAttr ".s" -type "double3" 0.99999999999999445 1.0000000000000016 1.0000000000000124 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 89.999822347462128 0.00013824272168399778 5.3671337302036637 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99562260768275368 0.093464555158336557 1.9177948246061304e-07 0
		 -2.0477042182956828e-07 1.2940284039127513e-07 0.99999999999997236 0 0.093464555158310578 -0.99562260768278199 1.4797516965081748e-07 0
		 54.060106838083662 128.05131221053412 1.2685392727668807 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index01_inf";
createNode joint -n "index_01_l" -p "index_metacarpal_l";
	rename -uid "F79E8278-436C-B6DD-4627-DFA152525C07";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 4.5370586505122361 -1.8307577676068831e-12 9.9730357305816142e-10 ;
	setAttr ".s" -type "double3" 0.99999999999998368 1.0000000000000155 1.0000000000000255 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -7.7672600499261613 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99911967871645579 -0.041950775933818268 2.1001870762989575e-07 0
		 -2.0477042182957114e-07 1.2940284039127693e-07 0.99999999999998634 0 -0.041950775933846024 -0.99911967871651164 1.2069864610473613e-07 0
		 58.577305003009329 128.47536637804012 1.268540142879814 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index02_inf";
createNode joint -n "index_02_l" -p "index_01_l";
	rename -uid "10FB05CE-4DE9-F246-EFE5-EF815D8B1C39";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 3.533085813132459 -6.8305356926146032e-09 7.7636741480091587e-10 ;
	setAttr ".s" -type "double3" 0.99999999999996225 1.0000000000000437 1.0000000000000524 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.031271808176967432 2.2055700959405873 0.028770368795560219 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833844789 -0.003468617960924264 0.00050197086567888569 0
		 -0.00050379345791761636 -0.00052459824183976114 0.99999973549442711 0 -0.0034683537104221243 -0.99999384672418423 -0.00052634248697179021 0
		 62.107280565471363 128.32715068596391 1.2685408780633933 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index03_inf";
createNode joint -n "index_03_l" -p "index_02_l";
	rename -uid "B76C1D85-42CF-7C11-AACA-3690264659EB";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.8094467668549896 -1.8084909125803961e-09 3.9807446228223853e-10 ;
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
createNode transform -n "pCube16" -p "index_03_l";
	rename -uid "ACAAC6A2-48FE-02DF-29B8-F28D5D399977";
createNode mesh -n "pCubeShape16" -p "pCube16";
	rename -uid "5662D6C9-470D-FF74-8856-45983F64D1C1";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.444013 0.5753454 6.7390538e-14 
		-4.8195219 0.5753454 6.750156e-14 -1.444013 -0.5753454 6.7390538e-14 -4.8195219 -0.5753454 
		6.750156e-14 -1.444013 -0.5753454 -3.8968828e-14 -4.8195219 -0.5753454 -3.8857806e-14 
		-1.444013 0.5753454 -3.8968828e-14 -4.8195219 0.5753454 -3.8857806e-14;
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
createNode transform -n "pCube15" -p "index_02_l";
	rename -uid "18906ACD-4A64-9BC9-30B2-C3A326B28215";
createNode mesh -n "pCubeShape15" -p "pCube15";
	rename -uid "180524D5-49F8-B71E-E5C9-BD84612158B0";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.5712171 0.53734291 1.1601831e-14 
		-4.5880232 0.53734291 1.1712853e-14 -1.5712171 -0.53734291 1.1601831e-14 -4.5880232 
		-0.53734291 1.1712853e-14 -1.5712171 -0.53734291 -4.096723e-14 -4.5880232 -0.53734291 
		-4.0856207e-14 -1.5712171 0.53734291 -4.096723e-14 -4.5880232 0.53734291 -4.0856207e-14;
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
createNode transform -n "pCube14" -p "index_01_l";
	rename -uid "DAA2DD07-481C-45C7-4BB6-7C98D49BE019";
createNode mesh -n "pCubeShape14" -p "pCube14";
	rename -uid "D5E347EE-4BD7-5E0F-0FCA-0A8EEB3CAD48";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.3096249 0.44347513 -3.3306691e-15 
		-2.8345511 0.44347513 -3.1086245e-15 -1.3096249 -0.44347513 -3.3306691e-15 -2.8345511 
		-0.44347513 -3.1086245e-15 -1.3096249 -0.44347513 -2.9087843e-14 -2.8345511 -0.44347513 
		-2.8865799e-14 -1.3096249 0.44347513 -2.9087843e-14 -2.8345511 0.44347513 -2.8865799e-14;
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
createNode transform -n "pCube13" -p "index_metacarpal_l";
	rename -uid "1A297DFD-4A8A-856C-B8C4-AB89F3C9B009";
createNode mesh -n "pCubeShape13" -p "pCube13";
	rename -uid "F102134D-4AC4-BFED-FEFA-1B84B2434845";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.1527141 0.50721866 2.5202063e-14 
		-2.6121891 0.50721866 2.4980018e-14 -1.1527141 -0.50721866 2.5202063e-14 -2.6121891 
		-0.50721866 2.4980018e-14 -1.1527141 -0.50721866 1.2490009e-14 -2.6121891 -0.50721866 
		1.2267964e-14 -1.1527141 0.50721866 1.2490009e-14 -2.6121891 0.50721866 1.2267964e-14;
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
createNode joint -n "middle_metacarpal_l" -p "hand_l";
	rename -uid "CC78EEA2-4CD3-2FB8-2CA6-92B196062762";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.79513284657880234 -0.061318373926695813 0.32716510694172674 ;
	setAttr ".s" -type "double3" 0.99999999999999456 1.0000000000000018 1.0000000000000122 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 89.999824411129822 0.00014263194657826713 6.8449732553179832 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99288095901687323 0.11911087784785591 1.9045636737635064e-07 0
		 -2.1055381803036753e-07 1.5614450821787611e-07 0.99999999999996714 0 0.11911087784782411 -0.99288095901689677 1.8011215909870299e-07 0
		 54.046884128923409 128.21511121111251 -0.25448663623810391 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle01_inf";
createNode joint -n "middle_01_l" -p "middle_metacarpal_l";
	rename -uid "0EDE9433-4DDA-8159-5B66-FB81218F9F7D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 4.213190035561567 -2.1658230764387554e-12 9.2619245606329059e-10 ;
	setAttr ".s" -type "double3" 0.9999999999999849 1.0000000000000167 1.0000000000000251 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -11.109323555113512 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99722616302186928 -0.074431040464318574 2.2159177431051557e-07 0
		 -2.1055381803037065e-07 1.5614450821787844e-07 0.99999999999998201 0 -0.07443104046435374 -0.99722616302192169 1.4003964898309542e-07 0
		 58.230080292062226 128.71694797386985 -0.2544858338113965 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle02_inf";
createNode joint -n "middle_02_l" -p "middle_01_l";
	rename -uid "0B93D6C8-4BD7-E57A-2794-82A2F6849CF4";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 4.2064410097823313 -2.9422971337123016e-08 9.2461505118990317e-10 ;
	setAttr ".s" -type "double3" 0.99999999999996492 1.0000000000000464 1.0000000000000513 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.032212615452306088 4.0697938396598516 0.028821728475206723 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833553678 -0.0034686179640692483 0.00050197664888282812 0
		 -0.00050379930033133118 -0.00052461530290322321 0.99999973548253573 0 -0.0034683537019278149 -0.99999384671522151 -0.00052635956819556764 0
		 62.424853320156608 128.40385819193935 -0.25448493112164244 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle03_inf";
createNode joint -n "middle_03_l" -p "middle_02_l";
	rename -uid "1081A9FA-4E1D-AE25-D633-B9B04B071CD7";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.8979541994998144 1.4876988529977098e-14 4.1737280298548285e-10 ;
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
createNode transform -n "pCube20" -p "middle_03_l";
	rename -uid "957DED00-402F-B399-C476-B39809436470";
createNode mesh -n "pCubeShape20" -p "pCube20";
	rename -uid "DC92BE5F-40E9-833B-6D39-ACBE3AACF33A";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.444013 0.5753454 6.4170891e-14 
		-4.8195219 0.5753454 6.4059869e-14 -1.444013 -0.5753454 6.4170891e-14 -4.8195219 
		-0.5753454 6.4059869e-14 -1.444013 -0.5753454 -4.0856207e-14 -4.8195219 -0.5753454 
		-4.096723e-14 -1.444013 0.5753454 -4.0856207e-14 -4.8195219 0.5753454 -4.096723e-14;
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
createNode transform -n "pCube19" -p "middle_02_l";
	rename -uid "FCBC7535-4409-BFF7-F72C-B8B886345D8B";
createNode mesh -n "pCubeShape19" -p "pCube19";
	rename -uid "00671DCD-4D29-B0B6-CA70-F699ABAEB6EB";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.829089 0.53734291 3.5249581e-14 
		-4.5734301 0.53734291 3.5138559e-14 -1.829089 -0.53734291 3.5249581e-14 -4.5734301 
		-0.53734291 3.5138559e-14 -1.829089 -0.53734291 -1.6042723e-14 -4.5734301 -0.53734291 
		-1.6153745e-14 -1.829089 0.53734291 -1.6042723e-14 -4.5734301 0.53734291 -1.6153745e-14;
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
createNode transform -n "pCube18" -p "middle_01_l";
	rename -uid "925E4338-43DC-194C-EED4-CDAD132F8FBD";
createNode mesh -n "pCubeShape18" -p "pCube18";
	rename -uid "5E6A2230-4126-AFE5-3A27-859D622F15DF";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.3096249 0.44347513 -2.4424907e-15 
		-2.8345511 0.44347513 -2.6645353e-15 -1.3096249 -0.44347513 -2.553513e-15 -2.8345511 
		-0.44347513 -2.6645353e-15 -1.3096249 -0.44347513 -2.7422509e-14 -2.8345511 -0.44347513 
		-2.7533531e-14 -1.3096249 0.44347513 -2.7311486e-14 -2.8345511 0.44347513 -2.7533531e-14;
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
createNode transform -n "pCube17" -p "middle_metacarpal_l";
	rename -uid "FCBF181B-4757-C4DA-ECED-13948C89F05D";
createNode mesh -n "pCubeShape17" -p "pCube17";
	rename -uid "68186C54-4427-E884-4140-6884D705576F";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.1527141 0.50721866 2.4868996e-14 
		-2.6121891 0.50721866 2.4757973e-14 -1.1527141 -0.50721866 2.4868996e-14 -2.6121891 
		-0.50721866 2.4646951e-14 -1.1527141 -0.50721866 1.2823076e-14 -2.6121891 -0.50721866 
		1.2601031e-14 -1.1527141 0.50721866 1.2823076e-14 -2.6121891 0.50721866 1.2712054e-14;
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
createNode joint -n "pinkey_metacarpal_l" -p "hand_l";
	rename -uid "EB21DFAB-4266-F7C4-07A1-7CA47118D81D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.78899024214676672 -0.27175822007168904 -2.0270161958498356 ;
	setAttr ".s" -type "double3" 0.99999999999999456 1.000000000000002 1.0000000000000124 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 89.999816097454001 6.5355694586614455 1.3091636399916746 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99324396929390935 0.022626624395983855 -0.11381763189291749 0
		 0.11378810904758364 0.0025922131645759895 0.99350165911803501 0 0.022774628441404536 -0.99974062451186685 5.9288690399787967e-08 0
		 54.040731620965943 128.00467930756616 -2.6086686231422229 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky01_inf";
createNode joint -n "pinkey_01_l" -p "pinkey_metacarpal_l";
	rename -uid "1B07B911-4A65-BBA2-E92D-D5AA27DE15B3";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.3548443916933763 -3.3528735343679728e-13 7.3423223057034193e-10 ;
	setAttr ".s" -type "double3" 0.99999999999998423 1.0000000000000164 1.0000000000000269 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 0.95893860754884708 6.535443755369295 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.9992194537432002 0.039502952561440541 1.9413881572116672e-07 0
		 -1.9645805397761062e-07 5.4828652479733259e-08 0.99999999999999534 0 0.039502952561430674 -0.99921945374326027 6.2546529311352963e-08 0
		 57.372910580951512 128.08058811079107 -2.9905090671743282 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky02_inf";
createNode joint -n "pinkey_02_l" -p "pinkey_01_l";
	rename -uid "7A0DCFD2-4278-F2AB-51E1-83810F70FCF1";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 3.4207572861759061 -5.6576965334897977e-13 7.5198158810962923e-10 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 4.869632178872981e-09 -2.2635329258203449 -1.1068948030333007e-10 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997451561 7.1314492032029109e-06 1.9645766296278242e-07 0
		 -1.9645805397761629e-07 5.482865247973484e-08 1.0000000000000242 0 7.1314491923574197e-06 -0.99999999997462563 5.4830053453497214e-08 0
		 60.790997807861942 128.21571812284085 -2.990508403073127 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky03_inf";
createNode joint -n "pinkey_03_l" -p "pinkey_02_l";
	rename -uid "607FF5EE-4ACA-8523-BD0F-179A72BC9E7E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.5943774457040831 4.8849813083506888e-15 3.0566070563509129e-08 ;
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
createNode transform -n "pCube24" -p "pinkey_03_l";
	rename -uid "05508D29-4665-1F02-6791-7E9CC11D14F3";
createNode mesh -n "pCubeShape24" -p "pCube24";
	rename -uid "E101999E-460A-20AE-C63F-E7A47047A066";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.444013 0.5753454 1.6320278e-14 
		-4.8195219 0.5753454 1.6320278e-14 -1.444013 -0.5753454 1.6320278e-14 -4.8195219 
		-0.5753454 1.6320278e-14 -1.444013 -0.5753454 1.6653345e-14 -4.8195219 -0.5753454 
		1.6653345e-14 -1.444013 0.5753454 1.6653345e-14 -4.8195219 0.5753454 1.6653345e-14;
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
createNode transform -n "pCube23" -p "pinkey_02_l";
	rename -uid "5C80F18E-4003-1223-119D-1492D51D04F2";
createNode mesh -n "pCubeShape23" -p "pCube23";
	rename -uid "605403C7-4A9B-6880-0BE2-9AA9EBDEF648";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.5712171 0.53734291 -1.2490009e-14 
		-4.5880232 0.53734291 -1.2490009e-14 -1.5712171 -0.53734291 -1.2490009e-14 -4.5880232 
		-0.53734291 -1.2490009e-14 -1.5712171 -0.53734291 -1.2101431e-14 -4.5880232 -0.53734291 
		-1.2101431e-14 -1.5712171 0.53734291 -1.2101431e-14 -4.5880232 0.53734291 -1.2101431e-14;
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
createNode transform -n "pCube22" -p "pinkey_01_l";
	rename -uid "6818F0AE-4EA7-57AE-3452-B9B785CC5C5D";
createNode mesh -n "pCubeShape22" -p "pCube22";
	rename -uid "55573193-4BEE-6CAC-D99F-18ADF8788F41";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.3096249 0.44347513 -6.7723605e-15 
		-2.8345511 0.44347513 -6.7723605e-15 -1.3096249 -0.44347513 -6.7723605e-15 -2.8345511 
		-0.44347513 -6.7723605e-15 -1.3096249 -0.44347513 -3.3417713e-14 -2.8345511 -0.44347513 
		-3.3417713e-14 -1.3096249 0.44347513 -3.3417713e-14 -2.8345511 0.44347513 -3.3417713e-14;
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
createNode transform -n "pCube21" -p "pinkey_metacarpal_l";
	rename -uid "8CD8EB01-4D7C-4401-8775-8F84B84F199F";
createNode mesh -n "pCubeShape21" -p "pCube21";
	rename -uid "1EA8294C-4D38-CF4A-3330-54ABCB9DBB25";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2593831 0.50721866 2.553513e-14 
		-3.1441174 0.50721866 2.553513e-14 -1.2593831 -0.50721866 2.553513e-14 -3.1441174 
		-0.50721866 2.553513e-14 -1.2593831 -0.50721866 1.3211654e-14 -3.1441174 -0.50721866 
		1.3211654e-14 -1.2593831 0.50721866 1.3211654e-14 -3.1441174 0.50721866 1.3211654e-14;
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
createNode joint -n "ring_metacarpal_l" -p "hand_l";
	rename -uid "05370D11-407E-DE4C-611A-849D913BE616";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.78749095134214286 0.072195972919161022 -1.0552120073880009 ;
	setAttr ".s" -type "double3" 0.99999999999999456 1.0000000000000018 1.0000000000000122 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 89.999818872703742 0.0001299610269693267 2.6583797832237002 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99892721238350335 0.046307929770987681 1.9387283145851818e-07 0
		 -1.9777841218298291e-07 7.9757539012059937e-08 0.99999999999997902 0 0.046307929770971895 -0.99892721238353688 8.8830684913836982e-08 0
		 54.039255181307951 128.34863051565787 -1.6368633432434896 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring01_inf";
createNode joint -n "ring_01_l" -p "ring_metacarpal_l";
	rename -uid "B836CEDF-4D24-EC37-E27D-B6B2B0A78746";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.830743358979376 -7.6694206541105814e-13 8.4204998529457953e-10 ;
	setAttr ".s" -type "double3" 0.99999999999998335 1.0000000000000169 1.0000000000000262 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -6.2249571733924656 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99805864365950758 -0.062281167430211816 2.0236184646946348e-07 0
		 -1.977784121829859e-07 7.9757539012061141e-08 0.99999999999999412 0 -0.062281167430229267 -0.99805864365956787 6.7284830782820387e-08 0
		 57.865888966288757 128.52602430925634 -1.6368626005671936 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring02_inf";
createNode joint -n "ring_02_l" -p "ring_01_l";
	rename -uid "767171DF-4A82-7C7C-6A15-AAAFC770B363";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 4.205774237282057 2.0815607015833848e-09 1.6484591469634324e-12 ;
	setAttr ".s" -type "double3" 0.99999999999996103 1.0000000000000471 1.0000000000000555 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 3.5711676432715 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997451283 7.1314491679741465e-06 1.9777784341238678e-07 0
		 -1.9777841218299188e-07 7.975753901206355e-08 1.0000000000000242 0 7.1314491521257128e-06 -0.99999999997462374 7.9758949436083299e-08 0
		 62.063498297088593 128.26408377981036 -1.6368617473973937 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring03_inf";
createNode joint -n "ring_03_l" -p "ring_02_l";
	rename -uid "DB6F51B6-46A3-976D-DA2C-F697368A5BE4";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.9258351411736427 1.021405182655144e-14 3.6920312140864553e-08 ;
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
createNode transform -n "pCube28" -p "ring_03_l";
	rename -uid "1A0BE747-43C2-3125-6100-5BB8F1D14BD8";
createNode mesh -n "pCubeShape28" -p "pCube28";
	rename -uid "024D0117-494A-C0FE-5ED2-54939169AAD0";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.444013 0.5753454 6.7723605e-14 
		-4.8195219 0.5753454 6.7834627e-14 -1.444013 -0.5753454 6.7723605e-14 -4.8195219 
		-0.5753454 6.7834627e-14 -1.444013 -0.5753454 -4.5963233e-14 -4.8195219 -0.5753454 
		-4.5852211e-14 -1.444013 0.5753454 -4.5963233e-14 -4.8195219 0.5753454 -4.5852211e-14;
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
createNode transform -n "pCube27" -p "ring_02_l";
	rename -uid "DBF27CDC-41C9-7067-169B-C095C8E0C907";
createNode mesh -n "pCubeShape27" -p "pCube27";
	rename -uid "674C8927-4FE6-571F-AFDF-D2AABC1ED661";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.8315691 0.53734291 3.663736e-15 
		-4.5396719 0.53734291 3.8857806e-15 -1.8315691 -0.53734291 3.663736e-15 -4.5396719 
		-0.53734291 3.8857806e-15 -1.8315691 -0.53734291 -5.1514348e-14 -4.5396719 -0.53734291 
		-5.1292304e-14 -1.8315691 0.53734291 -5.1514348e-14 -4.5396719 0.53734291 -5.1292304e-14;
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
createNode transform -n "pCube26" -p "ring_01_l";
	rename -uid "A80D7235-43DE-ECD5-14D2-EA9DCAD8A0A7";
createNode mesh -n "pCubeShape26" -p "pCube26";
	rename -uid "392B817F-4036-8A2B-8408-89BC9D9BFCD9";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.3096249 0.44347513 -3.9968029e-15 
		-2.8345511 0.44347513 -3.7747583e-15 -1.3096249 -0.44347513 -3.9968029e-15 -2.8345511 
		-0.44347513 -3.7747583e-15 -1.3096249 -0.44347513 -2.9920511e-14 -2.8345511 -0.44347513 
		-2.9809488e-14 -1.3096249 0.44347513 -2.9920511e-14 -2.8345511 0.44347513 -2.9809488e-14;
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
createNode transform -n "pCube25" -p "ring_metacarpal_l";
	rename -uid "46FC058E-4954-D4BB-CA2E-7CB339690287";
createNode mesh -n "pCubeShape25" -p "pCube25";
	rename -uid "15B4E5BE-4520-66DC-B0B6-BAA4DD90C989";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.1527141 0.50721866 2.5313085e-14 
		-2.6121891 0.50721866 2.5313085e-14 -1.1527141 -0.50721866 2.5313085e-14 -2.6121891 
		-0.50721866 2.5202063e-14 -1.1527141 -0.50721866 1.3322676e-14 -2.6121891 -0.50721866 
		1.3211654e-14 -1.1527141 0.50721866 1.3322676e-14 -2.6121891 0.50721866 1.3322676e-14;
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
createNode joint -n "thumb_01_l" -p "hand_l";
	rename -uid "92D79BEE-4FD9-61F6-CD95-D8BFF5DBA51F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.71090067392829326 -1.061940834290624 1.0157965625040513 ;
	setAttr ".s" -type "double3" 0.99999999999999423 1.0000000000000016 1.000000000000012 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 15.632436786906926 -52.250487569097338 -19.172496167259723 ;
	setAttr ".bps" -type "matrix" 0.5782372517782719 -0.20110279318370114 0.79069548324852168 0
		 0.11508963975614288 0.97956029540374512 0.16497273256308939 0 -0.8077103784629267 -0.004392521171751089 0.5895631011868494 0
		 53.962577331790442 127.21449270896295 0.43414143884831879 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb01_inf";
createNode joint -n "thumb_02_l" -p "thumb_01_l";
	rename -uid "EC000733-4A77-57F3-0B38-F0B3FFA21457";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.5593889321189085 -4.4900616558152251e-10 1.3092460449115606e-10 ;
	setAttr ".s" -type "double3" 0.99999999999999556 1.0000000000000047 1.0000000000000242 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.25869072031892359 13.686862571867685 11.540599985425745 ;
	setAttr ".bps" -type "matrix" 0.76394707492413216 5.4678549051613047e-06 0.64527890612118721 0
		 -7.1314491968802775e-06 0.99999999997457567 -3.069238864060117e-08 0 -0.64527890610496441 -4.5783263763043286e-06 0.76394707494372116 0
		 56.020748605751699 126.49868965224695 3.2485341906026246 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb02_inf";
createNode joint -n "thumb_03_l" -p "thumb_02_l";
	rename -uid "17FE4F20-4350-4AC0-3EC0-138B34521C12";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".wfcc" -type "float3" 0.5 0.5 0.5 ;
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 2.6967167989244984 -3.9487687786277093e-08 -4.9737991503207013e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999378 1.0000000000000111 1.0000000000000531 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -1.7922716858066843 0 ;
	setAttr ".bps" -type "matrix" 0.74339163804218633 5.3219885006586912e-06 0.66885639150763809 0
		 -7.1314491968803232e-06 0.99999999997458211 -3.0692388640601369e-08 0 -0.66885639149083242 -4.7470989109895754e-06 0.74339163806128006 0
		 58.080897516189125 126.49870435801607 4.9886686567312299 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb03_inf";
createNode transform -n "pCube31" -p "thumb_03_l";
	rename -uid "242C3CA5-4B4E-DBEF-CE71-25BFA481E980";
createNode mesh -n "pCubeShape31" -p "pCube31";
	rename -uid "5E725F0D-44ED-9BF4-A3B0-39A239770195";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.4913334 -3.8746784e-14 
		2.9976022e-14 -3.6141617 -3.8524739e-14 3.1086245e-14 -1.4913334 -1.8762769e-14 2.9642955e-14 
		-3.6141617 -1.8540725e-14 3.0642155e-14 -1.4913334 -1.8762769e-14 -2.3425706e-14 
		-3.6141617 -1.8540725e-14 -2.2426505e-14 -1.4913334 -3.8746784e-14 -2.3092639e-14 
		-3.6141617 -3.8524739e-14 -2.1982416e-14;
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
createNode transform -n "pCube30" -p "thumb_02_l";
	rename -uid "9E2199F9-4AE3-5461-C111-E2AEECED3017";
createNode mesh -n "pCubeShape30" -p "pCube30";
	rename -uid "321A0297-438D-9D74-98DA-7581F8FB1B9B";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.8028504 -2.1649349e-14 
		1.0547119e-14 -3.6870186 -2.1427304e-14 1.1657342e-14 -1.8028504 -1.2989609e-14 1.0214052e-14 
		-3.6870186 -1.2767565e-14 1.1213253e-14 -1.8028504 -1.2989609e-14 -1.398881e-14 -3.6870186 
		-1.2767565e-14 -1.2989609e-14 -1.8028504 -2.1649349e-14 -1.3655743e-14 -3.6870186 
		-2.1427304e-14 -1.254552e-14;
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
createNode transform -n "pCube29" -p "thumb_01_l";
	rename -uid "69A4CCFA-46CC-113E-7ABD-65818B831F84";
createNode mesh -n "pCubeShape29" -p "pCube29";
	rename -uid "AC7E1F6E-4F3E-E79F-58FF-E08305B38921";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.5752336 -1.4876989e-14 
		1.8873791e-15 -3.3089383 -1.4654944e-14 3.3306691e-15 -1.5752336 -1.2212453e-14 1.7763568e-15 
		-3.3089383 -1.1990409e-14 3.1086245e-15 -1.5752336 -1.2212453e-14 -1.0214052e-14 
		-3.3089383 -1.1990409e-14 -8.8817842e-15 -1.5752336 -1.4876989e-14 -1.010303e-14 
		-3.3089383 -1.4654944e-14 -8.6597396e-15;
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
createNode transform -n "pCube12" -p "hand_l";
	rename -uid "88A6F8C1-40DE-985E-E8F4-2BA9C79B169D";
createNode mesh -n "pCubeShape12" -p "pCube12";
	rename -uid "4F607531-47FC-9B4D-182B-E186D0C934D4";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.9824374 -0.15960217 0.67030644 
		-5.0071507 -0.15960217 0.67030644 -2.9824374 0.15960217 0.67030644 -5.0071507 0.15960217 
		0.67030644 -2.9824374 0.15960217 -0.67030644 -5.0071507 0.15960217 -0.67030644 -2.9824374 
		-0.15960217 -0.67030644 -5.0071507 -0.15960217 -0.67030644;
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
createNode transform -n "pCube11" -p "forearm_l";
	rename -uid "461D59C3-4C90-3205-44AC-ADB08FA3E0B1";
createNode mesh -n "pCubeShape11" -p "pCube11";
	rename -uid "43E0EB70-4E0A-54C2-3B7D-569CE9949D81";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -0.54716635 0.25238702 1.3620812 
		14.327547 0.25238702 1.3620812 -0.54716635 -0.25238702 1.3620812 14.327547 -0.25238702 
		1.3620812 -0.54716635 -0.25238702 -1.3620812 14.327547 -0.25238702 -1.3620812 -0.54716635 
		0.25238702 -1.3620812 14.327547 0.25238702 -1.3620812;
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
createNode joint -n "hand_l_fk_ctrl_offset" -p "forearm_l";
	rename -uid "E86A9BFA-465C-46FE-0B77-9598CFD35EAC";
	setAttr ".t" -type "double3" 22.839113834525737 -1.0394984428785392e-08 1.0658141036401503e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" -0.0013123775517940362 1.9296188613996841 -0.0048881416701789951 ;
	setAttr ".ds" 2;
createNode joint -n "hand_l_fk_ctrl_dst" -p "hand_l_fk_ctrl_offset";
	rename -uid "0CFA6FDC-4768-D9FF-3933-888B6DEB9A16";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 -4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "hand_l_fk_ctrl" -p "hand_l_fk_ctrl_dst";
	rename -uid "700B5A6C-415C-B657-9AC4-4187CD82389E";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".r" -type "double3" 3.9139784485503832 36.814075902411787 65.142775461192301 ;
	setAttr ".rp" -type "double3" 0 0 1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" 0 0 1.1102230246251565e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "hand_l_fk_ctrlShape" -p "hand_l_fk_ctrl";
	rename -uid "C2F254AF-46BC-F82D-411B-1D9D938DDF9B";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		4.0570416065800654e-15 0 -9.1356455338102904
		2.8687616315687298e-15 6.4598769074738538 -6.4598769074738538
		2.4842215087529565e-31 9.1356455338102904 -5.593969530562793e-16
		-2.8687616315687294e-15 6.4598769074738538 6.4598769074738529
		-4.0570416065800654e-15 1.1187939061125586e-15 9.1356455338102904
		-2.8687616315687302e-15 -6.4598769074738529 6.4598769074738547
		-7.4526645262588681e-31 -9.1356455338102904 1.6781908591688376e-15
		2.868761631568729e-15 -6.4598769074738547 -6.459876907473852
		4.0570416065800654e-15 0 -9.1356455338102904
		;
createNode joint -n "forearm_l_ik_ctrl_offset" -p "forearm_l";
	rename -uid "EBEFEE2A-43B2-DB89-FEDB-A889277664A7";
	setAttr ".t" -type "double3" 0 -5.6843418860808015e-14 8.8817841970012523e-16 ;
	setAttr ".s" -type "double3" 1 1 0.99999999999999989 ;
	setAttr ".ds" 2;
createNode joint -n "forearm_l_ik_ctrl_dst" -p "forearm_l_ik_ctrl_offset";
	rename -uid "5DC22C6A-4D1D-5EC0-C29A-64BCF30DEC67";
	setAttr ".ds" 2;
createNode transform -n "forearm_l_ik_ctrl" -p "forearm_l_ik_ctrl_dst";
	rename -uid "71D83C26-497F-6D70-67FC-B88B0268F9E8";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode nurbsCurve -n "forearm_l_ik_ctrlShape" -p "forearm_l_ik_ctrl";
	rename -uid "2AF68DBE-41E2-5D1F-8C3C-409DFEC6FC03";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -4.5678227669051443 -4.5678227669051443
		18.271291067620577 -4.5678227669051443 -4.5678227669051443
		18.271291067620577 -4.5678227669051443 4.5678227669051443
		0 -4.5678227669051443 4.5678227669051443
		0 -4.5678227669051443 -4.5678227669051443
		0 4.5678227669051443 -4.5678227669051443
		0 4.5678227669051443 4.5678227669051443
		18.271291067620577 4.5678227669051443 4.5678227669051443
		18.271291067620577 4.5678227669051443 -4.5678227669051443
		0 4.5678227669051443 -4.5678227669051443
		18.271291067620577 4.5678227669051443 -4.5678227669051443
		18.271291067620577 -4.5678227669051443 -4.5678227669051443
		18.271291067620577 -4.5678227669051443 4.5678227669051443
		18.271291067620577 4.5678227669051443 4.5678227669051443
		0 4.5678227669051443 4.5678227669051443
		0 -4.5678227669051443 4.5678227669051443
		;
createNode transform -n "pCube10" -p "upperarm_l";
	rename -uid "C915AC43-4DD9-EFD6-31C0-909DF5C8FBA2";
createNode mesh -n "pCubeShape10" -p "pCube10";
	rename -uid "3E703C03-4687-CEED-46BE-F7B0DB3D2113";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.3322676e-15 -1.1785873 
		-3.5527137e-15 -2.6645353e-15 -1.1785873 -3.3306691e-15 -1.3322676e-15 1.1785873 
		-3.9412917e-15 -2.6645353e-15 1.1785873 -3.7747583e-15 -1.3322676e-15 1.1785873 -4.1078252e-15 
		-2.6645353e-15 1.1785873 -3.9968029e-15 -1.3322676e-15 -1.1785873 -3.7747583e-15 
		-2.6645353e-15 -1.1785873 -3.5527137e-15;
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
createNode joint -n "forearm_l_fk_ctrl_offset" -p "upperarm_l";
	rename -uid "4AA81573-42E9-F5B0-CFF0-179E803BB72E";
	setAttr ".t" -type "double3" 22.797626087634626 -6.0922897660020681e-06 -1.6452061935012807e-11 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 1.7497327303665938e-06 -3.0545350655088321 5.9326734872839011e-24 ;
	setAttr ".ds" 2;
createNode joint -n "forearm_l_fk_ctrl_dst" -p "forearm_l_fk_ctrl_offset";
	rename -uid "9FD29A9D-4F84-A67E-CE19-4CB06E1A90A4";
	setAttr ".t" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "forearm_l_fk_ctrl" -p "forearm_l_fk_ctrl_dst";
	rename -uid "F137C444-4D85-E07F-BCBA-228228B6ED19";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".r" -type "double3" 0 -63.481973691209973 0 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "forearm_l_fk_ctrlShape" -p "forearm_l_fk_ctrl";
	rename -uid "9F410311-40AC-10B0-D029-39930CCC4018";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		4.0570416065800654e-15 0 -9.1356455338102904
		2.8687616315687298e-15 6.4598769074738538 -6.4598769074738538
		2.4842215087529565e-31 9.1356455338102904 -5.593969530562793e-16
		-2.8687616315687294e-15 6.4598769074738538 6.4598769074738529
		-4.0570416065800654e-15 1.1187939061125586e-15 9.1356455338102904
		-2.8687616315687302e-15 -6.4598769074738529 6.4598769074738547
		-7.4526645262588681e-31 -9.1356455338102904 1.6781908591688376e-15
		2.868761631568729e-15 -6.4598769074738547 -6.459876907473852
		4.0570416065800654e-15 0 -9.1356455338102904
		;
createNode transform -n "pCube9" -p "clavicle_l";
	rename -uid "A4FCF0F9-47D0-ADB0-D2E5-009C8A848D2A";
createNode mesh -n "pCubeShape9" -p "pCube9";
	rename -uid "2889AB74-4D8A-59D4-6BED-5FB36EDB8700";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  2.220446e-16 -1.5543122e-14 
		-1.4377388e-14 0 -1.5543122e-14 -1.4321877e-14 2.220446e-16 -1.2878587e-14 -1.4543922e-14 
		0 -1.2878587e-14 -1.448841e-14 2.220446e-16 -1.2878587e-14 6.4392935e-15 0 -1.2878587e-14 
		6.4948047e-15 2.220446e-16 -1.5543122e-14 6.605827e-15 0 -1.5543122e-14 6.6613381e-15;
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
createNode joint -n "upperarm_l_fk_ctrl_offset" -p "clavicle_l";
	rename -uid "23CB0A0C-4B5A-552D-AFE2-D881AE0C1013";
	setAttr ".t" -type "double3" 6.3975726681448908 5.6843418860808015e-14 4.1439074394133968e-14 ;
	setAttr ".s" -type "double3" 1 1 0.99999999999999956 ;
	setAttr ".jo" -type "double3" 0.0010687366966717054 -4.803264476463311 0.0043035429590311319 ;
	setAttr ".ds" 2;
createNode joint -n "upperarm_l_fk_ctrl_dst" -p "upperarm_l_fk_ctrl_offset";
	rename -uid "43F85AA9-4C49-5E54-CF07-7EA6ABC89389";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 -2.8421709430404007e-14 1.1102230246251565e-16 ;
	setAttr ".ds" 2;
createNode transform -n "upperarm_l_fk_ctrl" -p "upperarm_l_fk_ctrl_dst";
	rename -uid "E3580C28-469A-41A2-22A6-2D82364FB74A";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".r" -type "double3" -28.931745506550964 13.069945660876652 24.833314364457042 ;
	setAttr ".rp" -type "double3" 0 0 -1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" 0 0 -1.1102230246251565e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "upperarm_l_fk_ctrlShape" -p "upperarm_l_fk_ctrl";
	rename -uid "3EE81C4C-4C63-C88B-61EF-8DAC43F4E19C";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		4.0496719022860785e-15 0 -9.1190504350541755
		2.8635504636871119e-15 6.4481424006089441 -6.4481424006089441
		2.4797088663658096e-31 9.1190504350541755 -5.5838079632761875e-16
		-2.8635504636871115e-15 6.4481424006089441 6.4481424006089432
		-4.0496719022860785e-15 1.1167615926552375e-15 9.1190504350541755
		-2.8635504636871123e-15 -6.4481424006089432 6.4481424006089449
		-7.4391265990974283e-31 -9.1190504350541755 1.6751423889828562e-15
		2.8635504636871111e-15 -6.4481424006089449 -6.4481424006089423
		4.0496719022860785e-15 0 -9.1190504350541755
		;
createNode joint -n "upperarm_l_ik_ctrl_offset" -p "clavicle_l";
	rename -uid "5CE6D86B-49F5-FF2D-7C33-D3AAF5B8CB1B";
	setAttr ".t" -type "double3" 6.3975726681448908 5.6843418860808015e-14 4.1439074394133968e-14 ;
	setAttr ".s" -type "double3" 1 1 0.99999999999999956 ;
	setAttr ".jo" -type "double3" 0.0010687366966717054 -4.803264476463311 0.0043035429590311319 ;
	setAttr ".ds" 2;
createNode joint -n "upperarm_l_ik_ctrl_dst" -p "upperarm_l_ik_ctrl_offset";
	rename -uid "C47C126F-49A8-BB92-C32A-7FA37685B2B1";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 -2.8421709430404007e-14 1.1102230246251565e-16 ;
	setAttr ".ds" 2;
createNode transform -n "upperarm_l_ik_ctrl" -p "upperarm_l_ik_ctrl_dst";
	rename -uid "51A549E1-4B9B-7C91-0316-659BC80D6D39";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 -2.8421709430404007e-14 2.2204460492503131e-16 ;
	setAttr ".rp" -type "double3" 0 0 -1.1102230246251565e-16 ;
	setAttr ".sp" -type "double3" 0 0 -1.1102230246251565e-16 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode nurbsCurve -n "upperarm_l_ik_ctrlShape" -p "upperarm_l_ik_ctrl";
	rename -uid "51EA2C81-44D1-B401-084E-21B84BE8E3FE";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -4.5595252175270877 -4.5595252175270877
		18.238100870108351 -4.5595252175270877 -4.5595252175270877
		18.238100870108351 -4.5595252175270877 4.5595252175270877
		0 -4.5595252175270877 4.5595252175270877
		0 -4.5595252175270877 -4.5595252175270877
		0 4.5595252175270877 -4.5595252175270877
		0 4.5595252175270877 4.5595252175270877
		18.238100870108351 4.5595252175270877 4.5595252175270877
		18.238100870108351 4.5595252175270877 -4.5595252175270877
		0 4.5595252175270877 -4.5595252175270877
		18.238100870108351 4.5595252175270877 -4.5595252175270877
		18.238100870108351 -4.5595252175270877 -4.5595252175270877
		18.238100870108351 -4.5595252175270877 4.5595252175270877
		18.238100870108351 4.5595252175270877 4.5595252175270877
		0 4.5595252175270877 4.5595252175270877
		0 -4.5595252175270877 4.5595252175270877
		;
createNode joint -n "arm_l_eff_ik_ctrl_offset" -p "clavicle_l";
	rename -uid "8D3764CF-462E-E5A8-1700-A0A7CB38B57A";
	setAttr ".t" -type "double3" 51.739799739745685 0.0033768961208693327 5.031399119944286 ;
	setAttr ".r" -type "double3" -0.00018238136164284768 0.00013276584501432722 0.0041816511156722727 ;
	setAttr ".s" -type "double3" 1 0.99999999999999822 1.0000000000000207 ;
	setAttr ".jo" -type "double3" 0.00043194965905441694 -5.9281805602903885 -0.00062912886664029713 ;
	setAttr ".ds" 2;
createNode joint -n "arm_l_eff_ik_ctrl_dst" -p "arm_l_eff_ik_ctrl_offset";
	rename -uid "39E22137-49B0-B1F6-F30C-579B079B8D8F";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 -2.8421709430404007e-14 -8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "arm_l_eff_ik_ctrl" -p "arm_l_eff_ik_ctrl_dst";
	rename -uid "EB397BFB-405F-46AD-ADA2-F7973B4F74B4";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -25.269944867188414 -30.289193597197642 30.121391811281452 ;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".stretch" 1;
	setAttr -av -k on ".fk";
createNode joint -n "hand_l_ik_ctrl_offset" -p "arm_l_eff_ik_ctrl";
	rename -uid "9D55CCEE-4DCA-D27B-5A39-E38DFCF9D677";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 -2.8421709430404007e-14 -1.4432899320127035e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 1 ;
	setAttr ".jo" -type "double3" 0.00018239105088420655 -0.00013275253348647142 -0.0041816515382765975 ;
	setAttr ".ds" 2;
createNode joint -n "hand_l_ik_ctrl_dst" -p "hand_l_ik_ctrl_offset";
	rename -uid "A39E826D-4024-143E-0BF9-77AB06AC2E31";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "hand_l_ik_ctrl" -p "hand_l_ik_ctrl_dst";
	rename -uid "09982A3F-449C-CF88-B216-9D89F56C3C3F";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".r" -type "double3" -231.96798865757745 -26.493501747313314 179.40505008697707 ;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "hand_l_ik_ctrlShape" -p "hand_l_ik_ctrl";
	rename -uid "1B67AC2A-4F61-7971-4826-2393824433C9";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 23 0 no 3
		24 -1.2405758504946296 0 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31 36 37 39
		 40 43 45.149999999999999 47.299999999999997
		24
		0.016866265249102654 -1.2249055539014882e-05 -4.2347969142334749
		4.2665525388594974 0.00029230677989389403 -5.9945336258043449
		9.4781308696507871 0.00067545978491626165 -5.1170014529987249
		14.250902174439494 0.0010176618003153984 -7.0433785600336654
		14.852217484415805 0.0010657292044624462 -5.7298216726572804
		10.580772278668853 0.00076021020082297109 -3.7737776269017593
		11.203896524481696 0.00080900963803584396 -2.7302865211406981
		17.424504976542927 0.0012599884820511493 -3.6801233632310768
		17.719198935001945 0.0012873045879095136 -1.8554296136573574
		11.498590482940717 0.00083632574389420802 -0.90559277156697704
		11.792135310442104 0.00086182055029236182 0.37328036403374759
		18.088373851272227 0.0013218698883921804 0.53892127232195774
		18.04606551046065 0.0013248528503071763 2.4460781378536689
		11.74982696963054 0.00086480351220735848 2.2804372295654565
		11.308605163332542 0.00083679324914225268 3.5972713008908799
		17.285823481988121 0.0012793925683357024 5.5954403003723918
		16.714107466779371 0.0012430900178523182 7.2992011826262946
		10.739122732468703 0.00080097563148672207 5.4021638598671702
		7.365740244337287 0.00055484245859931602 5.4236468179500728
		7.2812786634586555 0.00055200744669620051 6.4695578753633436
		10.532431212528277 0.00079777383549274855 9.135344205605362
		9.1069521072542514 0.00069894027446503414 10.769891614025093
		4.7551420043656698 0.0003699786270981678 7.2039539282009217
		-0.16861718398839326 4.7156365181102175e-06 5.3475002427931679
		;
createNode nurbsCurve -n "arm_l_eff_ik_ctrlShape" -p "arm_l_eff_ik_ctrl";
	rename -uid "A8C4F57F-495C-6BD4-2D7F-0180205AF4DC";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
		0 0 9.1356455338102887
		0 -1.1419556917262861 4.5678227669051443
		0 1.1419556917262861 4.5678227669051443
		0 0.2283911383452569 8.6788632571197741
		0 0 9.1356455338102887
		0 0 9.1356455338102887
		0 0 9.1356455338102887
		-1.1419556917262861 0 4.5678227669051443
		1.1419556917262861 0 4.5678227669051443
		0 0 9.1356455338102887
		0 0 0.91356455338103171
		0 0 0
		0 0 -0.9135645533810256
		0 0 -9.1356455338102887
		0 -1.1419556917262861 -4.5678227669051443
		0 1.1419556917262861 -4.5678227669051443
		0 0.2283911383452569 -8.6788632571197759
		0 0 -9.1356455338102887
		0 0 -9.1356455338102887
		0 0 -9.1356455338102887
		-1.1419556917262861 0 -4.5678227669051443
		1.1419556917262861 0 -4.5678227669051443
		0 0 -9.1356455338102887
		0 0 -0.9135645533810266
		0 0 0
		0.91356455338102394 0 0
		9.1356455338102887 0 0
		4.5678227669051443 -1.1419556917262861 0
		4.5678227669051443 1.1419556917262861 0
		9.1356455338102887 0 0
		9.1356455338102887 0 0
		9.1356455338102887 0 0
		4.5678227669051443 0 1.1419556917262861
		4.5678227669051443 0 -1.1419556917262861
		9.1356455338102887 0 0
		0.91356455338103171 0 0
		0 0 0
		-0.9135645533810256 0 0
		-9.1356455338102887 0 0
		-4.5678227669051443 -1.1419556917262861 0
		-4.5678227669051443 1.1419556917262861 0
		-9.1356455338102887 0 0
		-9.1356455338102887 0 0
		-9.1356455338102887 0 0
		-4.5678227669051443 0 1.1419556917262861
		-4.5678227669051443 0 -1.1419556917262861
		-9.1356455338102887 0 0
		-0.9135645533810266 0 0
		0 0 0
		0 -0.91356455338102394 0
		0 -9.1356455338102887 0
		-1.1419556917262861 -4.5678227669051443 0
		1.1419556917262861 -4.5678227669051443 0
		0 -9.1356455338102887 0
		0 -9.1356455338102887 0
		0 -9.1356455338102887 0
		0 -4.5678227669051443 1.1419556917262861
		0 -4.5678227669051443 -1.1419556917262861
		0 -9.1356455338102887 0
		0 -0.91356455338103171 0
		0 0 0
		0 0.9135645533810256 0
		0 9.1356455338102887 0
		-1.1419556917262861 4.5678227669051443 0
		1.1419556917262861 4.5678227669051443 0
		0 9.1356455338102887 0
		0 9.1356455338102887 0
		0 9.1356455338102887 0
		0 4.5678227669051443 1.1419556917262861
		0 4.5678227669051443 -1.1419556917262861
		0 9.1356455338102887 0
		;
createNode joint -n "arm_l_pv_ik_ctrl_offset" -p "clavicle_l";
	rename -uid "A3CC3650-4CF2-B94B-64F0-EDA7AB3A5858";
	setAttr ".t" -type "double3" 34.148322558772335 0.0027008529631586953 -43.449390011469148 ;
	setAttr ".r" -type "double3" -4.6590156466750688e-18 -1.232464938893869e-13 -4.6296550896975784e-18 ;
	setAttr ".s" -type "double3" 1.0000000000000002 0.99999999999999822 1.0000000000000207 ;
	setAttr ".jo" -type "double3" -0.00018464209709778223 -5.9280478101256158 0.0035750053695327456 ;
	setAttr ".ds" 2;
createNode joint -n "arm_l_pv_ik_ctrl_dst" -p "arm_l_pv_ik_ctrl_offset";
	rename -uid "89E1EC52-40DC-973F-9DB4-15B578939CD4";
	setAttr ".t" -type "double3" 0 -2.8421709430404007e-14 0 ;
	setAttr ".ds" 2;
createNode transform -n "arm_l_pv_ik_ctrl" -p "arm_l_pv_ik_ctrl_dst";
	rename -uid "C1FB4726-4D87-814E-9B0E-5883678924ED";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 15.685256759962812 -33.994017812630958 7.6413210486018501 ;
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr -k on ".lock";
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "arm_l_pv_ik_ctrlShape" -p "arm_l_pv_ik_ctrl";
	rename -uid "F2E16318-4DBD-429F-C725-5A84B6E8C8C1";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 21 0 no 3
		22 0 2.2360679774997898 4.4721359549995796 6.7082039324993694 8.9442719099991592
		 11.180339887498949 13.416407864998739 15.652475842498529 17.888543819998318 20.888543819998318
		 23.888543819998318 26.124611797498108 28.9530389222443 31.781466046990491 34.017534024490281
		 37.017534024490281 40.017534024490281 42.253602001990075 45.082029126736266 47.910456251482458
		 50.73888337622865 52.73888337622865
		22
		0 4.5678227669051443 -9.1356455338102887
		-3.0452151779367629 3.0452151779367629 -9.1356455338102887
		-4.5678227669051443 0 -9.1356455338102887
		-3.0452151779367629 -3.0452151779367629 -9.1356455338102887
		0 -4.5678227669051443 -9.1356455338102887
		3.0452151779367629 -3.0452151779367629 -9.1356455338102887
		4.5678227669051443 0 -9.1356455338102887
		3.0452151779367629 3.0452151779367629 -9.1356455338102887
		0 4.5678227669051443 -9.1356455338102887
		0 0 2.0285208032900323e-15
		0 -4.5678227669051443 -9.1356455338102887
		-3.0452151779367629 -3.0452151779367629 -9.1356455338102887
		0 0 2.0285208032900323e-15
		3.0452151779367629 3.0452151779367629 -9.1356455338102887
		4.5678227669051443 0 -9.1356455338102887
		0 0 2.0285208032900323e-15
		-4.5678227669051443 0 -9.1356455338102887
		-3.0452151779367629 3.0452151779367629 -9.1356455338102887
		0 0 2.0285208032900323e-15
		3.0452151779367629 -3.0452151779367629 -9.1356455338102887
		0 0 2.0285208032900323e-15
		0 0 9.1356455338102887
		;
createNode transform -n "pCube5" -p "spine_04";
	rename -uid "31EA548A-4CD7-864A-184F-2886D19EE191";
createNode mesh -n "pCubeShape5" -p "pCube5";
	rename -uid "8D7DAB81-4FF5-19EB-2A4C-4789DF6B9F43";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.8327574 -4.2648497 3.3848717 
		4.1053295 -4.2648497 3.3848717 -1.8327574 4.2648497 3.3848717 4.1053295 4.2648497 
		3.3848717 -1.8327574 4.2648497 -3.3848717 4.1053295 4.2648497 -3.3848717 -1.8327574 
		-4.2648497 -3.3848717 4.1053295 -4.2648497 -3.3848717;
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
createNode joint -n "clavicle_l_ctrl_offset" -p "spine_04";
	rename -uid "557C8EEE-42FA-E952-C095-55A9B53D1EB6";
	setAttr ".t" -type "double3" 13.537999999999968 -1.2690000000000006 0.8690000000000353 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000011 0.99999999999997879 ;
	setAttr ".jo" -type "double3" 19.303502947629504 5.5981263733395039 -88.046824926964774 ;
	setAttr ".ds" 2;
createNode joint -n "clavicle_l_ctrl_dst" -p "clavicle_l_ctrl_offset";
	rename -uid "3EF3F92A-4EDF-3A06-1B46-8D91A6ADFD50";
	setAttr ".t" -type "double3" 1.1102230246251565e-15 0 -1.1504686092678185e-14 ;
	setAttr ".ds" 2;
createNode transform -n "clavicle_l_ctrl" -p "clavicle_l_ctrl_dst";
	rename -uid "A6B476E7-46F2-6305-7B38-63A92AD3F891";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "clavicle_l_ctrlShape" -p "clavicle_l_ctrl";
	rename -uid "A3E0ED7F-4DA8-3140-94E2-E1942A45740D";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -2.5590290672579563 -2.5590290672579563
		10.236116269031825 -2.5590290672579563 -2.5590290672579563
		10.236116269031825 -2.5590290672579563 2.5590290672579563
		0 -2.5590290672579563 2.5590290672579563
		0 -2.5590290672579563 -2.5590290672579563
		0 2.5590290672579563 -2.5590290672579563
		0 2.5590290672579563 2.5590290672579563
		10.236116269031825 2.5590290672579563 2.5590290672579563
		10.236116269031825 2.5590290672579563 -2.5590290672579563
		0 2.5590290672579563 -2.5590290672579563
		10.236116269031825 2.5590290672579563 -2.5590290672579563
		10.236116269031825 -2.5590290672579563 -2.5590290672579563
		10.236116269031825 -2.5590290672579563 2.5590290672579563
		10.236116269031825 2.5590290672579563 2.5590290672579563
		0 2.5590290672579563 2.5590290672579563
		0 -2.5590290672579563 2.5590290672579563
		;
createNode joint -n "clavicle_l_ctrl_dummy" -p "spine_04";
	rename -uid "2664EBD5-4C91-1248-456A-DFB50117F1D1";
	setAttr ".t" -type "double3" 13.537999999999968 -1.2690000000000006 0.8690000000000353 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" 19.303502947629504 5.5981263733395004 -88.046824926964774 ;
createNode joint -n "clavicle_l_ctrl_parent_dummy" -p "clavicle_l_ctrl_dummy";
	rename -uid "176188F6-4E1A-B804-1468-BDA8F445805C";
	setAttr ".t" -type "double3" -1.6366539948777046 -13.070335667636172 3.4829090192492402 ;
	setAttr ".r" -type "double3" 0 19.208000000000016 90 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".jo" -type "double3" -0.0001846420970914165 -5.9280478101254879 0.0035750053695315582 ;
createNode joint -n "clavicle_l_end_ctrl_offset" -p "clavicle_l_ctrl_parent_dummy";
	rename -uid "EDEBBFCD-4DF1-3F2F-385D-1CAA4E81CBB9";
	setAttr ".t" -type "double3" 13.755006812134965 -7.6323608570177255 0.24491451622701987 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1.0000000000000013 0.99999999999997868 ;
	setAttr ".jo" -type "double3" 19.303502947629507 5.5981263733395084 -88.046824926964774 ;
	setAttr ".ds" 2;
createNode joint -n "clavicle_l_end_ctrl_dst" -p "clavicle_l_end_ctrl_offset";
	rename -uid "0EB48AEC-4725-9CD1-48FF-42BBFC7E52FE";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 0 -1.3489209749195652e-14 ;
	setAttr ".ds" 2;
createNode transform -n "clavicle_l_end_ctrl" -p "clavicle_l_end_ctrl_dst";
	rename -uid "AEAC74B2-4B6C-A42D-3BCA-F48041A55AF6";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "twist" -ln "twist" -at "double";
	setAttr ".t" -type "double3" 3.5038152551469612 5.9039314146514918 -1.0602629885170245e-14 ;
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -2.8421709430404007e-14 2.6367796834847468e-16 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -2.8421709430404007e-14 2.6367796834847468e-16 ;
	setAttr -k on ".twist";
createNode nurbsCurve -n "clavicle_l_end_ctrlShape" -p "clavicle_l_end_ctrl";
	rename -uid "099DCBD8-4D3D-3674-B995-6AB81B3B147A";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-2.3083880553132929e-15 -5.1180581345159126 -5.1180581345159117
		5.1180581345159091 -5.1180581345159117 -5.1180581345159117
		5.1180581345159091 -5.11805813451591 5.1180581345159135
		-2.1663334057555489e-15 -5.1180581345159109 5.1180581345159135
		-2.3083880553132929e-15 -5.1180581345159126 -5.1180581345159117
		-2.3794153800921638e-15 5.1180581345159109 -5.1180581345159117
		-2.2373607305344197e-15 5.1180581345159126 5.1180581345159135
		5.1180581345159091 5.1180581345159135 5.1180581345159135
		5.1180581345159091 5.1180581345159117 -5.1180581345159117
		-2.3794153800921638e-15 5.1180581345159109 -5.1180581345159117
		5.1180581345159091 5.1180581345159117 -5.1180581345159117
		5.1180581345159091 -5.1180581345159117 -5.1180581345159117
		5.1180581345159091 -5.11805813451591 5.1180581345159135
		5.1180581345159091 5.1180581345159135 5.1180581345159135
		-2.2373607305344197e-15 5.1180581345159126 5.1180581345159135
		-2.1663334057555489e-15 -5.1180581345159109 5.1180581345159135
		;
createNode transform -n "pCube4" -p "spine_03";
	rename -uid "632C1D4E-4276-3B39-0A1E-40BC6BC2ED00";
createNode mesh -n "pCubeShape4" -p "pCube4";
	rename -uid "28F6E09A-4E9C-46FB-4973-359EE7ACCB08";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2253845 -2.6617222 3.6158588 
		0.80407995 -2.6617222 3.6158588 -1.2253845 2.6617222 3.6158588 0.80407995 2.6617222 
		3.6158588 -1.2253845 2.6617222 -3.6158588 0.80407995 2.6617222 -3.6158588 -1.2253845 
		-2.6617222 -3.6158588 0.80407995 -2.6617222 -3.6158588;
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
createNode transform -n "pCube3" -p "spine_02";
	rename -uid "65B97DBE-4768-C9DD-E988-FBB405556E1A";
createNode mesh -n "pCubeShape3" -p "pCube3";
	rename -uid "EEBDA668-4341-69E6-523F-BEA5C704B949";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.1228127 -1.5611032 3.0341122 
		2.2250795 -1.5611032 3.0341122 -1.1228127 1.5611032 3.0341122 2.2250795 1.5611032 
		3.0341122 -1.1228127 1.5611032 -3.0341122 2.2250795 1.5611032 -3.0341122 -1.1228127 
		-1.5611032 -3.0341122 2.2250795 -1.5611032 -3.0341122;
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
createNode transform -n "pCube2" -p "spine_01";
	rename -uid "E04C2A8A-4E41-BE9C-55F2-35BA8157DE66";
createNode mesh -n "pCubeShape2" -p "pCube2";
	rename -uid "ED6905F1-4121-142A-0CB2-F0A50C5C3CEE";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.7053592 -3.0148518 2.6246133 
		2.2794847 -3.0148518 2.6246133 1.7053592 3.0148518 2.6246133 2.2794847 3.0148518 
		2.6246133 1.7053592 3.0148518 -2.6246133 2.2794847 3.0148518 -2.6246133 1.7053592 
		-3.0148518 -2.6246133 2.2794847 -3.0148518 -2.6246133;
	setAttr -s 8 ".vt[0:7]"  -0.5 -0.5 0.5 0.5 -0.5 0.5 -0.5 0.5 0.5 0.5 0.5 0.5
		 -0.5 0.5 -0.5 0.5 0.5 -0.5 -0.5 -0.5 -0.5 0.5 -0.5 -0.5;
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
createNode joint -n "lowerbody" -p "pelvis";
	rename -uid "CD494F47-4120-A926-8B22-E2836901B3E0";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 94.220325459522059 1.5460460900255031 1;
createNode joint -n "thigh_l" -p "lowerbody";
	rename -uid "1114505E-4598-5732-3ECF-1285D3BB6C6D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 2.3491657213795114e-05 -2.9411620027780541 -90.654913453094636 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "calf_l" -p "thigh_l";
	rename -uid "FF5D2419-44A3-E94A-30D4-1896682CD50F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119534 -4.441649733415125e-32 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "foot_l" -p "calf_l";
	rename -uid "3EB3E83D-4836-F812-CB3C-529369FF05AE";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr -k on ".ro";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763822 0 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "ball_l" -p "foot_l";
	rename -uid "940AAE37-4D0B-DAA0-679F-C794EFE9C4F2";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077676 0 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "toe_l" -p "ball_l";
	rename -uid "F0D9BD43-4D68-164C-1AC5-8A9DBBEADD41";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 11.789769565427262 -7.1054273576010019e-15 -8.4376949871511897e-15 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.6953640903614824e-10 1.9133024255678716e-14 6.0706003247915684e-15 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "pCube42" -p "toe_l";
	rename -uid "FB6735D2-40B8-F309-9B8A-EBB926DCBCE5";
createNode mesh -n "pCubeShape42" -p "pCube42";
	rename -uid "B6DC88D9-4647-A48D-CB41-8EA6A612F586";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2521824 -0.86169487 1.5156096 
		-1.2521824 -0.86169487 1.5156096 -1.2521824 0.86169487 1.5156096 -1.2521824 0.86169487 
		1.5156096 -1.2521824 0.86169487 -0.46058485 -1.2521824 0.86169487 -0.46058485 -1.2521824 
		-0.86169487 -0.46058485 -1.2521824 -0.86169487 -0.46058485;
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
createNode transform -n "pCube41" -p "ball_l";
	rename -uid "18B244EF-4D7D-D6D2-8BEB-C0B02344EA69";
createNode mesh -n "pCubeShape41" -p "pCube41";
	rename -uid "B4AC4D66-4EDF-B098-D1B6-04B6EB3A9A60";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2558275 -1.3645524 2.9634862 
		5.1991301 -1.3645524 2.9634862 -1.2558275 1.3645524 2.9634862 5.1991301 1.3645524 
		2.9634862 -1.2558275 1.3645524 -0.48491314 5.1991301 1.3645524 -0.48491314 -1.2558275 
		-1.3645524 -0.48491314 5.1991301 -1.3645524 -0.48491314;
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
createNode joint -n "heel_l" -p "foot_l";
	rename -uid "88BE10BD-47C1-5AA5-9010-4B9FCCA8B67F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 0.14691662081909129 0.10977909325660207 -11.610463904351535 ;
	setAttr ".s" -type "double3" 0.99999999999998712 1.0000000000000013 1.0000000000000093 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -40.21540297712172 -0.00040035465413914905 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "pCube43" -p "heel_l";
	rename -uid "884C413F-4638-389C-A2F7-B1AC1759F400";
createNode mesh -n "pCubeShape43" -p "pCube43";
	rename -uid "5C2C1F22-426C-F194-564C-42B810EDA6D3";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -4.0120025 -1.9169624 -9.2148511e-15 
		-4.0120025 -1.9169624 -1.0214052e-14 -4.0120025 1.9169624 -9.4368957e-15 -4.0120025 
		1.9169624 -1.0436096e-14 -4.0120025 1.9169624 -1.831868e-14 -4.0120025 1.9169624 
		-1.9317881e-14 -4.0120025 -1.9169624 -1.8096635e-14 -4.0120025 -1.9169624 -1.9095836e-14;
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
createNode transform -n "pCube40" -p "foot_l";
	rename -uid "D33120B2-417F-4706-E9CF-41A404E893FD";
createNode mesh -n "pCubeShape40" -p "pCube40";
	rename -uid "91C6EC02-41DB-4B7E-7844-AC9EFEA96EDA";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  0.41652912 -1.9885714 2.6249771 
		4.9629555 -1.9885714 2.6249771 0.41652912 1.9885714 2.6249771 4.9629555 1.9885714 
		2.6249771 0.41652912 1.9885714 -2.6249771 4.9629555 1.9885714 -2.6249771 0.41652912 
		-1.9885714 -2.6249771 4.9629555 -1.9885714 -2.6249771;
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
createNode joint -n "ball_l_fk_ctrl_offset" -p "foot_l";
	rename -uid "8118DEDF-482C-453B-3528-398F1B73D1EB";
	setAttr ".t" -type "double3" 13.879675278090922 2.6645352591003757e-15 -2.4868995751603507e-14 ;
	setAttr ".s" -type "double3" 1 1.0000000000000002 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077684 0 ;
	setAttr ".ds" 2;
createNode joint -n "ball_l_fk_ctrl_dst" -p "ball_l_fk_ctrl_offset";
	rename -uid "621F49E8-4358-AAA1-E320-2CBF37BEC395";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 -2.6645352591003757e-15 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "ball_l_fk_ctrl" -p "ball_l_fk_ctrl_dst";
	rename -uid "027E5830-422D-C2AD-BEE2-50B9CDC65D8B";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -7.1054273576010019e-15 -1.0658141036401503e-14 ;
	setAttr ".r" -type "double3" -1.1721995296418739e-16 0 1.4203761488082394e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".rp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 0 8.8817841970012523e-16 0 ;
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "ball_l_fk_ctrlShape" -p "ball_l_fk_ctrl";
	rename -uid "06AE6764-45D3-E50D-A28A-BE82410CBC42";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		3.6540091198196906e-15 0 -8.2280970552141763
		2.5837746271419914e-15 5.8181432240030073 -5.8181432240030073
		2.2374352863212108e-31 8.2280970552141763 -5.0382563608709021e-16
		-2.583774627141991e-15 5.8181432240030073 5.8181432240030064
		-3.6540091198196906e-15 1.0076512721741804e-15 8.2280970552141763
		-2.5837746271419918e-15 -5.8181432240030064 5.8181432240030082
		-6.712305858963632e-31 -8.2280970552141763 1.5114769082612705e-15
		2.5837746271419906e-15 -5.8181432240030082 -5.8181432240030055
		3.6540091198196906e-15 0 -8.2280970552141763
		;
createNode transform -n "pCube38" -p "calf_l";
	rename -uid "0B8E47FE-4416-66C2-764D-D69AD34F88D6";
createNode mesh -n "pCubeShape38" -p "pCube38";
	rename -uid "F2764B4A-435B-8188-952D-F58B54CF62A5";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.9638976 -2.650861 2.694814 
		28.710411 -2.650861 2.694814 1.9638976 2.650861 2.694814 28.710411 2.650861 2.694814 
		1.9638976 2.650861 -2.694814 28.710411 2.650861 -2.694814 1.9638976 -2.650861 -2.694814 
		28.710411 -2.650861 -2.694814;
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
createNode joint -n "foot_l_fk_ctrl_offset" -p "calf_l";
	rename -uid "A0AFA22F-4F96-25E0-E884-BCA0FD97ABD7";
	setAttr ".t" -type "double3" 41.140485276070869 -3.3750779948604759e-14 1.461053500406706e-13 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0 -53.239972567763822 0 ;
	setAttr ".ds" 2;
createNode joint -n "foot_l_fk_ctrl_dst" -p "foot_l_fk_ctrl_offset";
	rename -uid "5E3A479A-4B57-0038-0CD4-1CB3D3A244D0";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode transform -n "foot_l_fk_ctrl" -p "foot_l_fk_ctrl_dst";
	rename -uid "404F88B2-4AC1-174F-24B5-8C9F4E3B3563";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 -7.1054273576010019e-15 0 ;
	setAttr ".rp" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "foot_l_fk_ctrlShape" -p "foot_l_fk_ctrl";
	rename -uid "6FAE5DA6-478F-E12D-DED1-C6B83E382AC4";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		7.3080182396393812e-15 0 -16.456194110428353
		5.1675492542839828e-15 11.636286448006015 -11.636286448006015
		4.4748705726424217e-31 16.456194110428353 -1.0076512721741804e-15
		-5.167549254283982e-15 11.636286448006015 11.636286448006013
		-7.3080182396393812e-15 2.0153025443483608e-15 16.456194110428353
		-5.1675492542839836e-15 -11.636286448006013 11.636286448006016
		-1.3424611717927264e-30 -16.456194110428353 3.022953816522541e-15
		5.1675492542839812e-15 -11.636286448006016 -11.636286448006011
		7.3080182396393812e-15 0 -16.456194110428353
		;
createNode joint -n "calf_l_ik_ctrl_offset" -p "calf_l";
	rename -uid "0B8D5210-409B-244C-C5DB-68BB4932A755";
	setAttr ".t" -type "double3" -2.8421709430404007e-14 0 1.1102230246251565e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999989 ;
	setAttr ".ds" 2;
createNode joint -n "calf_l_ik_ctrl_dst" -p "calf_l_ik_ctrl_offset";
	rename -uid "3111D123-44EA-901F-4AB4-38B128825D6A";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "calf_l_ik_ctrl" -p "calf_l_ik_ctrl_dst";
	rename -uid "4F38D8C5-44F0-D54A-170C-F1A6EEF7A246";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 8.8817841970012523e-16 -4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 8.8817841970012523e-16 -4.4408920985006262e-16 ;
	setAttr -k on ".stretchLow";
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "calf_l_ik_ctrlShape" -p "calf_l_ik_ctrl";
	rename -uid "63CBF8CA-4F61-7077-5C96-C49ADD80679A";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -8.2280970552141817 -8.2280970552141817
		32.912388220856727 -8.2280970552141817 -8.2280970552141817
		32.912388220856727 -8.2280970552141817 8.2280970552141817
		0 -8.2280970552141817 8.2280970552141817
		0 -8.2280970552141817 -8.2280970552141817
		0 8.2280970552141817 -8.2280970552141817
		0 8.2280970552141817 8.2280970552141817
		32.912388220856727 8.2280970552141817 8.2280970552141817
		32.912388220856727 8.2280970552141817 -8.2280970552141817
		0 8.2280970552141817 -8.2280970552141817
		32.912388220856727 8.2280970552141817 -8.2280970552141817
		32.912388220856727 -8.2280970552141817 -8.2280970552141817
		32.912388220856727 -8.2280970552141817 8.2280970552141817
		32.912388220856727 8.2280970552141817 8.2280970552141817
		0 8.2280970552141817 8.2280970552141817
		0 -8.2280970552141817 8.2280970552141817
		;
createNode transform -n "pCube37" -p "thigh_l";
	rename -uid "C67E87DB-4907-F851-149D-E291C68ACFF8";
createNode mesh -n "pCubeShape37" -p "pCube37";
	rename -uid "BAEC7AEE-4713-7D7E-A342-D98A3FD70568";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.5157282 -2.3795023 4.0388503 
		29.057123 -2.3795023 4.0388503 1.5157282 2.3795023 4.0388503 29.057123 2.3795023 
		4.0388503 1.5157282 2.3795023 -4.0388503 29.057123 2.3795023 -4.0388503 1.5157282 
		-2.3795023 -4.0388503 29.057123 -2.3795023 -4.0388503;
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
createNode joint -n "calf_l_fk_ctrl_offset" -p "thigh_l";
	rename -uid "5FD516CC-4272-828E-E00C-009B55CF901B";
	setAttr ".t" -type "double3" 38.016924972778654 5.0626169922907138e-14 1.5987211554602254e-14 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 6.4072535740119569 0 ;
	setAttr ".ds" 2;
createNode joint -n "calf_l_fk_ctrl_dst" -p "calf_l_fk_ctrl_offset";
	rename -uid "46B7FB81-4305-8538-94A2-C0B6E53F9497";
	setAttr ".t" -type "double3" -4.2632564145606011e-14 8.8817841970012523e-16 -1.9984014443252818e-15 ;
	setAttr ".ds" 2;
createNode transform -n "calf_l_fk_ctrl" -p "calf_l_fk_ctrl_dst";
	rename -uid "25C965EF-44DB-566B-C76E-E08BD47D0A85";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" -2.2204460492503131e-15 -1.7763568394002505e-15 -3.5527136788005009e-15 ;
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -1.7763568394002505e-15 -2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -1.7763568394002505e-15 -2.2204460492503131e-16 ;
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "calf_l_fk_ctrlShape" -p "calf_l_fk_ctrl";
	rename -uid "73BD3EA9-4A2E-6C0C-72AE-AE86446FEE65";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		7.3080182396393812e-15 0 -16.456194110428353
		5.1675492542839828e-15 11.636286448006015 -11.636286448006015
		4.4748705726424217e-31 16.456194110428353 -1.0076512721741804e-15
		-5.167549254283982e-15 11.636286448006015 11.636286448006013
		-7.3080182396393812e-15 2.0153025443483608e-15 16.456194110428353
		-5.1675492542839836e-15 -11.636286448006013 11.636286448006016
		-1.3424611717927264e-30 -16.456194110428353 3.022953816522541e-15
		5.1675492542839812e-15 -11.636286448006016 -11.636286448006011
		7.3080182396393812e-15 0 -16.456194110428353
		;
createNode transform -n "pCube36" -p "lowerbody";
	rename -uid "5896F4DD-470D-6D9A-F80F-EF8E2A2F188E";
createNode mesh -n "pCubeShape36" -p "pCube36";
	rename -uid "F3797C1B-499C-B9BE-DF82-D4A5A1CFDC24";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -3.466357 -5.9381485 3.2871139 
		3.466357 -5.9381485 3.2871139 -3.466357 -2.2875717 3.2871139 3.466357 -2.2875717 
		3.2871139 -3.466357 -2.2875717 -3.2871139 3.466357 -2.2875717 -3.2871139 -3.466357 
		-5.9381485 -3.2871139 3.466357 -5.9381485 -3.2871139;
	setAttr -s 8 ".vt[0:7]"  -0.5 -0.5 0.5 0.5 -0.5 0.5 -0.5 0.5 0.5 0.5 0.5 0.5
		 -0.5 0.5 -0.5 0.5 0.5 -0.5 -0.5 -0.5 -0.5 0.5 -0.5 -0.5;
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
createNode joint -n "thigh_l_fk_ctrl_offset" -p "lowerbody";
	rename -uid "D8507504-4E01-F3C3-4D82-72B271BC7CF7";
	setAttr ".t" -type "double3" 7.3349472623841994 -2.919874232487274 -1.277607189048698 ;
	setAttr ".jo" -type "double3" 2.3491657213397015e-05 -2.9411620027780563 -90.654913453094636 ;
	setAttr ".ds" 2;
createNode joint -n "thigh_l_fk_ctrl_dst" -p "thigh_l_fk_ctrl_offset";
	rename -uid "84B63513-4E21-C0B0-4D10-4FA4822DF381";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "thigh_l_fk_ctrl" -p "thigh_l_fk_ctrl_dst";
	rename -uid "F5392FD6-4991-275B-0075-459712475AF9";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 8.8817841970012523e-16 8.8817841970012523e-16 ;
	setAttr -k on ".fk";
createNode nurbsCurve -n "thigh_l_fk_ctrlShape" -p "thigh_l_fk_ctrl";
	rename -uid "A8768641-4472-BF24-8368-2CB1D31BB055";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		6.7531624688361428e-15 0 -15.206769989111436
		4.7752069761685242e-15 10.752810179244779 -10.752810179244779
		4.1351194007911096e-31 15.206769989111436 -9.3114610962676749e-16
		-4.7752069761685234e-15 10.752810179244779 10.752810179244777
		-6.7531624688361428e-15 1.862292219253535e-15 15.206769989111436
		-4.775206976168525e-15 -10.752810179244777 10.752810179244781
		-1.2405358202373329e-30 -15.206769989111436 2.7934383288803025e-15
		4.7752069761685226e-15 -10.752810179244781 -10.752810179244776
		6.7531624688361428e-15 0 -15.206769989111436
		;
createNode joint -n "thigh_l_ik" -p "lowerbody";
	rename -uid "D20651EE-4FE4-B3C0-DD0E-B3ADFF837609";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 2.349165721379511e-05 -2.9411620027780554 -90.654913453094636 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "calf_l_ik" -p "thigh_l_ik";
	rename -uid "9D483ED6-4648-B85C-5701-558FF24D463D";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 38.016924972778639 4.9737991503207013e-14 1.4210854715202004e-14 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -4.095333571760987e-16 6.4072535740119569 -1.1553713329691946e-16 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "foot_l_ik" -p "calf_l_ik";
	rename -uid "6609A21A-440A-4FB9-14D9-A08E3EB6F7C8";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 41.140485276070876 -3.3750779948604759e-14 1.4721557306529576e-13 ;
	setAttr -k on ".ro";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 5.9806217289512429e-18 -53.239972567763822 1.2047404957387373e-16 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "ball_l_ik" -p "foot_l_ik";
	rename -uid "4FCAC1CF-4749-1AB4-F929-6092F44A197A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.879675278090922 1.7763568394002505e-15 -2.8421709430404007e-14 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.4669043313883878e-17 -40.215127656077676 1.191556895017299e-16 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "thigh_l_ik_ctrl_offset" -p "lowerbody";
	rename -uid "8D6BE802-4B08-C749-99DB-7B93D02FC43C";
	setAttr ".t" -type "double3" 7.3349472623841994 -2.919874232487274 -1.277607189048698 ;
	setAttr ".jo" -type "double3" 2.3491657213397015e-05 -2.9411620027780563 -90.654913453094636 ;
	setAttr ".ds" 2;
createNode joint -n "thigh_l_ik_ctrl_dst" -p "thigh_l_ik_ctrl_offset";
	rename -uid "41C0E129-471A-6615-1B8A-E5AF8C7392BC";
	setAttr ".t" -type "double3" 1.4210854715202004e-14 8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "thigh_l_ik_ctrl" -p "thigh_l_ik_ctrl_dst";
	rename -uid "9880B4E3-4307-891B-F0C7-559B832B0689";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 8.8817841970012523e-16 8.8817841970012523e-16 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 8.8817841970012523e-16 8.8817841970012523e-16 ;
	setAttr -k on ".stretchUp";
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "thigh_l_ik_ctrlShape" -p "thigh_l_ik_ctrl";
	rename -uid "AC1AE79F-44EE-8A6E-33F9-44BA51BFC853";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -7.6033849945557144 -7.6033849945557144
		30.413539978222857 -7.6033849945557144 -7.6033849945557144
		30.413539978222857 -7.6033849945557144 7.6033849945557144
		0 -7.6033849945557144 7.6033849945557144
		0 -7.6033849945557144 -7.6033849945557144
		0 7.6033849945557144 -7.6033849945557144
		0 7.6033849945557144 7.6033849945557144
		30.413539978222857 7.6033849945557144 7.6033849945557144
		30.413539978222857 7.6033849945557144 -7.6033849945557144
		0 7.6033849945557144 -7.6033849945557144
		30.413539978222857 7.6033849945557144 -7.6033849945557144
		30.413539978222857 -7.6033849945557144 -7.6033849945557144
		30.413539978222857 -7.6033849945557144 7.6033849945557144
		30.413539978222857 7.6033849945557144 7.6033849945557144
		0 7.6033849945557144 7.6033849945557144
		0 -7.6033849945557144 7.6033849945557144
		;
createNode joint -n "leg_l_pv_ik_ctrl_offset" -p "lowerbody";
	rename -uid "BFD4143D-4DEF-6A16-E24F-ADBAE7D499D7";
	setAttr ".t" -type "double3" 6.8948052141009564 -41.4216440400075 79.828642938563775 ;
	setAttr ".ds" 2;
createNode joint -n "leg_l_pv_ik_ctrl_dst" -p "leg_l_pv_ik_ctrl_offset";
	rename -uid "D0CA0FFE-4101-5404-E366-42B0DF3CD4D7";
	setAttr ".ds" 2;
createNode transform -n "leg_l_pv_ik_ctrl" -p "leg_l_pv_ik_ctrl_dst";
	rename -uid "9148A938-4F9C-99D9-025C-8FACCA343B85";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".lock";
	setAttr -av -k on ".fk";
createNode nurbsCurve -n "leg_l_pv_ik_ctrlShape" -p "leg_l_pv_ik_ctrl";
	rename -uid "5CCCDE32-49CA-C0D9-750C-558FFC86DA96";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 20 0 no 3
		21 0 2.2360679774997898 4.4721359549995796 6.7082039324993694 8.9442719099991592
		 11.180339887498949 13.416407864998739 15.652475842498529 17.888543819998318 20.888543819998318
		 23.888543819998318 26.124611797498108 28.9530389222443 31.781466046990491 34.017534024490281
		 37.017534024490281 40.017534024490281 42.253602001990075 45.082029126736266 47.910456251482458
		 50.73888337622865
		21
		0 8.2280970552141817 16.456194110428363
		-5.4853980368094541 5.4853980368094541 16.456194110428363
		-8.2280970552141817 0 16.456194110428363
		-5.4853980368094541 -5.4853980368094541 16.456194110428363
		0 -8.2280970552141817 16.456194110428363
		5.4853980368094541 -5.4853980368094541 16.456194110428363
		8.2280970552141817 0 16.456194110428363
		5.4853980368094541 5.4853980368094541 16.456194110428363
		0 8.2280970552141817 16.456194110428363
		0 0 -3.654009119819693e-15
		0 -8.2280970552141817 16.456194110428363
		-5.4853980368094541 -5.4853980368094541 16.456194110428363
		0 0 -3.654009119819693e-15
		5.4853980368094541 5.4853980368094541 16.456194110428363
		8.2280970552141817 0 16.456194110428363
		0 0 -3.654009119819693e-15
		-8.2280970552141817 0 16.456194110428363
		-5.4853980368094541 5.4853980368094541 16.456194110428363
		0 0 -3.654009119819693e-15
		5.4853980368094541 -5.4853980368094541 16.456194110428363
		0 0 -3.654009119819693e-15
		;
createNode joint -n "joint1" -p "lowerbody";
	rename -uid "B5978A37-4FFB-6A19-265A-D0B9060E599F";
	setAttr ".t" -type "double3" 7.3349472623842003 -2.9198742324872882 -1.2776071890486955 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 2.3491657212401782e-05 -2.9411620027780572 -90.65491345309465 ;
createNode joint -n "joint2" -p "joint1";
	rename -uid "D26AA480-4997-65D1-1268-1888EF0607F1";
	setAttr ".t" -type "double3" -2.766553893267357 -7.3678421070644982 1.4214356285193643 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 2.9409704731223423 -0.033579664009745089 90.654050845056176 ;
createNode joint -n "leg_l_eff_ik_ctrl_offset" -p "joint2";
	rename -uid "F438A6BF-4B54-7A3B-5914-C5A47AE37A6E";
	setAttr ".t" -type "double3" 6.431600879667748 -81.946787836977308 -1.8142068367900399 ;
	setAttr ".r" -type "double3" 49.772035509297034 -0.5000069286169786 90.422974781526548 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 3.632781347373906e-05 -49.773880996524497 -90.654939984075568 ;
	setAttr ".ds" 2;
createNode joint -n "leg_l_eff_ik_ctrl_dst" -p "leg_l_eff_ik_ctrl_offset";
	rename -uid "68D2F0E2-4F07-5AE7-336A-4E8AC685F000";
	setAttr ".t" -type "double3" 0 -8.8817841970012523e-16 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "leg_l_eff_ik_ctrl" -p "leg_l_eff_ik_ctrl_dst";
	rename -uid "41698290-439D-E3D8-BBBF-3CB8D6F4A00E";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".s" -type "double3" 1.0000000000000002 1 1 ;
	setAttr ".rp" -type "double3" 0 0 -5.3290705182007514e-15 ;
	setAttr ".sp" -type "double3" 0 0 -5.3290705182007514e-15 ;
	setAttr -k on ".stretch" 1;
	setAttr -av -k on ".fk";
createNode joint -n "foot_l_ik_ctrl_offset" -p "leg_l_eff_ik_ctrl";
	rename -uid "4C5D3296-49B4-EB25-8459-2DBE899AEE59";
	setAttr ".t" -type "double3" 0 0 -1.7763568394002505e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 3.6327813473908432e-05 -49.77388099652449 -90.654939984075597 ;
	setAttr ".ds" 2;
createNode joint -n "foot_l_ik_ctrl_dst" -p "foot_l_ik_ctrl_offset";
	rename -uid "B03CF4A8-4F7E-8AE2-80C2-EDB481AC7A82";
	setAttr ".t" -type "double3" 0 -8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "foot_l_ik_ctrl" -p "foot_l_ik_ctrl_dst";
	rename -uid "E8DD3075-4858-831C-A568-1BA5080F0F55";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 8.8817841970012523e-16 0 ;
	setAttr -av -k on ".fk";
createNode joint -n "heel_l_ik_ctrl_offset" -p "foot_l_ik_ctrl";
	rename -uid "CF87B34A-4E76-68B7-D55A-64B17CF7896A";
	setAttr ".t" -type "double3" 0.14691662081908952 0.10977909325661361 -11.610463904351535 ;
	setAttr ".s" -type "double3" 0.99999999999998668 1.0000000000000009 1.0000000000000089 ;
	setAttr ".jo" -type "double3" 0 -40.215127656077676 0 ;
	setAttr ".ds" 2;
createNode joint -n "heel_l_ik_ctrl_dst" -p "heel_l_ik_ctrl_offset";
	rename -uid "1580621F-45B8-C2AE-6454-B390D6838F8D";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 -2.6645352591003757e-15 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "heel_l_ik_ctrl" -p "heel_l_ik_ctrl_dst";
	rename -uid "EEBF6BE4-4AC3-15EA-D2BD-2180B81D20E7";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "toe_l_ik_ctrl_offset" -p "heel_l_ik_ctrl";
	rename -uid "82FE23B0-40DC-0D98-6FBD-2E8D34BE645D";
	setAttr ".t" -type "double3" 29.772859733917407 -0.10977909325661006 -0.00063645687222813052 ;
	setAttr ".s" -type "double3" 0.9999999999999869 1.0000000000000009 1.0000000000000087 ;
	setAttr ".ds" 2;
createNode joint -n "toe_l_ik_ctrl_dst" -p "toe_l_ik_ctrl_offset";
	rename -uid "4B3BA7F8-4587-DA84-1F47-7A979C0B17DB";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 -1.7763568394002505e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "toe_l_ik_ctrl" -p "toe_l_ik_ctrl_dst";
	rename -uid "9C7C8DD1-4482-CD46-31AA-86B7E3FD1FF2";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "ball_l_ik_ctrl_offset" -p "toe_l_ik_ctrl";
	rename -uid "8B79ADC4-4111-3895-B464-36B34445C2AF";
	setAttr ".t" -type "double3" -11.789769565427275 9.7699626167013776e-15 1.1990408665951691e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999978 0.99999999999999967 ;
	setAttr ".ds" 2;
createNode joint -n "ball_l_ik_ctrl_dst" -p "ball_l_ik_ctrl_offset";
	rename -uid "1375C59B-4E98-B290-6690-FBBA40737DE3";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 0 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "ball_l_ik_ctrl" -p "ball_l_ik_ctrl_dst";
	rename -uid "5A6ACA75-43FA-CA8B-0704-2C9392FAB7E8";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "ball_l_ik_ctrlShape" -p "ball_l_ik_ctrl";
	rename -uid "696A0F2B-4149-7C8F-E936-7BAC85F616BE";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 -2.9474423913568186
		2.9474423913568186 2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 2.9474423913568186
		-2.9474423913568186 2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 2.9474423913568186
		;
createNode transform -n "leg_l_ik_eff" -p "ball_l_ik_ctrl";
	rename -uid "E28603A9-48F3-A527-89CB-F0B16B9A7381";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".t" -type "double3" -10.598875132952195 8.5265128291212022e-14 8.9615418171949166 ;
	setAttr ".r" -type "double3" 2.2698341043539792e-14 40.215127656077691 -1.2012164121042865e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999944 0.99999999999999956 0.99999999999999956 ;
createNode locator -n "leg_l_ik_effShape" -p "leg_l_ik_eff";
	rename -uid "447144E7-4469-AA5B-31FB-BB98154B78D3";
	setAttr -k off ".v";
createNode nurbsCurve -n "toe_l_ik_ctrlShape" -p "toe_l_ik_ctrl";
	rename -uid "076D02F0-4825-D6E5-AE39-39955FB7DE7E";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 -2.9474423913568186
		2.9474423913568186 2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 2.9474423913568186
		-2.9474423913568186 2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 2.9474423913568186
		;
createNode nurbsCurve -n "heel_l_ik_ctrlShape" -p "heel_l_ik_ctrl";
	rename -uid "0A48D1D4-4D0D-26EB-C6AC-C6AE7D0F97B9";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 -2.9474423913568186
		-2.9474423913568186 2.9474423913568186 -2.9474423913568186
		2.9474423913568186 2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 -2.9474423913568186
		2.9474423913568186 -2.9474423913568186 2.9474423913568186
		2.9474423913568186 2.9474423913568186 2.9474423913568186
		-2.9474423913568186 2.9474423913568186 2.9474423913568186
		-2.9474423913568186 -2.9474423913568186 2.9474423913568186
		;
createNode nurbsCurve -n "foot_l_ik_ctrlShape" -p "foot_l_ik_ctrl";
	rename -uid "99F34B31-4DAA-994E-4A52-9EA63CE41D45";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-2.465525610889137e-15 -5.551870111236366 -5.551870111236366
		5.5518701112363633 -5.551870111236366 -5.551870111236366
		5.5518701112363633 -5.551870111236366 5.551870111236366
		-2.465525610889137e-15 -5.551870111236366 5.551870111236366
		-2.465525610889137e-15 -5.551870111236366 -5.551870111236366
		-2.465525610889137e-15 5.551870111236366 -5.551870111236366
		-2.465525610889137e-15 5.551870111236366 5.551870111236366
		5.5518701112363633 5.551870111236366 5.551870111236366
		5.5518701112363633 5.551870111236366 -5.551870111236366
		-2.465525610889137e-15 5.551870111236366 -5.551870111236366
		5.5518701112363633 5.551870111236366 -5.551870111236366
		5.5518701112363633 -5.551870111236366 -5.551870111236366
		5.5518701112363633 -5.551870111236366 5.551870111236366
		5.5518701112363633 5.551870111236366 5.551870111236366
		-2.465525610889137e-15 5.551870111236366 5.551870111236366
		-2.465525610889137e-15 -5.551870111236366 5.551870111236366
		;
createNode nurbsCurve -n "leg_l_eff_ik_ctrlShape" -p "leg_l_eff_ik_ctrl";
	rename -uid "4EEC65D2-41E4-4B64-5ED8-978421DCF2B4";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
		0 0 16.456194110428363
		0 -2.0570242638035454 8.2280970552141817
		0 2.0570242638035454 8.2280970552141817
		0 0.41140485276070854 15.633384404906947
		0 0 16.456194110428363
		0 0 16.456194110428363
		0 0 16.456194110428363
		-2.0570242638035454 0 8.2280970552141817
		2.0570242638035454 0 8.2280970552141817
		0 0 16.456194110428363
		0 0 1.6456194110428415
		0 0 0
		0 0 -1.6456194110428304
		0 0 -16.456194110428363
		0 -2.0570242638035454 -8.2280970552141817
		0 2.0570242638035454 -8.2280970552141817
		0 0.41140485276070854 -15.633384404906948
		0 0 -16.456194110428363
		0 0 -16.456194110428363
		0 0 -16.456194110428363
		-2.0570242638035454 0 -8.2280970552141817
		2.0570242638035454 0 -8.2280970552141817
		0 0 -16.456194110428363
		0 0 -1.6456194110428324
		0 0 0
		1.6456194110428275 0 0
		16.456194110428363 0 0
		8.2280970552141817 -2.0570242638035454 0
		8.2280970552141817 2.0570242638035454 0
		16.456194110428363 0 0
		16.456194110428363 0 0
		16.456194110428363 0 0
		8.2280970552141817 0 2.0570242638035454
		8.2280970552141817 0 -2.0570242638035454
		16.456194110428363 0 0
		1.6456194110428415 0 0
		0 0 0
		-1.6456194110428304 0 0
		-16.456194110428363 0 0
		-8.2280970552141817 -2.0570242638035454 0
		-8.2280970552141817 2.0570242638035454 0
		-16.456194110428363 0 0
		-16.456194110428363 0 0
		-16.456194110428363 0 0
		-8.2280970552141817 0 2.0570242638035454
		-8.2280970552141817 0 -2.0570242638035454
		-16.456194110428363 0 0
		-1.6456194110428324 0 0
		0 0 0
		0 -1.6456194110428275 0
		0 -16.456194110428363 0
		-2.0570242638035454 -8.2280970552141817 0
		2.0570242638035454 -8.2280970552141817 0
		0 -16.456194110428363 0
		0 -16.456194110428363 0
		0 -16.456194110428363 0
		0 -8.2280970552141817 2.0570242638035454
		0 -8.2280970552141817 -2.0570242638035454
		0 -16.456194110428363 0
		0 -1.6456194110428415 0
		0 0 0
		0 1.6456194110428304 0
		0 16.456194110428363 0
		-2.0570242638035454 8.2280970552141817 0
		2.0570242638035454 8.2280970552141817 0
		0 16.456194110428363 0
		0 16.456194110428363 0
		0 16.456194110428363 0
		0 8.2280970552141817 2.0570242638035454
		0 8.2280970552141817 -2.0570242638035454
		0 16.456194110428363 0
		;
createNode transform -n "pCube1" -p "pelvis";
	rename -uid "2A9ADDD0-4920-74CA-ACA2-6381F25A0635";
createNode mesh -n "pCubeShape1" -p "pCube1";
	rename -uid "03293C96-4824-E6D5-4240-5B84B6F61464";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -3.5914352 -0.43514711 3.0669713 
		3.5914352 -0.43514711 3.0669713 -3.5914352 0.25533724 3.0669713 3.5914352 0.25533724 
		3.0669713 -3.5914352 0.25533724 -3.0669713 3.5914352 0.25533724 -3.0669713 -3.5914352 
		-0.43514711 -3.0669713 3.5914352 -0.43514711 -3.0669713;
	setAttr -s 8 ".vt[0:7]"  -0.5 -0.5 0.5 0.5 -0.5 0.5 -0.5 0.5 0.5 0.5 0.5 0.5
		 -0.5 0.5 -0.5 0.5 0.5 -0.5 -0.5 -0.5 -0.5 0.5 -0.5 -0.5;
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
createNode joint -n "lowerbody_ctrl_offset" -p "pelvis";
	rename -uid "A1634DF2-4B42-21C4-06EC-BE8D56FA14C1";
	setAttr ".ds" 2;
createNode joint -n "lowerbody_ctrl_dst" -p "lowerbody_ctrl_offset";
	rename -uid "F37914D6-419F-CE9A-A8D5-86806D5703B6";
	setAttr ".ds" 2;
createNode transform -n "lowerbody_ctrl" -p "lowerbody_ctrl_dst";
	rename -uid "10482CE4-4F5C-04F8-5EB4-C3BC5A5FB2B6";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lowerbody_ctrlShape" -p "lowerbody_ctrl";
	rename -uid "5EDF6489-4D64-873F-9B11-09B5563CFE21";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		-5.2511102325535406 -5.2511102325535406 -5.2511102325535406
		5.2511102325535406 -5.2511102325535406 -5.2511102325535406
		5.2511102325535406 -5.2511102325535406 5.2511102325535406
		-5.2511102325535406 -5.2511102325535406 5.2511102325535406
		-5.2511102325535406 -5.2511102325535406 -5.2511102325535406
		-5.2511102325535406 5.2511102325535406 -5.2511102325535406
		-5.2511102325535406 5.2511102325535406 5.2511102325535406
		5.2511102325535406 5.2511102325535406 5.2511102325535406
		5.2511102325535406 5.2511102325535406 -5.2511102325535406
		-5.2511102325535406 5.2511102325535406 -5.2511102325535406
		5.2511102325535406 5.2511102325535406 -5.2511102325535406
		5.2511102325535406 -5.2511102325535406 -5.2511102325535406
		5.2511102325535406 -5.2511102325535406 5.2511102325535406
		5.2511102325535406 5.2511102325535406 5.2511102325535406
		-5.2511102325535406 5.2511102325535406 5.2511102325535406
		-5.2511102325535406 -5.2511102325535406 5.2511102325535406
		;
createNode transform -n "leg_l_setup_grp";
	rename -uid "5132660D-452E-13FF-5403-A48C75623BF2";
	setAttr ".t" -type "double3" 0 94.220325459522059 1.5460460900255031 ;
createNode joint -n "thigh_l_fk" -p "leg_l_setup_grp";
	rename -uid "CB06CBE5-4073-41C6-39E6-2FBD66F9D6C9";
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
createNode joint -n "calf_l_fk" -p "thigh_l_fk";
	rename -uid "FB214E51-471B-655C-DB05-4B91F798ECFD";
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
createNode joint -n "foot_l_fk" -p "calf_l_fk";
	rename -uid "5944B740-43F0-BAA9-026F-2B983E0A6FA3";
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
createNode joint -n "ball_l_fk" -p "foot_l_fk";
	rename -uid "7F20CDF2-480D-AD58-4760-6CA5334AE51F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.4669043313883878e-17 -40.215127656077676 1.191556895017299e-16 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "arm_l_setup_grp";
	rename -uid "931D7B78-453B-870D-55E0-38B127ADC604";
	setAttr ".t" -type "double3" 1.2690000000000279 128.2763390054223 -0.2424880168539052 ;
	setAttr ".r" -type "double3" -0.00018557490423228563 5.9280478100964693 -0.0035750536685798637 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1.0000000000000016 0.99999999999997902 ;
createNode joint -n "upperarm_l_fk" -p "arm_l_setup_grp";
	rename -uid "DCE14649-44F1-53BB-94C9-B18BE409B3AD";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0010687366966703217 -4.8032644764633119 0.0043035429590280623 ;
	setAttr ".is" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "forearm_l_fk" -p "upperarm_l_fk";
	rename -uid "89D03D59-489C-11FD-C8E2-7B8342BB66DB";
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
createNode joint -n "hand_l_fk" -p "forearm_l_fk";
	rename -uid "63B26CBC-4CAD-2A63-D1E9-2095269BDDF7";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0013123775517940367 1.9296188613996841 -0.004888141670178996 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "upperarm_l_ik" -p "arm_l_setup_grp";
	rename -uid "40CBCDDB-461E-D4F1-43A0-F7BF149607BB";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0010687366966703217 -4.8032644764633119 0.0043035429590280623 ;
	setAttr ".is" -type "double3" 1 1.0000000000000016 0.99999999999997902 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "forearm_l_ik" -p "upperarm_l_ik";
	rename -uid "A2745451-401F-35E5-4596-3BBCC1E94F71";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".t" -type "double3" 22.797626087634626 -6.0922897375803586e-06 -1.6452839091130045e-11 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.7497327303657572e-06 -3.0545350655088304 4.2525403556850997e-20 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "hand_l_ik" -p "forearm_l_ik";
	rename -uid "CF74A829-45F7-F869-DE64-4D84232190CA";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 22.839113834525737 -1.0394984428785392e-08 1.021405182655144e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0013123775517940367 1.9296188613996841 -0.004888141670178996 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode shadingEngine -n "BodySG";
	rename -uid "1E8A632B-47F2-9626-EC9B-0E8B5643E070";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "DE458CE1-4586-593F-C8BA-60B7B93E0CFD";
createNode shadingEngine -n "BodySG1";
	rename -uid "45E683D9-4D29-A534-95C3-819B1A21986B";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo2";
	rename -uid "754E9B5B-4D24-00B9-3A99-A2BCC0C94CB8";
createNode shadingEngine -n "BodySG2";
	rename -uid "61F70A53-4A68-711E-0745-6E9540D8BD7A";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo3";
	rename -uid "9092EA35-4E2B-7F75-0E9B-BBB52A71A541";
createNode shadingEngine -n "BodySG4";
	rename -uid "C593945B-460F-A043-C7C3-47B58487E3A9";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo5";
	rename -uid "225AA1E2-4743-C782-7572-A0BED75A68D9";
createNode shadingEngine -n "BodySG5";
	rename -uid "0F3ACA85-4ED1-88A0-0B7F-2A94FCDE4FED";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo6";
	rename -uid "93E4E448-4FF2-E9A5-355E-5A8D56368B66";
createNode shadingEngine -n "blinn1SG";
	rename -uid "C04B8EEA-4AA8-3FEB-51B6-CDADE8C65B24";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo7";
	rename -uid "D47FBDAF-4F05-BECF-CFE9-778338963C31";
createNode materialInfo -n "materialInfo8";
	rename -uid "ECC2D685-4D78-2088-5568-669770DD061F";
createNode shadingEngine -n "standardSurface1SG";
	rename -uid "842597CB-42A6-D49F-FFFF-62AD208B7220";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "40DA1D98-4B31-621A-FB9A-97B0D9B920AD";
	setAttr -s 93 ".lnk";
	setAttr -s 93 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "A3EC1D37-4EFF-6557-E3A2-26B1866B5616";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "0C6D59AE-47D5-59B0-5CB9-B5BAC09AAF02";
createNode displayLayerManager -n "layerManager";
	rename -uid "366CC541-4FB1-BA10-3900-71BD528385F3";
	setAttr ".cdl" 1;
	setAttr -s 3 ".dli[1:2]"  1 2;
createNode displayLayer -n "defaultLayer";
	rename -uid "248B0E6F-4A35-5C29-6FA9-E78F8A5A7C77";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "A767B875-490D-0158-00D5-C2AD965FCAFF";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "1C667BB7-46E0-5FF8-C08E-A3A0FE1A8C1B";
	setAttr ".g" yes;
createNode shadingEngine -n "BodySG3";
	rename -uid "41AAD863-4805-DEA6-3E04-7185611396E5";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo4";
	rename -uid "11447058-45CC-F092-2698-69A8B9C8F515";
createNode shadingEngine -n "lambert3SG";
	rename -uid "7EA9A6D2-471A-D6E8-91FD-87A62B553F36";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo9";
	rename -uid "F0C08065-4B5E-E675-A553-EBBE60B76939";
createNode materialInfo -n "materialInfo10";
	rename -uid "766F6851-4894-C2D6-D8B2-2DB234861050";
createNode shadingEngine -n "lambert4SG";
	rename -uid "74B69FF3-4B78-7FA5-2618-B9933DC7D731";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode shadingEngine -n "BodySG6";
	rename -uid "7A5F6CB7-4308-8DDD-A328-24AF352471D3";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo11";
	rename -uid "AFCA7D64-41A6-BB7F-0308-49B8E26AD4C6";
createNode shadingEngine -n "BodySG7";
	rename -uid "AAC1AE8F-49CB-1670-8893-5A978DA45025";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo12";
	rename -uid "C0EDDADD-454A-6282-0F84-EFB5FF8BF216";
createNode shadingEngine -n "BodySG8";
	rename -uid "203F40DC-48B4-1403-73D1-B89CBF11CCC7";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo13";
	rename -uid "48E17E67-4347-7AC2-2B7B-749551C04252";
createNode shadingEngine -n "BodySG9";
	rename -uid "E35FD312-45CA-7F65-4203-B4A492F2DA5F";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo14";
	rename -uid "EB88CD26-481D-F05F-069A-F8B3BC75331C";
createNode shadingEngine -n "BodySG10";
	rename -uid "077BA072-464C-877D-03FD-679F4C6C5042";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo15";
	rename -uid "B27112EA-4D9B-1864-C540-5BABC34FE05C";
createNode shadingEngine -n "BodySG11";
	rename -uid "7763BCF3-4061-598B-725F-1D93ED0E20E6";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo16";
	rename -uid "7ACE2146-4ECA-732D-155D-5691E863A189";
createNode shadingEngine -n "BodySG12";
	rename -uid "AA4D424B-4E9B-7A57-74F3-4392D374A43E";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo17";
	rename -uid "9CCDBBB6-47A0-48ED-F33C-D68B2A680008";
createNode shadingEngine -n "BodySG13";
	rename -uid "1CEDB5BE-4401-B8D7-A8BE-1EAF5924C82C";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo18";
	rename -uid "9E38D918-444B-305E-F310-008393131104";
createNode shadingEngine -n "blinn1SG1";
	rename -uid "02270188-4F52-53B6-64A7-4399775C3662";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo19";
	rename -uid "CCAAE3D0-4028-868A-D0E1-57B43CFD1490";
createNode materialInfo -n "materialInfo20";
	rename -uid "46D53B61-4B9C-C200-045B-CAA0AD0F2A6A";
createNode shadingEngine -n "standardSurface1SG1";
	rename -uid "8CB8B930-4802-32E6-87D5-00AABF2BE7E7";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode shadingEngine -n "BodySG14";
	rename -uid "B515DB5B-4A93-D910-550F-2F8A02BFD8CB";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo21";
	rename -uid "5942C045-4197-0EB7-7EC1-DD8C9524F166";
createNode shadingEngine -n "BodySG15";
	rename -uid "D56C55D0-45E1-1782-E278-3C936AE706EA";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo22";
	rename -uid "A2B3849B-4871-C20D-3498-719296F6F58E";
createNode shadingEngine -n "BodySG16";
	rename -uid "D88B9F38-4BA1-0993-C2E7-E7BA5EEC9A39";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo23";
	rename -uid "2B241C14-4B8D-249F-5771-A49EBE6CB253";
createNode shadingEngine -n "BodySG17";
	rename -uid "F8F8A5C2-42A5-6439-12FD-06996FF4F29B";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo24";
	rename -uid "18F94712-4A1F-216A-2508-6EADE0E0EC51";
createNode shadingEngine -n "BodySG18";
	rename -uid "6908D56C-4245-749A-E17A-6095186C2057";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo25";
	rename -uid "155D6CD9-4028-6FC9-A02F-0C9BC2A2E4BC";
createNode shadingEngine -n "BodySG19";
	rename -uid "6EC2E9B7-442D-CDE3-D745-04A07227E9CF";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo26";
	rename -uid "05B05431-4BE9-67DB-D90A-1CB3690912D6";
createNode shadingEngine -n "blinn1SG2";
	rename -uid "A3563E35-4268-4900-DC2B-709D45FE45B9";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo27";
	rename -uid "317CFAB1-425E-62B1-91E7-5B9D5F4A53D0";
createNode shadingEngine -n "BodySG20";
	rename -uid "398D5E88-4078-733B-AAA2-FFAF324D6B8E";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo28";
	rename -uid "2092C48B-4D76-D4C8-AADF-0C89A53AA16E";
createNode shadingEngine -n "lambert2SG";
	rename -uid "25CD3B3F-4322-C946-6787-FF8C19674450";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo29";
	rename -uid "8F62644E-4657-13EC-72DF-76869F5152FA";
createNode shadingEngine -n "blinn1SG3";
	rename -uid "89E15BF3-404F-62D4-BD85-72B50E7B8DC9";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo30";
	rename -uid "F123967C-4C4A-746F-2534-F9A682CED0C4";
createNode shadingEngine -n "BodySG21";
	rename -uid "3DF33FEC-4DB6-B04A-6A2B-5788FF59258D";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo31";
	rename -uid "F71D9DF1-4959-4DBB-35C9-54874FACD5E4";
createNode shadingEngine -n "BodySG22";
	rename -uid "63BCEE6A-49CD-9FB5-2ECE-598B57269B14";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo32";
	rename -uid "D5D1169E-4E14-8F0E-69F1-DCA1848D3B06";
createNode shadingEngine -n "BodySG23";
	rename -uid "31CA5BA3-43FE-1701-4EEB-EDA3D418E99B";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo33";
	rename -uid "E06C3470-42F9-016A-6E0F-5EB7DE970178";
createNode shadingEngine -n "BodySG24";
	rename -uid "1A84C713-44FC-1480-AC60-C0AFCD820E4E";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo34";
	rename -uid "D22D8887-4D59-FE1B-A59A-80AC46DEDA0F";
createNode shadingEngine -n "BodySG25";
	rename -uid "65A6E4AD-4694-DEFC-2360-FC979773AAF2";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo35";
	rename -uid "4D964465-4F56-5820-971B-4B9E57B9957C";
createNode shadingEngine -n "blinn1SG4";
	rename -uid "B1AEAB4F-456C-39F2-ED89-B581523BCE86";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo36";
	rename -uid "E3E4EF2A-4753-F792-5A1E-6F8270A5FEC3";
createNode materialInfo -n "materialInfo37";
	rename -uid "CB2C2091-414D-BB19-12EE-B1849B4EB22B";
createNode shadingEngine -n "standardSurface1SG2";
	rename -uid "423A1534-46A8-776A-A763-5D82FD0C9B4B";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode shadingEngine -n "blinn1SG5";
	rename -uid "F927CC12-4B38-14E6-8267-10840A8B3052";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo38";
	rename -uid "6F06B078-4F94-EBC0-351D-2D911524D1B0";
createNode shadingEngine -n "BodySG26";
	rename -uid "351AC730-412C-8D9B-337F-FA9F1646FC14";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo39";
	rename -uid "683847F8-4605-C9B0-49D5-349F7027A580";
createNode shadingEngine -n "BodySG27";
	rename -uid "8B01B023-4121-AB18-7921-4091B7A0FA58";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo40";
	rename -uid "C3D01281-4AE9-DF05-53D4-1FBEF845D41D";
createNode shadingEngine -n "BodySG28";
	rename -uid "C216E0CA-425A-49EE-33D7-A699423F5A62";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo41";
	rename -uid "860A1EED-420C-BD24-5F64-2EABC8294208";
createNode shadingEngine -n "BodySG29";
	rename -uid "3A6AB543-4FAF-F9E0-926B-4EB698E664E4";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo42";
	rename -uid "215A23B2-4971-EC0C-58E4-FA956E60D631";
createNode shadingEngine -n "BodySG30";
	rename -uid "195C23EE-4DE2-DF3C-08A9-BE9B465DE501";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo43";
	rename -uid "3C29C611-477B-E08D-6815-1F9473DCC458";
createNode shadingEngine -n "blinn1SG6";
	rename -uid "27083942-42A3-BD1E-1202-5586D76B0A3A";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo44";
	rename -uid "96F55EE0-4A05-6F38-B2DC-BB870C5DE226";
createNode materialInfo -n "materialInfo45";
	rename -uid "FE186FDD-4DA2-8A2B-B99E-DF8521998961";
createNode shadingEngine -n "standardSurface1SG3";
	rename -uid "903D02CB-4B63-A7A1-DD5A-5184E3000717";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode shadingEngine -n "blinn1SG7";
	rename -uid "ADBF2B42-4D79-A70A-5861-388C8B12C5EB";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo46";
	rename -uid "13717AF1-41C6-B63D-AD2B-1E8858EDC872";
createNode shadingEngine -n "BodySG31";
	rename -uid "2408E861-4689-76B8-19D3-FDBBFF89131F";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo47";
	rename -uid "DCE9683F-4C81-2CCE-D69C-91AADF7BFDE4";
createNode shadingEngine -n "BodySG32";
	rename -uid "EAA77A7C-4850-4881-0455-85A61708E895";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo48";
	rename -uid "9FD16BC9-40B9-9D93-4BAA-A59369262CA9";
createNode shadingEngine -n "BodySG33";
	rename -uid "DBF13694-4485-9422-3B4C-BB9BD406A2C9";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo49";
	rename -uid "A222DD53-49A3-5B5E-D946-DF8EE626643C";
createNode shadingEngine -n "BodySG34";
	rename -uid "711326AD-4291-88FE-BFF1-609ADC691E26";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo50";
	rename -uid "3CBDBDF6-44BE-520E-E4CB-DC98FCF93CDF";
createNode materialInfo -n "materialInfo51";
	rename -uid "39A55FB9-4D2E-EDEB-F68F-A196DF4D85E1";
createNode shadingEngine -n "lambert2SG1";
	rename -uid "B1063701-4BF5-75C4-567A-5B9173CB7289";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode shadingEngine -n "lambert3SG1";
	rename -uid "A89CF039-4967-23FD-FABC-1E9736C45A25";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo52";
	rename -uid "D88A575A-4DF2-9047-4600-EFAD6FEA9032";
createNode shadingEngine -n "lambert4SG1";
	rename -uid "6E19132A-474D-2EC0-521F-AB84F110030A";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo53";
	rename -uid "0152A023-48A6-3FE4-6BC5-AE9E66BC1C06";
createNode shadingEngine -n "lambert5SG";
	rename -uid "46CA41B0-4E24-7955-95EB-E2A12D20E900";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo54";
	rename -uid "A870658E-46E5-CC80-D405-8ABD97F97DB9";
createNode shadingEngine -n "BodySG35";
	rename -uid "6ADF478B-47C8-4A69-95D4-619929345BE5";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo55";
	rename -uid "47F73192-4553-4BEB-2275-57BB6DBC7E4F";
createNode shadingEngine -n "lambert3SG2";
	rename -uid "F861E7D2-4B36-CE79-C598-F09EF37F00E4";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo56";
	rename -uid "C571AD7C-4C2A-2B39-918F-F7AA72B14037";
createNode materialInfo -n "materialInfo57";
	rename -uid "406A6C8F-4B2A-00FE-246C-20AA6C465DED";
createNode shadingEngine -n "lambert4SG2";
	rename -uid "5DC46ADB-40C8-E7D9-B5E9-709D2DC0FCC7";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode shadingEngine -n "BodySG36";
	rename -uid "0100A3AE-41EA-16FB-5ED0-E391218F902E";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo58";
	rename -uid "332CF185-4239-2CEE-251E-E4B41D110F31";
createNode shadingEngine -n "BodySG37";
	rename -uid "213A2FB0-43A8-55F3-CA07-E4B9C72B99CD";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo59";
	rename -uid "7E635D13-45BF-5F5D-A9BF-6D8B4F54DA1F";
createNode shadingEngine -n "BodySG38";
	rename -uid "F57ED71E-4AEC-8499-2E5A-28844A79CEB6";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo60";
	rename -uid "3D4E08CD-4073-5945-AA71-4BB8935AC1C7";
createNode shadingEngine -n "standardSurface2SG";
	rename -uid "E259D179-47A9-C4DC-61D4-5F9393DA0A37";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo61";
	rename -uid "56716523-4064-2C22-DA17-B6A498EE6569";
createNode shadingEngine -n "BodySG39";
	rename -uid "A3C2E0B1-4462-BB1C-AB7D-CF9BC8E20E53";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo62";
	rename -uid "916F8EC6-44E1-3D42-6E15-C2B2EBE6F135";
createNode shadingEngine -n "BodySG40";
	rename -uid "691B2446-4497-EB72-AB0C-669629E9E9C6";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo63";
	rename -uid "D316204F-4352-EBE2-E22F-A5B95E616C2D";
createNode shadingEngine -n "BodySG41";
	rename -uid "72F3FC53-41F7-AE4F-7C0B-C3B7CF742985";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo64";
	rename -uid "83CDCDDB-4AB8-6DD9-E8D3-4D830452AF87";
createNode shadingEngine -n "BodySG42";
	rename -uid "E28D462F-44E4-972A-DA16-B78A1C0BD499";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo65";
	rename -uid "8BC2EB48-48B2-8AB4-80E0-A997847599DC";
createNode shadingEngine -n "BodySG43";
	rename -uid "E7E56A40-48F4-87DB-F05B-04887B0B910D";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo66";
	rename -uid "B8047BDB-4327-C4F4-91AF-1D866F416269";
createNode shadingEngine -n "BodySG44";
	rename -uid "A7ED4FA9-46D3-799D-122D-13BB3DB2A7AE";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo67";
	rename -uid "B700AF99-4653-68F8-D5ED-7AA45A1E216D";
createNode shadingEngine -n "body:BodySG";
	rename -uid "8C639476-47AA-025E-0938-BABF8A54BF15";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:materialInfo1";
	rename -uid "9063AF56-422E-92D8-F334-788D35CE4A17";
createNode shadingEngine -n "body:BodySG1";
	rename -uid "2B1DC332-46A6-52E6-F26D-47BBF8558E2E";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:materialInfo2";
	rename -uid "57ACB1F6-498C-A437-7357-138CC9674B47";
createNode shadingEngine -n "body:BodySG2";
	rename -uid "10AFC3D2-46C8-8DA6-2FF2-1A8980295631";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:materialInfo3";
	rename -uid "A4D25987-4DED-96E8-3D6C-7680C9670FAE";
createNode shadingEngine -n "body:BodySG3";
	rename -uid "FA510B96-41CA-5A2F-5240-4580E36AA40C";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:materialInfo4";
	rename -uid "C320AEDB-434D-A8EA-0DFE-A4893FA105FE";
createNode shadingEngine -n "body:BodySG4";
	rename -uid "7B3FB697-4F83-D7B8-ADC3-43BE0D559036";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:materialInfo5";
	rename -uid "91BAE950-4E00-E81C-E5DC-B9ABC3C8F83C";
createNode shadingEngine -n "body:BodySG5";
	rename -uid "1BE62E41-4789-D298-6887-F294E6A145F3";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:materialInfo6";
	rename -uid "7EAE5797-44D4-F0C5-B77A-8CADD99AF201";
createNode shadingEngine -n "body:inf5:blinn1SG";
	rename -uid "AF9113C7-49A3-6EC0-C084-A09E0B2DA67D";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:inf5:materialInfo1";
	rename -uid "0DE9EAAD-45DD-CEB6-5200-B8A4F58D978D";
createNode shadingEngine -n "body:inf5:body:BodySG";
	rename -uid "9018AF96-44C3-0845-1ED0-47A5AAB063C1";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body:inf5:body:materialInfo1";
	rename -uid "A67CBE78-490E-14E9-D801-289B73A6EF9A";
createNode shadingEngine -n "body1:BodySG";
	rename -uid "C32395AA-4D80-F6B7-82FE-B3AD2F58FB01";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:materialInfo1";
	rename -uid "1C9AF438-40EB-0AD7-5E41-DDBF281F6CB2";
createNode shadingEngine -n "body1:BodySG1";
	rename -uid "46A3C2FC-4222-8B35-2EA1-2B9C786A9252";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:materialInfo2";
	rename -uid "D54EB897-409E-A252-D5D7-539E8D1478F7";
createNode shadingEngine -n "body1:BodySG2";
	rename -uid "AB3650E3-4800-0A31-F1E2-5D9C82FD1F36";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:materialInfo3";
	rename -uid "0F84B016-405D-9E22-8A74-BF9EDC4FBF5D";
createNode shadingEngine -n "body1:BodySG3";
	rename -uid "ABE27C07-430D-AC13-0B1B-A08FF468936B";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:materialInfo4";
	rename -uid "8493F7EC-49AB-6332-A973-E790054DE588";
createNode shadingEngine -n "body1:BodySG4";
	rename -uid "9A250F46-46F1-2B1E-EC91-AB8CBCE231DA";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:materialInfo5";
	rename -uid "85FF6A43-416B-9583-E067-AFABE9E6135C";
createNode shadingEngine -n "body1:BodySG5";
	rename -uid "DF466079-41E0-F481-E52E-CCA7C94EF69F";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:materialInfo6";
	rename -uid "4C7100EB-40FC-F73D-5253-6F8C0C485C98";
createNode shadingEngine -n "body1:inf5:blinn1SG";
	rename -uid "D90B4D98-4A07-EFC8-A62F-F28FA7C31EFE";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:inf5:materialInfo1";
	rename -uid "C56C5052-4A92-E974-FCB2-1AB65D915115";
createNode shadingEngine -n "body1:inf5:body:BodySG";
	rename -uid "7BE034EB-4DB0-7DAF-714F-AC98E4631D60";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body1:inf5:body:materialInfo1";
	rename -uid "F4262961-4418-AF61-5F2C-968B7C1626AA";
createNode shadingEngine -n "body2:BodySG";
	rename -uid "D6387997-4F88-6783-A9DC-0D913625EDD0";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:materialInfo1";
	rename -uid "3995EC3F-4584-0387-08C1-02B98D3615C1";
createNode shadingEngine -n "body2:BodySG1";
	rename -uid "40FF3A59-4550-9767-07DA-309EB4277930";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:materialInfo2";
	rename -uid "43543161-4BEF-03FB-3404-C0A7D7351D85";
createNode shadingEngine -n "body2:BodySG2";
	rename -uid "9C7568B8-4D95-309C-0004-B99C82BC3486";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:materialInfo3";
	rename -uid "AD01F837-4FDD-161D-B6D6-5086E706B4F0";
createNode shadingEngine -n "body2:BodySG3";
	rename -uid "64863485-4C27-9D95-348E-13B0A810EE23";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:materialInfo4";
	rename -uid "FBA59A62-446C-4815-9E64-1496B2A6D44C";
createNode shadingEngine -n "body2:BodySG4";
	rename -uid "4D834CBD-4562-3301-0A92-379ECE7908ED";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:materialInfo5";
	rename -uid "E69B4CAE-4F22-D53C-0FFB-E1BD725A8D98";
createNode shadingEngine -n "body2:BodySG5";
	rename -uid "82BB0307-4465-FED3-FE95-A7B9F6D2DDE5";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:materialInfo6";
	rename -uid "F9C1200A-4DE4-FAC6-4B88-3786A4B2C5A5";
createNode shadingEngine -n "body2:inf5:blinn1SG";
	rename -uid "FB41CA96-4654-72F2-6A05-B49CB3B94D6D";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:inf5:materialInfo1";
	rename -uid "A184A7BE-44B4-38F0-4B5B-898ECD51A05F";
createNode shadingEngine -n "body2:inf5:body:BodySG";
	rename -uid "9AFDDE4C-4A05-9022-F31C-5FB7E795F516";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "body2:inf5:body:materialInfo1";
	rename -uid "9D8AA794-40B5-8E04-2DB2-1FB847917A30";
createNode multMatrix -n "thigh_l_fk_ctrl_matrixSum";
	rename -uid "00E0CF6A-4B32-B95B-176C-B0B3BC7B5866";
	setAttr -s 3 ".i";
createNode multMatrix -n "calf_l_fk_ctrl_matrixSum";
	rename -uid "5C94B955-405C-422B-C8C5-4092E4DEC89E";
	setAttr -s 3 ".i";
createNode multMatrix -n "foot_l_fk_ctrl_matrixSum";
	rename -uid "659392D7-4411-E1E8-986B-EC8631656413";
	setAttr -s 3 ".i";
createNode multMatrix -n "ball_l_fk_ctrl_matrixSum";
	rename -uid "F1C80EAC-4D9E-9E18-C876-A2BA1FEE0277";
	setAttr -s 3 ".i";
createNode composeMatrix -n "lowerbody_composeScaleMatrix_cm";
	rename -uid "DF357D38-4BBE-41EB-3BC5-DCB0308D5DF8";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "044EFAED-43F9-8620-0F0F-9F83DA39C289";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "thigh_l_fk_ctrl_constrainR_mm";
	rename -uid "0644DD7D-43E8-AE43-4886-FB86C4537204";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" -0.01141509084065943 0.99993467397446245 0.00058607566513212313 0
		 -0.99861751264517451 -0.011430126133079333 0.051307072172818442 0 0.051310419404487398 4.0946668488478977e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "thigh_l_fk_ctrl_constrainR_dm";
	rename -uid "B885F2C7-435C-3054-EF7E-ED8C9B74EA80";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "2DD0F4A3-4015-2F48-199E-74A48D0B6FC4";
createNode composeMatrix -n "thigh_l_fk_composeScaleMatrix_cm";
	rename -uid "A222C3FC-47B9-D5B0-FB12-D683CC680110";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "B2DB63DD-441C-EB22-4BDE-2C84847F978F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "calf_l_fk_ctrl_constrainR_mm";
	rename -uid "B6CE4E26-47B9-FA5A-79A5-D28B6ED91E1F";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.9937537993695793 0 0.1115947410881271 0 0 1 0 0
		 -0.1115947410881271 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "calf_l_fk_ctrl_constrainR_dm";
	rename -uid "60847599-4B77-9A9B-EC62-44BB27B6378B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "CE82080E-4D5B-4FAA-2ABC-05AB35C17103";
createNode composeMatrix -n "calf_l_fk_composeScaleMatrix_cm";
	rename -uid "7580F8D6-4382-D793-16D2-7F878A135E5D";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "4E242A4E-4B73-FAE5-8C30-ABBDBEDB580A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "foot_l_fk_ctrl_constrainR_mm";
	rename -uid "DAA7AED4-4492-DCE2-846F-348655ECC317";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.59846482020520597 0 -0.80114908661044515 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520597 0 0 0 0 1;
createNode decomposeMatrix -n "foot_l_fk_ctrl_constrainR_dm";
	rename -uid "CB7BEA62-421B-1EF7-4530-77AFEF5FDB64";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "EEA30DF8-4B71-7A02-8C11-3E96046757CF";
createNode composeMatrix -n "foot_l_fk_composeScaleMatrix_cm";
	rename -uid "F94A3D36-4D85-CEB9-342B-ECBF89CE8DFC";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "6F0F6C70-4D90-FDF2-F751-79A67F5712F1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "ball_l_fk_ctrl_constrainR_mm";
	rename -uid "59AF2289-4B52-82FD-818C-B590E12F6B5D";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.76362558349493026 0 -0.645659328308689 0 0 1 0 0
		 0.645659328308689 0 0.76362558349493015 0 0 0 0 1;
createNode decomposeMatrix -n "ball_l_fk_ctrl_constrainR_dm";
	rename -uid "D0A9D1CA-49C6-70E9-B714-58A17BFFB24D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "2DFFA29F-4FF1-B951-B38D-DDA08965B442";
createNode multMatrix -n "thigh_l_ik_ctrl_matrixSum";
	rename -uid "B1B9D6EC-4A63-7715-CB60-6FBA0088A219";
	setAttr -s 3 ".i";
createNode multMatrix -n "calf_l_ik_ctrl_matrixSum";
	rename -uid "9689E202-49AD-3A55-8242-22A64F4651A7";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg_l_eff_ik_ctrl_matrixSum";
	rename -uid "41AB633F-4975-A46D-23B7-B5AC6775AC5D";
	setAttr -s 3 ".i";
createNode multMatrix -n "foot_l_ik_ctrl_matrixSum";
	rename -uid "77E53B8F-4F82-952C-BA25-89BC3908E2D7";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg_l_pv_ik_ctrl_matrixSum";
	rename -uid "2CD21393-4E8F-AEED-913B-6599F9708713";
	setAttr -s 3 ".i";
createNode multMatrix -n "heel_l_ik_ctrl_matrixSum";
	rename -uid "EB663FD4-4FA0-E09C-57D7-AAB6D5326DC8";
	setAttr -s 3 ".i";
createNode multMatrix -n "toe_l_ik_ctrl_matrixSum";
	rename -uid "DAB47314-4154-71FE-CB62-C7A5D10D3FB6";
	setAttr -s 3 ".i";
createNode multMatrix -n "ball_l_ik_ctrl_matrixSum";
	rename -uid "FBE68C80-44D4-0D86-4FC3-5A9F28B9C86B";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "4B434605-4D21-3567-B1BA-DD942A3F44D6";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "80F75F71-4E2D-FEC1-A356-A6B3A305E94B";
createNode multMatrix -n "multMatrix1";
	rename -uid "31CF69A5-4FE5-DC7A-381F-6DA83BF29610";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.7636255834949297 0 -0.64565932830868888 0 0 0.99999999999999967 0 0
		 0.64565932830868911 0 0.76362558349492993 0 -10.59887513295231 -7.1054273576010019e-15 8.9615418171949077 1;
createNode mue_ikTwoBone -n "mue_ikTwoBone1";
	rename -uid "5B7C2488-4697-3DE2-EA3D-E89972577366";
	setAttr ".sa" 1;
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "F55BD2C2-4770-E303-50AD-398309D16726";
createNode math_Multiply -n "len_up";
	rename -uid "6E22864B-4F3B-5499-A230-809117D93A43";
	setAttr ".input2" 38.016924972778639;
createNode math_Multiply -n "len_low";
	rename -uid "0FAAD8C9-4675-95AE-6940-9E8FB363C659";
	setAttr ".input2" 41.140485276070876;
createNode composeMatrix -n "composeMatrix1";
	rename -uid "A2EDB674-479E-9C6D-4303-EB816FED91B4";
createNode multMatrix -n "multMatrix2";
	rename -uid "9E988DD9-432D-3012-0837-BB8248A021B7";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" -0.01141509084065943 0.99993467397446245 0.00058607566513211955 0
		 -0.99861751264517451 -0.011430126133079333 0.051307072172818435 0 0.051310419404487391 4.0946668488825461e-07 0.99868275286017028 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "F9EAFA34-43D0-6921-8D9F-9BA2E10349CB";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "678612B1-4B70-DD3A-2BB7-DD9884318DFB";
createNode multMatrix -n "multMatrix3";
	rename -uid "5BB049F5-463C-6AAD-1CFA-CF9C587C199E";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.9937537993695793 0 0.1115947410881271 0 0 1 0 0
		 -0.1115947410881271 0 0.99375379936957919 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "DF83E6B4-41C1-3111-2C7C-CFAA9FF1F7E2";
createNode multMatrix -n "multMatrix4";
	rename -uid "B2D4B3B8-482F-D2E7-6416-5D8BCAD2BCFF";
	setAttr -s 5 ".i";
	setAttr ".i[5]" -type "matrix" 0.59846482020520597 0 -0.80114908661044515 0 0 1 0 0
		 0.80114908661044504 0 0.59846482020520597 0 0 0 0 1;
createNode composeMatrix -n "composeMatrix3";
	rename -uid "C754F35A-4D50-5E2E-DE44-F4B42F15BAC0";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "8ACA8B5C-4F47-4509-85BB-F68BC914620F";
createNode multMatrix -n "multMatrix5";
	rename -uid "B49C1077-48DC-9166-E8E5-AFA9ED34C3C9";
	setAttr -s 8 ".i";
	setAttr ".i[7]" -type "matrix" 0.76362558349493026 0 -0.645659328308689 0 0 1 0 0
		 0.645659328308689 0 0.76362558349493015 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "874DD9D2-4850-DB26-F9E1-2C9AA174AD82";
createNode multMatrix -n "thigh_l_ik_ctrl_constrainT_mm";
	rename -uid "1C611A23-4C97-BAB1-544A-5A8CF84A59E3";
createNode decomposeMatrix -n "thigh_l_ik_ctrl_constrainT_dm";
	rename -uid "BFFE4633-4C01-F0B7-B3DB-8ABBEEAACBEC";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode distanceBetween -n "distanceBetween1";
	rename -uid "C33C420B-4984-54E2-F9B2-A78B0D08B0FF";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "4AA69158-4CB7-793C-9FD2-C48B1689EDFD";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 79.15741 1 1 ;
createNode condition -n "condition1";
	rename -uid "C426A2CC-4D61-97F0-BD16-0DB7EC31E3A6";
	setAttr ".op" 2;
	setAttr ".st" 79.15740966796875;
createNode mue_choiceTransform -n "mue_choiceTransform1";
	rename -uid "6347E8FB-4116-C2D6-1045-1181A17467E3";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "8153064C-4552-EA78-92E1-B68C81AC60E9";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "13D8A711-43E0-4031-25CA-8F802F51CE57";
createNode distanceBetween -n "distanceBetween2";
	rename -uid "72E98717-4AFD-9AF9-C747-1B9754873A8F";
createNode distanceBetween -n "distanceBetween3";
	rename -uid "E83226B1-42FA-AD36-4801-818366264D8A";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "601AFB70-45E9-F4FE-AAF3-90AE725A3260";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 38.016926 41.140484 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform2";
	rename -uid "953C8260-4652-684B-2F78-9A93583B6988";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform3";
	rename -uid "24F86860-48FF-4745-F63B-19A80CA0274A";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform4";
	rename -uid "17B974B0-41AB-46C0-7175-F793175943BB";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform5";
	rename -uid "A43E4865-4DF5-BE9C-BC4A-C3AC61E846C7";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform6";
	rename -uid "48DB53BB-420D-4311-AE66-69B1A4D8B908";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform7";
	rename -uid "65B30AC1-4684-71EC-DE10-9283CD987A56";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse1";
	rename -uid "EAAA4320-4B34-E2E7-D474-B7B0A63E18A5";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "1C97380C-4006-5675-4860-498CA1860C30";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 1\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 0\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n"
		+ "            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n"
		+ "            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n"
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1066\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
		+ "            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n"
		+ "            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n"
		+ "                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n"
		+ "                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1.25\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n"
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
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"wireframe\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 1\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 1\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1066\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 1\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1066\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "54AB2395-426A-C577-46E3-8D996B403D8C";
	setAttr ".b" -type "string" "playbackOptions -min 0 -max 80 -ast 0 -aet 80 ";
	setAttr ".st" 6;
createNode objectSet -n "set2";
	rename -uid "2CAFD6B3-4801-5B39-7CAE-7C8D6856E78A";
	setAttr ".ihi" 0;
	setAttr -s 11 ".dsm";
createNode multMatrix -n "lowerbody_ctrl_matrixSum";
	rename -uid "70185C30-4770-3F25-11C6-D8B49542938A";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "lowerbody_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "903F9127-419E-42BE-B1B2-28BD0C2FBEF2";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "lowerbody_ctrl_constrainR_mm";
	rename -uid "1667B0CB-4AEB-257A-842E-4C8DECCFF5C6";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lowerbody_ctrl_constrainR_dm";
	rename -uid "9EC337A3-48FB-191D-262D-188392AAEC03";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "A9AFDDB8-4A79-77E5-8100-A794A0C72782";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "clavicle_l_ctrl_matrixSum";
	rename -uid "69078861-4EEA-5B6A-E2F1-18B5F22C6639";
	setAttr -s 3 ".i";
createNode multMatrix -n "clavicle_l_end_ctrl_matrixSum";
	rename -uid "66C80D2C-497F-3140-914A-75BE1D1E469B";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "26774AA6-453F-14FA-6769-58B7CCC3CA7F";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "7A5FF408-48C9-B02D-C199-25AF61811116";
createNode math_SubtractVector -n "math_SubtractVector1";
	rename -uid "DA7CBF49-4FE9-47E6-274A-9387A47E1B26";
createNode aimMatrix -n "aimMatrix1";
	rename -uid "F75F4205-44BD-8F7B-502B-678CCCDF500B";
	setAttr ".pmi" -type "double3" 1 8.8851540747392528e-15 6.8851267170953097e-15 ;
createNode multMatrix -n "multMatrix6";
	rename -uid "DD08A383-43EB-B230-D22C-F2A340C0FEE9";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.033920179322931468 0.9443315006548626 -0.32724217073237294 0
		 -0.99465237631492343 -6.2061946289562742e-05 -0.10327945797394052 0 -0.097550354821375695 0.32899546048425976 0.93927946600304935 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "84EAD3E2-413E-8739-F210-87A251D235BF";
createNode decomposeRotate -n "decomposeRotate1";
	rename -uid "329E20AA-49E1-E6EF-8035-65A051C830F5";
createNode composeRotate -n "composeRotate1";
	rename -uid "46F686E7-4DD4-D3C7-C2CF-4E9D7E39913B";
createNode eulerToQuat -n "eulerToQuat1";
	rename -uid "390D1E8B-49EA-31DA-118C-5B8791AB8FE1";
createNode axisAngleToQuat -n "axisAngleToQuat1";
	rename -uid "227717D8-4485-3821-2273-0AAE4063D998";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "unitConversion1";
	rename -uid "56989395-4F8E-CF7F-3B23-D6969FE9D7BC";
	setAttr ".cf" 0.017453292519943295;
createNode quatProd -n "quatProd1";
	rename -uid "A9CAE14A-4E0D-5EC4-007C-5EA197A2ECAA";
createNode quatToEuler -n "quatToEuler1";
	rename -uid "88D70751-4BC7-7C26-9C20-1EB1DFBCB38F";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "95377232-4E7D-CAC8-AA03-43A7BB43230C";
	addAttr -s false -ci true -h true -sn "MUE_Module_AddControl" -ln "MUE_Module_AddControl" 
		-at "message";
createNode multMatrix -n "upperarm_l_fk_ctrl_matrixSum";
	rename -uid "27BD2008-4F3C-1B9F-5439-4B98B97DBD7E";
	setAttr -s 3 ".i";
createNode multMatrix -n "forearm_l_fk_ctrl_matrixSum";
	rename -uid "EF3B656E-4659-7F78-196C-AEB1EF5C96E7";
	setAttr -s 3 ".i";
createNode multMatrix -n "hand_l_fk_ctrl_matrixSum";
	rename -uid "994EB378-4BAB-9EB1-8847-77B0BEAC505A";
	setAttr -s 3 ".i";
createNode composeMatrix -n "clavicle_l_composeScaleMatrix_cm";
	rename -uid "7C814D82-42BC-7E68-3916-75AA714F250C";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "C857CB1E-4290-B0DC-2D02-D9B09F90E511";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "upperarm_l_fk_ctrl_constrainR_mm";
	rename -uid "3C6D62B4-4197-E9A5-F0B5-D7AF6949BEDC";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99648808720384319 -7.6672893739619964e-05 -0.08373461758492258 0
		 7.4847211015374821e-05 0.99999999688788666 -2.4942364627554065e-05 0 0.083734619236734226 1.858746662638173e-05 0.99648808984141168 0
		 0 0 0 1;
createNode decomposeMatrix -n "upperarm_l_fk_ctrl_constrainR_dm";
	rename -uid "753C43B9-4723-4D47-F1AB-9EBA2C9CE224";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix17";
	rename -uid "3790269D-4A87-7FAA-2D8C-FD853E0FE603";
createNode composeMatrix -n "upperarm_l_fk_composeScaleMatrix_cm";
	rename -uid "1FF3D5C4-4FF6-F1BF-9031-798065C95555";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "D89FD0FA-43B0-8281-0E4A-549079C550EB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "forearm_l_fk_ctrl_constrainR_mm";
	rename -uid "AAD17200-4331-2808-4FE6-FE918677A740";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99857926818151443 -1.6272932607744482e-09 -0.053286444411980355 0
		 -2.0679515313825692e-25 0.99999999999999956 -3.0538597174792621e-08 0 0.053286444411980376 3.049521001809448e-08 0.99857926818151399 0
		 0 0 0 1;
createNode decomposeMatrix -n "forearm_l_fk_ctrl_constrainR_dm";
	rename -uid "EB96F719-4EA3-04E2-E120-508AB4A73EE5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix18";
	rename -uid "555BC913-4BE4-FDF9-5EB4-9AB8EAF0CC8B";
createNode composeMatrix -n "forearm_l_fk_composeScaleMatrix_cm";
	rename -uid "7D09E920-450D-244A-FE4E-C3BD817C030B";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "CB46417F-4A6E-7CE8-AB8A-39AE8F1960A4";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "hand_l_fk_ctrl_constrainR_mm";
	rename -uid "093D94C1-49B0-4AA0-270E-BA87314D6668";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.99943293930340527 8.4542902498338559e-05 0.033671838201283971 0
		 -8.5265788344771683e-05 0.99999999616421953 2.0032624573520802e-05 0 -0.03367183637850997 -2.2892320688725602e-05 0.99943294267841709 0
		 0 0 0 1;
createNode decomposeMatrix -n "hand_l_fk_ctrl_constrainR_dm";
	rename -uid "205DE98C-4889-0322-6417-09B6701E54A6";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix19";
	rename -uid "18AD3759-4F36-60F4-876D-8FB8FB732AC7";
createNode multMatrix -n "upperarm_l_ik_ctrl_matrixSum";
	rename -uid "FB4B5D3C-49B8-F8B5-565D-64970E88A59C";
	setAttr -s 3 ".i";
createNode multMatrix -n "forearm_l_ik_ctrl_matrixSum";
	rename -uid "9D9A648F-4AD1-2E39-423C-EDBD302F6928";
	setAttr -s 3 ".i";
createNode multMatrix -n "arm_l_eff_ik_ctrl_matrixSum";
	rename -uid "E84CA328-40FA-4400-A368-A3B49182D864";
	setAttr -s 3 ".i";
createNode multMatrix -n "hand_l_ik_ctrl_matrixSum";
	rename -uid "3FFC674D-4097-9C59-D9CB-85AFE0E0F536";
	setAttr -s 3 ".i";
createNode multMatrix -n "arm_l_pv_ik_ctrl_matrixSum";
	rename -uid "5F069F1F-4F24-084E-CD96-41B0A52AC60B";
	setAttr -s 3 ".i";
createNode multMatrix -n "upperarm_l_ik_ctrl_constrainT_mm";
	rename -uid "7F923A74-429D-FD67-1BAB-4FABB2B1F2D3";
createNode decomposeMatrix -n "upperarm_l_ik_ctrl_constrainT_dm";
	rename -uid "8920AF16-460F-EE7E-0287-8DBAE3A844AE";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode decomposeMatrix -n "decomposeMatrix20";
	rename -uid "22ACA1EB-4633-D940-36F4-B894D9ADB8B5";
createNode decomposeMatrix -n "decomposeMatrix21";
	rename -uid "3247868A-4D89-D987-4929-91AD92DCDAEE";
createNode decomposeMatrix -n "decomposeMatrix22";
	rename -uid "1F463615-48CD-A6D8-BA29-83B37B04E6CA";
createNode mue_ikTwoBone -n "mue_ikTwoBone2";
	rename -uid "5FB064F0-4153-AF66-ADBA-21911A17666B";
createNode math_Multiply -n "len_up1";
	rename -uid "4BE757D6-426D-57B9-CB6D-B7A32154B79F";
	setAttr ".input2" 22.79762608763544;
createNode math_Multiply -n "len_low1";
	rename -uid "C2F4EC7F-4FB3-0349-6081-2BA34CF576E2";
	setAttr ".input2" 22.839113834525737;
createNode composeMatrix -n "composeMatrix4";
	rename -uid "AE3301B8-418C-7D77-6074-DD811BBD1A0A";
createNode multMatrix -n "multMatrix7";
	rename -uid "8E018617-4C3F-669E-A8DF-0B915FF335EE";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.99648808720384319 -7.6672893739619964e-05 -0.08373461758492258 0
		 7.4847211015374821e-05 0.99999999688788666 -2.4942364627554065e-05 0 0.083734619236734226 1.858746662638173e-05 0.99648808984141168 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix23";
	rename -uid "561CD301-4C86-D0D9-DEBC-FCAB984760E9";
createNode composeMatrix -n "composeMatrix5";
	rename -uid "0658ADDF-4898-CA6F-11A7-499CD237B88D";
createNode multMatrix -n "multMatrix8";
	rename -uid "CBD86B45-44F6-1989-2F7D-308937B0BD5F";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.99857926818151443 -1.6272932607744482e-09 -0.053286444411980355 0
		 -2.0679515313825692e-25 0.99999999999999956 -3.0538597174792621e-08 0 0.053286444411980376 3.049521001809448e-08 0.99857926818151399 0
		 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix24";
	rename -uid "CC290953-4B55-CE6C-CDFD-ABB522FA0D49";
createNode multMatrix -n "hand_l_ik_ctrl_constrainR_mm";
	rename -uid "E017A555-49DA-DA6D-0136-8C9D34734124";
	setAttr -s 6 ".i";
	setAttr ".i[5]" -type "matrix" 0.99943293930340527 8.4542902498338559e-05 0.033671838201283971 0
		 -8.5265788344771683e-05 0.99999999616421953 2.0032624573520802e-05 0 -0.03367183637850997 -2.2892320688725602e-05 0.99943294267841709 0
		 0 0 0 1;
createNode composeMatrix -n "composeMatrix6";
	rename -uid "0F9CF9A0-4308-1DEC-6AA3-C6858777B26A";
createNode decomposeMatrix -n "hand_l_ik_ctrl_constrainR_dm";
	rename -uid "0F004441-4973-84E2-0744-27BA7F57A332";
createNode distanceBetween -n "distanceBetween4";
	rename -uid "CE2729EB-4CFB-64A0-4BE4-A2803E525CD3";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "2AEBC109-45FB-4A63-EA95-6D8178B844EF";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 45.636742 1 1 ;
createNode condition -n "condition2";
	rename -uid "6AE2B3A6-4FB2-38B6-F69F-408397E3DD1B";
	setAttr ".op" 2;
	setAttr ".st" 45.636741638183594;
createNode mue_choiceTransform -n "mue_choiceTransform8";
	rename -uid "41B67D09-4090-B7F9-FA07-B7AE46F20171";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "4B477837-4B1B-EFFC-1BFE-87ADDF8AFF5B";
createNode multiplyDivide -n "multiplyDivide14";
	rename -uid "FE56EE5F-4732-D2A2-A374-D69C63D7105D";
createNode distanceBetween -n "distanceBetween5";
	rename -uid "ACAD361A-4823-5E83-BEE3-98A50C99A94F";
createNode distanceBetween -n "distanceBetween6";
	rename -uid "C2897B70-4CB9-6D6E-31D3-DBA36DD70747";
createNode multiplyDivide -n "multiplyDivide15";
	rename -uid "C521DFF1-4FED-BFB7-1A30-65B2FD909711";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 22.797626 22.839113 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform9";
	rename -uid "3A75B5A6-4138-9A07-9A2B-B29117D5D589";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform10";
	rename -uid "BC811AFA-47BB-1576-41C9-148C12DECB23";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform11";
	rename -uid "DB68268A-4C0D-D056-4464-8C95DCA56304";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform12";
	rename -uid "7B54C9B2-448F-AEBB-BB67-BA84AE985696";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform13";
	rename -uid "4F655F08-46FA-7DE8-7241-15984C67E78F";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse2";
	rename -uid "B5E2B80A-49D9-A87D-ACE7-D78F654B95A1";
createNode objectSet -n "arm_ik_to_fk";
	rename -uid "A4D3A065-48A9-09DB-D587-1F8790263335";
	setAttr ".ihi" 0;
	setAttr -s 7 ".dsm";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "B96BF824-4C21-955B-F964-E3A316665A72";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 2690.7071267922224 157.31868587477933 ;
	setAttr ".tgi[0].vh" -type "double2" 3419.9972435734626 626.33839557087504 ;
	setAttr -s 4 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 2929.658447265625;
	setAttr ".tgi[0].ni[0].y" 319.87664794921875;
	setAttr ".tgi[0].ni[0].nvs" 18304;
	setAttr ".tgi[0].ni[1].x" 2522.857177734375;
	setAttr ".tgi[0].ni[1].y" 427.14285278320312;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 3146.40234375;
	setAttr ".tgi[0].ni[2].y" 418.47738647460938;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 2830;
	setAttr ".tgi[0].ni[3].y" 427.14285278320312;
	setAttr ".tgi[0].ni[3].nvs" 18304;
select -ne :time1;
	setAttr -av -k on ".cch";
	setAttr -av -k on ".fzn";
	setAttr -av -cb on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr ".o" 0;
	setAttr -av ".unw";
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
	setAttr -s 38 ".dsm";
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
connectAttr "pelvis.s" "spine_01.is";
connectAttr "spine_01.s" "spine_02.is";
connectAttr "spine_02.s" "spine_03.is";
connectAttr "spine_03.s" "spine_04.is";
connectAttr "spine_04.s" "neck.is";
connectAttr "neck.s" "head.is";
connectAttr "neck.s" "neck_twist.is";
connectAttr "spine_04.s" "clavicle_l.is";
connectAttr "quatToEuler1.orx" "clavicle_l.rx";
connectAttr "quatToEuler1.ory" "clavicle_l.ry";
connectAttr "quatToEuler1.orz" "clavicle_l.rz";
connectAttr "decomposeMatrix16.otx" "clavicle_l.tx";
connectAttr "decomposeMatrix16.oty" "clavicle_l.ty";
connectAttr "decomposeMatrix16.otz" "clavicle_l.tz";
connectAttr "clavicle_l.s" "upperarm_l.is";
connectAttr "mue_choiceTransform11.osx" "upperarm_l.sx";
connectAttr "mue_choiceTransform11.osy" "upperarm_l.sy";
connectAttr "mue_choiceTransform11.osz" "upperarm_l.sz";
connectAttr "mue_choiceTransform11.otx" "upperarm_l.tx";
connectAttr "mue_choiceTransform11.oty" "upperarm_l.ty";
connectAttr "mue_choiceTransform11.otz" "upperarm_l.tz";
connectAttr "mue_choiceTransform11.orx" "upperarm_l.rx";
connectAttr "mue_choiceTransform11.ory" "upperarm_l.ry";
connectAttr "mue_choiceTransform11.orz" "upperarm_l.rz";
connectAttr "upperarm_l.s" "forearm_l.is";
connectAttr "mue_choiceTransform12.osx" "forearm_l.sx";
connectAttr "mue_choiceTransform12.osy" "forearm_l.sy";
connectAttr "mue_choiceTransform12.osz" "forearm_l.sz";
connectAttr "mue_choiceTransform12.otx" "forearm_l.tx";
connectAttr "mue_choiceTransform12.oty" "forearm_l.ty";
connectAttr "mue_choiceTransform12.otz" "forearm_l.tz";
connectAttr "mue_choiceTransform12.orx" "forearm_l.rx";
connectAttr "mue_choiceTransform12.ory" "forearm_l.ry";
connectAttr "mue_choiceTransform12.orz" "forearm_l.rz";
connectAttr "forearm_l.s" "hand_l.is";
connectAttr "mue_choiceTransform13.osx" "hand_l.sx";
connectAttr "mue_choiceTransform13.osy" "hand_l.sy";
connectAttr "mue_choiceTransform13.osz" "hand_l.sz";
connectAttr "mue_choiceTransform13.otx" "hand_l.tx";
connectAttr "mue_choiceTransform13.oty" "hand_l.ty";
connectAttr "mue_choiceTransform13.otz" "hand_l.tz";
connectAttr "mue_choiceTransform13.orx" "hand_l.rx";
connectAttr "mue_choiceTransform13.ory" "hand_l.ry";
connectAttr "mue_choiceTransform13.orz" "hand_l.rz";
connectAttr "hand_l.s" "index_metacarpal_l.is";
connectAttr "index_metacarpal_l.s" "index_01_l.is";
connectAttr "index_01_l.s" "index_02_l.is";
connectAttr "index_02_l.s" "index_03_l.is";
connectAttr "hand_l.s" "middle_metacarpal_l.is";
connectAttr "middle_metacarpal_l.s" "middle_01_l.is";
connectAttr "middle_01_l.s" "middle_02_l.is";
connectAttr "middle_02_l.s" "middle_03_l.is";
connectAttr "hand_l.s" "pinkey_metacarpal_l.is";
connectAttr "pinkey_metacarpal_l.s" "pinkey_01_l.is";
connectAttr "pinkey_01_l.s" "pinkey_02_l.is";
connectAttr "pinkey_02_l.s" "pinkey_03_l.is";
connectAttr "hand_l.s" "ring_metacarpal_l.is";
connectAttr "ring_metacarpal_l.s" "ring_01_l.is";
connectAttr "ring_01_l.s" "ring_02_l.is";
connectAttr "ring_02_l.s" "ring_03_l.is";
connectAttr "hand_l.s" "thumb_01_l.is";
connectAttr "thumb_01_l.s" "thumb_02_l.is";
connectAttr "thumb_02_l.s" "thumb_03_l.is";
connectAttr "forearm_l.s" "hand_l_fk_ctrl_offset.is";
connectAttr "hand_l_fk_ctrl_offset.s" "hand_l_fk_ctrl_dst.is";
connectAttr "hand_l_fk_ctrl_matrixSum.o" "hand_l_fk_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "hand_l_fk_ctrl.fk";
connectAttr "upperarm_l_fk_ctrl.fk" "hand_l_fk_ctrl.v";
connectAttr "forearm_l.s" "forearm_l_ik_ctrl_offset.is";
connectAttr "forearm_l_ik_ctrl_offset.s" "forearm_l_ik_ctrl_dst.is";
connectAttr "forearm_l_ik_ctrl_matrixSum.o" "forearm_l_ik_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "forearm_l_ik_ctrl.fk";
connectAttr "reverse2.ox" "forearm_l_ik_ctrl.v";
connectAttr "upperarm_l.s" "forearm_l_fk_ctrl_offset.is";
connectAttr "forearm_l_fk_ctrl_offset.s" "forearm_l_fk_ctrl_dst.is";
connectAttr "forearm_l_fk_ctrl_matrixSum.o" "forearm_l_fk_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "forearm_l_fk_ctrl.fk";
connectAttr "upperarm_l_fk_ctrl.fk" "forearm_l_fk_ctrl.v";
connectAttr "clavicle_l.s" "upperarm_l_fk_ctrl_offset.is";
connectAttr "upperarm_l_fk_ctrl_offset.s" "upperarm_l_fk_ctrl_dst.is";
connectAttr "upperarm_l_fk_ctrl_matrixSum.o" "upperarm_l_fk_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "upperarm_l_fk_ctrl.v";
connectAttr "clavicle_l.s" "upperarm_l_ik_ctrl_offset.is";
connectAttr "upperarm_l_ik_ctrl_offset.s" "upperarm_l_ik_ctrl_dst.is";
connectAttr "upperarm_l_ik_ctrl_matrixSum.o" "upperarm_l_ik_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "upperarm_l_ik_ctrl.fk";
connectAttr "reverse2.ox" "upperarm_l_ik_ctrl.v";
connectAttr "clavicle_l.s" "arm_l_eff_ik_ctrl_offset.is";
connectAttr "arm_l_eff_ik_ctrl_offset.s" "arm_l_eff_ik_ctrl_dst.is";
connectAttr "arm_l_eff_ik_ctrl_matrixSum.o" "arm_l_eff_ik_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "arm_l_eff_ik_ctrl.fk";
connectAttr "reverse2.ox" "arm_l_eff_ik_ctrl.v";
connectAttr "hand_l_ik_ctrl_offset.s" "hand_l_ik_ctrl_dst.is";
connectAttr "hand_l_ik_ctrl_matrixSum.o" "hand_l_ik_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "hand_l_ik_ctrl.fk";
connectAttr "reverse2.ox" "hand_l_ik_ctrl.v";
connectAttr "clavicle_l.s" "arm_l_pv_ik_ctrl_offset.is";
connectAttr "arm_l_pv_ik_ctrl_offset.s" "arm_l_pv_ik_ctrl_dst.is";
connectAttr "arm_l_pv_ik_ctrl_matrixSum.o" "arm_l_pv_ik_ctrl.matrixSum";
connectAttr "upperarm_l_fk_ctrl.fk" "arm_l_pv_ik_ctrl.fk";
connectAttr "reverse2.ox" "arm_l_pv_ik_ctrl.v";
connectAttr "spine_04.s" "clavicle_l_ctrl_offset.is";
connectAttr "clavicle_l_ctrl_offset.s" "clavicle_l_ctrl_dst.is";
connectAttr "clavicle_l_ctrl_matrixSum.o" "clavicle_l_ctrl.matrixSum";
connectAttr "spine_04.s" "clavicle_l_ctrl_dummy.is";
connectAttr "clavicle_l_ctrl_dummy.s" "clavicle_l_ctrl_parent_dummy.is";
connectAttr "clavicle_l_ctrl_parent_dummy.s" "clavicle_l_end_ctrl_offset.is";
connectAttr "clavicle_l_end_ctrl_offset.s" "clavicle_l_end_ctrl_dst.is";
connectAttr "clavicle_l_end_ctrl_matrixSum.o" "clavicle_l_end_ctrl.matrixSum";
connectAttr "pelvis.s" "lowerbody.is";
connectAttr "lowerbody_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "lowerbody.sx";
connectAttr "lowerbody_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "lowerbody.sy";
connectAttr "lowerbody_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "lowerbody.sz";
connectAttr "lowerbody_ctrl_constrainR_dm.orx" "lowerbody.rx";
connectAttr "lowerbody_ctrl_constrainR_dm.ory" "lowerbody.ry";
connectAttr "lowerbody_ctrl_constrainR_dm.orz" "lowerbody.rz";
connectAttr "decomposeMatrix12.otx" "lowerbody.tx";
connectAttr "decomposeMatrix12.oty" "lowerbody.ty";
connectAttr "decomposeMatrix12.otz" "lowerbody.tz";
connectAttr "lowerbody.s" "thigh_l.is";
connectAttr "mue_choiceTransform4.osx" "thigh_l.sx";
connectAttr "mue_choiceTransform4.osy" "thigh_l.sy";
connectAttr "mue_choiceTransform4.osz" "thigh_l.sz";
connectAttr "mue_choiceTransform4.otx" "thigh_l.tx";
connectAttr "mue_choiceTransform4.oty" "thigh_l.ty";
connectAttr "mue_choiceTransform4.otz" "thigh_l.tz";
connectAttr "mue_choiceTransform4.orx" "thigh_l.rx";
connectAttr "mue_choiceTransform4.ory" "thigh_l.ry";
connectAttr "mue_choiceTransform4.orz" "thigh_l.rz";
connectAttr "thigh_l.s" "calf_l.is";
connectAttr "mue_choiceTransform5.osx" "calf_l.sx";
connectAttr "mue_choiceTransform5.osy" "calf_l.sy";
connectAttr "mue_choiceTransform5.osz" "calf_l.sz";
connectAttr "mue_choiceTransform5.otx" "calf_l.tx";
connectAttr "mue_choiceTransform5.oty" "calf_l.ty";
connectAttr "mue_choiceTransform5.otz" "calf_l.tz";
connectAttr "mue_choiceTransform5.orx" "calf_l.rx";
connectAttr "mue_choiceTransform5.ory" "calf_l.ry";
connectAttr "mue_choiceTransform5.orz" "calf_l.rz";
connectAttr "calf_l.s" "foot_l.is";
connectAttr "mue_choiceTransform6.osx" "foot_l.sx";
connectAttr "mue_choiceTransform6.osy" "foot_l.sy";
connectAttr "mue_choiceTransform6.osz" "foot_l.sz";
connectAttr "mue_choiceTransform6.otx" "foot_l.tx";
connectAttr "mue_choiceTransform6.oty" "foot_l.ty";
connectAttr "mue_choiceTransform6.otz" "foot_l.tz";
connectAttr "mue_choiceTransform6.orx" "foot_l.rx";
connectAttr "mue_choiceTransform6.ory" "foot_l.ry";
connectAttr "mue_choiceTransform6.orz" "foot_l.rz";
connectAttr "foot_l.s" "ball_l.is";
connectAttr "mue_choiceTransform7.osx" "ball_l.sx";
connectAttr "mue_choiceTransform7.osy" "ball_l.sy";
connectAttr "mue_choiceTransform7.osz" "ball_l.sz";
connectAttr "mue_choiceTransform7.otx" "ball_l.tx";
connectAttr "mue_choiceTransform7.oty" "ball_l.ty";
connectAttr "mue_choiceTransform7.otz" "ball_l.tz";
connectAttr "mue_choiceTransform7.orx" "ball_l.rx";
connectAttr "mue_choiceTransform7.ory" "ball_l.ry";
connectAttr "mue_choiceTransform7.orz" "ball_l.rz";
connectAttr "ball_l.s" "toe_l.is";
connectAttr "foot_l.s" "heel_l.is";
connectAttr "foot_l.s" "ball_l_fk_ctrl_offset.is";
connectAttr "ball_l_fk_ctrl_offset.s" "ball_l_fk_ctrl_dst.is";
connectAttr "ball_l_fk_ctrl_matrixSum.o" "ball_l_fk_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "ball_l_fk_ctrl.fk";
connectAttr "thigh_l_fk_ctrl.fk" "ball_l_fk_ctrl.v";
connectAttr "calf_l.s" "foot_l_fk_ctrl_offset.is";
connectAttr "foot_l_fk_ctrl_offset.s" "foot_l_fk_ctrl_dst.is";
connectAttr "foot_l_fk_ctrl_matrixSum.o" "foot_l_fk_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "foot_l_fk_ctrl.fk";
connectAttr "thigh_l_fk_ctrl.fk" "foot_l_fk_ctrl.v";
connectAttr "calf_l.s" "calf_l_ik_ctrl_offset.is";
connectAttr "calf_l_ik_ctrl_offset.s" "calf_l_ik_ctrl_dst.is";
connectAttr "calf_l_ik_ctrl_matrixSum.o" "calf_l_ik_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "calf_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "calf_l_ik_ctrl.v";
connectAttr "thigh_l.s" "calf_l_fk_ctrl_offset.is";
connectAttr "calf_l_fk_ctrl_offset.s" "calf_l_fk_ctrl_dst.is";
connectAttr "calf_l_fk_ctrl_matrixSum.o" "calf_l_fk_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "calf_l_fk_ctrl.fk";
connectAttr "thigh_l_fk_ctrl.fk" "calf_l_fk_ctrl.v";
connectAttr "lowerbody.s" "thigh_l_fk_ctrl_offset.is";
connectAttr "thigh_l_fk_ctrl_offset.s" "thigh_l_fk_ctrl_dst.is";
connectAttr "thigh_l_fk_ctrl_matrixSum.o" "thigh_l_fk_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "thigh_l_fk_ctrl.v";
connectAttr "lowerbody.s" "thigh_l_ik.is";
connectAttr "mue_choiceTransform2.osx" "thigh_l_ik.sx";
connectAttr "thigh_l_ik_ctrl_constrainT_dm.otx" "thigh_l_ik.tx";
connectAttr "thigh_l_ik_ctrl_constrainT_dm.oty" "thigh_l_ik.ty";
connectAttr "thigh_l_ik_ctrl_constrainT_dm.otz" "thigh_l_ik.tz";
connectAttr "decomposeMatrix8.orx" "thigh_l_ik.rx";
connectAttr "decomposeMatrix8.ory" "thigh_l_ik.ry";
connectAttr "decomposeMatrix8.orz" "thigh_l_ik.rz";
connectAttr "thigh_l_ik.s" "calf_l_ik.is";
connectAttr "mue_choiceTransform3.osx" "calf_l_ik.sx";
connectAttr "decomposeMatrix9.orx" "calf_l_ik.rx";
connectAttr "decomposeMatrix9.ory" "calf_l_ik.ry";
connectAttr "decomposeMatrix9.orz" "calf_l_ik.rz";
connectAttr "calf_l_ik.s" "foot_l_ik.is";
connectAttr "decomposeMatrix10.orx" "foot_l_ik.rx";
connectAttr "decomposeMatrix10.ory" "foot_l_ik.ry";
connectAttr "decomposeMatrix10.orz" "foot_l_ik.rz";
connectAttr "foot_l_ik.s" "ball_l_ik.is";
connectAttr "decomposeMatrix11.orx" "ball_l_ik.rx";
connectAttr "decomposeMatrix11.ory" "ball_l_ik.ry";
connectAttr "decomposeMatrix11.orz" "ball_l_ik.rz";
connectAttr "lowerbody.s" "thigh_l_ik_ctrl_offset.is";
connectAttr "thigh_l_ik_ctrl_offset.s" "thigh_l_ik_ctrl_dst.is";
connectAttr "thigh_l_ik_ctrl_matrixSum.o" "thigh_l_ik_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "thigh_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "thigh_l_ik_ctrl.v";
connectAttr "lowerbody.s" "leg_l_pv_ik_ctrl_offset.is";
connectAttr "leg_l_pv_ik_ctrl_offset.s" "leg_l_pv_ik_ctrl_dst.is";
connectAttr "leg_l_pv_ik_ctrl_matrixSum.o" "leg_l_pv_ik_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "leg_l_pv_ik_ctrl.fk";
connectAttr "reverse1.ox" "leg_l_pv_ik_ctrl.v";
connectAttr "lowerbody.s" "joint1.is";
connectAttr "joint1.s" "joint2.is";
connectAttr "joint2.s" "leg_l_eff_ik_ctrl_offset.is";
connectAttr "leg_l_eff_ik_ctrl_offset.s" "leg_l_eff_ik_ctrl_dst.is";
connectAttr "leg_l_eff_ik_ctrl_matrixSum.o" "leg_l_eff_ik_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "leg_l_eff_ik_ctrl.fk";
connectAttr "reverse1.ox" "leg_l_eff_ik_ctrl.v";
connectAttr "foot_l_ik_ctrl_offset.s" "foot_l_ik_ctrl_dst.is";
connectAttr "foot_l_ik_ctrl_matrixSum.o" "foot_l_ik_ctrl.matrixSum";
connectAttr "thigh_l_fk_ctrl.fk" "foot_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "foot_l_ik_ctrl.v";
connectAttr "heel_l_ik_ctrl_offset.s" "heel_l_ik_ctrl_dst.is";
connectAttr "heel_l_ik_ctrl_matrixSum.o" "heel_l_ik_ctrl.matrixSum";
connectAttr "toe_l_ik_ctrl_offset.s" "toe_l_ik_ctrl_dst.is";
connectAttr "toe_l_ik_ctrl_matrixSum.o" "toe_l_ik_ctrl.matrixSum";
connectAttr "ball_l_ik_ctrl_offset.s" "ball_l_ik_ctrl_dst.is";
connectAttr "ball_l_ik_ctrl_matrixSum.o" "ball_l_ik_ctrl.matrixSum";
connectAttr "multMatrix1.o" "leg_l_ik_eff.matrixSum";
connectAttr "pelvis.s" "lowerbody_ctrl_offset.is";
connectAttr "lowerbody_ctrl_offset.s" "lowerbody_ctrl_dst.is";
connectAttr "lowerbody_ctrl_matrixSum.o" "lowerbody_ctrl.matrixSum";
connectAttr "multiplyDivide1.ox" "thigh_l_fk.sx";
connectAttr "multiplyDivide1.oy" "thigh_l_fk.sy";
connectAttr "multiplyDivide1.oz" "thigh_l_fk.sz";
connectAttr "decomposeMatrix1.otx" "thigh_l_fk.tx";
connectAttr "decomposeMatrix1.oty" "thigh_l_fk.ty";
connectAttr "decomposeMatrix1.otz" "thigh_l_fk.tz";
connectAttr "thigh_l_fk_ctrl_constrainR_dm.orx" "thigh_l_fk.rx";
connectAttr "thigh_l_fk_ctrl_constrainR_dm.ory" "thigh_l_fk.ry";
connectAttr "thigh_l_fk_ctrl_constrainR_dm.orz" "thigh_l_fk.rz";
connectAttr "thigh_l_fk.s" "calf_l_fk.is";
connectAttr "multiplyDivide2.ox" "calf_l_fk.sx";
connectAttr "multiplyDivide2.oy" "calf_l_fk.sy";
connectAttr "multiplyDivide2.oz" "calf_l_fk.sz";
connectAttr "decomposeMatrix2.otx" "calf_l_fk.tx";
connectAttr "decomposeMatrix2.oty" "calf_l_fk.ty";
connectAttr "decomposeMatrix2.otz" "calf_l_fk.tz";
connectAttr "calf_l_fk_ctrl_constrainR_dm.orx" "calf_l_fk.rx";
connectAttr "calf_l_fk_ctrl_constrainR_dm.ory" "calf_l_fk.ry";
connectAttr "calf_l_fk_ctrl_constrainR_dm.orz" "calf_l_fk.rz";
connectAttr "calf_l_fk.s" "foot_l_fk.is";
connectAttr "multiplyDivide3.ox" "foot_l_fk.sx";
connectAttr "multiplyDivide3.oy" "foot_l_fk.sy";
connectAttr "multiplyDivide3.oz" "foot_l_fk.sz";
connectAttr "decomposeMatrix3.otx" "foot_l_fk.tx";
connectAttr "decomposeMatrix3.oty" "foot_l_fk.ty";
connectAttr "decomposeMatrix3.otz" "foot_l_fk.tz";
connectAttr "foot_l_fk_ctrl_constrainR_dm.orx" "foot_l_fk.rx";
connectAttr "foot_l_fk_ctrl_constrainR_dm.ory" "foot_l_fk.ry";
connectAttr "foot_l_fk_ctrl_constrainR_dm.orz" "foot_l_fk.rz";
connectAttr "foot_l_fk.s" "ball_l_fk.is";
connectAttr "multiplyDivide4.ox" "ball_l_fk.sx";
connectAttr "multiplyDivide4.oy" "ball_l_fk.sy";
connectAttr "multiplyDivide4.oz" "ball_l_fk.sz";
connectAttr "decomposeMatrix4.otx" "ball_l_fk.tx";
connectAttr "decomposeMatrix4.oty" "ball_l_fk.ty";
connectAttr "decomposeMatrix4.otz" "ball_l_fk.tz";
connectAttr "ball_l_fk_ctrl_constrainR_dm.orx" "ball_l_fk.rx";
connectAttr "ball_l_fk_ctrl_constrainR_dm.ory" "ball_l_fk.ry";
connectAttr "ball_l_fk_ctrl_constrainR_dm.orz" "ball_l_fk.rz";
connectAttr "multiplyDivide9.ox" "upperarm_l_fk.sx";
connectAttr "multiplyDivide9.oy" "upperarm_l_fk.sy";
connectAttr "multiplyDivide9.oz" "upperarm_l_fk.sz";
connectAttr "upperarm_l_fk_ctrl_constrainR_dm.orx" "upperarm_l_fk.rx";
connectAttr "upperarm_l_fk_ctrl_constrainR_dm.ory" "upperarm_l_fk.ry";
connectAttr "upperarm_l_fk_ctrl_constrainR_dm.orz" "upperarm_l_fk.rz";
connectAttr "decomposeMatrix17.otx" "upperarm_l_fk.tx";
connectAttr "decomposeMatrix17.oty" "upperarm_l_fk.ty";
connectAttr "decomposeMatrix17.otz" "upperarm_l_fk.tz";
connectAttr "upperarm_l_fk.s" "forearm_l_fk.is";
connectAttr "multiplyDivide10.ox" "forearm_l_fk.sx";
connectAttr "multiplyDivide10.oy" "forearm_l_fk.sy";
connectAttr "multiplyDivide10.oz" "forearm_l_fk.sz";
connectAttr "forearm_l_fk_ctrl_constrainR_dm.orx" "forearm_l_fk.rx";
connectAttr "forearm_l_fk_ctrl_constrainR_dm.ory" "forearm_l_fk.ry";
connectAttr "forearm_l_fk_ctrl_constrainR_dm.orz" "forearm_l_fk.rz";
connectAttr "decomposeMatrix18.otx" "forearm_l_fk.tx";
connectAttr "decomposeMatrix18.oty" "forearm_l_fk.ty";
connectAttr "decomposeMatrix18.otz" "forearm_l_fk.tz";
connectAttr "forearm_l_fk.s" "hand_l_fk.is";
connectAttr "multiplyDivide11.ox" "hand_l_fk.sx";
connectAttr "multiplyDivide11.oy" "hand_l_fk.sy";
connectAttr "multiplyDivide11.oz" "hand_l_fk.sz";
connectAttr "hand_l_fk_ctrl_constrainR_dm.orx" "hand_l_fk.rx";
connectAttr "hand_l_fk_ctrl_constrainR_dm.ory" "hand_l_fk.ry";
connectAttr "hand_l_fk_ctrl_constrainR_dm.orz" "hand_l_fk.rz";
connectAttr "decomposeMatrix19.otx" "hand_l_fk.tx";
connectAttr "decomposeMatrix19.oty" "hand_l_fk.ty";
connectAttr "decomposeMatrix19.otz" "hand_l_fk.tz";
connectAttr "mue_choiceTransform9.osx" "upperarm_l_ik.sx";
connectAttr "upperarm_l_ik_ctrl_constrainT_dm.otx" "upperarm_l_ik.tx";
connectAttr "upperarm_l_ik_ctrl_constrainT_dm.oty" "upperarm_l_ik.ty";
connectAttr "upperarm_l_ik_ctrl_constrainT_dm.otz" "upperarm_l_ik.tz";
connectAttr "decomposeMatrix23.orx" "upperarm_l_ik.rx";
connectAttr "decomposeMatrix23.ory" "upperarm_l_ik.ry";
connectAttr "decomposeMatrix23.orz" "upperarm_l_ik.rz";
connectAttr "upperarm_l_ik.s" "forearm_l_ik.is";
connectAttr "mue_choiceTransform10.osx" "forearm_l_ik.sx";
connectAttr "decomposeMatrix24.orx" "forearm_l_ik.rx";
connectAttr "decomposeMatrix24.ory" "forearm_l_ik.ry";
connectAttr "decomposeMatrix24.orz" "forearm_l_ik.rz";
connectAttr "forearm_l_ik.s" "hand_l_ik.is";
connectAttr "hand_l_ik_ctrl_constrainR_dm.orx" "hand_l_ik.rx";
connectAttr "hand_l_ik_ctrl_constrainR_dm.ory" "hand_l_ik.ry";
connectAttr "hand_l_ik_ctrl_constrainR_dm.orz" "hand_l_ik.rz";
connectAttr "BodySG.msg" "materialInfo1.sg";
connectAttr "BodySG1.msg" "materialInfo2.sg";
connectAttr "BodySG2.msg" "materialInfo3.sg";
connectAttr "BodySG4.msg" "materialInfo5.sg";
connectAttr "BodySG5.msg" "materialInfo6.sg";
connectAttr "blinn1SG.msg" "materialInfo7.sg";
connectAttr "standardSurface1SG.msg" "materialInfo8.sg";
connectAttr ":standardSurface1.msg" "materialInfo8.m";
connectAttr ":standardSurface1.msg" "materialInfo8.t" -na;
connectAttr ":standardSurface1.oc" "standardSurface1SG.ss";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG4.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG5.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "standardSurface1SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG8.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG7.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert3SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert4SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG3.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG6.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG9.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG10.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG11.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG12.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG13.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "standardSurface1SG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG14.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG15.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG16.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG17.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG18.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG19.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG20.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert2SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG3.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG4.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG21.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG22.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG23.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG24.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG25.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "standardSurface1SG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG5.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG6.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG26.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG27.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG28.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG29.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG30.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "standardSurface1SG3.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "blinn1SG7.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert2SG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG31.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG33.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG34.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG32.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert3SG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert4SG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert5SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG38.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG37.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert3SG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert4SG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG35.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG36.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "standardSurface2SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG39.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG40.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG41.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG42.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG43.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "BodySG44.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:BodySG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:BodySG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:BodySG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:BodySG3.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:BodySG4.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:BodySG5.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:inf5:blinn1SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body:inf5:body:BodySG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:BodySG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:BodySG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:BodySG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:BodySG3.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:BodySG4.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:BodySG5.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:inf5:blinn1SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body1:inf5:body:BodySG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:BodySG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:BodySG1.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:BodySG2.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:BodySG3.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:BodySG4.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:BodySG5.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:inf5:blinn1SG.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "body2:inf5:body:BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG4.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG5.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "standardSurface1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG8.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG7.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert3SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert4SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG3.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG6.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG9.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG10.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG11.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG12.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG13.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "standardSurface1SG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG14.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG15.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG16.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG17.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG18.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG19.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG20.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert2SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG3.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG4.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG21.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG22.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG23.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG24.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG25.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "standardSurface1SG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG5.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG6.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG26.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG27.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG28.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG29.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG30.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "standardSurface1SG3.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "blinn1SG7.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert2SG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG31.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG33.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG34.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG32.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert3SG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert4SG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert5SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG38.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG37.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert3SG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert4SG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG35.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG36.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "standardSurface2SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG39.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG40.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG41.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG42.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG43.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "BodySG44.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:BodySG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:BodySG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:BodySG3.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:BodySG4.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:BodySG5.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:inf5:blinn1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body:inf5:body:BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:BodySG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:BodySG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:BodySG3.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:BodySG4.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:BodySG5.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:inf5:blinn1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body1:inf5:body:BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:BodySG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:BodySG1.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:BodySG2.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:BodySG3.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:BodySG4.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:BodySG5.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:inf5:blinn1SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "body2:inf5:body:BodySG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "BodySG3.msg" "materialInfo4.sg";
connectAttr "lambert3SG.msg" "materialInfo9.sg";
connectAttr "lambert4SG.msg" "materialInfo10.sg";
connectAttr "BodySG6.msg" "materialInfo11.sg";
connectAttr "BodySG7.msg" "materialInfo12.sg";
connectAttr "BodySG8.msg" "materialInfo13.sg";
connectAttr "BodySG9.msg" "materialInfo14.sg";
connectAttr "BodySG10.msg" "materialInfo15.sg";
connectAttr "BodySG11.msg" "materialInfo16.sg";
connectAttr "BodySG12.msg" "materialInfo17.sg";
connectAttr "BodySG13.msg" "materialInfo18.sg";
connectAttr "blinn1SG1.msg" "materialInfo19.sg";
connectAttr "standardSurface1SG1.msg" "materialInfo20.sg";
connectAttr ":standardSurface1.msg" "materialInfo20.m";
connectAttr ":standardSurface1.msg" "materialInfo20.t" -na;
connectAttr ":standardSurface1.oc" "standardSurface1SG1.ss";
connectAttr "BodySG14.msg" "materialInfo21.sg";
connectAttr "BodySG15.msg" "materialInfo22.sg";
connectAttr "BodySG16.msg" "materialInfo23.sg";
connectAttr "BodySG17.msg" "materialInfo24.sg";
connectAttr "BodySG18.msg" "materialInfo25.sg";
connectAttr "BodySG19.msg" "materialInfo26.sg";
connectAttr "blinn1SG2.msg" "materialInfo27.sg";
connectAttr "BodySG20.msg" "materialInfo28.sg";
connectAttr "lambert2SG.msg" "materialInfo29.sg";
connectAttr "blinn1SG3.msg" "materialInfo30.sg";
connectAttr "BodySG21.msg" "materialInfo31.sg";
connectAttr "BodySG22.msg" "materialInfo32.sg";
connectAttr "BodySG23.msg" "materialInfo33.sg";
connectAttr "BodySG24.msg" "materialInfo34.sg";
connectAttr "BodySG25.msg" "materialInfo35.sg";
connectAttr "blinn1SG4.msg" "materialInfo36.sg";
connectAttr "standardSurface1SG2.msg" "materialInfo37.sg";
connectAttr ":standardSurface1.msg" "materialInfo37.m";
connectAttr ":standardSurface1.msg" "materialInfo37.t" -na;
connectAttr ":standardSurface1.oc" "standardSurface1SG2.ss";
connectAttr "blinn1SG5.msg" "materialInfo38.sg";
connectAttr "BodySG26.msg" "materialInfo39.sg";
connectAttr "BodySG27.msg" "materialInfo40.sg";
connectAttr "BodySG28.msg" "materialInfo41.sg";
connectAttr "BodySG29.msg" "materialInfo42.sg";
connectAttr "BodySG30.msg" "materialInfo43.sg";
connectAttr "blinn1SG6.msg" "materialInfo44.sg";
connectAttr "standardSurface1SG3.msg" "materialInfo45.sg";
connectAttr ":standardSurface1.msg" "materialInfo45.m";
connectAttr ":standardSurface1.msg" "materialInfo45.t" -na;
connectAttr ":standardSurface1.oc" "standardSurface1SG3.ss";
connectAttr "blinn1SG7.msg" "materialInfo46.sg";
connectAttr "BodySG31.msg" "materialInfo47.sg";
connectAttr "BodySG32.msg" "materialInfo48.sg";
connectAttr "BodySG33.msg" "materialInfo49.sg";
connectAttr "BodySG34.msg" "materialInfo50.sg";
connectAttr "lambert2SG1.msg" "materialInfo51.sg";
connectAttr "lambert3SG1.msg" "materialInfo52.sg";
connectAttr "lambert4SG1.msg" "materialInfo53.sg";
connectAttr "lambert5SG.msg" "materialInfo54.sg";
connectAttr "BodySG35.msg" "materialInfo55.sg";
connectAttr "lambert3SG2.msg" "materialInfo56.sg";
connectAttr "lambert4SG2.msg" "materialInfo57.sg";
connectAttr "BodySG36.msg" "materialInfo58.sg";
connectAttr "BodySG37.msg" "materialInfo59.sg";
connectAttr "BodySG38.msg" "materialInfo60.sg";
connectAttr "standardSurface2SG.msg" "materialInfo61.sg";
connectAttr "BodySG39.msg" "materialInfo62.sg";
connectAttr "BodySG40.msg" "materialInfo63.sg";
connectAttr "BodySG41.msg" "materialInfo64.sg";
connectAttr "BodySG42.msg" "materialInfo65.sg";
connectAttr "BodySG43.msg" "materialInfo66.sg";
connectAttr "BodySG44.msg" "materialInfo67.sg";
connectAttr "body:BodySG.msg" "body:materialInfo1.sg";
connectAttr "body:BodySG1.msg" "body:materialInfo2.sg";
connectAttr "body:BodySG2.msg" "body:materialInfo3.sg";
connectAttr "body:BodySG3.msg" "body:materialInfo4.sg";
connectAttr "body:BodySG4.msg" "body:materialInfo5.sg";
connectAttr "body:BodySG5.msg" "body:materialInfo6.sg";
connectAttr "body:inf5:blinn1SG.msg" "body:inf5:materialInfo1.sg";
connectAttr "body:inf5:body:BodySG.msg" "body:inf5:body:materialInfo1.sg";
connectAttr "body1:BodySG.msg" "body1:materialInfo1.sg";
connectAttr "body1:BodySG1.msg" "body1:materialInfo2.sg";
connectAttr "body1:BodySG2.msg" "body1:materialInfo3.sg";
connectAttr "body1:BodySG3.msg" "body1:materialInfo4.sg";
connectAttr "body1:BodySG4.msg" "body1:materialInfo5.sg";
connectAttr "body1:BodySG5.msg" "body1:materialInfo6.sg";
connectAttr "body1:inf5:blinn1SG.msg" "body1:inf5:materialInfo1.sg";
connectAttr "body1:inf5:body:BodySG.msg" "body1:inf5:body:materialInfo1.sg";
connectAttr "body2:BodySG.msg" "body2:materialInfo1.sg";
connectAttr "body2:BodySG1.msg" "body2:materialInfo2.sg";
connectAttr "body2:BodySG2.msg" "body2:materialInfo3.sg";
connectAttr "body2:BodySG3.msg" "body2:materialInfo4.sg";
connectAttr "body2:BodySG4.msg" "body2:materialInfo5.sg";
connectAttr "body2:BodySG5.msg" "body2:materialInfo6.sg";
connectAttr "body2:inf5:blinn1SG.msg" "body2:inf5:materialInfo1.sg";
connectAttr "body2:inf5:body:BodySG.msg" "body2:inf5:body:materialInfo1.sg";
connectAttr "thigh_l_fk_ctrl.m" "thigh_l_fk_ctrl_matrixSum.i[0]";
connectAttr "thigh_l_fk_ctrl_dst.m" "thigh_l_fk_ctrl_matrixSum.i[1]";
connectAttr "thigh_l_fk_ctrl_offset.m" "thigh_l_fk_ctrl_matrixSum.i[2]";
connectAttr "calf_l_fk_ctrl.m" "calf_l_fk_ctrl_matrixSum.i[0]";
connectAttr "calf_l_fk_ctrl_dst.m" "calf_l_fk_ctrl_matrixSum.i[1]";
connectAttr "calf_l_fk_ctrl_offset.m" "calf_l_fk_ctrl_matrixSum.i[2]";
connectAttr "foot_l_fk_ctrl.m" "foot_l_fk_ctrl_matrixSum.i[0]";
connectAttr "foot_l_fk_ctrl_dst.m" "foot_l_fk_ctrl_matrixSum.i[1]";
connectAttr "foot_l_fk_ctrl_offset.m" "foot_l_fk_ctrl_matrixSum.i[2]";
connectAttr "ball_l_fk_ctrl.m" "ball_l_fk_ctrl_matrixSum.i[0]";
connectAttr "ball_l_fk_ctrl_dst.m" "ball_l_fk_ctrl_matrixSum.i[1]";
connectAttr "ball_l_fk_ctrl_offset.m" "ball_l_fk_ctrl_matrixSum.i[2]";
connectAttr "lowerbody.s" "lowerbody_composeScaleMatrix_cm.is";
connectAttr "lowerbody.s" "multiplyDivide1.i1";
connectAttr "thigh_l_fk_ctrl.s" "multiplyDivide1.i2";
connectAttr "thigh_l_fk_ctrl.matrixSum" "thigh_l_fk_ctrl_constrainR_mm.i[0]";
connectAttr "lowerbody_composeScaleMatrix_cm.omat" "thigh_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "thigh_l_fk_ctrl_constrainR_mm.o" "thigh_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "thigh_l_fk_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "thigh_l_fk.s" "thigh_l_fk_composeScaleMatrix_cm.is";
connectAttr "thigh_l_fk.s" "multiplyDivide2.i1";
connectAttr "calf_l_fk_ctrl.s" "multiplyDivide2.i2";
connectAttr "calf_l_fk_ctrl.matrixSum" "calf_l_fk_ctrl_constrainR_mm.i[0]";
connectAttr "thigh_l_fk_composeScaleMatrix_cm.omat" "calf_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "calf_l_fk_ctrl_constrainR_mm.o" "calf_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "calf_l_fk_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "calf_l_fk.s" "calf_l_fk_composeScaleMatrix_cm.is";
connectAttr "calf_l_fk.s" "multiplyDivide3.i1";
connectAttr "foot_l_fk_ctrl.s" "multiplyDivide3.i2";
connectAttr "foot_l_fk_ctrl.matrixSum" "foot_l_fk_ctrl_constrainR_mm.i[0]";
connectAttr "calf_l_fk_composeScaleMatrix_cm.omat" "foot_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "foot_l_fk_ctrl_constrainR_mm.o" "foot_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "foot_l_fk_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "foot_l_fk.s" "foot_l_fk_composeScaleMatrix_cm.is";
connectAttr "foot_l_fk.s" "multiplyDivide4.i1";
connectAttr "ball_l_fk_ctrl.s" "multiplyDivide4.i2";
connectAttr "ball_l_fk_ctrl.matrixSum" "ball_l_fk_ctrl_constrainR_mm.i[0]";
connectAttr "foot_l_fk_composeScaleMatrix_cm.omat" "ball_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "ball_l_fk_ctrl_constrainR_mm.o" "ball_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "ball_l_fk_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "thigh_l_ik_ctrl.m" "thigh_l_ik_ctrl_matrixSum.i[0]";
connectAttr "thigh_l_ik_ctrl_dst.m" "thigh_l_ik_ctrl_matrixSum.i[1]";
connectAttr "thigh_l_ik_ctrl_offset.m" "thigh_l_ik_ctrl_matrixSum.i[2]";
connectAttr "calf_l_ik_ctrl.m" "calf_l_ik_ctrl_matrixSum.i[0]";
connectAttr "calf_l_ik_ctrl_dst.m" "calf_l_ik_ctrl_matrixSum.i[1]";
connectAttr "calf_l_ik_ctrl_offset.m" "calf_l_ik_ctrl_matrixSum.i[2]";
connectAttr "leg_l_eff_ik_ctrl.m" "leg_l_eff_ik_ctrl_matrixSum.i[0]";
connectAttr "leg_l_eff_ik_ctrl_dst.m" "leg_l_eff_ik_ctrl_matrixSum.i[1]";
connectAttr "leg_l_eff_ik_ctrl_offset.m" "leg_l_eff_ik_ctrl_matrixSum.i[2]";
connectAttr "foot_l_ik_ctrl.m" "foot_l_ik_ctrl_matrixSum.i[0]";
connectAttr "foot_l_ik_ctrl_dst.m" "foot_l_ik_ctrl_matrixSum.i[1]";
connectAttr "foot_l_ik_ctrl_offset.m" "foot_l_ik_ctrl_matrixSum.i[2]";
connectAttr "leg_l_pv_ik_ctrl.m" "leg_l_pv_ik_ctrl_matrixSum.i[0]";
connectAttr "leg_l_pv_ik_ctrl_dst.m" "leg_l_pv_ik_ctrl_matrixSum.i[1]";
connectAttr "leg_l_pv_ik_ctrl_offset.m" "leg_l_pv_ik_ctrl_matrixSum.i[2]";
connectAttr "heel_l_ik_ctrl.m" "heel_l_ik_ctrl_matrixSum.i[0]";
connectAttr "heel_l_ik_ctrl_dst.m" "heel_l_ik_ctrl_matrixSum.i[1]";
connectAttr "heel_l_ik_ctrl_offset.m" "heel_l_ik_ctrl_matrixSum.i[2]";
connectAttr "toe_l_ik_ctrl.m" "toe_l_ik_ctrl_matrixSum.i[0]";
connectAttr "toe_l_ik_ctrl_dst.m" "toe_l_ik_ctrl_matrixSum.i[1]";
connectAttr "toe_l_ik_ctrl_offset.m" "toe_l_ik_ctrl_matrixSum.i[2]";
connectAttr "ball_l_ik_ctrl.m" "ball_l_ik_ctrl_matrixSum.i[0]";
connectAttr "ball_l_ik_ctrl_dst.m" "ball_l_ik_ctrl_matrixSum.i[1]";
connectAttr "ball_l_ik_ctrl_offset.m" "ball_l_ik_ctrl_matrixSum.i[2]";
connectAttr "thigh_l_ik_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "leg_l_pv_ik_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "ball_l_ik_ctrl.matrixSum" "multMatrix1.i[1]";
connectAttr "toe_l_ik_ctrl.matrixSum" "multMatrix1.i[2]";
connectAttr "heel_l_ik_ctrl.matrixSum" "multMatrix1.i[3]";
connectAttr "foot_l_ik_ctrl.matrixSum" "multMatrix1.i[4]";
connectAttr "leg_l_eff_ik_ctrl.matrixSum" "multMatrix1.i[5]";
connectAttr "decomposeMatrix5.ot" "mue_ikTwoBone1.tup";
connectAttr "decomposeMatrix7.ot" "mue_ikTwoBone1.teff";
connectAttr "decomposeMatrix6.ot" "mue_ikTwoBone1.tpv";
connectAttr "len_up.output" "mue_ikTwoBone1.lenup";
connectAttr "len_low.output" "mue_ikTwoBone1.lenlow";
connectAttr "leg_l_ik_eff.matrixSum" "decomposeMatrix7.imat";
connectAttr "thigh_l_ik.sx" "len_up.input1";
connectAttr "calf_l_ik.sx" "len_low.input1";
connectAttr "mue_ikTwoBone1.rroot" "composeMatrix1.ir";
connectAttr "composeMatrix1.omat" "multMatrix2.i[0]";
connectAttr "multMatrix2.o" "decomposeMatrix8.imat";
connectAttr "mue_ikTwoBone1.rmid" "composeMatrix2.ir";
connectAttr "composeMatrix2.omat" "multMatrix3.i[0]";
connectAttr "multMatrix3.o" "decomposeMatrix9.imat";
connectAttr "leg_l_ik_eff.matrixSum" "multMatrix4.i[0]";
connectAttr "thigh_l_ik.im" "multMatrix4.i[1]";
connectAttr "calf_l_ik.im" "multMatrix4.i[2]";
connectAttr "composeMatrix3.omat" "multMatrix4.i[3]";
connectAttr "calf_l_ik.s" "composeMatrix3.is";
connectAttr "multMatrix4.o" "decomposeMatrix10.imat";
connectAttr "toe_l_ik_ctrl.matrixSum" "multMatrix5.i[0]";
connectAttr "heel_l_ik_ctrl.matrixSum" "multMatrix5.i[1]";
connectAttr "foot_l_ik_ctrl.matrixSum" "multMatrix5.i[2]";
connectAttr "leg_l_eff_ik_ctrl.matrixSum" "multMatrix5.i[3]";
connectAttr "thigh_l_ik.im" "multMatrix5.i[4]";
connectAttr "calf_l_ik.im" "multMatrix5.i[5]";
connectAttr "foot_l_ik.im" "multMatrix5.i[6]";
connectAttr "multMatrix5.o" "decomposeMatrix11.imat";
connectAttr "thigh_l_ik_ctrl.matrixSum" "thigh_l_ik_ctrl_constrainT_mm.i[0]";
connectAttr "thigh_l_ik_ctrl_constrainT_mm.o" "thigh_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "thigh_l_ik_ctrl.matrixSum" "distanceBetween1.im1";
connectAttr "leg_l_ik_eff.matrixSum" "distanceBetween1.im2";
connectAttr "distanceBetween1.d" "multiplyDivide5.i1x";
connectAttr "distanceBetween1.d" "condition1.ft";
connectAttr "multiplyDivide5.ox" "condition1.ctr";
connectAttr "leg_l_eff_ik_ctrl.stretch" "mue_choiceTransform1.sel";
connectAttr "condition1.ocr" "mue_choiceTransform1.s[1].sx";
connectAttr "thigh_l_ik_ctrl.stretchUp" "multiplyDivide6.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide6.i2x";
connectAttr "calf_l_ik_ctrl.stretchLow" "multiplyDivide7.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide7.i2x";
connectAttr "thigh_l_ik_ctrl.matrixSum" "distanceBetween2.im1";
connectAttr "leg_l_pv_ik_ctrl.matrixSum" "distanceBetween2.im2";
connectAttr "leg_l_pv_ik_ctrl.matrixSum" "distanceBetween3.im1";
connectAttr "leg_l_ik_eff.matrixSum" "distanceBetween3.im2";
connectAttr "distanceBetween2.d" "multiplyDivide8.i1x";
connectAttr "distanceBetween3.d" "multiplyDivide8.i1y";
connectAttr "multiplyDivide6.ox" "mue_choiceTransform2.s[0].sx";
connectAttr "multiplyDivide8.ox" "mue_choiceTransform2.s[1].sx";
connectAttr "leg_l_pv_ik_ctrl.lock" "mue_choiceTransform2.sel";
connectAttr "multiplyDivide7.ox" "mue_choiceTransform3.s[0].sx";
connectAttr "multiplyDivide8.oy" "mue_choiceTransform3.s[1].sx";
connectAttr "leg_l_pv_ik_ctrl.lock" "mue_choiceTransform3.sel";
connectAttr "thigh_l_fk_ctrl.fk" "mue_choiceTransform4.sel";
connectAttr "thigh_l_ik.t" "mue_choiceTransform4.t[0]";
connectAttr "thigh_l_fk.t" "mue_choiceTransform4.t[1]";
connectAttr "thigh_l_ik.r" "mue_choiceTransform4.r[0]";
connectAttr "thigh_l_fk.r" "mue_choiceTransform4.r[1]";
connectAttr "thigh_l_ik.s" "mue_choiceTransform4.s[0]";
connectAttr "thigh_l_fk.s" "mue_choiceTransform4.s[1]";
connectAttr "thigh_l_fk_ctrl.fk" "mue_choiceTransform5.sel";
connectAttr "calf_l_ik.t" "mue_choiceTransform5.t[0]";
connectAttr "calf_l_fk.t" "mue_choiceTransform5.t[1]";
connectAttr "calf_l_ik.r" "mue_choiceTransform5.r[0]";
connectAttr "calf_l_fk.r" "mue_choiceTransform5.r[1]";
connectAttr "calf_l_ik.s" "mue_choiceTransform5.s[0]";
connectAttr "calf_l_fk.s" "mue_choiceTransform5.s[1]";
connectAttr "thigh_l_fk_ctrl.fk" "mue_choiceTransform6.sel";
connectAttr "foot_l_ik.t" "mue_choiceTransform6.t[0]";
connectAttr "foot_l_fk.t" "mue_choiceTransform6.t[1]";
connectAttr "foot_l_ik.r" "mue_choiceTransform6.r[0]";
connectAttr "foot_l_fk.r" "mue_choiceTransform6.r[1]";
connectAttr "foot_l_ik.s" "mue_choiceTransform6.s[0]";
connectAttr "foot_l_fk.s" "mue_choiceTransform6.s[1]";
connectAttr "thigh_l_fk_ctrl.fk" "mue_choiceTransform7.sel";
connectAttr "ball_l_ik.t" "mue_choiceTransform7.t[0]";
connectAttr "ball_l_fk.t" "mue_choiceTransform7.t[1]";
connectAttr "ball_l_ik.r" "mue_choiceTransform7.r[0]";
connectAttr "ball_l_fk.r" "mue_choiceTransform7.r[1]";
connectAttr "ball_l_ik.s" "mue_choiceTransform7.s[0]";
connectAttr "ball_l_fk.s" "mue_choiceTransform7.s[1]";
connectAttr "thigh_l_fk_ctrl.fk" "reverse1.ix";
connectAttr "leg_l_pv_ik_ctrl.iog" "set2.dsm" -na;
connectAttr "leg_l_eff_ik_ctrl.iog" "set2.dsm" -na;
connectAttr "foot_l_ik_ctrl.iog" "set2.dsm" -na;
connectAttr "ball_l_ik_ctrl.iog" "set2.dsm" -na;
connectAttr "toe_l_ik_ctrl.iog" "set2.dsm" -na;
connectAttr "heel_l_ik_ctrl.iog" "set2.dsm" -na;
connectAttr "leg_l_ik_eff.iog" "set2.dsm" -na;
connectAttr "thigh_l_fk_ctrl.iog" "set2.dsm" -na;
connectAttr "calf_l_fk_ctrl.iog" "set2.dsm" -na;
connectAttr "foot_l_fk_ctrl.iog" "set2.dsm" -na;
connectAttr "ball_l_fk_ctrl.iog" "set2.dsm" -na;
connectAttr "lowerbody_ctrl.m" "lowerbody_ctrl_matrixSum.i[0]";
connectAttr "lowerbody_ctrl_dst.m" "lowerbody_ctrl_matrixSum.i[1]";
connectAttr "lowerbody_ctrl_offset.m" "lowerbody_ctrl_matrixSum.i[2]";
connectAttr "pelvis.s" "lowerbody_ctrl_multiplyScaleCtrlCtrlParent_md.i1";
connectAttr "lowerbody_ctrl.s" "lowerbody_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "lowerbody_ctrl.matrixSum" "lowerbody_ctrl_constrainR_mm.i[0]";
connectAttr "lowerbody_ctrl_constrainR_mm.o" "lowerbody_ctrl_constrainR_dm.imat"
		;
connectAttr "lowerbody_ctrl.matrixSum" "decomposeMatrix12.imat";
connectAttr "clavicle_l_ctrl.m" "clavicle_l_ctrl_matrixSum.i[0]";
connectAttr "clavicle_l_ctrl_dst.m" "clavicle_l_ctrl_matrixSum.i[1]";
connectAttr "clavicle_l_ctrl_offset.m" "clavicle_l_ctrl_matrixSum.i[2]";
connectAttr "clavicle_l_end_ctrl.m" "clavicle_l_end_ctrl_matrixSum.i[0]";
connectAttr "clavicle_l_end_ctrl_dst.m" "clavicle_l_end_ctrl_matrixSum.i[1]";
connectAttr "clavicle_l_end_ctrl_offset.m" "clavicle_l_end_ctrl_matrixSum.i[2]";
connectAttr "clavicle_l_end_ctrl.matrixSum" "decomposeMatrix13.imat";
connectAttr "clavicle_l_ctrl.matrixSum" "decomposeMatrix14.imat";
connectAttr "decomposeMatrix13.ot" "math_SubtractVector1.input1";
connectAttr "decomposeMatrix14.ot" "math_SubtractVector1.input2";
connectAttr "math_SubtractVector1.output" "aimMatrix1.pmiv";
connectAttr "aimMatrix1.tmat" "multMatrix6.i[0]";
connectAttr "multMatrix6.o" "decomposeMatrix15.imat";
connectAttr "decomposeMatrix15.or" "decomposeRotate1.r";
connectAttr "decomposeRotate1.obv" "composeRotate1.bv";
connectAttr "decomposeRotate1.obh" "composeRotate1.bh";
connectAttr "composeRotate1.or" "eulerToQuat1.irt";
connectAttr "unitConversion1.o" "axisAngleToQuat1.iang";
connectAttr "clavicle_l_end_ctrl.twist" "unitConversion1.i";
connectAttr "axisAngleToQuat1.oq" "quatProd1.iq1";
connectAttr "eulerToQuat1.oq" "quatProd1.iq2";
connectAttr "quatProd1.oq" "quatToEuler1.iq";
connectAttr "clavicle_l_ctrl.matrixSum" "decomposeMatrix16.imat";
connectAttr "upperarm_l_fk_ctrl.m" "upperarm_l_fk_ctrl_matrixSum.i[0]";
connectAttr "upperarm_l_fk_ctrl_dst.m" "upperarm_l_fk_ctrl_matrixSum.i[1]";
connectAttr "upperarm_l_fk_ctrl_offset.m" "upperarm_l_fk_ctrl_matrixSum.i[2]";
connectAttr "forearm_l_fk_ctrl.m" "forearm_l_fk_ctrl_matrixSum.i[0]";
connectAttr "forearm_l_fk_ctrl_dst.m" "forearm_l_fk_ctrl_matrixSum.i[1]";
connectAttr "forearm_l_fk_ctrl_offset.m" "forearm_l_fk_ctrl_matrixSum.i[2]";
connectAttr "hand_l_fk_ctrl.m" "hand_l_fk_ctrl_matrixSum.i[0]";
connectAttr "hand_l_fk_ctrl_dst.m" "hand_l_fk_ctrl_matrixSum.i[1]";
connectAttr "hand_l_fk_ctrl_offset.m" "hand_l_fk_ctrl_matrixSum.i[2]";
connectAttr "clavicle_l.s" "clavicle_l_composeScaleMatrix_cm.is";
connectAttr "clavicle_l.s" "multiplyDivide9.i1";
connectAttr "upperarm_l_fk_ctrl.s" "multiplyDivide9.i2";
connectAttr "upperarm_l_fk_ctrl.matrixSum" "upperarm_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "clavicle_l_composeScaleMatrix_cm.omat" "upperarm_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "upperarm_l_fk_ctrl_constrainR_mm.o" "upperarm_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "upperarm_l_fk_ctrl.matrixSum" "decomposeMatrix17.imat";
connectAttr "upperarm_l_fk.s" "upperarm_l_fk_composeScaleMatrix_cm.is";
connectAttr "upperarm_l_fk.s" "multiplyDivide10.i1";
connectAttr "forearm_l_fk_ctrl.s" "multiplyDivide10.i2";
connectAttr "forearm_l_fk_ctrl.matrixSum" "forearm_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "upperarm_l_fk_composeScaleMatrix_cm.omat" "forearm_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "forearm_l_fk_ctrl_constrainR_mm.o" "forearm_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "forearm_l_fk_ctrl.matrixSum" "decomposeMatrix18.imat";
connectAttr "forearm_l_fk.s" "forearm_l_fk_composeScaleMatrix_cm.is";
connectAttr "forearm_l_fk.s" "multiplyDivide11.i1";
connectAttr "hand_l_fk_ctrl.s" "multiplyDivide11.i2";
connectAttr "hand_l_fk_ctrl.matrixSum" "hand_l_fk_ctrl_constrainR_mm.i[0]";
connectAttr "forearm_l_fk_composeScaleMatrix_cm.omat" "hand_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "hand_l_fk_ctrl_constrainR_mm.o" "hand_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "hand_l_fk_ctrl.matrixSum" "decomposeMatrix19.imat";
connectAttr "upperarm_l_ik_ctrl.m" "upperarm_l_ik_ctrl_matrixSum.i[0]";
connectAttr "upperarm_l_ik_ctrl_dst.m" "upperarm_l_ik_ctrl_matrixSum.i[1]";
connectAttr "upperarm_l_ik_ctrl_offset.m" "upperarm_l_ik_ctrl_matrixSum.i[2]";
connectAttr "forearm_l_ik_ctrl.m" "forearm_l_ik_ctrl_matrixSum.i[0]";
connectAttr "forearm_l_ik_ctrl_dst.m" "forearm_l_ik_ctrl_matrixSum.i[1]";
connectAttr "forearm_l_ik_ctrl_offset.m" "forearm_l_ik_ctrl_matrixSum.i[2]";
connectAttr "arm_l_eff_ik_ctrl.m" "arm_l_eff_ik_ctrl_matrixSum.i[0]";
connectAttr "arm_l_eff_ik_ctrl_dst.m" "arm_l_eff_ik_ctrl_matrixSum.i[1]";
connectAttr "arm_l_eff_ik_ctrl_offset.m" "arm_l_eff_ik_ctrl_matrixSum.i[2]";
connectAttr "hand_l_ik_ctrl.m" "hand_l_ik_ctrl_matrixSum.i[0]";
connectAttr "hand_l_ik_ctrl_dst.m" "hand_l_ik_ctrl_matrixSum.i[1]";
connectAttr "hand_l_ik_ctrl_offset.m" "hand_l_ik_ctrl_matrixSum.i[2]";
connectAttr "arm_l_pv_ik_ctrl.m" "arm_l_pv_ik_ctrl_matrixSum.i[0]";
connectAttr "arm_l_pv_ik_ctrl_dst.m" "arm_l_pv_ik_ctrl_matrixSum.i[1]";
connectAttr "arm_l_pv_ik_ctrl_offset.m" "arm_l_pv_ik_ctrl_matrixSum.i[2]";
connectAttr "upperarm_l_ik_ctrl.matrixSum" "upperarm_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "upperarm_l_ik_ctrl_constrainT_mm.o" "upperarm_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "upperarm_l_ik_ctrl.matrixSum" "decomposeMatrix20.imat";
connectAttr "arm_l_eff_ik_ctrl.matrixSum" "decomposeMatrix21.imat";
connectAttr "arm_l_pv_ik_ctrl.matrixSum" "decomposeMatrix22.imat";
connectAttr "decomposeMatrix20.ot" "mue_ikTwoBone2.tup";
connectAttr "decomposeMatrix21.ot" "mue_ikTwoBone2.teff";
connectAttr "decomposeMatrix22.ot" "mue_ikTwoBone2.tpv";
connectAttr "len_up1.output" "mue_ikTwoBone2.lenup";
connectAttr "len_low1.output" "mue_ikTwoBone2.lenlow";
connectAttr "upperarm_l_ik.sx" "len_up1.input1";
connectAttr "forearm_l_ik.sx" "len_low1.input1";
connectAttr "mue_ikTwoBone2.rroot" "composeMatrix4.ir";
connectAttr "composeMatrix4.omat" "multMatrix7.i[0]";
connectAttr "multMatrix7.o" "decomposeMatrix23.imat";
connectAttr "mue_ikTwoBone2.rmid" "composeMatrix5.ir";
connectAttr "composeMatrix5.omat" "multMatrix8.i[0]";
connectAttr "multMatrix8.o" "decomposeMatrix24.imat";
connectAttr "hand_l_ik_ctrl.matrixSum" "hand_l_ik_ctrl_constrainR_mm.i[0]";
connectAttr "arm_l_eff_ik_ctrl.matrixSum" "hand_l_ik_ctrl_constrainR_mm.i[1]";
connectAttr "upperarm_l_ik.im" "hand_l_ik_ctrl_constrainR_mm.i[2]";
connectAttr "forearm_l_ik.im" "hand_l_ik_ctrl_constrainR_mm.i[3]";
connectAttr "composeMatrix6.omat" "hand_l_ik_ctrl_constrainR_mm.i[4]";
connectAttr "forearm_l_ik.s" "composeMatrix6.is";
connectAttr "hand_l_ik_ctrl_constrainR_mm.o" "hand_l_ik_ctrl_constrainR_dm.imat"
		;
connectAttr "upperarm_l_ik_ctrl.matrixSum" "distanceBetween4.im1";
connectAttr "arm_l_eff_ik_ctrl.matrixSum" "distanceBetween4.im2";
connectAttr "distanceBetween4.d" "multiplyDivide12.i1x";
connectAttr "distanceBetween4.d" "condition2.ft";
connectAttr "multiplyDivide12.ox" "condition2.ctr";
connectAttr "arm_l_eff_ik_ctrl.stretch" "mue_choiceTransform8.sel";
connectAttr "condition2.ocr" "mue_choiceTransform8.s[1].sx";
connectAttr "upperarm_l_ik_ctrl.stretchUp" "multiplyDivide13.i1x";
connectAttr "mue_choiceTransform8.osx" "multiplyDivide13.i2x";
connectAttr "forearm_l_ik_ctrl.stretchLow" "multiplyDivide14.i1x";
connectAttr "mue_choiceTransform8.osx" "multiplyDivide14.i2x";
connectAttr "upperarm_l_ik_ctrl.matrixSum" "distanceBetween5.im1";
connectAttr "arm_l_pv_ik_ctrl.matrixSum" "distanceBetween5.im2";
connectAttr "arm_l_pv_ik_ctrl.matrixSum" "distanceBetween6.im1";
connectAttr "arm_l_eff_ik_ctrl.matrixSum" "distanceBetween6.im2";
connectAttr "distanceBetween5.d" "multiplyDivide15.i1x";
connectAttr "distanceBetween6.d" "multiplyDivide15.i1y";
connectAttr "multiplyDivide13.ox" "mue_choiceTransform9.s[0].sx";
connectAttr "multiplyDivide15.ox" "mue_choiceTransform9.s[1].sx";
connectAttr "arm_l_pv_ik_ctrl.lock" "mue_choiceTransform9.sel";
connectAttr "multiplyDivide14.ox" "mue_choiceTransform10.s[0].sx";
connectAttr "multiplyDivide15.oy" "mue_choiceTransform10.s[1].sx";
connectAttr "arm_l_pv_ik_ctrl.lock" "mue_choiceTransform10.sel";
connectAttr "upperarm_l_fk_ctrl.fk" "mue_choiceTransform11.sel";
connectAttr "upperarm_l_ik.t" "mue_choiceTransform11.t[0]";
connectAttr "upperarm_l_fk.t" "mue_choiceTransform11.t[1]";
connectAttr "upperarm_l_ik.r" "mue_choiceTransform11.r[0]";
connectAttr "upperarm_l_fk.r" "mue_choiceTransform11.r[1]";
connectAttr "upperarm_l_ik.s" "mue_choiceTransform11.s[0]";
connectAttr "upperarm_l_fk.s" "mue_choiceTransform11.s[1]";
connectAttr "upperarm_l_fk_ctrl.fk" "mue_choiceTransform12.sel";
connectAttr "forearm_l_ik.t" "mue_choiceTransform12.t[0]";
connectAttr "forearm_l_fk.t" "mue_choiceTransform12.t[1]";
connectAttr "forearm_l_ik.r" "mue_choiceTransform12.r[0]";
connectAttr "forearm_l_fk.r" "mue_choiceTransform12.r[1]";
connectAttr "forearm_l_ik.s" "mue_choiceTransform12.s[0]";
connectAttr "forearm_l_fk.s" "mue_choiceTransform12.s[1]";
connectAttr "upperarm_l_fk_ctrl.fk" "mue_choiceTransform13.sel";
connectAttr "hand_l_ik.t" "mue_choiceTransform13.t[0]";
connectAttr "hand_l_fk.t" "mue_choiceTransform13.t[1]";
connectAttr "hand_l_ik.r" "mue_choiceTransform13.r[0]";
connectAttr "hand_l_fk.r" "mue_choiceTransform13.r[1]";
connectAttr "hand_l_ik.s" "mue_choiceTransform13.s[0]";
connectAttr "hand_l_fk.s" "mue_choiceTransform13.s[1]";
connectAttr "upperarm_l_fk_ctrl.fk" "reverse2.ix";
connectAttr "upperarm_l_ik_ctrl.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "arm_l_pv_ik_ctrl.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "arm_l_eff_ik_ctrl.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "hand_l_ik_ctrl.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "upperarm_l.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "forearm_l.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "hand_l.iog" "arm_ik_to_fk.dsm" -na;
connectAttr "joint2.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "lowerbody.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn";
connectAttr "leg_l_eff_ik_ctrl_offset.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn"
		;
connectAttr "joint1.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn";
connectAttr "blinn1SG.pa" ":renderPartition.st" -na;
connectAttr "BodySG.pa" ":renderPartition.st" -na;
connectAttr "BodySG1.pa" ":renderPartition.st" -na;
connectAttr "BodySG2.pa" ":renderPartition.st" -na;
connectAttr "BodySG4.pa" ":renderPartition.st" -na;
connectAttr "BodySG5.pa" ":renderPartition.st" -na;
connectAttr "standardSurface1SG.pa" ":renderPartition.st" -na;
connectAttr "BodySG8.pa" ":renderPartition.st" -na;
connectAttr "BodySG7.pa" ":renderPartition.st" -na;
connectAttr "lambert3SG.pa" ":renderPartition.st" -na;
connectAttr "lambert4SG.pa" ":renderPartition.st" -na;
connectAttr "BodySG3.pa" ":renderPartition.st" -na;
connectAttr "BodySG6.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG1.pa" ":renderPartition.st" -na;
connectAttr "BodySG9.pa" ":renderPartition.st" -na;
connectAttr "BodySG10.pa" ":renderPartition.st" -na;
connectAttr "BodySG11.pa" ":renderPartition.st" -na;
connectAttr "BodySG12.pa" ":renderPartition.st" -na;
connectAttr "BodySG13.pa" ":renderPartition.st" -na;
connectAttr "standardSurface1SG1.pa" ":renderPartition.st" -na;
connectAttr "BodySG14.pa" ":renderPartition.st" -na;
connectAttr "BodySG15.pa" ":renderPartition.st" -na;
connectAttr "BodySG16.pa" ":renderPartition.st" -na;
connectAttr "BodySG17.pa" ":renderPartition.st" -na;
connectAttr "BodySG18.pa" ":renderPartition.st" -na;
connectAttr "BodySG19.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG2.pa" ":renderPartition.st" -na;
connectAttr "BodySG20.pa" ":renderPartition.st" -na;
connectAttr "lambert2SG.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG3.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG4.pa" ":renderPartition.st" -na;
connectAttr "BodySG21.pa" ":renderPartition.st" -na;
connectAttr "BodySG22.pa" ":renderPartition.st" -na;
connectAttr "BodySG23.pa" ":renderPartition.st" -na;
connectAttr "BodySG24.pa" ":renderPartition.st" -na;
connectAttr "BodySG25.pa" ":renderPartition.st" -na;
connectAttr "standardSurface1SG2.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG5.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG6.pa" ":renderPartition.st" -na;
connectAttr "BodySG26.pa" ":renderPartition.st" -na;
connectAttr "BodySG27.pa" ":renderPartition.st" -na;
connectAttr "BodySG28.pa" ":renderPartition.st" -na;
connectAttr "BodySG29.pa" ":renderPartition.st" -na;
connectAttr "BodySG30.pa" ":renderPartition.st" -na;
connectAttr "standardSurface1SG3.pa" ":renderPartition.st" -na;
connectAttr "blinn1SG7.pa" ":renderPartition.st" -na;
connectAttr "lambert2SG1.pa" ":renderPartition.st" -na;
connectAttr "BodySG31.pa" ":renderPartition.st" -na;
connectAttr "BodySG33.pa" ":renderPartition.st" -na;
connectAttr "BodySG34.pa" ":renderPartition.st" -na;
connectAttr "BodySG32.pa" ":renderPartition.st" -na;
connectAttr "lambert3SG1.pa" ":renderPartition.st" -na;
connectAttr "lambert4SG1.pa" ":renderPartition.st" -na;
connectAttr "lambert5SG.pa" ":renderPartition.st" -na;
connectAttr "BodySG38.pa" ":renderPartition.st" -na;
connectAttr "BodySG37.pa" ":renderPartition.st" -na;
connectAttr "lambert3SG2.pa" ":renderPartition.st" -na;
connectAttr "lambert4SG2.pa" ":renderPartition.st" -na;
connectAttr "BodySG35.pa" ":renderPartition.st" -na;
connectAttr "BodySG36.pa" ":renderPartition.st" -na;
connectAttr "standardSurface2SG.pa" ":renderPartition.st" -na;
connectAttr "BodySG39.pa" ":renderPartition.st" -na;
connectAttr "BodySG40.pa" ":renderPartition.st" -na;
connectAttr "BodySG41.pa" ":renderPartition.st" -na;
connectAttr "BodySG42.pa" ":renderPartition.st" -na;
connectAttr "BodySG43.pa" ":renderPartition.st" -na;
connectAttr "BodySG44.pa" ":renderPartition.st" -na;
connectAttr "body:BodySG.pa" ":renderPartition.st" -na;
connectAttr "body:BodySG1.pa" ":renderPartition.st" -na;
connectAttr "body:BodySG2.pa" ":renderPartition.st" -na;
connectAttr "body:BodySG3.pa" ":renderPartition.st" -na;
connectAttr "body:BodySG4.pa" ":renderPartition.st" -na;
connectAttr "body:BodySG5.pa" ":renderPartition.st" -na;
connectAttr "body:inf5:blinn1SG.pa" ":renderPartition.st" -na;
connectAttr "body:inf5:body:BodySG.pa" ":renderPartition.st" -na;
connectAttr "body1:BodySG.pa" ":renderPartition.st" -na;
connectAttr "body1:BodySG1.pa" ":renderPartition.st" -na;
connectAttr "body1:BodySG2.pa" ":renderPartition.st" -na;
connectAttr "body1:BodySG3.pa" ":renderPartition.st" -na;
connectAttr "body1:BodySG4.pa" ":renderPartition.st" -na;
connectAttr "body1:BodySG5.pa" ":renderPartition.st" -na;
connectAttr "body1:inf5:blinn1SG.pa" ":renderPartition.st" -na;
connectAttr "body1:inf5:body:BodySG.pa" ":renderPartition.st" -na;
connectAttr "body2:BodySG.pa" ":renderPartition.st" -na;
connectAttr "body2:BodySG1.pa" ":renderPartition.st" -na;
connectAttr "body2:BodySG2.pa" ":renderPartition.st" -na;
connectAttr "body2:BodySG3.pa" ":renderPartition.st" -na;
connectAttr "body2:BodySG4.pa" ":renderPartition.st" -na;
connectAttr "body2:BodySG5.pa" ":renderPartition.st" -na;
connectAttr "body2:inf5:blinn1SG.pa" ":renderPartition.st" -na;
connectAttr "body2:inf5:body:BodySG.pa" ":renderPartition.st" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pCubeShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape2.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape3.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape4.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape5.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape6.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape7.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape8.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape9.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape10.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape11.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape12.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape13.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape14.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape15.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape16.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape17.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape18.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape19.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape20.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape21.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape22.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape23.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape24.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape25.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape26.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape27.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape28.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape29.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape30.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape31.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape36.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape37.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape38.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape40.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape41.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape42.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape43.iog" ":initialShadingGroup.dsm" -na;
// End of biped.ma
