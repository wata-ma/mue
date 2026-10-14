//Maya ASCII 2023 scene
//Name: biped_primaryAxis.ma
//Last modified: Mon, Jul 13, 2026 02:50:43 PM
//Codeset: 932
requires maya "2023";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t ntsc;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "AD6554C7-4FFE-5428-51AB-79B227BE7E20";
createNode transform -s -n "persp";
	rename -uid "B539BFF6-4180-CC1B-9986-8B94CADB6576";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28.318416857255052 111.96837381273519 281.06248709282391 ;
	setAttr ".r" -type "double3" 11867.061647081808 -3234.9999999837196 4.9885998183184535e-16 ;
	setAttr ".rp" -type "double3" 8.8817841970012523e-16 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".rpt" -type "double3" 1.1730485431923231e-15 -5.8273181769709332e-17 5.2621481053348897e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "22254778-41A8-DB45-468E-D28CE408093D";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999979;
	setAttr ".coi" 290.98310698775504;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" -51.828071924699827 127.84146728193012 1.2685395700610835 ;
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
	setAttr ".t" -type "double3" 18.431257231250033 29.415802798236626 1011.5150324808776 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "86247B75-44C2-0D9B-008F-3A93A0770FEE";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1002.0230035093468;
	setAttr ".ow" 156.99893750985271;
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
	setAttr ".t" -type "double3" 1015.4379867791945 5.4762855695680841 -3.9593441169015713 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "FE18EED4-463A-80A9-5C20-24A55AB31EF0";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1015.4379867791945;
	setAttr ".ow" 107.47614483450494;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" -8.8817841970012523e-15 73.14238900108802 2.6208280158232284 ;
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
	setAttr ".t" -type "double3" 13.537999999999915 -1.2690000000000006 0.86900000000002675 ;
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
	setAttr ".t" -type "double3" 6.3975726681448926 1.2482478218801878e-19 4.1918657588890726e-14 ;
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
	setAttr ".t" -type "double3" 22.797626087634626 -6.0922897375803586e-06 -1.6452839091130045e-11 ;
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
	setAttr ".t" -type "double3" 22.839113834525737 -1.0394984428785392e-08 1.021405182655144e-14 ;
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
createNode joint -n "clavicle_r" -p "spine_04";
	rename -uid "A56D1514-4990-F05D-DAFA-DFB15046F910";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.537679861314601 1.2690000000000272 0.86888848363913951 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 160.69649705237049 5.598126373339519 88.046824926964732 ;
	setAttr ".bps" -type "matrix" 0.99465259533973449 -6.2061571690259776e-05 -0.10327734859247586 0
		 6.2060732929136814e-05 0.9999999980690456 -3.2214468938529528e-06 0 0.10327734859297773 -3.2052474348565063e-06 0.99465259727066957 0
		 1.2690000000000279 128.2763390054223 -0.24248801685393095 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "clavicle_inf";
createNode joint -n "upperarm_r" -p "clavicle_r";
	rename -uid "727F1EF9-431D-5F01-7FB9-1BAC771F2EA0";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".t" -type "double3" 6.3975718078497845 0.00039705112203591852 2.5140443518645306e-07 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.0010687366966712099 4.8032644764633448 0.0043035429589627352 ;
	setAttr ".bps" -type "matrix" 0.99980730684787822 1.2733809335944867e-05 -0.019630308490771409 0
		 -1.2281047634998415e-05 0.99999999965581665 2.3184972895092715e-05 0 0.019630308779248012 -2.2939424555873478e-05 0.99980730666014539 0
		 7.6323622582448962 128.27594196200758 -0.9032123594475655 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "arm_inf";
createNode joint -n "forearm_r" -p "upperarm_r";
	rename -uid "BAEBBE0F-4142-EF49-8331-C195F2BCBAD7";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".t" -type "double3" 22.797632736613615 -0.00029030465546497908 -1.5223145916065661e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -1.749732730876204e-06 3.0545350655088268 0 ;
	setAttr ".bps" -type "matrix" 0.99943287133048209 1.1493352512010884e-05 0.033673959850467838 0
		 -1.2282075643670581e-05 0.99999999965509589 2.3215494166467678e-05 0 -0.033673959572029677 -2.3615914116212294e-05 0.99943287112693546 0
		 30.425595399522297 128.27622617034183 -1.3507367925627878 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "forearm_inf";
createNode joint -n "hand_r" -p "forearm_r";
	rename -uid "1C9033FF-47A7-1BB5-BA18-2B8CA51F3D45";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".t" -type "double3" 22.839152812323345 -0.00026250227068658205 2.1470120779021329e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.0013123775517720827 -1.9296188613996821 -0.0048881416701248744 ;
	setAttr ".bps" -type "matrix" 0.99999999733401357 -7.298358778341332e-05 2.3169687976207221e-06 0
		 7.2983580407636899e-05 0.99999999733163214 3.183325747166237e-06 0 -2.3172011219541044e-06 -3.1831566379568808e-06 0.99999999999224876 0
		 53.251756517806214 128.27648865794094 -0.58165339027893193 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "hand_inf";
createNode joint -n "index_metacarpal_r" -p "hand_r";
	rename -uid "E8580DBB-4998-FA86-0FF7-8EA078E9BFDF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.80832070599170436 -0.22493511700741919 -1.8501918432019253 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999822347462128 -0.00013824272169153938 5.3671337302036477 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99562260768275368 0.093464555158336557 1.9177948246061304e-07 0
		 -2.0477042182956828e-07 1.2940284039127513e-07 0.99999999999997236 0 0.093464555158310578 -0.99562260768278199 1.4797516965081748e-07 0
		 54.060106838083662 128.05131221053412 1.2685392727668807 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index01_inf";
