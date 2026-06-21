//Maya ASCII 2023 scene
//Name: fkSDKChain.ma
//Last modified: Mon, Jun 22, 2026 03:45:40 AM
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
fileInfo "UUID" "B3B197BF-4012-8209-B596-D9A640B33514";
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
	rename -uid "C66A5FA4-4759-391C-F507-68A50BC6BCD0";
	setAttr ".t" -type "double3" 13.865388007503949 26.678691305304202 -5.8192453954286663 ;
	setAttr ".r" -type "double3" -14.928150669204843 -41.132153236948405 -11.84542999247804 ;
createNode joint -n "joint1_sdk" -p "setup_grp";
	rename -uid "808B28E5-466B-ED09-F9D0-96AD88C22191";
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
	rename -uid "A0753B52-4F0B-7BD9-8481-15808FB5C1CF";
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
	rename -uid "4B4C6388-46CD-6D76-3A65-79837530011F";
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
	rename -uid "CBD662E5-4110-6590-E954-0D93213E7E5C";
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
	rename -uid "3017B1F7-4988-3EE5-FA89-CBBAAC2E6EB7";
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
	rename -uid "4BFD9DAB-4163-29E2-B7BC-3580A3050A1A";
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
	rename -uid "35FC840A-4FEC-7AE5-B118-2298551F02C9";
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
	rename -uid "94D8786B-486D-7755-50E1-668A80ED12AD";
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
	rename -uid "7572B441-42EB-2C42-8FF9-16B3FBA45C33";
	setAttr ".t" -type "double3" 7.4002903683349839 1.5987211554602254e-14 1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999967 1 1 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_sdk_ctrl_dst" -p "chain:joint8_sdk_ctrl_offset";
	rename -uid "3C0549EF-4BBE-F432-7BF6-F8AFAB00FC54";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 2.6645352591003757e-15 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_sdk_ctrl" -p "chain:joint8_sdk_ctrl_dst";
	rename -uid "AB883C4E-402E-EAF0-2D72-63A9C5D3E5A7";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 4.4408920985006262e-16 0 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 4.4408920985006262e-16 0 ;
createNode joint -n "chain:joint7_sdk_ctrl_offset" -p "joint6_sdk";
	rename -uid "51E0F8AA-4D09-F5BF-05EF-BC8517E11D26";
	setAttr ".t" -type "double3" 9.8476740251131147 -7.9936057773011271e-15 7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999989 1 ;
	setAttr ".jo" -type "double3" 17.988674627506199 -8.9927689575105649 -26.884124521886779 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint7_sdk_ctrl_dst" -p "chain:joint7_sdk_ctrl_offset";
	rename -uid "6B8ABA42-416C-72A7-B83C-2DA85BE6D3A4";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 -2.2204460492503131e-15 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint7_sdk_ctrl" -p "chain:joint7_sdk_ctrl_dst";
	rename -uid "01C0B6FA-4D70-DE50-8A5E-B7A2985B990A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 2.3314683517128287e-15 -1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 2.3314683517128287e-15 -1.4210854715202004e-14 ;
createNode joint -n "chain:joint6_sdk_ctrl_offset" -p "joint5_sdk";
	rename -uid "8A57D1BB-48A7-6AFE-9611-9AB4503DBA9B";
	setAttr ".t" -type "double3" 7.8555111525591492 -1.5987211554602254e-14 -7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 21.423244460435498 -2.2803720246206853 -21.028388248580999 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint6_sdk_ctrl_dst" -p "chain:joint6_sdk_ctrl_offset";
	rename -uid "86E65A6A-47CC-6CD6-AE4B-FC9D185180D9";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 6.6613381477509392e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint6_sdk_ctrl" -p "chain:joint6_sdk_ctrl_dst";
	rename -uid "D3CE6893-4FF5-517C-8AEA-628829C09B23";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 2.2204460492503131e-16 0 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 2.2204460492503131e-16 0 ;
