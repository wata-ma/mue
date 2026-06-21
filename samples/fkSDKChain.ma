//Maya ASCII 2023 scene
//Name: fkSDKChain.ma
//Last modified: Mon, Jun 22, 2026 03:37:14 AM
//Codeset: 932
file -rdi 1 -ns "chain" -rfn "chainRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/chain.ma";
file -r -ns "chain" -dr 1 -rfn "chainRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/chain.ma";
requires maya "2023";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "0BEBD1A2-4236-4923-6C29-7E8A1F72542D";
createNode transform -s -n "persp";
	rename -uid "33497411-42B2-F2BD-DCD3-44AC453F8A97";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 129.59553964411975 26.1475042532334 -107.54979703986848 ;
	setAttr ".r" -type "double3" -11.738352729603042 126.99999999999982 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "F1639E43-4C27-4D4D-1779-26A7F5858833";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 138.13105466354892;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "E2C7D8D1-42FD-6910-2FBF-ABB74F065FE3";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "2EFCF95C-46BD-4727-D08B-7E904B4FE904";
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
	rename -uid "1B294201-48B2-6158-288C-F3A77BADD3F4";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "E5C11841-4A41-9102-7A50-33AEF047D3F0";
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
	rename -uid "09F732EF-4514-DB41-BF35-6F8B4C328CAE";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "2C773CAC-4B9E-56CB-7B34-F4AEB5223AE1";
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
createNode transform -n "setup_grp";
	rename -uid "BE862FCA-4CE7-A255-9D46-9F8EF5A97953";
	setAttr ".t" -type "double3" 13.865388007503949 26.678691305304202 -5.8192453954286663 ;
	setAttr ".r" -type "double3" -14.928150669204843 -41.132153236948405 -11.84542999247804 ;
createNode joint -n "joint1_sdk" -p "setup_grp";
	rename -uid "5094BB41-4E77-CFD6-831A-FDB30F34CCBF";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 7.5626861815486848 2.5453798572938431 -44.112809708324136 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.44949083550463764 -0.85049333688541795 -0.27316491852148556 0
		 0.8877452587101955 0.39130115731614878 0.24247012170700705 0 -0.09932947414997699 -0.3514889588543994 0.93090771152061003 0
		 -3.242846609241465 54.855479310419199 9.0987187221744469e-15 1;
createNode joint -n "joint2_sdk" -p "joint1_sdk";
	rename -uid "B4783EFA-453F-30DC-5475-65BE431DC8FA";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 1.8803320166773647 17.81192505805581 -16.861093300935938 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.19113193826093811 -0.9248531568627707 -0.32880879005523006 0
		 0.8727746718218472 0.0068461294172308396 0.48807530437246016 0 -0.44914691850538624 -0.3802627627745977 0.80849692444940446 0
		 0.88465715332465988 47.045721756428392 -2.5083697818503436 1;
createNode joint -n "joint3_sdk" -p "joint2_sdk";
	rename -uid "8EB25307-4352-A763-7A5B-6B9B4B502FC4";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -0.16073438662921125 16.792475875271858 -18.682377114919802 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" -0.053418874986087495 -0.89185955698884378 -0.44914691850538624 0
		 0.66618601658667576 -0.36689240883961166 0.64929665919381163 0 -0.74387002567625915 -0.26453069943492508 0.61374334534630282 0
		 2.1772626830024633 40.791035514149485 -4.7320696202928882 1;
createNode joint -n "joint4_sdk" -p "joint3_sdk";
	rename -uid "56BC80B6-4018-8758-48A7-06AB7168DB8E";
	setAttr ".uoc" 1;
	setAttr ".oc" 3;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 16.461673062174288 21.215884619589062 -15.958639013499756 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" -0.23257223914321173 -0.75847272213088834 -0.60879330101707996 0
		 0.31156032803595907 -0.65107221749803346 0.69212363750728756 0 -0.92132530388242284 -0.028707096431961371 0.38773133358088019 0
		 1.6752118404860608 32.409001221791783 -8.9533226681716265 1;
createNode joint -n "joint5_sdk" -p "joint4_sdk";
	rename -uid "27030AFF-461E-9765-3B3E-F08A26E314D4";
	setAttr ".uoc" 1;
	setAttr ".oc" 4;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 15.5268449015744 10.343159849157848 -23.040302561732819 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" -0.30853474764406241 -0.55283135291618912 -0.77406963816511409 0
		 -0.11629211667289244 -0.78574397270854135 0.60752164813439991 0 -0.94407756730893344 0.27745973506989302 0.17813939013871047 0
		 -0.36996983296763597 25.739183203823462 -14.306897569236311 1;
createNode joint -n "joint6_sdk" -p "joint5_sdk";
	rename -uid "51BA95FA-4F51-6346-2F9C-3A8E8237225C";
	setAttr ".uoc" 1;
	setAttr ".oc" 5;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 21.423244460435516 -2.2803720246206862 -21.028388248581006 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" -0.26528168344756692 -0.31831664907918344 -0.91010996003022882 0
		 -0.52711344563569174 -0.74249791269175969 0.41333795504217757 0 -0.80732709842869421 0.58938218548525911 0.029182110535838857 0
		 -2.7936679840375915 21.396410345505974 -20.387610244699793 1;
createNode joint -n "joint7_sdk" -p "joint6_sdk";
	rename -uid "69CE645D-4DEF-9234-F874-AC8F5AACDCDB";
	setAttr ".uoc" 1;
	setAttr ".oc" 6;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 17.988674627506196 -8.9927689575105738 -26.884124521886761 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" -0.11193752293802509 -0.10440080216705899 -0.98821579802458814 0
		 -0.83423859629736863 -0.53045703626100971 0.15053669695121713 0 -0.53992217532371822 0.84125846515090763 -0.027717131988063057 0
		 -4.1401178601164279 19.78077896403817 -25.006916888775052 1;
createNode joint -n "joint8_sdk" -p "joint7_sdk";
	rename -uid "CE8D8D31-43EE-2405-76F3-29A7493D6D3B";
	setAttr ".uoc" 1;
	setAttr ".oc" 7;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 3.9756933518293952e-15 1.2722218725854067e-14 1.5902773407317584e-14 ;
	setAttr -k on ".jox";
	setAttr -k on ".joy";
	setAttr -k on ".joz";
	setAttr ".bps" -type "matrix" 0.11914892352321611 0.043789440625812581 -0.99191028773419687 0
		 -0.97287779627310211 -0.19435255507586618 -0.12544272738694634 0 -0.1982733656900294 0.97995386076343483 0.019444876774796217 0
		 -4.9684880329699732 19.008182713314834 -32.320000740732901 1;
createNode joint -n "chain:joint8_sdk_ctrl_offset" -p "joint7_sdk";
	rename -uid "B87BDE2F-4C7C-FAB3-C0C0-EFA22BAD08C0";
	setAttr ".t" -type "double3" 7.4002903683349839 1.5987211554602254e-14 1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999967 1 1 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_sdk_ctrl_dst" -p "chain:joint8_sdk_ctrl_offset";
	rename -uid "7B2AFBEA-4F71-8BEB-2216-449A6D9FB5D3";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 2.6645352591003757e-15 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_sdk_ctrl" -p "chain:joint8_sdk_ctrl_dst";
	rename -uid "FCBCDC8A-442F-FA80-6341-F59E130156B7";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 4.4408920985006262e-16 0 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 4.4408920985006262e-16 0 ;
createNode joint -n "chain:joint7_sdk_ctrl_offset" -p "joint6_sdk";
	rename -uid "4447883B-4E50-AF16-2A40-238528B36805";
	setAttr ".t" -type "double3" 9.8476740251131147 -7.9936057773011271e-15 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 17.988674627506199 -8.9927689575105649 -26.884124521886779 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint7_sdk_ctrl_dst" -p "chain:joint7_sdk_ctrl_offset";
	rename -uid "496136C6-413D-3BC5-5D45-819BB5D9F66C";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 -2.2204460492503131e-15 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint7_sdk_ctrl" -p "chain:joint7_sdk_ctrl_dst";
	rename -uid "B07ABDC1-406D-FA6B-967C-53A2CE19C77D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 2.3314683517128287e-15 -1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 2.3314683517128287e-15 -1.4210854715202004e-14 ;
createNode joint -n "chain:joint6_sdk_ctrl_offset" -p "joint5_sdk";
	rename -uid "CB9EB800-456D-206F-231F-C0A7A692CA22";
	setAttr ".t" -type "double3" 7.8555111525591492 -1.5987211554602254e-14 -7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 21.423244460435498 -2.2803720246206853 -21.028388248580999 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint6_sdk_ctrl_dst" -p "chain:joint6_sdk_ctrl_offset";
	rename -uid "C1CD1DC0-44C3-BA87-78E0-96BA999F43F9";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 6.6613381477509392e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint6_sdk_ctrl" -p "chain:joint6_sdk_ctrl_dst";
	rename -uid "BE8DB9B1-45A3-54C1-8C09-E7801E4F9FFD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 2.2204460492503131e-16 0 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 2.2204460492503131e-16 0 ;
createNode joint -n "chain:joint5_sdk_ctrl_offset" -p "joint4_sdk";
	rename -uid "A1672260-43A4-93E4-6B36-D0A04B4D5309";
	setAttr ".t" -type "double3" 8.7937480457172317 1.5987211554602254e-14 3.5527136788005009e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 15.526844901574412 10.34315984915785 -23.040302561732805 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint5_sdk_ctrl_dst" -p "chain:joint5_sdk_ctrl_offset";
	rename -uid "2462313E-464D-F821-E40F-A5A88D021D6D";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint5_sdk_ctrl" -p "chain:joint5_sdk_ctrl_dst";
	rename -uid "45EBB58E-47C1-288E-9FD8-13BA3B18F0F3";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 1.7763568394002505e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 1.7763568394002505e-15 0 ;