createNode joint -n "index_01_r" -p "index_metacarpal_r";
	rename -uid "49E3EFC4-4D81-E4A5-BB96-18BAD6745270";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 4.5370554148117179 -8.7012157035104565e-07 -5.4102904982755717e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 7.7672600499261746 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99911967871645579 -0.041950775933818268 2.1001870762989575e-07 0
		 -2.0477042182957114e-07 1.2940284039127693e-07 0.99999999999998634 0 -0.041950775933846024 -0.99911967871651164 1.2069864610473613e-07 0
		 58.577305003009329 128.47536637804012 1.268540142879814 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index02_inf";
createNode joint -n "index_02_r" -p "index_01_r";
	rename -uid "571F71DA-4979-9756-8782-89BD750CC198";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 3.5331011807074475 -7.4199142097164383e-07 0.00021652659498272442 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.031271808176956968 -2.2055700959405797 0.028770368795549978 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833844789 -0.003468617960924264 0.00050197086567888569 0
		 -0.00050379345791761636 -0.00052459824183976114 0.99999973549442711 0 -0.0034683537104221243 -0.99999384672418423 -0.00052634248697179021 0
		 62.107280565471363 128.32715068596391 1.2685408780633933 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "index03_inf";
createNode joint -n "index_03_r" -p "index_02_r";
	rename -uid "64CA9559-4864-137E-4180-20BE497E5B76";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.8094101557788491 1.5834659830016307e-06 0.00027615509466727417 ;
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
createNode transform -n "pCube50" -p "index_03_r";
	rename -uid "ECE0269E-4E3A-F80D-CC35-2F94951F491A";
	setAttr ".rp" -type "double3" 0 1.1102230246251565e-15 -1.4210854715202004e-13 ;
	setAttr ".sp" -type "double3" 0 1.1102230246251565e-15 -1.4210854715202004e-13 ;
createNode mesh -n "pCubeShape50" -p "pCube50";
	rename -uid "F43D1B43-4371-0183-0253-109C14E3E613";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3561194 0.57580489 -1.0031636 
		-7.8711472 0.57688278 -1.0105842 -2.3555048 -0.5748862 -1.0031614 -7.8705325 -0.57380831 
		-1.0105821 -2.3624415 -0.57488269 0.99681455 -7.8774691 -0.5738048 0.98939389 -2.3630562 
		0.57580841 0.9968124 -7.8780842 0.5768863 0.98939174;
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
createNode transform -n "pCube51" -p "index_02_r";
	rename -uid "C45DF37A-489F-FAE1-C43C-F4836FC686CF";
	setAttr ".rp" -type "double3" -4.9737991503207013e-14 -1.1102230246251565e-15 2.8421709430404007e-13 ;
	setAttr ".sp" -type "double3" -4.9737991503207013e-14 -1.1102230246251565e-15 2.8421709430404007e-13 ;
createNode mesh -n "pCubeShape51" -p "pCube51";
	rename -uid "9AD75D16-4C97-215D-2255-73820D721A88";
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
createNode transform -n "pCube52" -p "index_01_r";
	rename -uid "64A296A8-424B-6308-9D3A-D48921A74E6A";
	setAttr ".rp" -type "double3" 2.1316282072803006e-14 0 -5.6843418860808015e-14 ;
	setAttr ".sp" -type "double3" 2.1316282072803006e-14 0 -5.6843418860808015e-14 ;
createNode mesh -n "pCubeShape52" -p "pCube52";
	rename -uid "D1055871-44D6-0E59-11BA-ABAF7A1C1236";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4496822 0.44347537 -1.0478685 
		-9.8050404 0.44347656 -1.292675 -2.449682 -0.44347489 -1.0478684 -9.8050404 -0.4434737 
		-1.292675 -2.5335097 -0.44347489 0.94861186 -9.8888674 -0.44347367 0.70380521 -2.53351 
		0.44347537 0.94861186 -9.8888683 0.44347659 0.70380521;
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
createNode transform -n "pCube53" -p "index_metacarpal_r";
	rename -uid "C4BF5FF7-4E8C-0407-3E33-BB85FFD07D66";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 -2.2204460492503131e-15 1.5631940186722204e-13 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 -2.2204460492503131e-15 1.5631940186722204e-13 ;
createNode mesh -n "pCubeShape53" -p "pCube53";
	rename -uid "C269BCEE-4B3E-820E-0E60-70878CE58C4D";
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
createNode joint -n "middle_metacarpal_r" -p "hand_r";
	rename -uid "4B804E71-40BF-6E3A-635B-738FC48AA106";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.79510520791253469 -0.060940929117293763 -0.32716435176332231 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999824411129808 -0.00014263194657149236 6.8449732553179468 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99288095901687323 0.11911087784785591 1.9045636737635064e-07 0
		 -2.1055381803036753e-07 1.5614450821787611e-07 0.99999999999996714 0 0.11911087784782411 -0.99288095901689677 1.8011215909870299e-07 0
		 54.046884128923409 128.21511121111251 -0.25448663623810391 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle01_inf";
createNode joint -n "middle_01_r" -p "middle_metacarpal_r";
	rename -uid "41750E85-49E4-FF14-B92E-A680B79BC6D2";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 4.213213288439178 1.9759649577677507e-07 0.00016161721192986533 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 11.109323555113519 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99722616302186928 -0.074431040464318574 2.2159177431051557e-07 0
		 -2.1055381803037065e-07 1.5614450821787844e-07 0.99999999999998201 0 -0.07443104046435374 -0.99722616302192169 1.4003964898309542e-07 0
		 58.230080292062226 128.71694797386985 -0.2544858338113965 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle02_inf";
createNode joint -n "middle_02_r" -p "middle_01_r";
	rename -uid "D77CE82A-4CFB-74E6-055D-6FBC5702D943";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 4.2064612243097983 6.7895171929066578e-08 9.1539512538929557e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.032212615452269652 -4.069793839659873 0.028821728475189795 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999385833553678 -0.0034686179640692483 0.00050197664888282812 0
		 -0.00050379930033133118 -0.00052461530290322321 0.99999973548253573 0 -0.0034683537019278149 -0.99999384671522151 -0.00052635956819556764 0
		 62.424853320156608 128.40385819193935 -0.25448493112164244 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "middle03_inf";