createNode joint -n "chain:joint5_sdk_ctrl_offset" -p "joint4_sdk";
	rename -uid "BAF29582-4368-0DA4-1269-4E8C8B0C3049";
	setAttr ".t" -type "double3" 8.7937480457172317 1.5987211554602254e-14 3.5527136788005009e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 15.526844901574412 10.34315984915785 -23.040302561732805 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint5_sdk_ctrl_dst" -p "chain:joint5_sdk_ctrl_offset";
	rename -uid "A83CC830-4E8F-AE75-F915-2CB7F9769AA9";
	setAttr ".t" -type "double3" -8.8817841970012523e-16 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint5_sdk_ctrl" -p "chain:joint5_sdk_ctrl_dst";
	rename -uid "15A9E95F-4DB6-E8A8-9D93-10B727623D3B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 1.7763568394002505e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 1.7763568394002505e-15 0 ;
createNode joint -n "chain:joint4_sdk_ctrl_offset" -p "joint3_sdk";
	rename -uid "DDAD3569-4413-8BF2-AFA4-7190E870800D";
	setAttr ".t" -type "double3" 9.3983791805266819 0 0 ;
	setAttr ".s" -type "double3" 1 0.99999999999999967 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 16.461673062174292 21.215884619589048 -15.958639013499763 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint4_sdk_ctrl_dst" -p "chain:joint4_sdk_ctrl_offset";
	rename -uid "7EA7DDB1-49A8-7B24-BD12-FC8D0FE5C6F3";
	setAttr ".t" -type "double3" -8.3266726846886741e-17 -1.7763568394002505e-15 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint4_sdk_ctrl" -p "chain:joint4_sdk_ctrl_dst";
	rename -uid "68B430A1-4EC2-ED64-8950-DB98325F639D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.1934897514720433e-15 7.1054273576010019e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 1.1934897514720433e-15 7.1054273576010019e-15 3.5527136788005009e-15 ;
createNode joint -n "chain:joint3_sdk_ctrl_offset" -p "joint2_sdk";
	rename -uid "F189A88A-47A0-A8BB-40CA-D7857ECC661C";
	setAttr ".t" -type "double3" 6.7628965699762169 -1.4210854715202004e-14 1.0658141036401503e-14 ;
	setAttr ".jo" -type "double3" -0.16073438662920586 16.792475875271858 -18.682377114919802 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_sdk_ctrl_dst" -p "chain:joint3_sdk_ctrl_offset";
	rename -uid "6809DF21-442E-E8CC-D5CF-98BAFD82E99D";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_sdk_ctrl" -p "chain:joint3_sdk_ctrl_dst";
	rename -uid "31496A93-47DC-8C6E-0607-049BAB49E168";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 0 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint2_sdk_ctrl_offset" -p "joint1_sdk";
	rename -uid "19C41558-40E1-09B9-0440-2FBA90DF5A96";
	setAttr ".t" -type "double3" 9.1826205042250351 2.1316282072803006e-14 1.7763568394002505e-15 ;
	setAttr ".jo" -type "double3" 1.8803320166773596 17.811925058055813 -16.861093300935941 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint2_sdk_ctrl_dst" -p "chain:joint2_sdk_ctrl_offset";
	rename -uid "1A42349B-4452-D7AA-F141-5AB7101C1FAF";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint2_sdk_ctrl" -p "chain:joint2_sdk_ctrl_dst";
	rename -uid "8BF90CDA-434C-C0BD-391E-A993AA639B57";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint1_sdk_ctrl_offset" -p "setup_grp";
	rename -uid "AF69C96E-45C2-2270-91B9-3EBD3216B4B3";
	setAttr ".t" -type "double3" 5.2223029505443996 7.3506323154239297 -3.3047221328844545 ;
	setAttr ".jo" -type "double3" 7.5626861815486812 2.5453798572938493 -44.112809708324164 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_sdk_ctrl_dst" -p "chain:joint1_sdk_ctrl_offset";
	rename -uid "82BE2303-4771-D9B7-17A4-8CBB99CA0462";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 -7.1054273576010019e-15 7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_sdk_ctrl" -p "chain:joint1_sdk_ctrl_dst";
	rename -uid "A9EFF739-4E69-1FD8-7143-70968D528299";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 0 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 0 0 -3.5527136788005009e-15 ;
createNode fosterParent -n "chainRNfosterParent1";
	rename -uid "9D5CCF5D-4ABC-574E-EACF-95A7C7AC5E85";