createNode joint -n "chain:joint4_sdk_ctrl_offset" -p "joint3_sdk";
	rename -uid "12F0F151-43A7-0DEC-F478-7485F8D844D8";
	setAttr ".t" -type "double3" 9.3983791805266819 0 0 ;
	setAttr ".s" -type "double3" 1 0.99999999999999967 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 16.461673062174292 21.215884619589048 -15.958639013499763 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint4_sdk_ctrl_dst" -p "chain:joint4_sdk_ctrl_offset";
	rename -uid "53ADD242-4506-589B-02EE-E388C2E07105";
	setAttr ".t" -type "double3" -8.3266726846886741e-17 -1.7763568394002505e-15 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint4_sdk_ctrl" -p "chain:joint4_sdk_ctrl_dst";
	rename -uid "103D653D-47D3-8D24-967C-72A6F3C32203";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.1934897514720433e-15 7.1054273576010019e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 1.1934897514720433e-15 7.1054273576010019e-15 3.5527136788005009e-15 ;
createNode joint -n "chain:joint3_sdk_ctrl_offset" -p "joint2_sdk";
	rename -uid "74501558-4F1A-FC5A-A4B3-83B01B186B9A";
	setAttr ".t" -type "double3" 6.7628965699762169 -1.4210854715202004e-14 1.0658141036401503e-14 ;
	setAttr ".jo" -type "double3" -0.16073438662920586 16.792475875271858 -18.682377114919802 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_sdk_ctrl_dst" -p "chain:joint3_sdk_ctrl_offset";
	rename -uid "FF1B4FFB-47BD-9A2D-0E68-55A8C0B38A69";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_sdk_ctrl" -p "chain:joint3_sdk_ctrl_dst";
	rename -uid "8CBCC05D-4499-5CDE-C9BD-D2827238F836";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 0 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint2_sdk_ctrl_offset" -p "joint1_sdk";
	rename -uid "44BB5AF5-4B0A-4BED-A3BB-F48E88D0739F";
	setAttr ".t" -type "double3" 9.1826205042250351 2.1316282072803006e-14 1.7763568394002505e-15 ;
	setAttr ".jo" -type "double3" 1.8803320166773596 17.811925058055813 -16.861093300935941 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint2_sdk_ctrl_dst" -p "chain:joint2_sdk_ctrl_offset";
	rename -uid "085AA7CC-4B32-F087-0670-9B9E2D305549";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint2_sdk_ctrl" -p "chain:joint2_sdk_ctrl_dst";
	rename -uid "23A21E30-4ECA-970F-E062-3F95CF28A89F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint1_sdk_ctrl_offset" -p "setup_grp";
	rename -uid "22375685-4667-7304-A036-12B69EBE7C44";
	setAttr ".t" -type "double3" 5.2223029505443996 7.3506323154239297 -3.3047221328844545 ;
	setAttr ".jo" -type "double3" 7.5626861815486812 2.5453798572938493 -44.112809708324164 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_sdk_ctrl_dst" -p "chain:joint1_sdk_ctrl_offset";
	rename -uid "B8949E23-444B-8FDF-1B47-19B6E8B936C3";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 -7.1054273576010019e-15 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_sdk_ctrl" -p "chain:joint1_sdk_ctrl_dst";
	rename -uid "E18DDAAB-469E-7DB2-6377-7CBCCE4AADB1";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 -3.5527136788005009e-15 ;
createNode fosterParent -n "chainRNfosterParent1";
	rename -uid "4CD9BC54-46C2-948C-E900-54B08ADAA6B0";
createNode joint -n "chain:joint1_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "148C03E9-489C-D2DC-E9FF-2D9887319AD3";
	setAttr ".jo" -type "double3" 7.5626861815486564 2.5453798572938506 -44.11280970832415 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_ctrl_dst" -p "chain:joint1_ctrl_offset";
	rename -uid "DB48ACD3-4106-7908-5F5A-9CA9B559CA27";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -1.0658141036401503e-14 -1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_ctrl" -p "chain:joint1_ctrl_dst";
	rename -uid "8544BD84-46F6-6B4E-BCA2-05BE3300A409";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 -3.5527136788005009e-15 1.7763568394002505e-15 ;
createNode joint -n "chain:joint2_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "B1815931-41B3-17F2-6500-F0878AA64F8F";
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.880332016677364 17.811925058055813 -16.861093300935941 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint2_ctrl_dst" -p "chain:joint2_ctrl_offset";
	rename -uid "5B42A11B-4AFF-35CC-4D84-94B56A19AEFF";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint2_ctrl" -p "chain:joint2_ctrl_dst";
	rename -uid "31081B2E-4F04-131D-B812-5D90ACBB1188";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 5.3290705182007514e-15 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 5.3290705182007514e-15 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint3_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "125564F6-41CE-8B21-1DC6-BABAA966FF3A";
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" -0.16073438662919715 16.792475875271865 -18.682377114919802 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_ctrl_dst" -p "chain:joint3_ctrl_offset";
	rename -uid "6D80E9EC-40C5-0AE4-714C-529D87278F3D";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_ctrl" -p "chain:joint3_ctrl_dst";
	rename -uid "FD5D11DE-4FED-FF70-4EB8-AABF99B941FD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -7.1054273576010019e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -7.1054273576010019e-15 3.5527136788005009e-15 ;
createNode joint -n "chain:joint4_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "9F8E6544-4308-49F2-FBE1-88962876EEA2";
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 16.461673062174324 21.215884619589051 -15.958639013499759 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint4_ctrl_dst" -p "chain:joint4_ctrl_offset";
	rename -uid "B86C6609-4A2E-03FB-D73E-AABE88F70947";
	setAttr ".t" -type "double3" -8.6042284408449632e-16 -3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint4_ctrl" -p "chain:joint4_ctrl_dst";
	rename -uid "A33B4436-4EC3-5F9C-51FF-AA86A95067E0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 8.6042284408449632e-16 -7.1054273576010019e-15 0 ;
	setAttr ".sp" -type "double3" 8.6042284408449632e-16 -7.1054273576010019e-15 0 ;
createNode joint -n "chain:joint5_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "A2F886FF-4BE0-6BDD-6822-49A661BEC6EB";
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 15.5268449015744 10.343159849157828 -23.040302561732805 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint5_ctrl_dst" -p "chain:joint5_ctrl_offset";
	rename -uid "ED6988D4-42FC-077F-7A77-4482FF29B4E2";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint5_ctrl" -p "chain:joint5_ctrl_dst";
	rename -uid "2E851004-4E4A-551D-2B3C-A3A8CE878EDF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 0 3.5527136788005009e-15 ;
createNode joint -n "chain:joint6_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "043827A8-442E-125A-78CC-62AAEC7D697B";
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 21.423244460435495 -2.2803720246206796 -21.028388248580995 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint6_ctrl_dst" -p "chain:joint6_ctrl_offset";
	rename -uid "C9EFDD69-4957-7258-816D-99B0A1980CDD";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint6_ctrl" -p "chain:joint6_ctrl_dst";
	rename -uid "8F1CA47D-4FA8-8672-CEA4-76BA0B23E173";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 2.2204460492503131e-16 0 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 2.2204460492503131e-16 0 ;
createNode joint -n "chain:joint7_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "F95D6BAE-4364-2578-E0CC-0DA61F01EC91";
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" 17.988674627506199 -8.9927689575105649 -26.884124521886779 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint7_ctrl_dst" -p "chain:joint7_ctrl_offset";
	rename -uid "4DCF90C8-48F5-E35E-1207-1BA41EF1EAE9";
	setAttr ".t" -type "double3" 5.3290705182007514e-15 3.1086244689504383e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint7_ctrl" -p "chain:joint7_ctrl_dst";
	rename -uid "112131FC-45BB-7327-970F-C184D92C16F8";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -1.3322676295501878e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -1.3322676295501878e-15 0 ;
createNode joint -n "chain:joint8_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "92EE2FA8-4F77-3DA6-DFCA-05AD77B54F32";
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_ctrl_dst" -p "chain:joint8_ctrl_offset";
	rename -uid "FD2237C0-4EF5-AAE3-7095-DEBB41A81EEE";
	setAttr ".t" -type "double3" 0 1.1102230246251565e-15 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_ctrl" -p "chain:joint8_ctrl_dst";
	rename -uid "7B3530E6-499B-9163-61FF-509DB9FDF838";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode lightLinker -s -n "lightLinker1";
	rename -uid "CF402740-49C5-BEFA-708E-4B907D6A7A6E";
	setAttr -s 8 ".lnk";
	setAttr -s 8 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "C7E7792C-4E6F-B867-808F-99B80A2AB371";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "101DD8BF-4905-1396-F6F0-02B7DCE8A88E";
createNode displayLayerManager -n "layerManager";
	rename -uid "B9C88E07-40E6-849B-5814-19A765F4B07F";