createNode joint -n "middle_03_r" -p "middle_02_r";
	rename -uid "6168CDE3-4011-4BBF-B75C-BEAE0F73435A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.8979131024445977 5.1136292367193192e-07 -0.00041686681623787081 ;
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
createNode transform -n "pCube54" -p "middle_03_r";
	rename -uid "A0A673D8-4BE1-0281-F92A-2F8465180CE2";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 -1.1102230246251565e-16 2.8421709430404007e-13 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 -1.1102230246251565e-16 2.8421709430404007e-13 ;
createNode mesh -n "pCubeShape54" -p "pCube54";
	rename -uid "FE9308D3-407C-33BB-06F5-F79117D89FD3";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3561194 0.57580489 -1.0031636 
		-7.8711472 0.57688278 -1.0105841 -2.3555048 -0.5748862 -1.0031614 -7.8705325 -0.57380831 
		-1.0105821 -2.3624415 -0.57488269 0.99681455 -7.8774691 -0.5738048 0.98939389 -2.3630562 
		0.57580841 0.9968124 -7.8780842 0.5768863 0.98939174;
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
createNode transform -n "pCube55" -p "middle_02_r";
	rename -uid "EAB6A7A8-4408-E7C2-A799-43B400D0C3FD";
	setAttr ".rp" -type "double3" 4.2632564145606011e-14 -5.5511151231257827e-17 -1.1368683772161603e-13 ;
	setAttr ".sp" -type "double3" 4.2632564145606011e-14 -5.5511151231257827e-17 -1.1368683772161603e-13 ;
createNode mesh -n "pCubeShape55" -p "pCube55";
	rename -uid "3FBA09CC-4D6D-6669-B5C3-BD92DC8B33E6";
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
createNode transform -n "pCube56" -p "middle_01_r";
	rename -uid "89579112-4A8A-2959-C56D-DEB8B414CE03";
	setAttr ".rp" -type "double3" -3.5527136788005009e-14 2.7755575615628914e-16 1.1368683772161603e-13 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-14 2.7755575615628914e-16 1.1368683772161603e-13 ;
createNode mesh -n "pCubeShape56" -p "pCube56";
	rename -uid "52C2489C-4D6F-BE08-46E4-9CB9036EF7A4";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4128957 0.44347537 -1.082346 
		-9.7461748 0.44347659 -1.5158703 -2.4128952 -0.44347489 -1.082346 -9.7461748 -0.44347367 
		-1.5158703 -2.5613446 -0.44347486 0.90657407 -9.8946238 -0.44347364 0.47304976 -2.5613449 
		0.4434754 0.90657401 -9.8946247 0.44347662 0.47304973;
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
createNode transform -n "pCube57" -p "middle_metacarpal_r";
	rename -uid "4BDF0493-4D93-6B36-227C-C3B09E08B8F9";
	setAttr ".rp" -type "double3" -7.1054273576010019e-14 -6.6613381477509392e-16 0 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-14 -6.6613381477509392e-16 0 ;
createNode mesh -n "pCubeShape57" -p "pCube57";
	rename -uid "E2495633-4F0B-A238-3826-DE8DEDBD2668";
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
createNode joint -n "pinkey_metacarpal_r" -p "hand_r";
	rename -uid "CDB9273B-4215-483E-2922-3BBBD2C4EE8B";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.78891507991387044 -0.27094887518308042 2.0270179653891809 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999816097453945 -6.5355694586614339 1.3091636399916067 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99324396929390935 0.022626624395983855 -0.11381763189291749 0
		 0.11378810904758364 0.0025922131645759895 0.99350165911803501 0 0.022774628441404536 -0.99974062451186685 5.9288690399787967e-08 0
		 54.040731620965943 128.00467930756616 -2.6086686231422229 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky01_inf";
createNode joint -n "pinkey_01_r" -p "pinkey_metacarpal_r";
	rename -uid "1878FA91-4901-F849-B5DB-D886D326E859";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.3548673024972118 3.0716513319539729e-06 9.0693208548486837e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -0.95893860754887705 6.5354437553692586 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.9992194537432002 0.039502952561440541 1.9413881572116672e-07 0
		 -1.9645805397761062e-07 5.4828652479733259e-08 0.99999999999999534 0 0.039502952561430674 -0.99921945374326027 6.2546529311352963e-08 0
		 57.372910580951512 128.08058811079107 -2.9905090671743282 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky02_inf";
createNode joint -n "pinkey_02_r" -p "pinkey_01_r";
	rename -uid "19C6F6C6-401E-230C-9CB3-348D541E227F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 3.4207649134355123 -6.6653130303961916e-07 -0.00013041589581064272 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 2.2635329258203445 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997451561 7.1314492032029109e-06 1.9645766296278242e-07 0
		 -1.9645805397761629e-07 5.482865247973484e-08 1.0000000000000242 0 7.1314491923574197e-06 -0.99999999997462563 5.4830053453497214e-08 0
		 60.790997807861942 128.21571812284085 -2.990508403073127 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "pinky03_inf";
createNode joint -n "pinkey_03_r" -p "pinkey_02_r";
	rename -uid "9D00BB63-43A9-DF9A-F674-5AB80206AC00";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.5943999999594567 -3.1379742626569396e-07 -1.1370383106168447e-05 ;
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
createNode transform -n "pCube58" -p "pinkey_03_r";
	rename -uid "FFE2EDB8-4B42-CAB6-51D6-3D87528B0E20";
	setAttr ".rp" -type "double3" -2.8421709430404007e-14 1.7763568394002505e-15 8.5265128291212022e-14 ;
	setAttr ".sp" -type "double3" -2.8421709430404007e-14 1.7763568394002505e-15 8.5265128291212022e-14 ;