createNode joint -n "chain:joint1_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "A55FB9CE-4CF3-D968-1B29-BBAC2E6D0EB9";
	setAttr ".jo" -type "double3" 7.5626861815486564 2.5453798572938506 -44.11280970832415 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_ctrl_dst" -p "chain:joint1_ctrl_offset";
	rename -uid "EEBD541F-47D6-6064-287A-8297557D1512";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -1.0658141036401503e-14 -1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_ctrl" -p "chain:joint1_ctrl_dst";
	rename -uid "4F8AA361-4637-01D3-DBB2-AF886B99431D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -3.5527136788005009e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 -3.5527136788005009e-15 1.7763568394002505e-15 ;
createNode joint -n "chain:joint2_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "12CB09A3-4277-AC56-F23F-EFB3FC79CF93";
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.880332016677364 17.811925058055813 -16.861093300935941 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint2_ctrl_dst" -p "chain:joint2_ctrl_offset";
	rename -uid "8029CE99-46A6-56FB-98B1-CAAE0000C803";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint2_ctrl" -p "chain:joint2_ctrl_dst";
	rename -uid "EFF3E8C7-47D2-2B71-3188-7DBF36299422";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 5.3290705182007514e-15 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 5.3290705182007514e-15 -3.5527136788005009e-15 -3.5527136788005009e-15 ;
createNode joint -n "chain:joint3_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "C3015664-4FB8-C6B0-B594-5689F4C8211A";
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" -0.16073438662919715 16.792475875271865 -18.682377114919802 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_ctrl_dst" -p "chain:joint3_ctrl_offset";
	rename -uid "976FBADB-4140-D7B2-14E4-0792223F2513";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_ctrl" -p "chain:joint3_ctrl_dst";
	rename -uid "C3A7664B-4FF8-3ECF-6157-3380ABEBCE59";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -7.1054273576010019e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -7.1054273576010019e-15 3.5527136788005009e-15 ;
createNode joint -n "chain:joint4_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "E59BB4ED-43BB-0374-5AD0-84B60FD9CE86";
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 16.461673062174324 21.215884619589051 -15.958639013499759 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint4_ctrl_dst" -p "chain:joint4_ctrl_offset";
	rename -uid "10F70398-469A-CD53-DCB4-E2A65D8C6947";
	setAttr ".t" -type "double3" -8.6042284408449632e-16 -3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint4_ctrl" -p "chain:joint4_ctrl_dst";
	rename -uid "6EF12BB1-4B07-566E-1E2C-E98219481BA4";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 8.6042284408449632e-16 -7.1054273576010019e-15 0 ;
	setAttr ".sp" -type "double3" 8.6042284408449632e-16 -7.1054273576010019e-15 0 ;
createNode joint -n "chain:joint5_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "B870256A-4F38-EDD4-9B13-5BAA1113FCB9";
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 15.5268449015744 10.343159849157828 -23.040302561732805 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint5_ctrl_dst" -p "chain:joint5_ctrl_offset";
	rename -uid "3D5F482D-4CF0-3717-C649-61B84F683FCD";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 3.5527136788005009e-15 -3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint5_ctrl" -p "chain:joint5_ctrl_dst";
	rename -uid "A638A05E-46CD-E0F0-07B6-A08511E44CE1";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 0 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 0 3.5527136788005009e-15 ;
createNode joint -n "chain:joint6_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "E4015F8A-4A30-DFED-8AB9-30A57A1868CB";
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 21.423244460435495 -2.2803720246206796 -21.028388248580995 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint6_ctrl_dst" -p "chain:joint6_ctrl_offset";
	rename -uid "B4F2C53E-44DF-31B8-9D69-7DB5AA9B8670";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint6_ctrl" -p "chain:joint6_ctrl_dst";
	rename -uid "BE35B4CC-47AE-518C-43B4-9D9D1028FBB8";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 2.2204460492503131e-16 0 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 2.2204460492503131e-16 0 ;
createNode joint -n "chain:joint7_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "EF383265-4EB9-8E7C-82DE-4AA5D28064C4";
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" 17.988674627506199 -8.9927689575105649 -26.884124521886779 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint7_ctrl_dst" -p "chain:joint7_ctrl_offset";
	rename -uid "F141BE6A-4A54-3C03-BAA2-F8919474E8BD";
	setAttr ".t" -type "double3" 5.3290705182007514e-15 3.1086244689504383e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint7_ctrl" -p "chain:joint7_ctrl_dst";
	rename -uid "EE33FFDD-43FA-0721-01AF-EEB46939CA54";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -1.3322676295501878e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -1.3322676295501878e-15 0 ;