createNode displayLayer -n "defaultLayer";
	rename -uid "EBEA3ABB-4C34-E35A-A201-B9A6D996383B";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "4EAB8E2B-4074-E2E7-45AA-9B8CB3051CA2";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "A6CB1FC7-40A8-5F2F-D73A-7A84E6FA1B7C";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "4401D851-41D5-4FC1-9417-6C8D74F5F8C8";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "2995EAB7-45F3-AF16-AC14-0ABE1D89FE98";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "E9FE6558-47EE-84A6-24A7-51B2E633418D";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "ACED4EF7-473F-EBD3-F3B1-68850D4DB029";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode reference -n "chainRN";
	rename -uid "DEEA1C3F-4B70-045B-EE83-2CBF2D20A329";
	setAttr -s 96 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"chainRN"
		"chainRN" 0
		"chainRN" 104
		0 "|chainRNfosterParent1|chain:joint8_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint7_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint6_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint5_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint4_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint3_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1|chain:joint2" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint2_ctrl_offset" "|chain:root|chain:target_parent|chain:joint1" 
		"-s -r "
		0 "|chainRNfosterParent1|chain:joint1_ctrl_offset" "|chain:root|chain:target_parent" 
		"-s -r "
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[1]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[2]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent.scale" "chainRN.placeHolderList[3]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.scale" "chainRN.placeHolderList[4]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.scale" "chainRN.placeHolderList[5]" 
		""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1.scale" "chainRN.placeHolderList[6]" 
		""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.scaleX" 
		"chainRN.placeHolderList[7]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.scaleY" 
		"chainRN.placeHolderList[8]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.scaleZ" 
		"chainRN.placeHolderList[9]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateX" 
		"chainRN.placeHolderList[10]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateY" 
		"chainRN.placeHolderList[11]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateZ" 
		"chainRN.placeHolderList[12]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateX" 
		"chainRN.placeHolderList[13]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateY" 
		"chainRN.placeHolderList[14]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateZ" 
		"chainRN.placeHolderList[15]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.scale" 
		"chainRN.placeHolderList[16]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.scale" 
		"chainRN.placeHolderList[17]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.scale" 
		"chainRN.placeHolderList[18]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.scaleX" 
		"chainRN.placeHolderList[19]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.scaleY" 
		"chainRN.placeHolderList[20]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.scaleZ" 
		"chainRN.placeHolderList[21]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateX" 
		"chainRN.placeHolderList[22]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateY" 
		"chainRN.placeHolderList[23]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateZ" 
		"chainRN.placeHolderList[24]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateX" 
		"chainRN.placeHolderList[25]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateY" 
		"chainRN.placeHolderList[26]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateZ" 
		"chainRN.placeHolderList[27]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.scale" 
		"chainRN.placeHolderList[28]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.scale" 
		"chainRN.placeHolderList[29]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.scale" 
		"chainRN.placeHolderList[30]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.scaleX" 
		"chainRN.placeHolderList[31]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.scaleY" 
		"chainRN.placeHolderList[32]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.scaleZ" 
		"chainRN.placeHolderList[33]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateX" 
		"chainRN.placeHolderList[34]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateY" 
		"chainRN.placeHolderList[35]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateZ" 
		"chainRN.placeHolderList[36]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateX" 
		"chainRN.placeHolderList[37]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateY" 
		"chainRN.placeHolderList[38]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateZ" 
		"chainRN.placeHolderList[39]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.scale" 
		"chainRN.placeHolderList[40]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.scale" 
		"chainRN.placeHolderList[41]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.scale" 
		"chainRN.placeHolderList[42]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.scaleX" 
		"chainRN.placeHolderList[43]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.scaleY" 
		"chainRN.placeHolderList[44]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.scaleZ" 
		"chainRN.placeHolderList[45]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateX" 
		"chainRN.placeHolderList[46]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateY" 
		"chainRN.placeHolderList[47]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateZ" 
		"chainRN.placeHolderList[48]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateX" 
		"chainRN.placeHolderList[49]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateY" 
		"chainRN.placeHolderList[50]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateZ" 
		"chainRN.placeHolderList[51]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.scale" 
		"chainRN.placeHolderList[52]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.scale" 
		"chainRN.placeHolderList[53]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.scale" 
		"chainRN.placeHolderList[54]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.scaleX" 
		"chainRN.placeHolderList[55]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.scaleY" 
		"chainRN.placeHolderList[56]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.scaleZ" 
		"chainRN.placeHolderList[57]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateX" 
		"chainRN.placeHolderList[58]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateY" 
		"chainRN.placeHolderList[59]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateZ" 
		"chainRN.placeHolderList[60]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateX" 
		"chainRN.placeHolderList[61]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateY" 
		"chainRN.placeHolderList[62]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateZ" 
		"chainRN.placeHolderList[63]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.scale" 
		"chainRN.placeHolderList[64]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.scale" 
		"chainRN.placeHolderList[65]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.scale" 
		"chainRN.placeHolderList[66]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.scaleX" 
		"chainRN.placeHolderList[67]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.scaleY" 
		"chainRN.placeHolderList[68]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.scaleZ" 
		"chainRN.placeHolderList[69]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateX" 
		"chainRN.placeHolderList[70]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateY" 
		"chainRN.placeHolderList[71]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateZ" 
		"chainRN.placeHolderList[72]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateX" 
		"chainRN.placeHolderList[73]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateY" 
		"chainRN.placeHolderList[74]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateZ" 
		"chainRN.placeHolderList[75]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.scale" 
		"chainRN.placeHolderList[76]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.scale" 
		"chainRN.placeHolderList[77]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.scale" 
		"chainRN.placeHolderList[78]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.scaleX" 
		"chainRN.placeHolderList[79]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.scaleY" 
		"chainRN.placeHolderList[80]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.scaleZ" 
		"chainRN.placeHolderList[81]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateX" 
		"chainRN.placeHolderList[82]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateY" 
		"chainRN.placeHolderList[83]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateZ" 
		"chainRN.placeHolderList[84]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateX" 
		"chainRN.placeHolderList[85]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateY" 
		"chainRN.placeHolderList[86]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateZ" 
		"chainRN.placeHolderList[87]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.scaleX" 
		"chainRN.placeHolderList[88]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.scaleY" 
		"chainRN.placeHolderList[89]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.scaleZ" 
		"chainRN.placeHolderList[90]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateX" 
		"chainRN.placeHolderList[91]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateY" 
		"chainRN.placeHolderList[92]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateZ" 
		"chainRN.placeHolderList[93]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateX" 
		"chainRN.placeHolderList[94]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateY" 
		"chainRN.placeHolderList[95]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateZ" 
		"chainRN.placeHolderList[96]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode multMatrix -n "chain:joint1_sdk_ctrl_matrixSum";
	rename -uid "94D397E4-45A1-888F-AB30-3987A80FDE84";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint2_sdk_ctrl_matrixSum";
	rename -uid "1316DB2B-4215-4B63-71B4-CAAC30D359C6";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_sdk_ctrl_matrixSum";
	rename -uid "86AFC80F-48F4-4D2B-9AD3-8ABC29B95544";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint4_sdk_ctrl_matrixSum";
	rename -uid "C8C92859-4D08-F3CB-6913-0F9240DB02BF";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint5_sdk_ctrl_matrixSum";
	rename -uid "2B4BB81F-42D4-3628-CA2E-CC9BEFB6A366";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint6_sdk_ctrl_matrixSum";
	rename -uid "2C7FC2FA-4637-1816-7C17-98A7E46AF7C0";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint7_sdk_ctrl_matrixSum";
	rename -uid "BDFEED28-45D3-DD17-E686-3B8406AC7912";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_sdk_ctrl_matrixSum";
	rename -uid "876FA7F0-40F8-420D-FC0D-2B84495AAFB9";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint1_ctrl_matrixSum";
	rename -uid "AEB39502-4A70-D3E6-65D9-2E8D67E401D2";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint2_ctrl_matrixSum";
	rename -uid "70BCA56B-44AC-D5E9-5CED-ADBABDAFF54C";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_ctrl_matrixSum";
	rename -uid "D8162C3A-4611-DC1D-37E1-84B00648B2B4";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint4_ctrl_matrixSum";
	rename -uid "F8C3D4B9-4265-D592-0750-1DBE906263EF";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint5_ctrl_matrixSum";
	rename -uid "9A238B3D-40BB-66B6-1A15-79B42A64F42D";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint6_ctrl_matrixSum";
	rename -uid "DB52BDC8-4942-DF2C-5947-3F9C5656E576";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint7_ctrl_matrixSum";
	rename -uid "15D3EBF0-4640-3643-BE91-D1B8170649E5";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_ctrl_matrixSum";
	rename -uid "9045A7F9-4113-33A6-10FA-EE92CE55E218";
	setAttr -s 3 ".i";
createNode composeMatrix -n "setup_grp_composeScaleMatrix_cm";
	rename -uid "1EC21300-4AA8-1075-68C2-D2AD71697DAC";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "57616FC5-4A43-C886-870C-ACAF37B4C03C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint1_sdk_ctrl_constrainR_mm";
	rename -uid "B4D48119-4D09-C271-184F-A7B824D2AF8F";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.71726231521214712 0.69421499440691614 -0.060002605919373647 0
		 -0.69538655836036001 0.70765690344669829 -0.12513689086741625 0 -0.044410647689985774 0.13148098168493899 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint1_sdk_ctrl_constrainR_dm";
	rename -uid "03E9A116-4F9E-65B0-7D9F-A8A18231094C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "F5C054B7-499D-155C-19BB-509B7F156851";
createNode composeMatrix -n "chain:joint1_sdk_composeScaleMatrix_cm";
	rename -uid "049DF037-477D-2742-1B07-83889F83D635";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "6123878B-4F00-3870-2597-F5BBE57BF795";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint2_sdk_ctrl_constrainR_mm";
	rename -uid "A48C2A2B-41C1-6300-E3C8-27B6940C5AFC";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.91113716892427332 0.29950174227226684 0.28306848249237626 0
		 -0.27614895720743093 0.95358419362431579 -0.12007888699980501 0 -0.30589346648450755 0.031239270890020453 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint2_sdk_ctrl_constrainR_dm";
	rename -uid "82F487DD-4332-CAEA-14F7-64BBD28B5B74";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "3A06CF47-4B57-18BA-8C4A-5BA5FF8D7B0C";