createNode mesh -n "pCubeShape58" -p "pCube58";
	rename -uid "4BF1F5F2-401C-A4A1-15A8-45958F895A39";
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
createNode transform -n "pCube59" -p "pinkey_02_r";
	rename -uid "33B4F61F-46A2-0DC0-12F4-69858DE38BB0";
	setAttr ".rp" -type "double3" 2.1316282072803006e-14 2.2204460492503131e-15 5.6843418860808015e-14 ;
	setAttr ".sp" -type "double3" 2.1316282072803006e-14 2.2204460492503131e-15 5.6843418860808015e-14 ;
createNode mesh -n "pCubeShape59" -p "pCube59";
	rename -uid "DF2AB730-4935-7852-9F72-D7988EA6B2E3";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.2320948 0.53734303 -0.99999529 
		-8.1058521 0.53734362 -0.99997491 -2.2320945 -0.53734279 -0.99999529 -8.1058512 -0.53734219 
		-0.99997491 -2.2320805 -0.53734279 1.0000048 -8.1058369 -0.53734219 1.000025 -2.2320807 
		0.53734303 1.0000048 -8.1058378 0.53734362 1.000025;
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
createNode transform -n "pCube60" -p "pinkey_01_r";
	rename -uid "91F96A6E-4464-03A4-AF5B-71BACFAE11CE";
	setAttr ".rp" -type "double3" 4.9737991503207013e-14 -3.5527136788005009e-15 1.5631940186722204e-13 ;
	setAttr ".sp" -type "double3" 4.9737991503207013e-14 -3.5527136788005009e-15 1.5631940186722204e-13 ;
createNode mesh -n "pCubeShape60" -p "pCube60";
	rename -uid "D8943E8B-48F1-8951-4C32-9B800C71056C";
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
createNode transform -n "pCube61" -p "pinkey_metacarpal_r";
	rename -uid "512EC6C2-4514-8F6B-B1FE-F58C0F523955";
	setAttr ".rp" -type "double3" -3.5527136788005009e-14 1.3322676295501878e-15 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-14 1.3322676295501878e-15 1.4210854715202004e-14 ;
createNode mesh -n "pCubeShape61" -p "pCube61";
	rename -uid "3B5A9D49-485D-90B7-BA33-8DB89040A1B8";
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
createNode joint -n "ring_metacarpal_r" -p "hand_r";
	rename -uid "C675F9AB-49D7-7C76-4D9E-86A90BFB12EB";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.78749222521693696 0.073054115308423206 1.0552090571580386 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -89.999818872703699 -0.00012996102697270038 2.6583797832236522 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99892721238350335 0.046307929770987681 1.9387283145851818e-07 0
		 -1.9777841218298291e-07 7.9757539012059937e-08 0.99999999999997902 0 0.046307929770971895 -0.99892721238353688 8.8830684913836982e-08 0
		 54.039255181307951 128.34863051565787 -1.6368633432434896 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring01_inf";
createNode joint -n "ring_01_r" -p "ring_metacarpal_r";
	rename -uid "0050FA81-40D5-E153-843A-ECBEDD1B1257";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.8306913744762454 -7.4270155070443877e-07 -0.00039180747081957179 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 6.2249571733924203 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99805864365950758 -0.062281167430211816 2.0236184646946348e-07 0
		 -1.977784121829859e-07 7.9757539012061141e-08 0.99999999999999412 0 -0.062281167430229267 -0.99805864365956787 6.7284830782820387e-08 0
		 57.865888966288757 128.52602430925634 -1.6368626005671936 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring02_inf";
createNode joint -n "ring_02_r" -p "ring_01_r";
	rename -uid "C936DB3D-4221-E04A-624E-85B52ACB66FC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 4.2057686284918034 -8.5109151171103292e-07 -5.9936235402346938e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.571167643271481 0 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.99999999997451283 7.1314491679741465e-06 1.9777784341238678e-07 0
		 -1.9777841218299188e-07 7.975753901206355e-08 1.0000000000000242 0 7.1314491521257128e-06 -0.99999999997462374 7.9758949436083299e-08 0
		 62.063498297088593 128.26408377981036 -1.6368617473973937 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "ring03_inf";
createNode joint -n "ring_03_r" -p "ring_02_r";
	rename -uid "D017A037-42AB-EB72-C342-5BB0B82EE3AB";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 1.9257999999510602 -3.808816677608462e-07 -1.373374553281792e-05 ;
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
createNode transform -n "pCube62" -p "ring_03_r";
	rename -uid "D6F0BF73-416F-B064-C494-A1B80B53AE55";
	setAttr ".rp" -type "double3" 7.1054273576010019e-14 8.8817841970012523e-16 -2.8421709430404007e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-14 8.8817841970012523e-16 -2.8421709430404007e-14 ;
createNode mesh -n "pCubeShape62" -p "pCube62";
	rename -uid "9B1B1818-40A9-C9F2-A316-2691877CCD83";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.3592989 0.57534558 -0.99999344 
		-7.8743529 0.57534599 -0.99997824 -2.3592987 -0.57534522 -0.99999344 -7.8743525 -0.5753448 
		-0.99997824 -2.3592844 -0.57534522 1.0000066 -7.8743386 -0.5753448 1.0000218 -2.3592846 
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
createNode transform -n "pCube63" -p "ring_02_r";
	rename -uid "1ACA0470-4FE9-8ADC-52DB-ACB609C28382";
	setAttr ".rp" -type "double3" 1.3500311979441904e-13 2.4424906541753444e-15 -8.5265128291212022e-14 ;
	setAttr ".sp" -type "double3" 1.3500311979441904e-13 2.4424906541753444e-15 -8.5265128291212022e-14 ;