createNode joint -n "chain:joint8_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "14659C5C-4BA5-9EB7-99D6-D7B3784008AD";
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_ctrl_dst" -p "chain:joint8_ctrl_offset";
	rename -uid "3F64A87E-4634-33F0-7C68-E799DE4076E4";
	setAttr ".t" -type "double3" 0 1.1102230246251565e-15 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_ctrl" -p "chain:joint8_ctrl_dst";
	rename -uid "82ED030A-4AB7-CB36-E07D-73ACE725E830";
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
lockNode -l 1 ;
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
createNode multMatrix -n "chain:joint1_sdk_ctrl_matrixSum";
	rename -uid "F673F5A5-4564-9BA3-13F1-CAAAD873462E";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint2_sdk_ctrl_matrixSum";
	rename -uid "1057C7F1-4CF8-9840-57FA-4198ADA4F40A";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_sdk_ctrl_matrixSum";
	rename -uid "CE0DE24E-4F5A-E45D-4036-B4A70C10DFED";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint4_sdk_ctrl_matrixSum";
	rename -uid "A7929FD8-45F1-F94B-1263-77B75A004ADF";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint5_sdk_ctrl_matrixSum";
	rename -uid "5155E001-49EF-9133-6350-A1905734AADC";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint6_sdk_ctrl_matrixSum";
	rename -uid "64CC06D8-43D1-F98F-D44E-2787FB5E03A4";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint7_sdk_ctrl_matrixSum";
	rename -uid "A09C73DA-4D09-2883-49C7-9481DCD7FF5B";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_sdk_ctrl_matrixSum";
	rename -uid "FD01CBDF-418E-4BF6-002A-7D8657AB48CB";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint1_ctrl_matrixSum";
	rename -uid "6CC6CADA-4035-AD89-ADAC-248DA3DB0437";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint2_ctrl_matrixSum";
	rename -uid "09CCF4B3-4B10-0FA3-FAF9-98B50BF230ED";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_ctrl_matrixSum";
	rename -uid "7F97744A-4FFF-8C58-1BB5-6A9A464DF79A";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint4_ctrl_matrixSum";
	rename -uid "4E81E9D0-48CC-0718-C8AF-4F86B7D4A303";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint5_ctrl_matrixSum";
	rename -uid "392EF1A0-4769-BD3E-34A8-CB9EFDD3E54C";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint6_ctrl_matrixSum";
	rename -uid "57C18DF2-40C8-0342-F582-6887B58ECE4E";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint7_ctrl_matrixSum";
	rename -uid "6476FC02-4C2C-6306-E80E-06B3268C9213";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_ctrl_matrixSum";
	rename -uid "F1FF862F-49E2-FD30-7E1B-0A9E63D3A2A5";
	setAttr -s 3 ".i";
createNode composeMatrix -n "setup_grp_composeScaleMatrix_cm";
	rename -uid "8025C4BF-42BC-4792-CBBF-2FB10D22CFA4";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "9E45E80F-4E19-5517-C247-FEA20B05E39F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint1_sdk_ctrl_constrainR_mm";
	rename -uid "B3883C53-4394-8AA6-AE2E-77ACD5E42947";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.71726231521214712 0.69421499440691614 -0.060002605919373647 0
		 -0.69538655836036001 0.70765690344669829 -0.12513689086741625 0 -0.044410647689985774 0.13148098168493899 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint1_sdk_ctrl_constrainR_dm";
	rename -uid "A6E668E1-4FE0-9390-E07A-CBBD8130175E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "6BD7CF13-4B41-3682-03F0-A4B764928C8E";
createNode composeMatrix -n "chain:joint1_sdk_composeScaleMatrix_cm";
	rename -uid "FB3DE06F-473C-52CF-B679-9CB38BD64817";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "168BC805-4211-A550-1F00-0AA6CBB0A4E8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint2_sdk_ctrl_constrainR_mm";
	rename -uid "B25AB506-4884-EA23-7788-678414A7110D";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.91113716892427332 0.29950174227226684 0.28306848249237626 0
		 -0.27614895720743093 0.95358419362431579 -0.12007888699980501 0 -0.30589346648450755 0.031239270890020453 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint2_sdk_ctrl_constrainR_dm";
	rename -uid "A2549F98-42F4-2FE1-DA11-DFAAF11BD64D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "F9D09D9F-48DC-398A-FC85-9D92BE123C95";