createNode composeMatrix -n "chain:joint2_sdk_composeScaleMatrix_cm";
	rename -uid "369E2185-4666-85C3-F331-87940C9E43B9";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "B871A09C-4B13-11F5-CFDA-A88A368DA519";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint3_sdk_ctrl_constrainR_mm";
	rename -uid "E47D7063-4BE2-A833-F9ED-2B955A26BF4E";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90691317680357619 0.31955259969759808 0.27458081827861153 0
		 -0.30666230209077983 0.94756473286442933 -0.089884979323276618 0 -0.28890607853838679 -0.0026857136982925281 0.95735367797147064 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint3_sdk_ctrl_constrainR_dm";
	rename -uid "A75DA033-4A0A-568A-918B-3195A48ED5A2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "BDCB9DD0-424A-2569-F812-D99F7389C9EF";
createNode composeMatrix -n "chain:joint3_sdk_composeScaleMatrix_cm";
	rename -uid "EDD59086-43A4-B52F-FE9F-0F92EF772142";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "606B5F98-4E28-996B-3903-4290EA0013EC";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint4_sdk_ctrl_constrainR_mm";
	rename -uid "C63D55EE-4BA1-F6D8-27F7-2682A70568EE";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89629601024570926 0.36226934005782313 0.25576236484614551 0
		 -0.25630866688615644 0.89385473891707357 -0.36787168006593213 0 -0.36188303261781252 0.26416780835211467 0.89401120783454158 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint4_sdk_ctrl_constrainR_dm";
	rename -uid "38235EBE-4CCA-706B-764D-67B955149B64";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "AFF66287-4170-B3CE-F906-3D974490F1A6";
createNode composeMatrix -n "chain:joint4_sdk_composeScaleMatrix_cm";
	rename -uid "5148D64D-479B-7F25-C34E-49A8ECC5CD3F";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "36EEF839-4DF7-4D9D-7663-67AD04BC055B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint5_sdk_ctrl_constrainR_mm";
	rename -uid "D363CCC7-4D14-0036-21D2-74AB168D21A7";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90527611148124698 0.42132322983090398 0.054423322080227245 0
		 -0.38501865280165992 0.8678357186008403 -0.31404108412014808 0 -0.17954330668723836 0.26333989732932295 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint5_sdk_ctrl_constrainR_dm";
	rename -uid "06DE51C7-41EA-355A-B497-BDB8F2E6BFEE";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "5F5B750F-4599-6E4A-9FC5-99885BFE5AF9";
createNode composeMatrix -n "chain:joint5_sdk_composeScaleMatrix_cm";
	rename -uid "270CDF91-4854-4110-00FE-F4ABFAA9EF14";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "00F255D5-4FBA-EA4F-B547-4885CDE25186";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint6_sdk_ctrl_constrainR_mm";
	rename -uid "5E95E3D2-4C55-1525-CDB1-FFB1D2CF762A";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.93266357584955173 0.3204726337182825 -0.16563799479948688 0
		 -0.35854630175353486 0.87412680712871471 -0.32763832888998518 0 0.039789493366847679 0.3649652258731324 0.93017051131552397 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint6_sdk_ctrl_constrainR_dm";
	rename -uid "554AB595-4B9E-60E4-9E8E-2DB360418672";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "61F996E5-4F41-71AF-2121-7B886F7FC058";
createNode composeMatrix -n "chain:joint6_sdk_composeScaleMatrix_cm";
	rename -uid "A7312C32-4024-223D-4269-E4BB027CDA37";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "93A210EF-44E6-606D-4544-3EBDB8F7D63A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint7_sdk_ctrl_constrainR_mm";
	rename -uid "4A480BB5-4D72-9018-4608-DD995D17E93E";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.88095940739608247 0.38702777487591422 -0.27224992928363062 0
		 -0.44662933755348022 0.87015196053599209 -0.20822535967530154 0 0.15630981209406744 0.30503289502931957 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint7_sdk_ctrl_constrainR_dm";
	rename -uid "5A6E8877-4ED4-CEA1-3292-C595D58F9266";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "A5DC0C7B-4535-F48C-3181-75A41C5EA4F8";
createNode composeMatrix -n "chain:joint7_sdk_composeScaleMatrix_cm";
	rename -uid "AFC63487-4379-E4EF-C085-62BBA3FCCE37";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "E2FD972E-45F5-FF20-4157-7B81405C3EF9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint8_sdk_ctrl_constrainR_mm";
	rename -uid "24161531-44FE-7591-1E28-B09FAAE1DF48";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "chain:joint8_sdk_ctrl_constrainR_dm";
	rename -uid "117AD7B2-4A59-8732-CD65-148550EDC65B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "84677205-47F9-0C5D-595A-CAA16096D644";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "DBA84EDA-468C-F767-D2B5-DDAD54BF33E8";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "EF15EB3E-4D74-7FA0-B16B-97BBFF5B2608";
createNode composeMatrix -n "chain:target_parent_composeScaleMatrix_cm";
	rename -uid "3AD38204-4A2D-75CE-5A4C-C192B5265D8A";
createNode multMatrix -n "chain:joint1_ctrl_constrainR_mm";
	rename -uid "546ED707-47B4-29C5-D0F4-4EB72241C261";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.71726231521214734 0.69421499440691636 -0.060002605919373508 0
		 -0.69538655836036001 0.70765690344669852 -0.12513689086741617 0 -0.044410647689985774 0.1314809816849388 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint1_ctrl_constrainR_dm";
	rename -uid "73BFD486-4960-F0BD-2FCA-429AA75E6E76";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "16032375-4610-305F-0E25-6E9F63D87EEA";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "90A5CFAC-40C3-06E9-C926-77B32F99FEE3";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "A186C7A1-424A-22A4-1288-FBABE8C3E2BF";
createNode composeMatrix -n "chain:joint1_composeScaleMatrix_cm";
	rename -uid "E440587E-4B11-791D-DA33-34A605062BEF";
createNode multMatrix -n "chain:joint2_ctrl_constrainR_mm";
	rename -uid "19547417-4798-C6DC-05FB-769D7232F214";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.91113716892427332 0.29950174227226678 0.28306848249237621 0
		 -0.27614895720743082 0.95358419362431579 -0.12007888699980503 0 -0.30589346648450755 0.031239270890020539 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint2_ctrl_constrainR_dm";
	rename -uid "A10D6E62-4BF2-1C68-49F0-C8B11B443FD4";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "9F1073E0-4629-B058-B498-3B9E18EB1DA0";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "31916156-4FE7-E5FE-12F8-53B36DFC85AF";
createNode multiplyDivide -n "multiplyDivide14";
	rename -uid "0F3E3ED1-4809-B39C-51AD-AFB7B559D887";
createNode composeMatrix -n "chain:joint2_composeScaleMatrix_cm";
	rename -uid "2CBBB744-4728-B63C-F1CF-E6AC8FD4837D";
createNode multMatrix -n "chain:joint3_ctrl_constrainR_mm";
	rename -uid "B8C11B10-41E4-B1DF-31BF-0393AF927514";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90691317680357608 0.31955259969759819 0.27458081827861169 0
		 -0.30666230209077977 0.94756473286442933 -0.089884979323276729 0 -0.28890607853838707 -0.0026857136982925025 0.95735367797147042 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint3_ctrl_constrainR_dm";
	rename -uid "5B897E91-495B-C956-89DB-2098C4D2E2C9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "32F03D81-4A60-F9AB-565C-739FA2DF3B45";
createNode multiplyDivide -n "multiplyDivide15";
	rename -uid "E80357FE-4F88-B3E8-97C2-12AB8D2BACE5";
createNode multiplyDivide -n "multiplyDivide16";
	rename -uid "8FC4EF30-4506-143D-0AF8-D389B59E7003";
createNode composeMatrix -n "chain:joint3_composeScaleMatrix_cm";
	rename -uid "35AA9291-4E3C-0CD9-DF99-528067A73270";
createNode multMatrix -n "chain:joint4_ctrl_constrainR_mm";
	rename -uid "D210F5AE-4497-CD70-FA76-51BC9E4DB976";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89629601024570915 0.36226934005782319 0.25576236484614551 0
		 -0.25630866688615656 0.89385473891707357 -0.36787168006593229 0 -0.36188303261781263 0.26416780835211479 0.89401120783454113 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint4_ctrl_constrainR_dm";
	rename -uid "FFE63ECD-406A-0DC4-AF44-269CEC288414";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "CDD59C14-45A6-8B5C-1F4A-ADA2D803978C";
createNode multiplyDivide -n "multiplyDivide17";
	rename -uid "C58E6E38-4286-4459-1C2D-EAA646C5988E";
createNode multiplyDivide -n "multiplyDivide18";
	rename -uid "EFF07B32-48E6-2321-EFD8-348F75667FDE";
createNode composeMatrix -n "chain:joint4_composeScaleMatrix_cm";
	rename -uid "3035934D-4F62-C85B-B24F-DBBD136DDDDB";
createNode multMatrix -n "chain:joint5_ctrl_constrainR_mm";
	rename -uid "E6271C4C-4DAD-8C5E-6EFE-358DF99CF0E2";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90527611148124687 0.42132322983090387 0.054423322080226773 0
		 -0.38501865280165998 0.86783571860084041 -0.3140410841201477 0 -0.17954330668723784 0.26333989732932278 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint5_ctrl_constrainR_dm";
	rename -uid "3AD20D9F-42AE-545F-4CC6-3AABD8B4738F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "47F083D5-4B44-156D-80EC-55A8AD5BBF92";
createNode multiplyDivide -n "multiplyDivide19";
	rename -uid "07BC5609-474B-0702-5CB4-689955386DFF";
createNode multiplyDivide -n "multiplyDivide20";
	rename -uid "98F58187-4592-8F52-DD58-7C828DA72018";
createNode composeMatrix -n "chain:joint5_composeScaleMatrix_cm";
	rename -uid "68B72354-407B-7AF3-2D2A-898F683A0AA2";