createNode mesh -n "pCubeShape63" -p "pCube63";
	rename -uid "7167ACA3-4F6C-D3ED-673C-968E2C67FDCE";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.9717429 0.53734291 -0.99999899 
		-8.1542034 0.53734362 -0.99997425 -1.9717426 -0.53734291 -0.99999899 -8.1542025 -0.53734219 
		-0.99997425 -1.9717283 -0.53734291 1.000001 -8.1541882 -0.53734219 1.0000257 -1.9717286 
		0.53734291 1.000001 -8.1541891 0.53734362 1.0000257;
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
createNode transform -n "pCube64" -p "ring_01_r";
	rename -uid "E262F6E2-4624-5381-5602-CC85456F0866";
	setAttr ".rp" -type "double3" -7.815970093361102e-14 -1.7763568394002505e-15 -3.1263880373444408e-13 ;
	setAttr ".sp" -type "double3" -7.815970093361102e-14 -1.7763568394002505e-15 -3.1263880373444408e-13 ;
createNode mesh -n "pCubeShape64" -p "pCube64";
	rename -uid "D4DDB0AB-4F7F-6180-75A7-0994CC2E3382";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -2.4269269 0.44347534 -1.0697222 
		-9.769908 0.4434765 -1.4327823 -2.4269266 -0.44347492 -1.0697222 -9.769908 -0.44347376 
		-1.4327823 -2.5512471 -0.44347489 0.92251992 -9.894228 -0.44347373 0.55945981 -2.5512474 
		0.44347537 0.92251986 -9.894228 0.44347653 0.55945981;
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
createNode transform -n "pCube65" -p "ring_metacarpal_r";
	rename -uid "1D139F47-4A2A-BAD7-4836-BEAAB2959431";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 -2.2204460492503131e-16 -4.2632564145606011e-14 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 -2.2204460492503131e-16 -4.2632564145606011e-14 ;
createNode mesh -n "pCubeShape65" -p "pCube65";
	rename -uid "6F0CCC73-4FB9-D481-DBF0-96B73A395B2C";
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
createNode joint -n "thumb_01_r" -p "hand_r";
	rename -uid "0C739DD7-48C4-399C-2F0B-1A9D41C6CBC9";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0.71087986023791672 -1.0619448868356187 -1.0157957334364498 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -15.632436786906876 52.250487569097324 -19.172496167259759 ;
	setAttr ".bps" -type "matrix" 0.5782372517782719 -0.20110279318370114 0.79069548324852168 0
		 0.11508963975614288 0.97956029540374512 0.16497273256308939 0 -0.8077103784629267 -0.004392521171751089 0.5895631011868494 0
		 53.962577331790442 127.21449270896295 0.43414143884831879 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb01_inf";
createNode joint -n "thumb_02_r" -p "thumb_01_r";
	rename -uid "E6CFC12C-436A-9BEF-2D1F-B78B772F123C";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 3.5591832554156078 0.00077782018928473917 -5.1829509040146604e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0.25869072031889706 -13.686862571867678 11.540599985425754 ;
	setAttr ".bps" -type "matrix" 0.76394707492413216 5.4678549051613047e-06 0.64527890612118721 0
		 -7.1314491968802775e-06 0.99999999997457567 -3.069238864060117e-08 0 -0.64527890610496441 -4.5783263763043286e-06 0.76394707494372116 0
		 56.020748605751699 126.49868965224695 3.2485341906026246 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb02_inf";
createNode joint -n "thumb_03_r" -p "thumb_02_r";
	rename -uid "4C189F59-4731-448D-4BD7-95B8C2250735";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 2.6967593994563757 -1.4745623730050283e-05 2.8739364879015739e-05 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 1.7922716858067271 0 ;
	setAttr ".bps" -type "matrix" 0.74339163804218633 5.3219885006586912e-06 0.66885639150763809 0
		 -7.1314491968803232e-06 0.99999999997458211 -3.0692388640601369e-08 0 -0.66885639149083242 -4.7470989109895754e-06 0.74339163806128006 0
		 58.080897516189125 126.49870435801607 4.9886686567312299 1;
	setAttr ".sd" 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "thumb03_inf";
createNode transform -n "pCube66" -p "thumb_03_r";
	rename -uid "3E8FCA11-400C-D6E5-4117-D58E6A5252DE";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 2.8421709430404007e-14 -1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 2.8421709430404007e-14 -1.4210854715202004e-14 ;
createNode mesh -n "pCubeShape66" -p "pCube66";
	rename -uid "B58E857A-4BEE-BF9C-B452-A18425D77EE1";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.4476305 -4.192469e-07 
		-0.96067899 -6.1373787 2.4205538e-05 -3.2702298 -1.4476118 -4.1942599e-07 -0.96066219 
		-6.1373601 2.4205359e-05 -3.2702129 -2.4420564 9.1204056e-06 0.14460008 -7.1318045 
		3.3745189e-05 -2.1649506 -2.442075 9.1205848e-06 0.14458328 -7.1318231 3.3745368e-05 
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
createNode transform -n "pCube67" -p "thumb_02_r";
	rename -uid "9A34F379-4D3F-6C21-48A0-699F2BDEC6B6";
	setAttr ".rp" -type "double3" -4.9737991503207013e-14 -2.8421709430404007e-14 -2.1316282072803006e-14 ;
	setAttr ".sp" -type "double3" -4.9737991503207013e-14 -2.8421709430404007e-14 -2.1316282072803006e-14 ;
createNode mesh -n "pCubeShape67" -p "pCube67";
	rename -uid "D3EB7BE4-4C37-86F7-B1BA-72B52CCD8BE0";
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
createNode transform -n "pCube68" -p "thumb_01_r";
	rename -uid "77E3C7EF-4D0B-FC87-F8CB-628ADBAF14CC";
	setAttr ".rp" -type "double3" 5.4178883601707639e-14 2.8421709430404007e-14 7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" 5.4178883601707639e-14 2.8421709430404007e-14 7.1054273576010019e-15 ;