createNode composeMatrix -n "chain:joint2_sdk_composeScaleMatrix_cm";
	rename -uid "757548D2-4323-3F83-F4BC-C39FC82A5778";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "D48BD666-42F1-964D-E0E7-2DB9B5CA6706";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint3_sdk_ctrl_constrainR_mm";
	rename -uid "5D5918EE-49F8-0D01-C2E5-A1A815CE0893";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90691317680357619 0.31955259969759808 0.27458081827861153 0
		 -0.30666230209077983 0.94756473286442933 -0.089884979323276618 0 -0.28890607853838679 -0.0026857136982925281 0.95735367797147064 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint3_sdk_ctrl_constrainR_dm";
	rename -uid "41801F70-4971-086D-DA9A-63A37783181C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "202AFFAD-4BB8-6C3C-517B-ABB80C0B21C5";
createNode composeMatrix -n "chain:joint3_sdk_composeScaleMatrix_cm";
	rename -uid "37F3C3A1-4315-8459-98E4-F78035EE92B4";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "BB1FB6E7-4153-F8E9-1A85-A9B2AC5460F3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint4_sdk_ctrl_constrainR_mm";
	rename -uid "A11449F1-4C85-320E-36AE-CAAF2C5E8047";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89629601024570926 0.36226934005782313 0.25576236484614551 0
		 -0.25630866688615644 0.89385473891707357 -0.36787168006593213 0 -0.36188303261781252 0.26416780835211467 0.89401120783454158 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint4_sdk_ctrl_constrainR_dm";
	rename -uid "9E7B0C46-4075-F5F3-159C-26A17D833276";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "28A71A4E-4FA9-9161-C249-E18F25563153";
createNode composeMatrix -n "chain:joint4_sdk_composeScaleMatrix_cm";
	rename -uid "7144C94E-42A8-DD3C-044E-00914360AF52";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "B1833945-4872-662E-FF63-38B220354CDD";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint5_sdk_ctrl_constrainR_mm";
	rename -uid "171198CC-483F-4815-8B98-DBB44468E183";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90527611148124698 0.42132322983090398 0.054423322080227245 0
		 -0.38501865280165992 0.8678357186008403 -0.31404108412014808 0 -0.17954330668723836 0.26333989732932295 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint5_sdk_ctrl_constrainR_dm";
	rename -uid "BDAE8485-4A37-2360-69CA-F8810CE1AAD6";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "2AF0D23D-4924-0B3B-9FAA-5AB05408D37A";
createNode composeMatrix -n "chain:joint5_sdk_composeScaleMatrix_cm";
	rename -uid "9B7393BB-4D92-5BA1-651E-F6AE04008A03";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "9824B830-4887-58D1-E60E-DD9CA0655501";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint6_sdk_ctrl_constrainR_mm";
	rename -uid "BE400677-4F43-EF20-7B98-B594AA751AEC";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.93266357584955173 0.3204726337182825 -0.16563799479948688 0
		 -0.35854630175353486 0.87412680712871471 -0.32763832888998518 0 0.039789493366847679 0.3649652258731324 0.93017051131552397 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint6_sdk_ctrl_constrainR_dm";
	rename -uid "F4A81076-4155-32D3-7BDC-C9824729DF0D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "04DC1977-48AE-0386-C623-338EC29D6ECA";
createNode composeMatrix -n "chain:joint6_sdk_composeScaleMatrix_cm";
	rename -uid "650594F4-468D-4263-E9C4-828B9A253C0F";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "C3E06E3D-4114-34DC-5C0F-248522A69902";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint7_sdk_ctrl_constrainR_mm";
	rename -uid "49C56AA3-404A-1F85-75DB-DFBB9B76AC8F";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.88095940739608247 0.38702777487591422 -0.27224992928363062 0
		 -0.44662933755348022 0.87015196053599209 -0.20822535967530154 0 0.15630981209406744 0.30503289502931957 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint7_sdk_ctrl_constrainR_dm";
	rename -uid "124BF6AF-4A5F-53BC-B0B3-92983CEF03CE";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "C1B9A519-45C0-5D94-4D82-2EAA2F724826";