createNode multMatrix -n "chain:joint6_ctrl_constrainR_mm";
	rename -uid "37D100ED-46D1-AEA3-D988-568B805A935A";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.93266357584955195 0.32047263371828238 -0.16563799479948668 0
		 -0.35854630175353464 0.8741268071287146 -0.32763832888998534 0 0.039789493366847541 0.36496522587313246 0.93017051131552375 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint6_ctrl_constrainR_dm";
	rename -uid "5F3BC2B1-4E6A-B6A5-21ED-78BEE9154C6D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "B603D879-4A48-D0E2-455C-FFBCAC086B14";
createNode multiplyDivide -n "multiplyDivide21";
	rename -uid "B0DB5AFC-4D85-8B48-7605-01AE8FC21B07";
createNode multiplyDivide -n "multiplyDivide22";
	rename -uid "04A51953-4DDA-8661-4F39-B69A2048E930";
createNode composeMatrix -n "chain:joint6_composeScaleMatrix_cm";
	rename -uid "296F91E4-4F50-688B-7050-95AF9ADDDE6A";
createNode multMatrix -n "chain:joint7_ctrl_constrainR_mm";
	rename -uid "10BC75B6-4282-1BAB-9946-81926C7C5F6E";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.88095940739608247 0.38702777487591417 -0.27224992928363045 0
		 -0.44662933755348 0.87015196053599231 -0.20822535967530165 0 0.15630981209406739 0.30503289502931952 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint7_ctrl_constrainR_dm";
	rename -uid "2BD29009-40C5-F359-9643-11AAAE9B53EE";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "772A261F-4E2F-BE91-ECD4-4E8DDF5DCF80";
createNode multiplyDivide -n "multiplyDivide23";
	rename -uid "C73ED69B-4037-8ED8-E21B-28BE35ACD00A";
createNode multiplyDivide -n "multiplyDivide24";
	rename -uid "88087BF7-44F4-0377-4C41-078A920B955D";
createNode composeMatrix -n "chain:joint7_composeScaleMatrix_cm";
	rename -uid "C8E425A5-4CB9-266E-1F7C-D5B213ABB45E";
createNode multMatrix -n "chain:joint8_ctrl_constrainR_mm";
	rename -uid "E2D842EC-4AFF-81C3-4C73-648C658C151F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "chain:joint8_ctrl_constrainR_dm";
	rename -uid "0321CCB0-4A9D-A67D-F969-AFA0B97C3F28";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "161324B1-4B6D-20A5-E5B5-34B457DC5ECB";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "3EA885E3-48A0-EB0B-CB86-28875E6B02E3";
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
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1134\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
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
		+ "                -traversalDepthLimit 3\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n"
		+ "                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 3\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1134\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1134\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "14E8B34F-4D4C-DE4F-FE5B-A88F08E12C0E";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "32FB3ADE-4EAF-0AE8-3615-7CA43159FED4";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 462.43690936324862 -850.83291466143487 ;
	setAttr ".tgi[0].vh" -type "double2" 1484.4606782754825 -36.486389432105888 ;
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
connectAttr "chainRN.phl[1]" "chain:joint1_ctrl_offset.is";
connectAttr "chainRN.phl[2]" "multiplyDivide9.i1";
connectAttr "chainRN.phl[3]" "chain:target_parent_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[4]" "chain:joint2_ctrl_offset.is";
connectAttr "chainRN.phl[5]" "multiplyDivide11.i1";
connectAttr "chainRN.phl[6]" "chain:joint1_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide10.ox" "chainRN.phl[7]";
connectAttr "multiplyDivide10.oy" "chainRN.phl[8]";
connectAttr "multiplyDivide10.oz" "chainRN.phl[9]";
connectAttr "chain:joint1_ctrl_constrainR_dm.orx" "chainRN.phl[10]";
connectAttr "chain:joint1_ctrl_constrainR_dm.ory" "chainRN.phl[11]";
connectAttr "chain:joint1_ctrl_constrainR_dm.orz" "chainRN.phl[12]";
connectAttr "decomposeMatrix9.otx" "chainRN.phl[13]";
connectAttr "decomposeMatrix9.oty" "chainRN.phl[14]";
connectAttr "decomposeMatrix9.otz" "chainRN.phl[15]";
connectAttr "chainRN.phl[16]" "chain:joint3_ctrl_offset.is";
connectAttr "chainRN.phl[17]" "multiplyDivide13.i1";
connectAttr "chainRN.phl[18]" "chain:joint2_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide12.ox" "chainRN.phl[19]";
connectAttr "multiplyDivide12.oy" "chainRN.phl[20]";
connectAttr "multiplyDivide12.oz" "chainRN.phl[21]";
connectAttr "chain:joint2_ctrl_constrainR_dm.orx" "chainRN.phl[22]";
connectAttr "chain:joint2_ctrl_constrainR_dm.ory" "chainRN.phl[23]";
connectAttr "chain:joint2_ctrl_constrainR_dm.orz" "chainRN.phl[24]";
connectAttr "decomposeMatrix10.otx" "chainRN.phl[25]";
connectAttr "decomposeMatrix10.oty" "chainRN.phl[26]";
connectAttr "decomposeMatrix10.otz" "chainRN.phl[27]";
connectAttr "chainRN.phl[28]" "chain:joint4_ctrl_offset.is";
connectAttr "chainRN.phl[29]" "multiplyDivide15.i1";
connectAttr "chainRN.phl[30]" "chain:joint3_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide14.ox" "chainRN.phl[31]";
connectAttr "multiplyDivide14.oy" "chainRN.phl[32]";
connectAttr "multiplyDivide14.oz" "chainRN.phl[33]";
connectAttr "chain:joint3_ctrl_constrainR_dm.orx" "chainRN.phl[34]";
connectAttr "chain:joint3_ctrl_constrainR_dm.ory" "chainRN.phl[35]";
connectAttr "chain:joint3_ctrl_constrainR_dm.orz" "chainRN.phl[36]";
connectAttr "decomposeMatrix11.otx" "chainRN.phl[37]";
connectAttr "decomposeMatrix11.oty" "chainRN.phl[38]";
connectAttr "decomposeMatrix11.otz" "chainRN.phl[39]";
connectAttr "chainRN.phl[40]" "chain:joint5_ctrl_offset.is";
connectAttr "chainRN.phl[41]" "multiplyDivide17.i1";
connectAttr "chainRN.phl[42]" "chain:joint4_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide16.ox" "chainRN.phl[43]";
connectAttr "multiplyDivide16.oy" "chainRN.phl[44]";
connectAttr "multiplyDivide16.oz" "chainRN.phl[45]";
connectAttr "chain:joint4_ctrl_constrainR_dm.orx" "chainRN.phl[46]";
connectAttr "chain:joint4_ctrl_constrainR_dm.ory" "chainRN.phl[47]";
connectAttr "chain:joint4_ctrl_constrainR_dm.orz" "chainRN.phl[48]";
connectAttr "decomposeMatrix12.otx" "chainRN.phl[49]";
connectAttr "decomposeMatrix12.oty" "chainRN.phl[50]";
connectAttr "decomposeMatrix12.otz" "chainRN.phl[51]";
connectAttr "chainRN.phl[52]" "chain:joint6_ctrl_offset.is";
connectAttr "chainRN.phl[53]" "multiplyDivide19.i1";
connectAttr "chainRN.phl[54]" "chain:joint5_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide18.ox" "chainRN.phl[55]";
connectAttr "multiplyDivide18.oy" "chainRN.phl[56]";
connectAttr "multiplyDivide18.oz" "chainRN.phl[57]";
connectAttr "chain:joint5_ctrl_constrainR_dm.orx" "chainRN.phl[58]";
connectAttr "chain:joint5_ctrl_constrainR_dm.ory" "chainRN.phl[59]";
connectAttr "chain:joint5_ctrl_constrainR_dm.orz" "chainRN.phl[60]";
connectAttr "decomposeMatrix13.otx" "chainRN.phl[61]";
connectAttr "decomposeMatrix13.oty" "chainRN.phl[62]";
connectAttr "decomposeMatrix13.otz" "chainRN.phl[63]";
connectAttr "chainRN.phl[64]" "chain:joint7_ctrl_offset.is";
connectAttr "chainRN.phl[65]" "multiplyDivide21.i1";
connectAttr "chainRN.phl[66]" "chain:joint6_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide20.ox" "chainRN.phl[67]";
connectAttr "multiplyDivide20.oy" "chainRN.phl[68]";
connectAttr "multiplyDivide20.oz" "chainRN.phl[69]";
connectAttr "chain:joint6_ctrl_constrainR_dm.orx" "chainRN.phl[70]";
connectAttr "chain:joint6_ctrl_constrainR_dm.ory" "chainRN.phl[71]";
connectAttr "chain:joint6_ctrl_constrainR_dm.orz" "chainRN.phl[72]";
connectAttr "decomposeMatrix14.otx" "chainRN.phl[73]";
connectAttr "decomposeMatrix14.oty" "chainRN.phl[74]";
connectAttr "decomposeMatrix14.otz" "chainRN.phl[75]";
connectAttr "chainRN.phl[76]" "chain:joint8_ctrl_offset.is";
connectAttr "chainRN.phl[77]" "multiplyDivide23.i1";
connectAttr "chainRN.phl[78]" "chain:joint7_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide22.ox" "chainRN.phl[79]";
connectAttr "multiplyDivide22.oy" "chainRN.phl[80]";
connectAttr "multiplyDivide22.oz" "chainRN.phl[81]";
connectAttr "chain:joint7_ctrl_constrainR_dm.orx" "chainRN.phl[82]";
connectAttr "chain:joint7_ctrl_constrainR_dm.ory" "chainRN.phl[83]";
connectAttr "chain:joint7_ctrl_constrainR_dm.orz" "chainRN.phl[84]";
connectAttr "decomposeMatrix15.otx" "chainRN.phl[85]";
connectAttr "decomposeMatrix15.oty" "chainRN.phl[86]";
connectAttr "decomposeMatrix15.otz" "chainRN.phl[87]";
connectAttr "multiplyDivide24.ox" "chainRN.phl[88]";
connectAttr "multiplyDivide24.oy" "chainRN.phl[89]";
connectAttr "multiplyDivide24.oz" "chainRN.phl[90]";
connectAttr "chain:joint8_ctrl_constrainR_dm.orx" "chainRN.phl[91]";
connectAttr "chain:joint8_ctrl_constrainR_dm.ory" "chainRN.phl[92]";
connectAttr "chain:joint8_ctrl_constrainR_dm.orz" "chainRN.phl[93]";
connectAttr "decomposeMatrix16.otx" "chainRN.phl[94]";
connectAttr "decomposeMatrix16.oty" "chainRN.phl[95]";
connectAttr "decomposeMatrix16.otz" "chainRN.phl[96]";
connectAttr "multiplyDivide1.ox" "joint1_sdk.sx";
connectAttr "multiplyDivide1.oy" "joint1_sdk.sy";
connectAttr "multiplyDivide1.oz" "joint1_sdk.sz";
connectAttr "chain:joint1_sdk_ctrl_constrainR_dm.orx" "joint1_sdk.rx";
connectAttr "chain:joint1_sdk_ctrl_constrainR_dm.ory" "joint1_sdk.ry";
connectAttr "chain:joint1_sdk_ctrl_constrainR_dm.orz" "joint1_sdk.rz";
connectAttr "decomposeMatrix1.otx" "joint1_sdk.tx";
connectAttr "decomposeMatrix1.oty" "joint1_sdk.ty";
connectAttr "decomposeMatrix1.otz" "joint1_sdk.tz";
connectAttr "joint1_sdk.s" "joint2_sdk.is";
connectAttr "multiplyDivide2.ox" "joint2_sdk.sx";
connectAttr "multiplyDivide2.oy" "joint2_sdk.sy";
connectAttr "multiplyDivide2.oz" "joint2_sdk.sz";
connectAttr "chain:joint2_sdk_ctrl_constrainR_dm.orx" "joint2_sdk.rx";
connectAttr "chain:joint2_sdk_ctrl_constrainR_dm.ory" "joint2_sdk.ry";
connectAttr "chain:joint2_sdk_ctrl_constrainR_dm.orz" "joint2_sdk.rz";
connectAttr "decomposeMatrix2.otx" "joint2_sdk.tx";
connectAttr "decomposeMatrix2.oty" "joint2_sdk.ty";
connectAttr "decomposeMatrix2.otz" "joint2_sdk.tz";
connectAttr "joint2_sdk.s" "joint3_sdk.is";
connectAttr "multiplyDivide3.ox" "joint3_sdk.sx";
connectAttr "multiplyDivide3.oy" "joint3_sdk.sy";
connectAttr "multiplyDivide3.oz" "joint3_sdk.sz";
connectAttr "chain:joint3_sdk_ctrl_constrainR_dm.orx" "joint3_sdk.rx";
connectAttr "chain:joint3_sdk_ctrl_constrainR_dm.ory" "joint3_sdk.ry";
connectAttr "chain:joint3_sdk_ctrl_constrainR_dm.orz" "joint3_sdk.rz";
connectAttr "decomposeMatrix3.otx" "joint3_sdk.tx";
connectAttr "decomposeMatrix3.oty" "joint3_sdk.ty";
connectAttr "decomposeMatrix3.otz" "joint3_sdk.tz";
connectAttr "joint3_sdk.s" "joint4_sdk.is";
connectAttr "multiplyDivide4.ox" "joint4_sdk.sx";
connectAttr "multiplyDivide4.oy" "joint4_sdk.sy";
connectAttr "multiplyDivide4.oz" "joint4_sdk.sz";
connectAttr "chain:joint4_sdk_ctrl_constrainR_dm.orx" "joint4_sdk.rx";
connectAttr "chain:joint4_sdk_ctrl_constrainR_dm.ory" "joint4_sdk.ry";
connectAttr "chain:joint4_sdk_ctrl_constrainR_dm.orz" "joint4_sdk.rz";
connectAttr "decomposeMatrix4.otx" "joint4_sdk.tx";
connectAttr "decomposeMatrix4.oty" "joint4_sdk.ty";
connectAttr "decomposeMatrix4.otz" "joint4_sdk.tz";
connectAttr "joint4_sdk.s" "joint5_sdk.is";
connectAttr "multiplyDivide5.ox" "joint5_sdk.sx";
connectAttr "multiplyDivide5.oy" "joint5_sdk.sy";
connectAttr "multiplyDivide5.oz" "joint5_sdk.sz";
connectAttr "chain:joint5_sdk_ctrl_constrainR_dm.orx" "joint5_sdk.rx";
connectAttr "chain:joint5_sdk_ctrl_constrainR_dm.ory" "joint5_sdk.ry";
connectAttr "chain:joint5_sdk_ctrl_constrainR_dm.orz" "joint5_sdk.rz";
connectAttr "decomposeMatrix5.otx" "joint5_sdk.tx";
connectAttr "decomposeMatrix5.oty" "joint5_sdk.ty";
connectAttr "decomposeMatrix5.otz" "joint5_sdk.tz";
connectAttr "joint5_sdk.s" "joint6_sdk.is";
connectAttr "multiplyDivide6.ox" "joint6_sdk.sx";
connectAttr "multiplyDivide6.oy" "joint6_sdk.sy";
connectAttr "multiplyDivide6.oz" "joint6_sdk.sz";
connectAttr "chain:joint6_sdk_ctrl_constrainR_dm.orx" "joint6_sdk.rx";
connectAttr "chain:joint6_sdk_ctrl_constrainR_dm.ory" "joint6_sdk.ry";
connectAttr "chain:joint6_sdk_ctrl_constrainR_dm.orz" "joint6_sdk.rz";
connectAttr "decomposeMatrix6.otx" "joint6_sdk.tx";
connectAttr "decomposeMatrix6.oty" "joint6_sdk.ty";
connectAttr "decomposeMatrix6.otz" "joint6_sdk.tz";
connectAttr "joint6_sdk.s" "joint7_sdk.is";
connectAttr "multiplyDivide7.ox" "joint7_sdk.sx";
connectAttr "multiplyDivide7.oy" "joint7_sdk.sy";
connectAttr "multiplyDivide7.oz" "joint7_sdk.sz";
connectAttr "chain:joint7_sdk_ctrl_constrainR_dm.orx" "joint7_sdk.rx";
connectAttr "chain:joint7_sdk_ctrl_constrainR_dm.ory" "joint7_sdk.ry";
connectAttr "chain:joint7_sdk_ctrl_constrainR_dm.orz" "joint7_sdk.rz";
connectAttr "decomposeMatrix7.otx" "joint7_sdk.tx";
connectAttr "decomposeMatrix7.oty" "joint7_sdk.ty";
connectAttr "decomposeMatrix7.otz" "joint7_sdk.tz";
connectAttr "joint7_sdk.s" "joint8_sdk.is";
connectAttr "multiplyDivide8.ox" "joint8_sdk.sx";
connectAttr "multiplyDivide8.oy" "joint8_sdk.sy";
connectAttr "multiplyDivide8.oz" "joint8_sdk.sz";
connectAttr "chain:joint8_sdk_ctrl_constrainR_dm.orx" "joint8_sdk.rx";
connectAttr "chain:joint8_sdk_ctrl_constrainR_dm.ory" "joint8_sdk.ry";
connectAttr "chain:joint8_sdk_ctrl_constrainR_dm.orz" "joint8_sdk.rz";
connectAttr "decomposeMatrix8.otx" "joint8_sdk.tx";
connectAttr "decomposeMatrix8.oty" "joint8_sdk.ty";
connectAttr "decomposeMatrix8.otz" "joint8_sdk.tz";
connectAttr "joint7_sdk.s" "chain:joint8_sdk_ctrl_offset.is";
connectAttr "chain:joint8_sdk_ctrl_offset.s" "chain:joint8_sdk_ctrl_dst.is";
connectAttr "chain:joint8_sdk_ctrl_matrixSum.o" "chain:joint8_sdk_ctrl.matrixSum"
		;