createNode mesh -n "pCubeShape68" -p "pCube68";
	rename -uid "FB907ADD-47CE-E022-3B06-3DBE88456465";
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
createNode transform -n "pCube69" -p "hand_r";
	rename -uid "E9E5608F-4928-10D2-C5A9-AA9E3FF2275A";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 2.8421709430404007e-14 -1.2212453270876722e-15 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 2.8421709430404007e-14 -1.2212453270876722e-15 ;
createNode mesh -n "pCubeShape69" -p "pCube69";
	rename -uid "E101E467-4B98-E4E7-B87F-63BA250E487B";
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
createNode transform -n "pCube70" -p "forearm_r";
	rename -uid "9E6A61A1-4DA9-227A-F9FC-C68E5FD50822";
	setAttr ".rp" -type "double3" 1.7763568394002505e-14 0 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-14 0 0 ;
createNode mesh -n "pCubeShape70" -p "pCube70";
	rename -uid "0E2ADE61-4CE3-E16C-F590-FAA7848C8A55";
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
createNode transform -n "pCube71" -p "upperarm_r";
	rename -uid "74D2F03D-41F9-F356-CD01-248D0F7D509A";
	setAttr ".rp" -type "double3" 0 2.8421709430404007e-14 -9.9920072216264089e-16 ;
	setAttr ".sp" -type "double3" 0 2.8421709430404007e-14 -9.9920072216264089e-16 ;
createNode mesh -n "pCubeShape71" -p "pCube71";
	rename -uid "8B8EA386-4A5A-C135-E68A-BC8D46BA6275";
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
createNode transform -n "pCube72" -p "clavicle_r";
	rename -uid "2F9F9F8D-4E01-6FE1-7640-06928301A7C7";
	setAttr ".rp" -type "double3" 1.5543122344752192e-15 -5.6843418860808015e-14 1.659783421814609e-14 ;
	setAttr ".sp" -type "double3" 1.5543122344752192e-15 -5.6843418860808015e-14 1.659783421814609e-14 ;
createNode mesh -n "pCubeShape72" -p "pCube72";
	rename -uid "40EBCE60-4F54-BA14-65D9-BBBA7176175E";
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
	setAttr ".t" -type "double3" 13.961967970036904 -5.8921896365403086 0.29451617986884987 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -2.9411620027780541 -90.654913453094636 ;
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
	setAttr ".t" -type "double3" 38.016924972778639 4.9737991503207013e-14 1.4210854715202004e-14 ;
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
	setAttr ".t" -type "double3" 41.140485276070876 -3.3750779948604759e-14 1.4721557306529576e-13 ;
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
	setAttr ".t" -type "double3" 13.879675278090922 1.7763568394002505e-15 -2.8421709430404007e-14 ;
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
createNode joint -n "thigh_r" -p "lowerbody";
	rename -uid "001F01F4-46C7-8CFF-4A26-9B8C4CDA7046";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" -13.962 -5.8922254595220522 0.29451390997449689 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -180 -2.9411620027780527 -89.34508654690535 ;
	setAttr ".bps" -type "matrix" -0.01141509084065917 -0.9986175126451744 0.051310419404487342 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 0.00058607566513211109 0.05130707217281838 0.99868275286017028 0
		 7.3349472623841985 91.300451227034799 0.26843890097680356 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "upLeg_inf";
createNode joint -n "calf_r" -p "thigh_r";
	rename -uid "292CA6B2-46F1-D394-B5EA-9081AE8BFF33";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".t" -type "double3" 38.016858680559871 -3.411222016325155e-05 -9.0485785655403106e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -6.407253574011972 0 ;
	setAttr ".bps" -type "matrix" -0.011409344404644309 -0.99811879680152327 -0.060238644836481302 0
		 0.99993467397446234 -0.011430126133079144 4.0946668488847659e-07 0 -0.00068894400496158153 -0.060234705013483929 0.99818400391315465 0
		 6.9009806103374416 53.336084172300417 2.2191032657990126 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "lowLeg_inf";
createNode joint -n "foot_r" -p "calf_r";
	rename -uid "DA92441D-4BCF-9205-E5E4-52A5B053ABC3";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".t" -type "double3" 41.14051925619021 -1.8003298581703575e-05 3.940279744929498e-06 ;
	setAttr -k on ".ro";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 53.239972567763836 0 ;
	setAttr ".bps" -type "matrix" -7.9556718877885437e-06 -0.9999999997729937 1.9766562757476958e-05 0
		 0.99999999996834399 -7.9556691690246226e-06 1.3762404853484133e-07 0 -1.3746679226433588e-07 1.9766563851733587e-05 0.9999999998046325 0
		 6.4315946448485057 12.272992508717692 -0.25914381514656171 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "foot_inf";
createNode joint -n "ball_r" -p "foot_r";
	rename -uid "F0C49667-4188-2C1F-C4C8-2B8E7A2F1CC3";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 13.879661303457176 5.4949896380662722e-05 7.9421786143285544e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 40.215127656077684 0 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode joint -n "toe_r" -p "ball_r";
	rename -uid "7FF76CB5-4182-CE37-B3EA-2FA46766B03F";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 11.789800217185427 -7.4138474479568117e-05 1.2965635012851529e-06 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "pCube44" -p "toe_r";
	rename -uid "AD3C4162-4032-E601-8F43-71BD08154925";
	setAttr ".rp" -type "double3" -2.1316282072803006e-14 -1.0658141036401503e-14 1.6653345369377348e-16 ;
	setAttr ".sp" -type "double3" -2.1316282072803006e-14 -1.0658141036401503e-14 1.6653345369377348e-16 ;