createNode composeMatrix -n "chain:joint7_sdk_composeScaleMatrix_cm";
	rename -uid "05FFFC55-4676-8089-A3A8-AFB4E1ADA7E5";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "9F442112-44E2-A5C7-B4F6-259298FEDC06";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint8_sdk_ctrl_constrainR_mm";
	rename -uid "E0C414E9-48FE-64A9-D5ED-47B8DCA53488";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "chain:joint8_sdk_ctrl_constrainR_dm";
	rename -uid "B2BAB589-46DA-DE85-D820-66821DAB3F99";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "C7F9950F-4B9C-56DA-C526-C6980E84137D";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "6B3D8721-447A-6B9C-07BF-5898207A3091";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "16882EA9-4FA2-E323-5F1B-51A0240A84F6";
createNode composeMatrix -n "chain:target_parent_composeScaleMatrix_cm";
	rename -uid "C265A53F-47B0-C4C3-1DB3-ED921F7CD54E";
createNode multMatrix -n "chain:joint1_ctrl_constrainR_mm";
	rename -uid "5977B506-42C0-0F2E-FDB0-6FAFB411C3B4";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.71726231521214734 0.69421499440691636 -0.060002605919373508 0
		 -0.69538655836036001 0.70765690344669852 -0.12513689086741617 0 -0.044410647689985774 0.1314809816849388 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint1_ctrl_constrainR_dm";
	rename -uid "70B7B839-4519-FE6E-D996-54A7BAA6D742";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "EB1BF170-4409-728C-ECC0-2EAB1052D32E";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "8EC436E8-438D-AF57-65C1-268EB5B9E829";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "697F5652-41E8-E0A2-F9FA-D5AB637A1F96";
createNode composeMatrix -n "chain:joint1_composeScaleMatrix_cm";
	rename -uid "75C2B5C1-455C-0595-41DB-61BF0A742BC9";
createNode multMatrix -n "chain:joint2_ctrl_constrainR_mm";
	rename -uid "F744F0DB-44D2-8E9B-AB52-41985941719C";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.91113716892427332 0.29950174227226678 0.28306848249237621 0
		 -0.27614895720743082 0.95358419362431579 -0.12007888699980503 0 -0.30589346648450755 0.031239270890020539 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint2_ctrl_constrainR_dm";
	rename -uid "AB7B8D34-4526-E138-EEEE-F19FC7A2F519";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "823B5DA7-41EC-BDD7-80B8-8BB8A0EC5A6C";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "592A6EA4-4F1F-9697-ACCB-9685E996D349";
createNode multiplyDivide -n "multiplyDivide14";
	rename -uid "D7CDFCC6-4AA9-9C39-24B8-D69BCC28B02B";
createNode composeMatrix -n "chain:joint2_composeScaleMatrix_cm";
	rename -uid "A79430E2-4C22-887C-0034-E6A99C3FC10C";
createNode multMatrix -n "chain:joint3_ctrl_constrainR_mm";
	rename -uid "F54E4880-42AE-124D-051A-71B208BE9B4D";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90691317680357608 0.31955259969759819 0.27458081827861169 0
		 -0.30666230209077977 0.94756473286442933 -0.089884979323276729 0 -0.28890607853838707 -0.0026857136982925025 0.95735367797147042 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint3_ctrl_constrainR_dm";
	rename -uid "EF65E2EE-4DBB-E76F-1EF2-FAA01F334511";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "9B4C555D-443E-D99F-C35A-FCAA574F08A0";
createNode multiplyDivide -n "multiplyDivide15";
	rename -uid "4C771EE0-4EBA-711E-DF45-BEA8D6BB272C";
createNode multiplyDivide -n "multiplyDivide16";
	rename -uid "A7BECA77-4B30-7125-6801-84B457682875";
createNode composeMatrix -n "chain:joint3_composeScaleMatrix_cm";
	rename -uid "B286CF29-41FF-894F-29BF-56831832CD71";
createNode multMatrix -n "chain:joint4_ctrl_constrainR_mm";
	rename -uid "20087112-42A2-B2EC-83EA-4FA2AF712B9D";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89629601024570915 0.36226934005782319 0.25576236484614551 0
		 -0.25630866688615656 0.89385473891707357 -0.36787168006593229 0 -0.36188303261781263 0.26416780835211479 0.89401120783454113 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint4_ctrl_constrainR_dm";
	rename -uid "9BD21430-4E15-CA43-8134-B0ACEB10E33C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "E9B62D02-459E-7FF1-ED1D-58BA982F2C35";