connectAttr "joint6_sdk.s" "chain:joint7_sdk_ctrl_offset.is";
connectAttr "chain:joint7_sdk_ctrl_offset.s" "chain:joint7_sdk_ctrl_dst.is";
connectAttr "chain:joint7_sdk_ctrl_matrixSum.o" "chain:joint7_sdk_ctrl.matrixSum"
		;
connectAttr "joint5_sdk.s" "chain:joint6_sdk_ctrl_offset.is";
connectAttr "chain:joint6_sdk_ctrl_offset.s" "chain:joint6_sdk_ctrl_dst.is";
connectAttr "chain:joint6_sdk_ctrl_matrixSum.o" "chain:joint6_sdk_ctrl.matrixSum"
		;
connectAttr "joint4_sdk.s" "chain:joint5_sdk_ctrl_offset.is";
connectAttr "chain:joint5_sdk_ctrl_offset.s" "chain:joint5_sdk_ctrl_dst.is";
connectAttr "chain:joint5_sdk_ctrl_matrixSum.o" "chain:joint5_sdk_ctrl.matrixSum"
		;
connectAttr "joint3_sdk.s" "chain:joint4_sdk_ctrl_offset.is";
connectAttr "chain:joint4_sdk_ctrl_offset.s" "chain:joint4_sdk_ctrl_dst.is";
connectAttr "chain:joint4_sdk_ctrl_matrixSum.o" "chain:joint4_sdk_ctrl.matrixSum"
		;
connectAttr "joint2_sdk.s" "chain:joint3_sdk_ctrl_offset.is";
connectAttr "chain:joint3_sdk_ctrl_offset.s" "chain:joint3_sdk_ctrl_dst.is";
connectAttr "chain:joint3_sdk_ctrl_matrixSum.o" "chain:joint3_sdk_ctrl.matrixSum"
		;