createNode mesh -n "pCubeShape44" -p "pCube44";
	rename -uid "29541F02-46C2-0007-56F8-3EB9F2507AA0";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2521899 2.5759301 -2.5549049 
		-1.2521899 2.5759494 -2.5549049 -1.2521746 -2.6680732 -2.4752617 -1.2521746 -2.6680536 
		-2.4752617 -1.2521747 -2.6000409 1.5001556 -1.2521747 -2.6000214 1.5001554 -1.25219 
		2.6439621 1.4205121 -1.25219 2.6439817 1.4205118;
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
createNode transform -n "pCube45" -p "ball_r";
	rename -uid "8A39FC31-4151-C722-08CC-1381918068B1";
	setAttr ".rp" -type "double3" -5.3290705182007514e-15 5.3290705182007514e-15 -3.0531133177191805e-15 ;
	setAttr ".sp" -type "double3" -5.3290705182007514e-15 5.3290705182007514e-15 -3.0531133177191805e-15 ;
createNode mesh -n "pCubeShape45" -p "pCube45";
	rename -uid "EF5D7512-41B3-324C-FCD6-F2828DD64485";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -1.2558372 3.0455594 -4.0138979 
		5.1991205 3.0456071 -4.0138984 -1.2558175 -3.203896 -3.9112649 5.1991401 -3.2038484 
		-3.9112654 -1.2558178 -3.102211 1.5359721 5.1991401 -3.1021633 1.5359716 -1.2558374 
		3.1472445 1.4333392 5.19912 3.1472921 1.4333386;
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
createNode joint -n "heel_r" -p "foot_r";
	rename -uid "04E627F6-4BC5-A19A-EA96-44AD276DEA90";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".t" -type "double3" 0.14691795819080511 0.10981541832575203 11.610459420569669 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 40.215402977121741 -0.00040035465415067889 ;
	setAttr ".bps" -type "matrix" -5.3729216920525247e-06 3.2607980613869045e-05 0.99999999945391294 0
		 0.99999999477505852 -0.0001020832116779938 5.3762503943079896e-06 0 0.0001020833869308819 0.99999999425787833 -3.2607431958602982e-05 0
		 6.4388463482433282 3.3117992838214345 10.340023568384954 1;
	setAttr ".typ" 18;
	setAttr ".otp" -type "string" "toe_inf";
createNode transform -n "pCube46" -p "heel_r";
	rename -uid "7ED841B4-4955-DBE0-45BB-2C910B161388";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 0 -7.6605388699135801e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 0 -7.6605388699135801e-15 ;
createNode mesh -n "pCubeShape46" -p "pCube46";
	rename -uid "76F39BC3-4BCC-F485-08A3-F994C3283D4D";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  -4.012044 3.6655271 -1.063838 
		-4.012044 3.6655934 -1.0638388 -4.0119605 -3.6884582 -0.93589973 -4.0119605 -3.6883914 
		-0.93590051 -4.011961 -3.66559 1.0638387 -4.011961 -3.6655238 1.063838 -4.0120444 
		3.6883948 0.93590045 -4.0120444 3.6884615 0.93589967;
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
createNode transform -n "pCube47" -p "foot_r";
	rename -uid "1A24F2B3-4CA7-4D75-BE00-D88FA6D342A2";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 -5.3290705182007514e-15 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 -5.3290705182007514e-15 ;
createNode mesh -n "pCubeShape47" -p "pCube47";
	rename -uid "F415A9BD-46B8-928C-90C9-A6BFCF408B83";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  0.37432665 3.728266 -3.674871 
		4.9197731 3.8610046 -3.6760292 0.45903158 -3.7689011 -3.574729 5.004478 -3.6361625 
		-3.5758872 0.45822632 -3.6598222 3.6742735 5.0036726 -3.5270836 3.6731153 0.37352142 
		3.8373449 3.5741315 4.9189677 3.9700835 3.5729728;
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
createNode transform -n "pCube48" -p "calf_r";
	rename -uid "61359BA5-44FB-EBEB-D033-45850EF45C10";
	setAttr ".rp" -type "double3" -2.1316282072803006e-14 -5.3290705182007514e-15 6.7723604502134549e-15 ;
	setAttr ".sp" -type "double3" -2.1316282072803006e-14 -5.3290705182007514e-15 6.7723604502134549e-15 ;
createNode mesh -n "pCubeShape48" -p "pCube48";
	rename -uid "44EFF66E-484E-DE96-0718-46969B8058FE";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.8822685 4.5033159 -3.6898696 
		28.620661 5.2150183 -3.689378 2.0434132 -4.3180847 -3.69963 28.781807 -3.6063817 
		-3.6991384 2.043514 -4.3269148 3.6899917 28.781906 -3.6152122 3.6904833 1.8823693 
		4.4944849 3.6997521 28.620762 5.2061882 3.7002437;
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
createNode transform -n "pCube49" -p "thigh_r";
	rename -uid "CA20C3DC-4AEB-C753-AF56-D6B28300A293";
	setAttr ".rp" -type "double3" 2.8421709430404007e-14 3.5527136788005009e-15 0 ;
	setAttr ".sp" -type "double3" 2.8421709430404007e-14 3.5527136788005009e-15 0 ;
createNode mesh -n "pCubeShape49" -p "pCube49";
	rename -uid "7B9B1C62-482F-5505-7BA3-1B8645DA70F5";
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
	setAttr -s 8 ".pt[0:7]" -type "float3"  1.4404795 4.2121029 -5.0427165 
		28.973539 4.942317 -5.0431447 1.5893173 -4.0667214 -5.035069 29.122375 -3.3365078 
		-5.0354981 1.5891957 -4.0560741 5.042625 29.122255 -3.3258605 5.0421968 1.440358 
		4.2227502 5.0349784 28.973417 4.9529643 5.0345492;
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
	rename -uid "7D4FEEB4-43C9-187B-D133-88A722D9F6A0";
	setAttr -s 93 ".lnk";
	setAttr -s 93 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "CEA8E0E9-49F8-BD8F-CAF4-5FA237FF28E9";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "284B1506-4809-C2BC-6036-4C9E3E8E3A33";