createNode multiplyDivide -n "multiplyDivide17";
	rename -uid "61379C6A-4D87-EBA4-96CB-2F82CFE60B2F";
createNode multiplyDivide -n "multiplyDivide18";
	rename -uid "A50E3C31-426A-7ADF-1721-BF9F5362885D";
createNode composeMatrix -n "chain:joint4_composeScaleMatrix_cm";
	rename -uid "2BA1157A-43DF-BB01-5FC3-FF8A14F98743";
createNode multMatrix -n "chain:joint5_ctrl_constrainR_mm";
	rename -uid "1F7E9BFF-428E-14BC-5DFC-66906652CDFA";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90527611148124687 0.42132322983090387 0.054423322080226773 0
		 -0.38501865280165998 0.86783571860084041 -0.3140410841201477 0 -0.17954330668723784 0.26333989732932278 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint5_ctrl_constrainR_dm";
	rename -uid "2092C4B8-4088-DBDE-72D8-489D73FFCE20";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "D040186E-4FFC-E223-4E6D-15AAE2864C85";
createNode multiplyDivide -n "multiplyDivide19";
	rename -uid "0EE8A4FA-4639-7BF5-4ACD-899412282E46";
createNode multiplyDivide -n "multiplyDivide20";
	rename -uid "3FA976DC-4A72-CA7F-28FB-DEA41AEB047E";
createNode composeMatrix -n "chain:joint5_composeScaleMatrix_cm";
	rename -uid "FD2E7C1F-42A8-35AE-C7A5-14B32049CA82";
createNode multMatrix -n "chain:joint6_ctrl_constrainR_mm";
	rename -uid "4023D525-42D9-1AD5-D521-8E92D33A27C8";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.93266357584955195 0.32047263371828238 -0.16563799479948668 0
		 -0.35854630175353464 0.8741268071287146 -0.32763832888998534 0 0.039789493366847541 0.36496522587313246 0.93017051131552375 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint6_ctrl_constrainR_dm";
	rename -uid "6DB295F5-4E57-029B-2160-3C8694D5034B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "84F8DF0D-409E-C6B4-55DC-DA8AABDAB4E3";
createNode multiplyDivide -n "multiplyDivide21";
	rename -uid "E0ABA518-4A1F-F20E-255F-43956F30D616";
createNode multiplyDivide -n "multiplyDivide22";
	rename -uid "99ABDB39-4DEE-5E1D-A6FE-6E9ECE9ED72F";
createNode composeMatrix -n "chain:joint6_composeScaleMatrix_cm";
	rename -uid "9A07299E-46F1-8E23-B031-A5A6F6B29562";
createNode multMatrix -n "chain:joint7_ctrl_constrainR_mm";
	rename -uid "6ED571B1-4DD9-1E48-1AA6-45B6A9E01F69";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.88095940739608247 0.38702777487591417 -0.27224992928363045 0
		 -0.44662933755348 0.87015196053599231 -0.20822535967530165 0 0.15630981209406739 0.30503289502931952 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint7_ctrl_constrainR_dm";
	rename -uid "FD652244-407F-0C9B-3FB2-49AFF75074FC";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "1B8ECC1B-4657-31CC-FE23-E8BA152EF581";
createNode multiplyDivide -n "multiplyDivide23";
	rename -uid "350830CF-4D62-B915-8C73-72B7EF07BC94";
createNode multiplyDivide -n "multiplyDivide24";
	rename -uid "14DDB9C2-48DD-1ECF-9734-A0A608CA323A";
createNode composeMatrix -n "chain:joint7_composeScaleMatrix_cm";
	rename -uid "FD7F65C5-420D-5A5E-D681-F689545911A6";
createNode multMatrix -n "chain:joint8_ctrl_constrainR_mm";
	rename -uid "771D9380-4349-9F8D-4CEA-18832996A2E1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "chain:joint8_ctrl_constrainR_dm";
	rename -uid "F1F9D8F3-4FDE-1AE1-D40B-D2980C4203B1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "331B5875-40DC-5F5B-26E5-72B808D7E848";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "ACD364C0-4141-F122-E26D-BDB0CB73D492";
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