connectAttr "joint1_sdk.s" "chain:joint2_sdk_ctrl_offset.is";
connectAttr "chain:joint2_sdk_ctrl_offset.s" "chain:joint2_sdk_ctrl_dst.is";
connectAttr "chain:joint2_sdk_ctrl_matrixSum.o" "chain:joint2_sdk_ctrl.matrixSum"
		;
connectAttr "setup_grp.s" "chain:joint1_sdk_ctrl_offset.is";
connectAttr "chain:joint1_sdk_ctrl_offset.s" "chain:joint1_sdk_ctrl_dst.is";
connectAttr "chain:joint1_sdk_ctrl_matrixSum.o" "chain:joint1_sdk_ctrl.matrixSum"
		;
connectAttr "joint1_sdk.tx" "chain:joint1_ctrl_offset.tx";
connectAttr "joint1_sdk.ty" "chain:joint1_ctrl_offset.ty";
connectAttr "joint1_sdk.tz" "chain:joint1_ctrl_offset.tz";
connectAttr "joint1_sdk.rx" "chain:joint1_ctrl_offset.rx";
connectAttr "joint1_sdk.ry" "chain:joint1_ctrl_offset.ry";
connectAttr "joint1_sdk.rz" "chain:joint1_ctrl_offset.rz";
connectAttr "chain:joint1_ctrl_offset.s" "chain:joint1_ctrl_dst.is";
connectAttr "chain:joint1_ctrl_matrixSum.o" "chain:joint1_ctrl.matrixSum";
connectAttr "joint2_sdk.tx" "chain:joint2_ctrl_offset.tx";
connectAttr "joint2_sdk.ty" "chain:joint2_ctrl_offset.ty";
connectAttr "joint2_sdk.tz" "chain:joint2_ctrl_offset.tz";
connectAttr "joint2_sdk.rx" "chain:joint2_ctrl_offset.rx";
connectAttr "joint2_sdk.ry" "chain:joint2_ctrl_offset.ry";
connectAttr "joint2_sdk.rz" "chain:joint2_ctrl_offset.rz";
connectAttr "chain:joint2_ctrl_offset.s" "chain:joint2_ctrl_dst.is";
connectAttr "chain:joint2_ctrl_matrixSum.o" "chain:joint2_ctrl.matrixSum";
connectAttr "joint3_sdk.tx" "chain:joint3_ctrl_offset.tx";
connectAttr "joint3_sdk.ty" "chain:joint3_ctrl_offset.ty";
connectAttr "joint3_sdk.tz" "chain:joint3_ctrl_offset.tz";
connectAttr "joint3_sdk.rx" "chain:joint3_ctrl_offset.rx";
connectAttr "joint3_sdk.ry" "chain:joint3_ctrl_offset.ry";
connectAttr "joint3_sdk.rz" "chain:joint3_ctrl_offset.rz";
connectAttr "chain:joint3_ctrl_offset.s" "chain:joint3_ctrl_dst.is";
connectAttr "chain:joint3_ctrl_matrixSum.o" "chain:joint3_ctrl.matrixSum";
connectAttr "joint4_sdk.tx" "chain:joint4_ctrl_offset.tx";
connectAttr "joint4_sdk.ty" "chain:joint4_ctrl_offset.ty";
connectAttr "joint4_sdk.tz" "chain:joint4_ctrl_offset.tz";
connectAttr "joint4_sdk.rx" "chain:joint4_ctrl_offset.rx";
connectAttr "joint4_sdk.ry" "chain:joint4_ctrl_offset.ry";
connectAttr "joint4_sdk.rz" "chain:joint4_ctrl_offset.rz";
connectAttr "chain:joint4_ctrl_offset.s" "chain:joint4_ctrl_dst.is";
connectAttr "chain:joint4_ctrl_matrixSum.o" "chain:joint4_ctrl.matrixSum";
connectAttr "joint5_sdk.tx" "chain:joint5_ctrl_offset.tx";
connectAttr "joint5_sdk.ty" "chain:joint5_ctrl_offset.ty";
connectAttr "joint5_sdk.tz" "chain:joint5_ctrl_offset.tz";
connectAttr "joint5_sdk.rx" "chain:joint5_ctrl_offset.rx";
connectAttr "joint5_sdk.ry" "chain:joint5_ctrl_offset.ry";
connectAttr "joint5_sdk.rz" "chain:joint5_ctrl_offset.rz";
connectAttr "chain:joint5_ctrl_offset.s" "chain:joint5_ctrl_dst.is";
connectAttr "chain:joint5_ctrl_matrixSum.o" "chain:joint5_ctrl.matrixSum";
connectAttr "joint6_sdk.tx" "chain:joint6_ctrl_offset.tx";
connectAttr "joint6_sdk.ty" "chain:joint6_ctrl_offset.ty";
connectAttr "joint6_sdk.tz" "chain:joint6_ctrl_offset.tz";
connectAttr "joint6_sdk.rx" "chain:joint6_ctrl_offset.rx";
connectAttr "joint6_sdk.ry" "chain:joint6_ctrl_offset.ry";
connectAttr "joint6_sdk.rz" "chain:joint6_ctrl_offset.rz";
connectAttr "chain:joint6_ctrl_offset.s" "chain:joint6_ctrl_dst.is";
connectAttr "chain:joint6_ctrl_matrixSum.o" "chain:joint6_ctrl.matrixSum";
connectAttr "joint7_sdk.tx" "chain:joint7_ctrl_offset.tx";
connectAttr "joint7_sdk.ty" "chain:joint7_ctrl_offset.ty";
connectAttr "joint7_sdk.tz" "chain:joint7_ctrl_offset.tz";
connectAttr "joint7_sdk.rx" "chain:joint7_ctrl_offset.rx";
connectAttr "joint7_sdk.ry" "chain:joint7_ctrl_offset.ry";
connectAttr "joint7_sdk.rz" "chain:joint7_ctrl_offset.rz";
connectAttr "chain:joint7_ctrl_offset.s" "chain:joint7_ctrl_dst.is";
connectAttr "chain:joint7_ctrl_matrixSum.o" "chain:joint7_ctrl.matrixSum";
connectAttr "joint8_sdk.tx" "chain:joint8_ctrl_offset.tx";
connectAttr "joint8_sdk.ty" "chain:joint8_ctrl_offset.ty";
connectAttr "joint8_sdk.tz" "chain:joint8_ctrl_offset.tz";
connectAttr "joint8_sdk.rx" "chain:joint8_ctrl_offset.rx";
connectAttr "joint8_sdk.ry" "chain:joint8_ctrl_offset.ry";
connectAttr "joint8_sdk.rz" "chain:joint8_ctrl_offset.rz";
connectAttr "chain:joint8_ctrl_offset.s" "chain:joint8_ctrl_dst.is";
connectAttr "chain:joint8_ctrl_matrixSum.o" "chain:joint8_ctrl.matrixSum";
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
connectAttr "chainRNfosterParent1.msg" "chainRN.fp";
connectAttr "chain:joint1_sdk_ctrl.m" "chain:joint1_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint1_sdk_ctrl_dst.m" "chain:joint1_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint1_sdk_ctrl_offset.m" "chain:joint1_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint2_sdk_ctrl.m" "chain:joint2_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint2_sdk_ctrl_dst.m" "chain:joint2_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint2_sdk_ctrl_offset.m" "chain:joint2_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint3_sdk_ctrl.m" "chain:joint3_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint3_sdk_ctrl_dst.m" "chain:joint3_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint3_sdk_ctrl_offset.m" "chain:joint3_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint4_sdk_ctrl.m" "chain:joint4_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint4_sdk_ctrl_dst.m" "chain:joint4_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint4_sdk_ctrl_offset.m" "chain:joint4_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint5_sdk_ctrl.m" "chain:joint5_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint5_sdk_ctrl_dst.m" "chain:joint5_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint5_sdk_ctrl_offset.m" "chain:joint5_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint6_sdk_ctrl.m" "chain:joint6_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint6_sdk_ctrl_dst.m" "chain:joint6_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint6_sdk_ctrl_offset.m" "chain:joint6_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint7_sdk_ctrl.m" "chain:joint7_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint7_sdk_ctrl_dst.m" "chain:joint7_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint7_sdk_ctrl_offset.m" "chain:joint7_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint8_sdk_ctrl.m" "chain:joint8_sdk_ctrl_matrixSum.i[0]";
connectAttr "chain:joint8_sdk_ctrl_dst.m" "chain:joint8_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:joint8_sdk_ctrl_offset.m" "chain:joint8_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "chain:joint1_ctrl.m" "chain:joint1_ctrl_matrixSum.i[0]";
connectAttr "chain:joint1_ctrl_dst.m" "chain:joint1_ctrl_matrixSum.i[1]";
connectAttr "chain:joint1_ctrl_offset.m" "chain:joint1_ctrl_matrixSum.i[2]";
connectAttr "chain:joint2_ctrl.m" "chain:joint2_ctrl_matrixSum.i[0]";
connectAttr "chain:joint2_ctrl_dst.m" "chain:joint2_ctrl_matrixSum.i[1]";
connectAttr "chain:joint2_ctrl_offset.m" "chain:joint2_ctrl_matrixSum.i[2]";
connectAttr "chain:joint3_ctrl.m" "chain:joint3_ctrl_matrixSum.i[0]";
connectAttr "chain:joint3_ctrl_dst.m" "chain:joint3_ctrl_matrixSum.i[1]";
connectAttr "chain:joint3_ctrl_offset.m" "chain:joint3_ctrl_matrixSum.i[2]";
connectAttr "chain:joint4_ctrl.m" "chain:joint4_ctrl_matrixSum.i[0]";
connectAttr "chain:joint4_ctrl_dst.m" "chain:joint4_ctrl_matrixSum.i[1]";
connectAttr "chain:joint4_ctrl_offset.m" "chain:joint4_ctrl_matrixSum.i[2]";
connectAttr "chain:joint5_ctrl.m" "chain:joint5_ctrl_matrixSum.i[0]";
connectAttr "chain:joint5_ctrl_dst.m" "chain:joint5_ctrl_matrixSum.i[1]";
connectAttr "chain:joint5_ctrl_offset.m" "chain:joint5_ctrl_matrixSum.i[2]";
connectAttr "chain:joint6_ctrl.m" "chain:joint6_ctrl_matrixSum.i[0]";
connectAttr "chain:joint6_ctrl_dst.m" "chain:joint6_ctrl_matrixSum.i[1]";
connectAttr "chain:joint6_ctrl_offset.m" "chain:joint6_ctrl_matrixSum.i[2]";
connectAttr "chain:joint7_ctrl.m" "chain:joint7_ctrl_matrixSum.i[0]";
connectAttr "chain:joint7_ctrl_dst.m" "chain:joint7_ctrl_matrixSum.i[1]";
connectAttr "chain:joint7_ctrl_offset.m" "chain:joint7_ctrl_matrixSum.i[2]";
connectAttr "chain:joint8_ctrl.m" "chain:joint8_ctrl_matrixSum.i[0]";
connectAttr "chain:joint8_ctrl_dst.m" "chain:joint8_ctrl_matrixSum.i[1]";
connectAttr "chain:joint8_ctrl_offset.m" "chain:joint8_ctrl_matrixSum.i[2]";
connectAttr "setup_grp.s" "setup_grp_composeScaleMatrix_cm.is";
connectAttr "setup_grp.s" "multiplyDivide1.i1";
connectAttr "chain:joint1_sdk_ctrl.s" "multiplyDivide1.i2";
connectAttr "chain:joint1_sdk_ctrl.matrixSum" "chain:joint1_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "setup_grp_composeScaleMatrix_cm.omat" "chain:joint1_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint1_sdk_ctrl_constrainR_mm.o" "chain:joint1_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint1_sdk_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "joint1_sdk.s" "chain:joint1_sdk_composeScaleMatrix_cm.is";
connectAttr "joint1_sdk.s" "multiplyDivide2.i1";
connectAttr "chain:joint2_sdk_ctrl.s" "multiplyDivide2.i2";
connectAttr "chain:joint2_sdk_ctrl.matrixSum" "chain:joint2_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint1_sdk_composeScaleMatrix_cm.omat" "chain:joint2_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint2_sdk_ctrl_constrainR_mm.o" "chain:joint2_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint2_sdk_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "joint2_sdk.s" "chain:joint2_sdk_composeScaleMatrix_cm.is";
connectAttr "joint2_sdk.s" "multiplyDivide3.i1";
connectAttr "chain:joint3_sdk_ctrl.s" "multiplyDivide3.i2";
connectAttr "chain:joint3_sdk_ctrl.matrixSum" "chain:joint3_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint2_sdk_composeScaleMatrix_cm.omat" "chain:joint3_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint3_sdk_ctrl_constrainR_mm.o" "chain:joint3_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint3_sdk_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "joint3_sdk.s" "chain:joint3_sdk_composeScaleMatrix_cm.is";
connectAttr "joint3_sdk.s" "multiplyDivide4.i1";
connectAttr "chain:joint4_sdk_ctrl.s" "multiplyDivide4.i2";
connectAttr "chain:joint4_sdk_ctrl.matrixSum" "chain:joint4_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint3_sdk_composeScaleMatrix_cm.omat" "chain:joint4_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint4_sdk_ctrl_constrainR_mm.o" "chain:joint4_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint4_sdk_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "joint4_sdk.s" "chain:joint4_sdk_composeScaleMatrix_cm.is";
connectAttr "joint4_sdk.s" "multiplyDivide5.i1";
connectAttr "chain:joint5_sdk_ctrl.s" "multiplyDivide5.i2";
connectAttr "chain:joint5_sdk_ctrl.matrixSum" "chain:joint5_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint4_sdk_composeScaleMatrix_cm.omat" "chain:joint5_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint5_sdk_ctrl_constrainR_mm.o" "chain:joint5_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint5_sdk_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "joint5_sdk.s" "chain:joint5_sdk_composeScaleMatrix_cm.is";
connectAttr "joint5_sdk.s" "multiplyDivide6.i1";
connectAttr "chain:joint6_sdk_ctrl.s" "multiplyDivide6.i2";
connectAttr "chain:joint6_sdk_ctrl.matrixSum" "chain:joint6_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint5_sdk_composeScaleMatrix_cm.omat" "chain:joint6_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint6_sdk_ctrl_constrainR_mm.o" "chain:joint6_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint6_sdk_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "joint6_sdk.s" "chain:joint6_sdk_composeScaleMatrix_cm.is";
connectAttr "joint6_sdk.s" "multiplyDivide7.i1";
connectAttr "chain:joint7_sdk_ctrl.s" "multiplyDivide7.i2";
connectAttr "chain:joint7_sdk_ctrl.matrixSum" "chain:joint7_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint6_sdk_composeScaleMatrix_cm.omat" "chain:joint7_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint7_sdk_ctrl_constrainR_mm.o" "chain:joint7_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint7_sdk_ctrl.matrixSum" "decomposeMatrix7.imat";
connectAttr "joint7_sdk.s" "chain:joint7_sdk_composeScaleMatrix_cm.is";
connectAttr "joint7_sdk.s" "multiplyDivide8.i1";
connectAttr "chain:joint8_sdk_ctrl.s" "multiplyDivide8.i2";
connectAttr "chain:joint8_sdk_ctrl.matrixSum" "chain:joint8_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint7_sdk_composeScaleMatrix_cm.omat" "chain:joint8_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint8_sdk_ctrl_constrainR_mm.o" "chain:joint8_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint8_sdk_ctrl.matrixSum" "decomposeMatrix8.imat";
connectAttr "chain:joint1_ctrl.s" "multiplyDivide9.i2";
connectAttr "multiplyDivide9.o" "multiplyDivide10.i1";
connectAttr "chain:joint1_sdk_ctrl.s" "multiplyDivide10.i2";
connectAttr "chain:joint1_ctrl.matrixSum" "chain:joint1_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:target_parent_composeScaleMatrix_cm.omat" "chain:joint1_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint1_ctrl_constrainR_mm.o" "chain:joint1_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix9.imat";
connectAttr "chain:joint2_ctrl.s" "multiplyDivide11.i2";
connectAttr "multiplyDivide11.o" "multiplyDivide12.i1";
connectAttr "chain:joint2_sdk_ctrl.s" "multiplyDivide12.i2";
connectAttr "chain:joint2_ctrl.matrixSum" "chain:joint2_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint1_composeScaleMatrix_cm.omat" "chain:joint2_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint2_ctrl_constrainR_mm.o" "chain:joint2_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint2_ctrl.matrixSum" "decomposeMatrix10.imat";
connectAttr "chain:joint3_ctrl.s" "multiplyDivide13.i2";
connectAttr "multiplyDivide13.o" "multiplyDivide14.i1";
connectAttr "chain:joint3_sdk_ctrl.s" "multiplyDivide14.i2";
connectAttr "chain:joint3_ctrl.matrixSum" "chain:joint3_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint2_composeScaleMatrix_cm.omat" "chain:joint3_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint3_ctrl_constrainR_mm.o" "chain:joint3_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix11.imat";
connectAttr "chain:joint4_ctrl.s" "multiplyDivide15.i2";
connectAttr "multiplyDivide15.o" "multiplyDivide16.i1";
connectAttr "chain:joint4_sdk_ctrl.s" "multiplyDivide16.i2";
connectAttr "chain:joint4_ctrl.matrixSum" "chain:joint4_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint3_composeScaleMatrix_cm.omat" "chain:joint4_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint4_ctrl_constrainR_mm.o" "chain:joint4_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint4_ctrl.matrixSum" "decomposeMatrix12.imat";
connectAttr "chain:joint5_ctrl.s" "multiplyDivide17.i2";
connectAttr "multiplyDivide17.o" "multiplyDivide18.i1";
connectAttr "chain:joint5_sdk_ctrl.s" "multiplyDivide18.i2";
connectAttr "chain:joint5_ctrl.matrixSum" "chain:joint5_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint4_composeScaleMatrix_cm.omat" "chain:joint5_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint5_ctrl_constrainR_mm.o" "chain:joint5_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix13.imat";
connectAttr "chain:joint6_ctrl.s" "multiplyDivide19.i2";
connectAttr "multiplyDivide19.o" "multiplyDivide20.i1";
connectAttr "chain:joint6_sdk_ctrl.s" "multiplyDivide20.i2";
connectAttr "chain:joint6_ctrl.matrixSum" "chain:joint6_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint5_composeScaleMatrix_cm.omat" "chain:joint6_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint6_ctrl_constrainR_mm.o" "chain:joint6_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix14.imat";
connectAttr "chain:joint7_ctrl.s" "multiplyDivide21.i2";
connectAttr "multiplyDivide21.o" "multiplyDivide22.i1";
connectAttr "chain:joint7_sdk_ctrl.s" "multiplyDivide22.i2";
connectAttr "chain:joint7_ctrl.matrixSum" "chain:joint7_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint6_composeScaleMatrix_cm.omat" "chain:joint7_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint7_ctrl_constrainR_mm.o" "chain:joint7_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint7_ctrl.matrixSum" "decomposeMatrix15.imat";
connectAttr "chain:joint8_ctrl.s" "multiplyDivide23.i2";
connectAttr "multiplyDivide23.o" "multiplyDivide24.i1";
connectAttr "chain:joint8_sdk_ctrl.s" "multiplyDivide24.i2";
connectAttr "chain:joint8_ctrl.matrixSum" "chain:joint8_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint7_composeScaleMatrix_cm.omat" "chain:joint8_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint8_ctrl_constrainR_mm.o" "chain:joint8_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix16.imat";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of fkSDKChain.ma