createNode displayLayerManager -n "layerManager";
	rename -uid "D4FE6DBE-4D2B-83DD-D845-52AF85448B93";
	setAttr ".cdl" 1;
	setAttr -s 3 ".dli[1:2]"  1 2;
createNode displayLayer -n "defaultLayer";
	rename -uid "248B0E6F-4A35-5C29-6FA9-E78F8A5A7C77";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "738B8700-4F33-310E-FCB3-F9922AAC88C2";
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
createNode script -n "uiConfigurationScriptNode";
	rename -uid "8076B7D7-4032-7ECD-3D4B-BF9461B87219";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 487\n            -height 340\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 1\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 0\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 486\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 487\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1066\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 1\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 0\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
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
	rename -uid "FB8023F9-4158-911F-E9F6-0CB57593E826";
	setAttr ".b" -type "string" "playbackOptions -min 0 -max 80 -ast 0 -aet 80 ";
	setAttr ".st" 6;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "BA8E8B89-4AD4-9B04-02ED-59A2AF680A4F";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "5F83AD3C-42FD-980F-C888-DB8DAA8E0EEE";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "9A13A9B9-4067-BC8A-064C-8B8007D718C7";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "F56E48C4-4D92-95ED-A691-BBA9EB5C66CC";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "00A2788C-4230-D0EB-626F-0AAAAD50F40E";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 2681.3615005951247 102.38094831269905 ;
	setAttr ".tgi[0].vh" -type "double2" 3719.8287212349069 770.23806463158451 ;
	setAttr -s 5 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 3105.71435546875;
	setAttr ".tgi[0].ni[0].y" 195.71427917480469;
	setAttr ".tgi[0].ni[0].nvs" 18304;
	setAttr ".tgi[0].ni[1].x" 3105.71435546875;
	setAttr ".tgi[0].ni[1].y" 678.5714111328125;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 3105.71435546875;
	setAttr ".tgi[0].ni[2].y" 325.71429443359375;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 2337.142822265625;
	setAttr ".tgi[0].ni[3].y" 470;
	setAttr ".tgi[0].ni[3].nvs" 18304;
	setAttr ".tgi[0].ni[4].x" 3105.71435546875;
	setAttr ".tgi[0].ni[4].y" 548.5714111328125;
	setAttr ".tgi[0].ni[4].nvs" 18304;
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
	setAttr -s 67 ".dsm";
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
connectAttr "clavicle_l.s" "upperarm_l.is";
connectAttr "upperarm_l.s" "forearm_l.is";
connectAttr "forearm_l.s" "hand_l.is";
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
connectAttr "spine_04.s" "clavicle_r.is";
connectAttr "clavicle_r.s" "upperarm_r.is";
connectAttr "upperarm_r.s" "forearm_r.is";
connectAttr "forearm_r.s" "hand_r.is";
connectAttr "hand_r.s" "index_metacarpal_r.is";
connectAttr "index_metacarpal_r.s" "index_01_r.is";
connectAttr "index_01_r.s" "index_02_r.is";
connectAttr "index_02_r.s" "index_03_r.is";
connectAttr "hand_r.s" "middle_metacarpal_r.is";
connectAttr "middle_metacarpal_r.s" "middle_01_r.is";
connectAttr "middle_01_r.s" "middle_02_r.is";
connectAttr "middle_02_r.s" "middle_03_r.is";
connectAttr "hand_r.s" "pinkey_metacarpal_r.is";
connectAttr "pinkey_metacarpal_r.s" "pinkey_01_r.is";
connectAttr "pinkey_01_r.s" "pinkey_02_r.is";
connectAttr "pinkey_02_r.s" "pinkey_03_r.is";
connectAttr "hand_r.s" "ring_metacarpal_r.is";
connectAttr "ring_metacarpal_r.s" "ring_01_r.is";
connectAttr "ring_01_r.s" "ring_02_r.is";
connectAttr "ring_02_r.s" "ring_03_r.is";
connectAttr "hand_r.s" "thumb_01_r.is";
connectAttr "thumb_01_r.s" "thumb_02_r.is";
connectAttr "thumb_02_r.s" "thumb_03_r.is";
connectAttr "pelvis.s" "lowerbody.is";
connectAttr "lowerbody.s" "thigh_l.is";
connectAttr "thigh_l.s" "calf_l.is";
connectAttr "calf_l.s" "foot_l.is";
connectAttr "foot_l.s" "ball_l.is";
connectAttr "ball_l.s" "toe_l.is";
connectAttr "foot_l.s" "heel_l.is";
connectAttr "lowerbody.s" "thigh_r.is";
connectAttr "thigh_r.s" "calf_r.is";
connectAttr "calf_r.s" "foot_r.is";
connectAttr "foot_r.s" "ball_r.is";
connectAttr "ball_r.s" "toe_r.is";
connectAttr "foot_r.s" "heel_r.is";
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
connectAttr ":defaultArnoldDisplayDriver.msg" ":defaultArnoldRenderOptions.drivers"
		 -na;
connectAttr ":defaultArnoldFilter.msg" ":defaultArnoldRenderOptions.filt";
connectAttr ":defaultArnoldDriver.msg" ":defaultArnoldRenderOptions.drvr";
connectAttr "pCube10.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "pCubeShape9.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn";
connectAttr "pCubeShape10.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn";
connectAttr "lowerbody.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn";
connectAttr "pCube9.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[4].dn";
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
connectAttr "pCubeShape44.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape45.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape46.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape47.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape48.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape49.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape50.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape51.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape52.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape53.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape54.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape55.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape56.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape57.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape58.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape59.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape60.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape61.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape62.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape63.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape64.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape65.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape66.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape67.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape68.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape69.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape70.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape71.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCubeShape72.iog" ":initialShadingGroup.dsm" -na;
// End of biped_primaryAxis.ma
