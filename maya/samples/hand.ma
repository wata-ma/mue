//Maya ASCII 2023 scene
//Name: hand.ma
//Last modified: Mon, Jun 22, 2026 04:16:16 AM
//Codeset: 932
file -rdi 1 -ns "armHand" -rfn "armHandRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/armHand.ma";
file -r -ns "armHand" -dr 1 -rfn "armHandRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/armHand.ma";
requires maya "2023";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "00206DB8-44A6-52B1-BB1D-15939905203E";
createNode transform -s -n "persp";
	rename -uid "A9E347F8-4CAE-5321-199E-DA8F0E802CA4";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 49.076843004857949 89.626129879215796 105.2362284509823 ;
	setAttr ".r" -type "double3" -21.338352729602597 -18.199999999999989 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "964079B4-464B-12A0-F01F-79B7E9DCA5CB";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 220.04044526921035;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "AD2AD977-4CF7-5FCD-B1B6-8FA98FF83ACF";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "7784F296-4B77-4E65-657A-D1A2138BE311";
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
	rename -uid "6AA703C9-49A8-AC04-9EDA-75B16AD3CCA1";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "59363BB8-4329-C2A2-8524-988FD7DAA459";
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
	rename -uid "DAFD1503-47BD-7489-2DAE-94BED5EB6118";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "D28577B9-4008-4CA2-990F-BCA8CE40834A";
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
createNode transform -n "armHand:hand_l_setup_grp";
	rename -uid "13519A19-4DA3-7FDD-DF0B-8BA9CE3D0045";
	setAttr ".t" -type "double3" 64.771247098229495 49.161221084384842 -10.462854783449711 ;
	setAttr ".r" -type "double3" 0 -6.3611093629270335e-15 0 ;
createNode joint -n "armHand:index_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "8733219E-4DD5-AF56-F921-E1905396F3FB";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "armHand:index_01_l_sdk" -p "armHand:index_metacarpal_l_sdk";
	rename -uid "172F6E1D-4037-199F-31FF-5BA49E8D3A3D";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:index_02_l_sdk" -p "armHand:index_01_l_sdk";
	rename -uid "69C779EE-4913-2579-346E-55AE9D28C867";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:index_03_l_sdk" -p "armHand:index_02_l_sdk";
	rename -uid "4325B35C-4B80-1C87-3A9A-2C946D59634E";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:index_03_l_sdk_ctrl_offset" -p "armHand:index_02_l_sdk";
	rename -uid "19F0703C-43E7-6318-9D37-599E5560E9AB";
	setAttr ".t" -type "double3" 3 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_03_l_sdk_ctrl_dst" -p "armHand:index_03_l_sdk_ctrl_offset";
	rename -uid "52E7166F-490D-8019-7F88-948477E37174";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_03_l_sdk_ctrl" -p "armHand:index_03_l_sdk_ctrl_dst";
	rename -uid "935AD728-415D-161A-267F-C6A94E6A5ED0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_02_l_sdk_ctrl_offset" -p "armHand:index_01_l_sdk";
	rename -uid "81C5ACFC-4BB0-CA13-CA51-DAB8F41B34A3";
	setAttr ".t" -type "double3" 4 0 2.6645352591003757e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_02_l_sdk_ctrl_dst" -p "armHand:index_02_l_sdk_ctrl_offset";
	rename -uid "F8DA3826-495E-79E8-71AB-A8B5247B7090";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_02_l_sdk_ctrl" -p "armHand:index_02_l_sdk_ctrl_dst";
	rename -uid "1F0B0E67-4288-27EF-7951-268CD4DD4695";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_01_l_sdk_ctrl_offset" -p "armHand:index_metacarpal_l_sdk";
	rename -uid "37344DD5-43BE-47A0-EF01-84932C0B8304";
	setAttr ".t" -type "double3" 7 0 -2.6645352591003757e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_01_l_sdk_ctrl_dst" -p "armHand:index_01_l_sdk_ctrl_offset";
	rename -uid "FDBA42B8-4887-A94C-D4C8-44B6B0C971AB";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_01_l_sdk_ctrl" -p "armHand:index_01_l_sdk_ctrl_dst";
	rename -uid "ED1AF4C6-45C7-E1E8-966A-52A3CE039075";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_metacarpal_l_sdk_ctrl_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "ECCC412D-43C8-6ABA-681F-C0BC9558AB0B";
	setAttr ".t" -type "double3" 2.4204251513175024 -7.1054273576010019e-15 3.8170228070476373 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_metacarpal_l_sdk_ctrl_dst" -p "armHand:index_metacarpal_l_sdk_ctrl_offset";
	rename -uid "66528528-44B6-0F30-F336-87BF1237399F";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_metacarpal_l_sdk_ctrl" -p "armHand:index_metacarpal_l_sdk_ctrl_dst";
	rename -uid "0513660B-4FF2-783C-0033-B28081993EBD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "314833E9-4A0C-8347-9901-1C94E77D5625";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "armHand:middle_01_l_sdk" -p "armHand:middle_metacarpal_l_sdk";
	rename -uid "34A3AE32-4C5F-E9D7-2E67-65A4E8EA4D0B";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:middle_02_l_sdk" -p "armHand:middle_01_l_sdk";
	rename -uid "1C6E12DA-42C2-8A0F-B4FF-16ABDB7F893A";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:middle_03_l_sdk" -p "armHand:middle_02_l_sdk";
	rename -uid "16A32895-4DAD-CF7A-EC20-319630637173";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:middle_03_l_sdk_ctrl_offset" -p "armHand:middle_02_l_sdk";
	rename -uid "1850EF31-40FC-1073-159B-A5A68054E27A";
	setAttr ".t" -type "double3" 3 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_03_l_sdk_ctrl_dst" -p "armHand:middle_03_l_sdk_ctrl_offset";
	rename -uid "BF831B87-454B-FA6E-872F-9A931681DBE8";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_03_l_sdk_ctrl" -p "armHand:middle_03_l_sdk_ctrl_dst";
	rename -uid "A62A8BCB-4FC5-1513-3560-FD97448EB5A0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_02_l_sdk_ctrl_offset" -p "armHand:middle_01_l_sdk";
	rename -uid "0D23DE47-4BF3-3948-8229-378B26C086C9";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_02_l_sdk_ctrl_dst" -p "armHand:middle_02_l_sdk_ctrl_offset";
	rename -uid "37EA2C2E-4812-0721-8B16-C09AFEBCF62C";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_02_l_sdk_ctrl" -p "armHand:middle_02_l_sdk_ctrl_dst";
	rename -uid "366BBCC3-47E2-456B-B523-92AC2C5F0FE7";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_01_l_sdk_ctrl_offset" -p "armHand:middle_metacarpal_l_sdk";
	rename -uid "6BD1B5E0-422B-EC9A-4480-1681428FA136";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_01_l_sdk_ctrl_dst" -p "armHand:middle_01_l_sdk_ctrl_offset";
	rename -uid "BB65EC88-4720-99B1-5B17-4E940DA3E615";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_01_l_sdk_ctrl" -p "armHand:middle_01_l_sdk_ctrl_dst";
	rename -uid "4B47061F-4425-81F6-89E5-C695D5A0C234";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_metacarpal_l_sdk_ctrl_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "028AA1E0-4774-095F-541F-E4ABF5922903";
	setAttr ".t" -type "double3" 2.4204251513175024 -7.1054273576010019e-15 0.99999999999999467 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_metacarpal_l_sdk_ctrl_dst" -p "armHand:middle_metacarpal_l_sdk_ctrl_offset";
	rename -uid "C84396B9-4D6D-9313-D3A1-5BB8159B7DB3";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_metacarpal_l_sdk_ctrl" -p "armHand:middle_metacarpal_l_sdk_ctrl_dst";
	rename -uid "AEF2E9D2-47EC-CBCB-9C27-BFAD38BD290A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "45E4EA6D-4334-B967-9BDC-B292F1E409A8";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "armHand:ring_01_l_sdk" -p "armHand:ring_metacarpal_l_sdk";
	rename -uid "CEC7F771-4A3B-E3A6-E90D-C4A70B1C630D";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:ring_02_l_sdk" -p "armHand:ring_01_l_sdk";
	rename -uid "67A22384-4594-418E-C751-1D932379735C";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:ring_03_l_sdk" -p "armHand:ring_02_l_sdk";
	rename -uid "BA316BF5-41F5-BA03-D81E-BAA6467DBBF1";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:ring_03_l_sdk_ctrl_offset" -p "armHand:ring_02_l_sdk";
	rename -uid "16DC5D1A-4C65-828B-EC07-71920E7FC9C0";
	setAttr ".t" -type "double3" 3 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_03_l_sdk_ctrl_dst" -p "armHand:ring_03_l_sdk_ctrl_offset";
	rename -uid "23891B1C-4AF5-40C3-CDB0-6182B8331A46";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_03_l_sdk_ctrl" -p "armHand:ring_03_l_sdk_ctrl_dst";
	rename -uid "0D0979FE-41C2-0339-AA5E-0388FC6CF84F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_02_l_sdk_ctrl_offset" -p "armHand:ring_01_l_sdk";
	rename -uid "F2FECD58-42F7-A2D9-C735-36B0ADCB8A65";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_02_l_sdk_ctrl_dst" -p "armHand:ring_02_l_sdk_ctrl_offset";
	rename -uid "A53C3034-4DFE-92E2-0057-8CBCA5E5BCAB";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_02_l_sdk_ctrl" -p "armHand:ring_02_l_sdk_ctrl_dst";
	rename -uid "12EDFEF4-4BC0-27CC-6419-42B4461C389D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_01_l_sdk_ctrl_offset" -p "armHand:ring_metacarpal_l_sdk";
	rename -uid "992861E3-4ECB-929F-4061-5A87A91C0B6F";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_01_l_sdk_ctrl_dst" -p "armHand:ring_01_l_sdk_ctrl_offset";
	rename -uid "813CD578-461E-D1A4-9B92-09AB6063BAC1";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_01_l_sdk_ctrl" -p "armHand:ring_01_l_sdk_ctrl_dst";
	rename -uid "E7B67CF6-490D-5EE7-8703-429774D63D4D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_metacarpal_l_sdk_ctrl_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "CAFC9D10-4AB9-F241-A341-E8862DA29B18";
	setAttr ".t" -type "double3" 2.4204251513175024 -7.1054273576010019e-15 -1.9894000860178931 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_metacarpal_l_sdk_ctrl_dst" -p "armHand:ring_metacarpal_l_sdk_ctrl_offset";
	rename -uid "A94C25D2-4A65-EDE5-D218-25AD3B28F506";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_metacarpal_l_sdk_ctrl" -p "armHand:ring_metacarpal_l_sdk_ctrl_dst";
	rename -uid "06AC5FBB-4720-6CC4-AE49-5DAB6D8F4B73";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "B29B1D3A-48E7-5E31-31D5-F68C8C8A5ADF";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "armHand:pinky_01_l_sdk" -p "armHand:pinky_metacarpal_l_sdk";
	rename -uid "9008DC6A-48EE-463A-9CF6-42A17E7B1CC5";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:pinky_02_l_sdk" -p "armHand:pinky_01_l_sdk";
	rename -uid "8566B63E-46A0-FACB-F0DD-10A5495E67A0";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:pinky_03_l_sdk" -p "armHand:pinky_02_l_sdk";
	rename -uid "CA272590-4B74-0675-DCCF-5D91DD4BE2C2";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:pinky_03_l_sdk_ctrl_offset" -p "armHand:pinky_02_l_sdk";
	rename -uid "7EFA810E-4E0C-F26C-C91B-16BEC169EBAD";
	setAttr ".t" -type "double3" 3 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_03_l_sdk_ctrl_dst" -p "armHand:pinky_03_l_sdk_ctrl_offset";
	rename -uid "C78C8C03-4C02-1128-104B-F7B508422B3E";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_03_l_sdk_ctrl" -p "armHand:pinky_03_l_sdk_ctrl_dst";
	rename -uid "518ECAA3-47FC-5F27-1A9E-498772EAE67C";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_02_l_sdk_ctrl_offset" -p "armHand:pinky_01_l_sdk";
	rename -uid "8F40725E-4568-D57C-884C-C09A622511FE";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_02_l_sdk_ctrl_dst" -p "armHand:pinky_02_l_sdk_ctrl_offset";
	rename -uid "CA4C16CB-43C2-76A9-2130-14A2E38DC03A";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_02_l_sdk_ctrl" -p "armHand:pinky_02_l_sdk_ctrl_dst";
	rename -uid "30D53541-4F6D-2CFB-A10D-9899289AE89F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_01_l_sdk_ctrl_offset" -p "armHand:pinky_metacarpal_l_sdk";
	rename -uid "C7D08C93-458C-7DC3-C087-C3BCE3DE2A0B";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_01_l_sdk_ctrl_dst" -p "armHand:pinky_01_l_sdk_ctrl_offset";
	rename -uid "111A4DDE-433F-88B9-84E7-EDB0BB5EA5A4";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_01_l_sdk_ctrl" -p "armHand:pinky_01_l_sdk_ctrl_dst";
	rename -uid "3C49BEC0-4AC2-FF75-3F2E-13910D0B5967";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_metacarpal_l_sdk_ctrl_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "728DA972-4FEA-8C8B-0911-7B807D136BCD";
	setAttr ".t" -type "double3" 2.4204251513175024 -7.1054273576010019e-15 -4.6247360590147011 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_metacarpal_l_sdk_ctrl_dst" -p "armHand:pinky_metacarpal_l_sdk_ctrl_offset";
	rename -uid "B1BEABDC-4F6B-F894-B03A-828B24841073";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_metacarpal_l_sdk_ctrl" -p "armHand:pinky_metacarpal_l_sdk_ctrl_dst";
	rename -uid "1CC33AD6-46CA-DEC8-0036-18B246223D0A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:thumb_01_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "39FC2182-4534-3171-CBAA-D48E50BF3A3F";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 103.83871875572878 -22.567454082589315 -32.696163405213262 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:thumb_02_l_sdk" -p "armHand:thumb_01_l_sdk";
	rename -uid "8A9DFF6D-4519-25ED-67B7-1294BCC659B1";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -4.7708320221952752e-15 -3.1805546814635168e-15 -1.2722218725854067e-14 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:thumb_03_l_sdk" -p "armHand:thumb_02_l_sdk";
	rename -uid "E23646A1-4155-C7DA-986D-22B47CB5EEC4";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -4.7708320221952752e-15 -3.1805546814635168e-15 -1.2722218725854067e-14 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:thumb_03_l_sdk_ctrl_offset" -p "armHand:thumb_02_l_sdk";
	rename -uid "A3CC7539-40C1-C166-F820-A8A934858BD0";
	setAttr ".t" -type "double3" 4.8250476238063982 7.1054273576010019e-15 2.8421709430404007e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 0.99999999999999956 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_03_l_sdk_ctrl_dst" -p "armHand:thumb_03_l_sdk_ctrl_offset";
	rename -uid "DF30A78A-463E-C688-0D67-F28BD74D46D3";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 -2.8421709430404007e-14 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_03_l_sdk_ctrl" -p "armHand:thumb_03_l_sdk_ctrl_dst";
	rename -uid "A90D807C-4310-DAB0-E3C8-E79831BC6725";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 0 2.8421709430404007e-14 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 0 2.8421709430404007e-14 ;
createNode joint -n "armHand:thumb_02_l_sdk_ctrl_offset" -p "armHand:thumb_01_l_sdk";
	rename -uid "EF4C0CE3-432E-B44A-072E-8A84B967EED8";
	setAttr ".t" -type "double3" 4.8250476238064088 2.1316282072803006e-14 0 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 0.99999999999999956 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_02_l_sdk_ctrl_dst" -p "armHand:thumb_02_l_sdk_ctrl_offset";
	rename -uid "0F355F4F-4315-BA64-C92E-ABA54F8AAC82";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 -2.1316282072803006e-14 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_02_l_sdk_ctrl" -p "armHand:thumb_02_l_sdk_ctrl_dst";
	rename -uid "34C76FCB-4FF6-E2BC-7CDB-05936F696A83";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.4210854715202004e-14 1.4210854715202004e-14 0 ;
	setAttr ".sp" -type "double3" 1.4210854715202004e-14 1.4210854715202004e-14 0 ;
createNode joint -n "armHand:thumb_01_l_sdk_ctrl_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "03AB54DB-4DF0-8094-55CA-22AE61416D7D";
	setAttr ".t" -type "double3" 2.3910973904148278 -3.1960128943719255 5.4535237997636221 ;
	setAttr ".jo" -type "double3" 103.83871875572878 -22.567454082589311 -32.696163405213262 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_01_l_sdk_ctrl_dst" -p "armHand:thumb_01_l_sdk_ctrl_offset";
	rename -uid "574D04B8-48F3-4ECB-0CDF-F6B7DE950C1E";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_01_l_sdk_ctrl" -p "armHand:thumb_01_l_sdk_ctrl_dst";
	rename -uid "A2667243-4D99-20AC-AF54-D583D8A153F9";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 3.5527136788005009e-15 0 0 ;
	setAttr ".sp" -type "double3" 3.5527136788005009e-15 0 0 ;
createNode fosterParent -n "armHandRNfosterParent1";
	rename -uid "72047B3F-45CA-53E5-70FF-849C6454DAF3";
createNode joint -n "armHand:thumb_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "D0DD8F5D-418C-8441-C2CC-768ECC6F313A";
	setAttr ".jo" -type "double3" 103.83871875572878 -22.567454082589315 -32.696163405213255 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_01_l_ctrl_dst" -p "armHand:thumb_01_l_ctrl_offset";
	rename -uid "B0482A10-48BF-CAF8-47B4-5CAF5E8EE8F4";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_01_l_ctrl" -p "armHand:thumb_01_l_ctrl_dst";
	rename -uid "4E08CF8C-4C4B-F998-7C66-BF9051238302";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 0 0 ;
createNode joint -n "armHand:pinky_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "2F5C4F31-4949-5A38-ED5D-6F88F32AC1A1";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_metacarpal_l_ctrl_dst" -p "armHand:pinky_metacarpal_l_ctrl_offset";
	rename -uid "CD321261-4482-F79D-1ED1-99A22693DD1E";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_metacarpal_l_ctrl" -p "armHand:pinky_metacarpal_l_ctrl_dst";
	rename -uid "6E028CD5-4DDD-76E4-B183-99913EF5BADF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "18FF4488-4AB4-39D0-4D32-D5939E3D5C6E";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_metacarpal_l_ctrl_dst" -p "armHand:ring_metacarpal_l_ctrl_offset";
	rename -uid "FEA59C89-463E-B07A-3805-FE9C52A3FE7E";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_metacarpal_l_ctrl" -p "armHand:ring_metacarpal_l_ctrl_dst";
	rename -uid "7931CD52-42BB-AA31-E896-88B72ABF7B4A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "59D5D4F8-42A7-AA3B-0D40-0D952637AE5F";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_metacarpal_l_ctrl_dst" -p "armHand:middle_metacarpal_l_ctrl_offset";
	rename -uid "E0DC63BC-4BC7-9C83-D2C8-1D9B9EC680FB";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_metacarpal_l_ctrl" -p "armHand:middle_metacarpal_l_ctrl_dst";
	rename -uid "EEC7CD90-4A64-57F0-E0D9-AC881D142E36";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "F8A9FBAC-4876-3C0C-4B4C-98950EE77323";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_metacarpal_l_ctrl_dst" -p "armHand:index_metacarpal_l_ctrl_offset";
	rename -uid "9698F8AE-48CB-D204-4AD5-9A87E20776FB";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_metacarpal_l_ctrl" -p "armHand:index_metacarpal_l_ctrl_dst";
	rename -uid "113F4414-48C8-E0B6-626C-E88297C704A4";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:thumb_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "6A97C8CE-4DEC-D60E-5776-F2BB8F06EC89";
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_02_l_ctrl_dst" -p "armHand:thumb_02_l_ctrl_offset";
	rename -uid "4D051315-4F0B-3E17-74F6-71ABD51AE4C7";
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_02_l_ctrl" -p "armHand:thumb_02_l_ctrl_dst";
	rename -uid "5524638F-4183-639C-F36E-E98406AC8AE4";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 0 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 0 1.4210854715202004e-14 ;
createNode joint -n "armHand:thumb_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "AEF17ECE-4804-390A-7ABF-F0B2D04CD901";
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_03_l_ctrl_dst" -p "armHand:thumb_03_l_ctrl_offset";
	rename -uid "83E70A56-4905-41C4-C7A5-37B188C0400E";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_03_l_ctrl" -p "armHand:thumb_03_l_ctrl_dst";
	rename -uid "42CA6A57-40C1-32A1-2FE9-7B8FCAB2638E";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -7.1054273576010019e-15 0 0 ;
	setAttr ".sp" -type "double3" -7.1054273576010019e-15 0 0 ;
createNode joint -n "armHand:pinky_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "9F9A3DE8-47FE-DDB9-7E2E-D18D52897277";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_01_l_ctrl_dst" -p "armHand:pinky_01_l_ctrl_offset";
	rename -uid "177946EE-4B0E-AB9F-437F-82AD21D7DA9A";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_01_l_ctrl" -p "armHand:pinky_01_l_ctrl_dst";
	rename -uid "AA489D1B-46E7-DF28-74BD-568AE65AF195";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "9199DDD2-4425-A840-EB37-44ADD394B899";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_02_l_ctrl_dst" -p "armHand:pinky_02_l_ctrl_offset";
	rename -uid "95DE0B6B-4006-29D0-7937-319443073FB6";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_02_l_ctrl" -p "armHand:pinky_02_l_ctrl_dst";
	rename -uid "D4F0D802-4FF0-DED6-E947-CEA2105C7596";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "4C1C158F-43D6-EFF2-5377-8382FB46FF79";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_03_l_ctrl_dst" -p "armHand:pinky_03_l_ctrl_offset";
	rename -uid "791A72E3-4C51-366D-6DFE-31AEC98AFF49";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_03_l_ctrl" -p "armHand:pinky_03_l_ctrl_dst";
	rename -uid "D53EE8D6-420A-C8DF-9ADC-70BCF2BF8818";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "0EB368F9-47D4-2C48-7E61-C393B259F16C";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_01_l_ctrl_dst" -p "armHand:ring_01_l_ctrl_offset";
	rename -uid "35811023-444E-CCCA-04B1-CE96DAC64D32";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_01_l_ctrl" -p "armHand:ring_01_l_ctrl_dst";
	rename -uid "1E141C6A-4624-0945-5DD9-91812AB5948F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "201A33B2-41C0-0D82-B590-A5A919CBB7F5";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_02_l_ctrl_dst" -p "armHand:ring_02_l_ctrl_offset";
	rename -uid "D1218DD9-4C56-04C4-A70B-69992FBC016A";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_02_l_ctrl" -p "armHand:ring_02_l_ctrl_dst";
	rename -uid "7C09BABA-4A3A-5036-664C-3786946D8FD0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "CF33F071-43B3-E98D-C241-CCABE121C1E8";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_03_l_ctrl_dst" -p "armHand:ring_03_l_ctrl_offset";
	rename -uid "782B99C9-422E-749D-99C3-B2BF20F200DB";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_03_l_ctrl" -p "armHand:ring_03_l_ctrl_dst";
	rename -uid "92737162-4871-8CB1-B369-BD95A0E22A1F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "02EE68E5-46BB-00A3-6BDB-8884095AD3FC";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_01_l_ctrl_dst" -p "armHand:middle_01_l_ctrl_offset";
	rename -uid "A457BFC8-4A48-A565-AB97-4CB81E6F0730";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_01_l_ctrl" -p "armHand:middle_01_l_ctrl_dst";
	rename -uid "6FAF358C-4825-D620-68CF-C19371D44BE8";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "65FADC5D-4BFB-4F85-DD9C-05ACC1DE2B05";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_02_l_ctrl_dst" -p "armHand:middle_02_l_ctrl_offset";
	rename -uid "31435DC7-4EEC-57D8-35A7-93B5D9024909";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_02_l_ctrl" -p "armHand:middle_02_l_ctrl_dst";
	rename -uid "9A1D771B-4DE8-9A81-D6B5-B39B438F0E45";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "5330A4F4-4992-9062-766F-9398AE3C4179";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_03_l_ctrl_dst" -p "armHand:middle_03_l_ctrl_offset";
	rename -uid "168ADBD1-4ABF-051D-B8C6-8EB442CA040C";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_03_l_ctrl" -p "armHand:middle_03_l_ctrl_dst";
	rename -uid "FD9D672D-465F-97A5-D03E-FC84205FB101";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "D4388477-4906-909B-EA89-E8A91DC36E5B";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_01_l_ctrl_dst" -p "armHand:index_01_l_ctrl_offset";
	rename -uid "43AC5CE9-4ABA-46DF-88EC-D384E02AFA1C";
	setAttr ".t" -type "double3" 0 0 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:index_01_l_ctrl" -p "armHand:index_01_l_ctrl_dst";
	rename -uid "F8014F69-4FA0-BF87-3C36-1C8E8EF7568F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "B842FE67-4DB2-0956-E54D-B88A551F71E1";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_02_l_ctrl_dst" -p "armHand:index_02_l_ctrl_offset";
	rename -uid "51A2E5B1-4B63-00CB-4480-B7B07F37112E";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_02_l_ctrl" -p "armHand:index_02_l_ctrl_dst";
	rename -uid "B41DA389-4FA3-3BEA-B742-4181F4E25189";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "0EB5D32F-40A1-A511-9A8D-C09B0C6DFB56";
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_03_l_ctrl_dst" -p "armHand:index_03_l_ctrl_offset";
	rename -uid "387DD42C-4F46-81DE-A990-DA84F1FEAD90";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_03_l_ctrl" -p "armHand:index_03_l_ctrl_dst";
	rename -uid "3B5D9F97-480C-CE17-F58F-CD95DC72B279";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode lightLinker -s -n "lightLinker1";
	rename -uid "9AEB3E01-447C-9576-4725-3CBB7275D289";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "B1B26EDC-479C-9213-125E-688ACE4B3853";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "8E563CB0-4D6C-0BE6-A190-2BA9E12CF687";
createNode displayLayerManager -n "layerManager";
	rename -uid "1197C9CB-48EF-A721-5A64-0FB4C81F6F7C";
createNode displayLayer -n "defaultLayer";
	rename -uid "D066E19B-40F6-EFAD-6C16-CE98B2C50A23";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "67BE5884-4169-93C2-5581-938F542DE1C5";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "F89E9CD8-4D0C-B8A2-FB99-8EAE8645587C";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "D4E7BDEB-493A-B3CA-3014-91BDFEFE510B";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "8A4AB123-4047-92EC-273E-C7A5742015F2";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "5D4EFBC9-453C-6B74-5507-B78C16E7F7B2";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "C19CDA14-47E5-0E2D-7CE8-1E9D29D3DAA7";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode reference -n "armHandRN";
	rename -uid "1A1B8CE2-477E-F9BF-57BD-458CFBA99CAA";
	setAttr -s 228 ".phl";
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
	setAttr ".phl[173]" 0;
	setAttr ".phl[174]" 0;
	setAttr ".phl[175]" 0;
	setAttr ".phl[176]" 0;
	setAttr ".phl[177]" 0;
	setAttr ".phl[178]" 0;
	setAttr ".phl[179]" 0;
	setAttr ".phl[180]" 0;
	setAttr ".phl[181]" 0;
	setAttr ".phl[182]" 0;
	setAttr ".phl[183]" 0;
	setAttr ".phl[184]" 0;
	setAttr ".phl[185]" 0;
	setAttr ".phl[186]" 0;
	setAttr ".phl[187]" 0;
	setAttr ".phl[188]" 0;
	setAttr ".phl[189]" 0;
	setAttr ".phl[190]" 0;
	setAttr ".phl[191]" 0;
	setAttr ".phl[192]" 0;
	setAttr ".phl[193]" 0;
	setAttr ".phl[194]" 0;
	setAttr ".phl[195]" 0;
	setAttr ".phl[196]" 0;
	setAttr ".phl[197]" 0;
	setAttr ".phl[198]" 0;
	setAttr ".phl[199]" 0;
	setAttr ".phl[200]" 0;
	setAttr ".phl[201]" 0;
	setAttr ".phl[202]" 0;
	setAttr ".phl[203]" 0;
	setAttr ".phl[204]" 0;
	setAttr ".phl[205]" 0;
	setAttr ".phl[206]" 0;
	setAttr ".phl[207]" 0;
	setAttr ".phl[208]" 0;
	setAttr ".phl[209]" 0;
	setAttr ".phl[210]" 0;
	setAttr ".phl[211]" 0;
	setAttr ".phl[212]" 0;
	setAttr ".phl[213]" 0;
	setAttr ".phl[214]" 0;
	setAttr ".phl[215]" 0;
	setAttr ".phl[216]" 0;
	setAttr ".phl[217]" 0;
	setAttr ".phl[218]" 0;
	setAttr ".phl[219]" 0;
	setAttr ".phl[220]" 0;
	setAttr ".phl[221]" 0;
	setAttr ".phl[222]" 0;
	setAttr ".phl[223]" 0;
	setAttr ".phl[224]" 0;
	setAttr ".phl[225]" 0;
	setAttr ".phl[226]" 0;
	setAttr ".phl[227]" 0;
	setAttr ".phl[228]" 0;
	setAttr ".ed" -type "dataReferenceEdits" 
		"armHandRN"
		"armHandRN" 0
		"armHandRN" 250
		0 "|armHandRNfosterParent1|armHand:index_03_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:index_02_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:index_01_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:middle_03_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:middle_02_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:middle_01_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:ring_03_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:ring_02_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:ring_01_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:pinky_03_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:pinky_02_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:pinky_01_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:thumb_03_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:thumb_02_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:index_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:middle_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:ring_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:pinky_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:thumb_01_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		2 "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l" "translate" 
		" -type \"double3\" 18.38477631085023134 0 0"
		2 "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"translate" " -type \"double3\" 19.92485884517128625 0 0"
		2 "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l" 
		"jointOrient" " -type \"double3\" 103.83871875572877741 -22.56745408258930752 -32.69616340521325526"
		
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[1]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[2]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[3]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[4]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[5]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[6]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[7]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[8]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[9]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[10]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[11]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[12]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[13]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[14]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[15]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scale" 
		"armHandRN.placeHolderList[16]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scale" 
		"armHandRN.placeHolderList[17]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scale" 
		"armHandRN.placeHolderList[18]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[19]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[20]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[21]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[22]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[23]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[24]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[25]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[26]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[27]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scale" 
		"armHandRN.placeHolderList[28]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scale" 
		"armHandRN.placeHolderList[29]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scale" 
		"armHandRN.placeHolderList[30]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scaleX" 
		"armHandRN.placeHolderList[31]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scaleY" 
		"armHandRN.placeHolderList[32]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scaleZ" 
		"armHandRN.placeHolderList[33]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.rotateX" 
		"armHandRN.placeHolderList[34]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.rotateY" 
		"armHandRN.placeHolderList[35]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.rotateZ" 
		"armHandRN.placeHolderList[36]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.translateX" 
		"armHandRN.placeHolderList[37]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.translateY" 
		"armHandRN.placeHolderList[38]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.translateZ" 
		"armHandRN.placeHolderList[39]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scale" 
		"armHandRN.placeHolderList[40]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scale" 
		"armHandRN.placeHolderList[41]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scale" 
		"armHandRN.placeHolderList[42]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scaleX" 
		"armHandRN.placeHolderList[43]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scaleY" 
		"armHandRN.placeHolderList[44]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scaleZ" 
		"armHandRN.placeHolderList[45]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.rotateX" 
		"armHandRN.placeHolderList[46]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.rotateY" 
		"armHandRN.placeHolderList[47]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.rotateZ" 
		"armHandRN.placeHolderList[48]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.translateX" 
		"armHandRN.placeHolderList[49]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.translateY" 
		"armHandRN.placeHolderList[50]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.translateZ" 
		"armHandRN.placeHolderList[51]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.scaleX" 
		"armHandRN.placeHolderList[52]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.scaleY" 
		"armHandRN.placeHolderList[53]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.scaleZ" 
		"armHandRN.placeHolderList[54]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.rotateX" 
		"armHandRN.placeHolderList[55]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.rotateY" 
		"armHandRN.placeHolderList[56]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.rotateZ" 
		"armHandRN.placeHolderList[57]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.translateX" 
		"armHandRN.placeHolderList[58]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.translateY" 
		"armHandRN.placeHolderList[59]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.translateZ" 
		"armHandRN.placeHolderList[60]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scale" 
		"armHandRN.placeHolderList[61]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scale" 
		"armHandRN.placeHolderList[62]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scale" 
		"armHandRN.placeHolderList[63]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[64]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[65]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[66]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[67]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[68]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[69]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[70]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[71]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[72]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scale" 
		"armHandRN.placeHolderList[73]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scale" 
		"armHandRN.placeHolderList[74]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scale" 
		"armHandRN.placeHolderList[75]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scaleX" 
		"armHandRN.placeHolderList[76]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scaleY" 
		"armHandRN.placeHolderList[77]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scaleZ" 
		"armHandRN.placeHolderList[78]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.rotateX" 
		"armHandRN.placeHolderList[79]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.rotateY" 
		"armHandRN.placeHolderList[80]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.rotateZ" 
		"armHandRN.placeHolderList[81]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.translateX" 
		"armHandRN.placeHolderList[82]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.translateY" 
		"armHandRN.placeHolderList[83]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.translateZ" 
		"armHandRN.placeHolderList[84]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scale" 
		"armHandRN.placeHolderList[85]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scale" 
		"armHandRN.placeHolderList[86]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scale" 
		"armHandRN.placeHolderList[87]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scaleX" 
		"armHandRN.placeHolderList[88]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scaleY" 
		"armHandRN.placeHolderList[89]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scaleZ" 
		"armHandRN.placeHolderList[90]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.rotateX" 
		"armHandRN.placeHolderList[91]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.rotateY" 
		"armHandRN.placeHolderList[92]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.rotateZ" 
		"armHandRN.placeHolderList[93]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.translateX" 
		"armHandRN.placeHolderList[94]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.translateY" 
		"armHandRN.placeHolderList[95]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.translateZ" 
		"armHandRN.placeHolderList[96]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.scaleX" 
		"armHandRN.placeHolderList[97]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.scaleY" 
		"armHandRN.placeHolderList[98]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.scaleZ" 
		"armHandRN.placeHolderList[99]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.rotateX" 
		"armHandRN.placeHolderList[100]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.rotateY" 
		"armHandRN.placeHolderList[101]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.rotateZ" 
		"armHandRN.placeHolderList[102]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.translateX" 
		"armHandRN.placeHolderList[103]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.translateY" 
		"armHandRN.placeHolderList[104]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.translateZ" 
		"armHandRN.placeHolderList[105]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scale" 
		"armHandRN.placeHolderList[106]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scale" 
		"armHandRN.placeHolderList[107]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scale" 
		"armHandRN.placeHolderList[108]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[109]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[110]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[111]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[112]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[113]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[114]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[115]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[116]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[117]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scale" 
		"armHandRN.placeHolderList[118]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scale" 
		"armHandRN.placeHolderList[119]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scale" 
		"armHandRN.placeHolderList[120]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scaleX" 
		"armHandRN.placeHolderList[121]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scaleY" 
		"armHandRN.placeHolderList[122]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scaleZ" 
		"armHandRN.placeHolderList[123]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.rotateX" 
		"armHandRN.placeHolderList[124]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.rotateY" 
		"armHandRN.placeHolderList[125]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.rotateZ" 
		"armHandRN.placeHolderList[126]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.translateX" 
		"armHandRN.placeHolderList[127]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.translateY" 
		"armHandRN.placeHolderList[128]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.translateZ" 
		"armHandRN.placeHolderList[129]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scale" 
		"armHandRN.placeHolderList[130]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scale" 
		"armHandRN.placeHolderList[131]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scale" 
		"armHandRN.placeHolderList[132]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scaleX" 
		"armHandRN.placeHolderList[133]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scaleY" 
		"armHandRN.placeHolderList[134]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scaleZ" 
		"armHandRN.placeHolderList[135]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.rotateX" 
		"armHandRN.placeHolderList[136]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.rotateY" 
		"armHandRN.placeHolderList[137]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.rotateZ" 
		"armHandRN.placeHolderList[138]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.translateX" 
		"armHandRN.placeHolderList[139]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.translateY" 
		"armHandRN.placeHolderList[140]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.translateZ" 
		"armHandRN.placeHolderList[141]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.scaleX" 
		"armHandRN.placeHolderList[142]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.scaleY" 
		"armHandRN.placeHolderList[143]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.scaleZ" 
		"armHandRN.placeHolderList[144]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.rotateX" 
		"armHandRN.placeHolderList[145]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.rotateY" 
		"armHandRN.placeHolderList[146]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.rotateZ" 
		"armHandRN.placeHolderList[147]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.translateX" 
		"armHandRN.placeHolderList[148]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.translateY" 
		"armHandRN.placeHolderList[149]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.translateZ" 
		"armHandRN.placeHolderList[150]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scale" 
		"armHandRN.placeHolderList[151]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scale" 
		"armHandRN.placeHolderList[152]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scale" 
		"armHandRN.placeHolderList[153]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[154]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[155]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[156]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[157]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[158]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[159]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[160]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[161]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[162]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scale" 
		"armHandRN.placeHolderList[163]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scale" 
		"armHandRN.placeHolderList[164]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scale" 
		"armHandRN.placeHolderList[165]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scaleX" 
		"armHandRN.placeHolderList[166]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scaleY" 
		"armHandRN.placeHolderList[167]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scaleZ" 
		"armHandRN.placeHolderList[168]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.rotateX" 
		"armHandRN.placeHolderList[169]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.rotateY" 
		"armHandRN.placeHolderList[170]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.rotateZ" 
		"armHandRN.placeHolderList[171]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.translateX" 
		"armHandRN.placeHolderList[172]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.translateY" 
		"armHandRN.placeHolderList[173]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.translateZ" 
		"armHandRN.placeHolderList[174]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scale" 
		"armHandRN.placeHolderList[175]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scale" 
		"armHandRN.placeHolderList[176]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scale" 
		"armHandRN.placeHolderList[177]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scaleX" 
		"armHandRN.placeHolderList[178]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scaleY" 
		"armHandRN.placeHolderList[179]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scaleZ" 
		"armHandRN.placeHolderList[180]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.rotateX" 
		"armHandRN.placeHolderList[181]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.rotateY" 
		"armHandRN.placeHolderList[182]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.rotateZ" 
		"armHandRN.placeHolderList[183]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.translateX" 
		"armHandRN.placeHolderList[184]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.translateY" 
		"armHandRN.placeHolderList[185]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.translateZ" 
		"armHandRN.placeHolderList[186]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.scaleX" 
		"armHandRN.placeHolderList[187]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.scaleY" 
		"armHandRN.placeHolderList[188]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.scaleZ" 
		"armHandRN.placeHolderList[189]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.rotateX" 
		"armHandRN.placeHolderList[190]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.rotateY" 
		"armHandRN.placeHolderList[191]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.rotateZ" 
		"armHandRN.placeHolderList[192]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.translateX" 
		"armHandRN.placeHolderList[193]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.translateY" 
		"armHandRN.placeHolderList[194]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.translateZ" 
		"armHandRN.placeHolderList[195]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scale" 
		"armHandRN.placeHolderList[196]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scale" 
		"armHandRN.placeHolderList[197]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scale" 
		"armHandRN.placeHolderList[198]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scaleX" 
		"armHandRN.placeHolderList[199]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scaleY" 
		"armHandRN.placeHolderList[200]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scaleZ" 
		"armHandRN.placeHolderList[201]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.rotateX" 
		"armHandRN.placeHolderList[202]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.rotateY" 
		"armHandRN.placeHolderList[203]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.rotateZ" 
		"armHandRN.placeHolderList[204]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.translateX" 
		"armHandRN.placeHolderList[205]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.translateY" 
		"armHandRN.placeHolderList[206]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.translateZ" 
		"armHandRN.placeHolderList[207]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scale" 
		"armHandRN.placeHolderList[208]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scale" 
		"armHandRN.placeHolderList[209]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scale" 
		"armHandRN.placeHolderList[210]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scaleX" 
		"armHandRN.placeHolderList[211]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scaleY" 
		"armHandRN.placeHolderList[212]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scaleZ" 
		"armHandRN.placeHolderList[213]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.rotateX" 
		"armHandRN.placeHolderList[214]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.rotateY" 
		"armHandRN.placeHolderList[215]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.rotateZ" 
		"armHandRN.placeHolderList[216]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.translateX" 
		"armHandRN.placeHolderList[217]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.translateY" 
		"armHandRN.placeHolderList[218]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.translateZ" 
		"armHandRN.placeHolderList[219]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.scaleX" 
		"armHandRN.placeHolderList[220]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.scaleY" 
		"armHandRN.placeHolderList[221]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.scaleZ" 
		"armHandRN.placeHolderList[222]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.rotateX" 
		"armHandRN.placeHolderList[223]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.rotateY" 
		"armHandRN.placeHolderList[224]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.rotateZ" 
		"armHandRN.placeHolderList[225]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.translateX" 
		"armHandRN.placeHolderList[226]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.translateY" 
		"armHandRN.placeHolderList[227]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.translateZ" 
		"armHandRN.placeHolderList[228]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "CEFB2B42-4E4A-4508-0B60-4C849B75F8CB";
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
	rename -uid "2841C714-40FC-D482-38AD-E8B972C3A182";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode multMatrix -n "armHand:index_metacarpal_l_ctrl_matrixSum";
	rename -uid "016AA5AB-4586-C9F5-1E92-50974726C7FC";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_01_l_ctrl_matrixSum";
	rename -uid "6050975D-4AF2-0784-E430-A7B969B5F621";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_02_l_ctrl_matrixSum";
	rename -uid "2E0BA283-4DE9-6B29-4201-D7B73548239B";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_03_l_ctrl_matrixSum";
	rename -uid "8F2195C4-4945-0838-A147-2BB220FDA323";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_metacarpal_l_sdk_ctrl_matrixSum";
	rename -uid "20DAA769-4CD9-21A9-3706-DB986C1C81C2";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_01_l_sdk_ctrl_matrixSum";
	rename -uid "70AD5F70-428F-104C-F27F-AF9D50E2622B";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_02_l_sdk_ctrl_matrixSum";
	rename -uid "25FED20A-4DD3-4CF6-B30F-78A320C6ACAB";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_03_l_sdk_ctrl_matrixSum";
	rename -uid "1E8094F4-4DD6-469B-B228-C29E9F6CA664";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm";
	rename -uid "4C092944-4402-26A3-4336-F6B359ABF2A1";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "32C8FE5D-494F-0370-B9B2-3384E47DF389";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_metacarpal_l_sdk_ctrl_constrainR_mm";
	rename -uid "A7F82A25-4EB7-022E-1007-63B264E23E3C";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_metacarpal_l_sdk_ctrl_constrainR_dm";
	rename -uid "AEB8AEF8-401D-5CB9-23BB-6DB9B99924C0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "B7DDF795-4142-1292-D026-77997A82ECA2";
createNode composeMatrix -n "armHand:index_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "84F2A1B1-456A-DBCE-72B2-38BE31089BEB";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "48B5A8DD-46AA-AFB9-035D-CAB9D78D87C1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_01_l_sdk_ctrl_constrainR_mm";
	rename -uid "B0085EF5-49D6-9A12-242C-98BC193B3552";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_01_l_sdk_ctrl_constrainR_dm";
	rename -uid "20CA46A6-4983-E926-071B-09B1ACF02E7E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "61D62BCE-42C7-034B-530A-D79BB82F655B";
createNode composeMatrix -n "armHand:index_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "3DFB7DFA-421E-238B-9185-6E8B46877885";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "4FE7C04C-46F2-2B57-D48D-0ABC06099C0F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_02_l_sdk_ctrl_constrainR_mm";
	rename -uid "AF567DD9-4555-49BF-2E81-8B84A592393C";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_02_l_sdk_ctrl_constrainR_dm";
	rename -uid "E2F4619E-4A64-89DB-CA31-D396A3D12B87";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "17F9E011-4D3C-E86D-5047-D8BFB7FFE72C";
createNode composeMatrix -n "armHand:index_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "F29B35F8-4237-CEA5-AE07-90AE1DE5A4F0";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "965C4350-4939-23A9-62AD-3B98C7972CF5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_03_l_sdk_ctrl_constrainR_mm";
	rename -uid "1119C76C-432A-CC30-822E-B6BA182A89E3";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_03_l_sdk_ctrl_constrainR_dm";
	rename -uid "6663639F-4956-0B11-0D50-8188E31F3BB9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "54F9B644-4DB9-636D-D58B-D5AF356674CD";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "C6B7CE18-4B85-4907-27C4-5FA81C1728BF";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "88A4C1EB-411B-DD13-8750-EC889B33FA47";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm";
	rename -uid "2A3E4610-49EF-E82D-07AA-53981E950C0D";
createNode multMatrix -n "armHand:index_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "B220D239-4913-A1FF-CA41-FBB2EE643106";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "B1F6ABA9-444D-DF7C-28F6-B7A5DF9AA1C8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "AF223964-4045-C7A5-6032-51824C86AC52";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "5BC9F540-42FA-9B9D-FC07-2DB07CEC0770";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "5949AB24-45BD-F514-CE24-82B7F6897D93";
createNode composeMatrix -n "armHand:index_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "09D5F84F-48DE-1FE1-AD06-E78E9F338D2B";
createNode multMatrix -n "armHand:index_01_l_ctrl_constrainR_mm";
	rename -uid "D7EF9981-4FC1-DE51-4CC8-139BD30206AE";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_01_l_ctrl_constrainR_dm";
	rename -uid "98F0384A-43E8-C196-1B16-13BE2F3B188D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "432AD117-4769-65EF-A5F5-FFA438BD8F5A";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "08E246EB-41BA-033C-C716-7EB57DA5634D";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "A509AB1B-490F-C315-C0DB-A1AA774DDDEC";
createNode composeMatrix -n "armHand:index_01_l_composeScaleMatrix_cm";
	rename -uid "48EF979E-442C-A105-256C-43B1EEB9EFBD";
createNode multMatrix -n "armHand:index_02_l_ctrl_constrainR_mm";
	rename -uid "E229EC36-4CB2-0991-4D1F-249AC18AB2EF";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_02_l_ctrl_constrainR_dm";
	rename -uid "6E81AAD6-4A3A-187E-8730-129628112001";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "B03D91DA-45D5-24AC-1A0D-4FB51DF48E96";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "2D3F45A0-4BBC-2563-9B4A-87994B2916A9";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "8CBDB38E-4A7C-F0A3-ACAD-90BF31DB405A";
createNode composeMatrix -n "armHand:index_02_l_composeScaleMatrix_cm";
	rename -uid "1D41A1F8-43EF-669E-9E6E-CC94FC03A74A";
createNode multMatrix -n "armHand:index_03_l_ctrl_constrainR_mm";
	rename -uid "2D052E6B-4E46-03F1-9BCD-9398740FE03F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_03_l_ctrl_constrainR_dm";
	rename -uid "A4356EF9-4548-997B-8455-D8A189A8AFD9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "02B74839-4E25-2D46-14CD-A39F7905B3C4";
createNode multMatrix -n "armHand:middle_metacarpal_l_ctrl_matrixSum";
	rename -uid "36476460-4DC6-CA91-30B4-AEAF2257AD40";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_01_l_ctrl_matrixSum";
	rename -uid "08585D7D-4F8E-4AD1-C6E6-58AC8FD0010B";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_02_l_ctrl_matrixSum";
	rename -uid "BD8A1D39-4C55-9879-60D1-5FBA40F9623A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_03_l_ctrl_matrixSum";
	rename -uid "0A48C5E0-4291-66C9-2FA9-C89377BA9BDA";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_metacarpal_l_sdk_ctrl_matrixSum";
	rename -uid "9582F807-4342-496A-C3D5-95BF3EBC92C4";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_01_l_sdk_ctrl_matrixSum";
	rename -uid "AA84B605-4F4E-C60A-71E2-5F988EAC5CD3";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_02_l_sdk_ctrl_matrixSum";
	rename -uid "A383FD09-465E-DE5B-4A3E-199EC7CB248A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_03_l_sdk_ctrl_matrixSum";
	rename -uid "FDA36047-42AD-B189-1E96-0CA899A06BA0";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm1";
	rename -uid "1C507431-4CD8-A5B6-2024-7FBD8488E46F";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "600FACEB-418D-4584-9539-889356C757D3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_mm";
	rename -uid "66736FEC-4829-3B16-8EDD-85B0E77F6891";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_dm";
	rename -uid "DC5890C5-4557-7021-609A-42AD02FEF1AF";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "27A56657-47D4-5421-2066-E5AB23988AD3";
createNode composeMatrix -n "armHand:middle_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "382640F6-444F-2423-3675-F18DF8F9776E";
createNode multiplyDivide -n "multiplyDivide14";
	rename -uid "1FFB8051-4389-D860-6072-30B88D496AF1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_01_l_sdk_ctrl_constrainR_mm";
	rename -uid "B4F3DD48-4872-2120-B6D6-968695460B67";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_01_l_sdk_ctrl_constrainR_dm";
	rename -uid "9D258CD1-421F-A5C0-3824-998369DD3D7E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "F1A626FD-4C49-455B-97C2-58A10689EA90";
createNode composeMatrix -n "armHand:middle_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "EE5FF4D1-4810-6413-D56D-9A9F6859CFF9";
createNode multiplyDivide -n "multiplyDivide15";
	rename -uid "88006E44-4248-6A16-429D-86986836FA37";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_02_l_sdk_ctrl_constrainR_mm";
	rename -uid "380E56BC-41BB-F0A7-F160-FC87DC2E2DBA";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_02_l_sdk_ctrl_constrainR_dm";
	rename -uid "F1331712-4D6A-C09D-8B99-BDAAE7C00C86";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "A622F4BA-4CC5-DB18-D8F2-6E9448F6EBB6";
createNode composeMatrix -n "armHand:middle_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "7C0013CD-4D6A-6B66-4AF9-0B955FC21968";
createNode multiplyDivide -n "multiplyDivide16";
	rename -uid "10F5B5BE-42E3-7CC0-EFD8-508457C57C97";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_03_l_sdk_ctrl_constrainR_mm";
	rename -uid "76804B55-465B-65F5-4968-55B52BD2B8F2";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_03_l_sdk_ctrl_constrainR_dm";
	rename -uid "0E688405-4088-CFEA-CC44-BB8A4AB91C5B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "991E85C0-43CA-5598-2A6F-F1AE91AA4C74";
createNode multiplyDivide -n "multiplyDivide17";
	rename -uid "E246ED62-4E3D-DD81-DE8E-80A4B603F10F";
createNode multiplyDivide -n "multiplyDivide18";
	rename -uid "0E69DD3E-4317-F188-11CC-D19751014E9E";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm1";
	rename -uid "2856B6DD-4639-C5D3-5A4B-A3A3B1417F7D";
createNode multMatrix -n "armHand:middle_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "06633B3B-4603-DFAB-30EB-B28B0DAD68A1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "BEC49625-4B74-70C4-FA5A-EB9735877404";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "FE084F27-4B64-8E32-9926-69A3DE9B1B5D";
createNode multiplyDivide -n "multiplyDivide19";
	rename -uid "9D98D8D2-4DBF-CFE5-990D-60B09388BF10";
createNode multiplyDivide -n "multiplyDivide20";
	rename -uid "919EEA1D-4700-C424-C9C0-99A2F79B5918";
createNode composeMatrix -n "armHand:middle_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "48768754-4E61-C70F-A15E-1F8F9BC6EB25";
createNode multMatrix -n "armHand:middle_01_l_ctrl_constrainR_mm";
	rename -uid "E835E5D4-455C-F952-B492-098AA70B5DB9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_01_l_ctrl_constrainR_dm";
	rename -uid "6F32732F-435A-4203-5B0E-20B35B438478";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "3BE7D450-47A8-ADDA-42F4-06A82A916E77";
createNode multiplyDivide -n "multiplyDivide21";
	rename -uid "F889831A-47A8-6CD5-0A31-F3AD1CE3EA05";
createNode multiplyDivide -n "multiplyDivide22";
	rename -uid "5297B474-45BA-807F-752B-ABBA14EBCBFE";
createNode composeMatrix -n "armHand:middle_01_l_composeScaleMatrix_cm";
	rename -uid "A5FB868D-4C4B-4CC0-97F6-93B2C517DE17";
createNode multMatrix -n "armHand:middle_02_l_ctrl_constrainR_mm";
	rename -uid "A19D382F-414D-2ECF-F07F-E6AFAFFE2157";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_02_l_ctrl_constrainR_dm";
	rename -uid "F02B51B9-4D1A-6577-3B09-9EA8B9BFDB70";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "083F5203-4E13-62D6-7F33-83A0AB72C9B9";
createNode multiplyDivide -n "multiplyDivide23";
	rename -uid "332B9970-4F87-6197-601A-2F9419A4D3D6";
createNode multiplyDivide -n "multiplyDivide24";
	rename -uid "CEE7424F-4068-4634-DB3E-42931133BA7A";
createNode composeMatrix -n "armHand:middle_02_l_composeScaleMatrix_cm";
	rename -uid "68FB5F5D-4C5F-CDA3-4255-A58C9A2BB279";
createNode multMatrix -n "armHand:middle_03_l_ctrl_constrainR_mm";
	rename -uid "A6B2E875-4ABC-A007-0962-03952369482A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_03_l_ctrl_constrainR_dm";
	rename -uid "8E0626E9-4904-E4D5-37D5-6180EF1E022D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "5B52497A-4687-61E1-12AC-63AA41D8AE1F";
createNode multMatrix -n "armHand:ring_metacarpal_l_ctrl_matrixSum";
	rename -uid "53952614-4377-00BE-576E-8AA19DF478EE";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_01_l_ctrl_matrixSum";
	rename -uid "67480F31-4F9A-0925-FB42-A0ADE6E92C24";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_02_l_ctrl_matrixSum";
	rename -uid "52321727-4B53-5CD9-3ACE-56B30AA4D320";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_03_l_ctrl_matrixSum";
	rename -uid "1162F48B-4F42-6E4C-8F01-2FB7DF7C4B04";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_metacarpal_l_sdk_ctrl_matrixSum";
	rename -uid "8C81AB52-4DE5-8ABD-8F61-EBB21EB404BE";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_01_l_sdk_ctrl_matrixSum";
	rename -uid "6A8C0677-43A6-AA00-02A2-B4BDFB1CF30C";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_02_l_sdk_ctrl_matrixSum";
	rename -uid "94579D78-446D-C817-4594-EBB331A08377";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_03_l_sdk_ctrl_matrixSum";
	rename -uid "029B83E1-4162-8A0A-7979-10B6EACAFC7A";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm2";
	rename -uid "1DA95F84-4A98-7908-06C4-50BFDCB082DC";
createNode multiplyDivide -n "multiplyDivide25";
	rename -uid "F3B28940-4F57-74CB-30DC-13BF4BE27774";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_mm";
	rename -uid "B8E455A5-4598-C41A-7FF3-16A2BF83A82F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_dm";
	rename -uid "902C1145-4888-00C1-26F6-3DA3FB1BDF47";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix17";
	rename -uid "F069F447-48D4-B1A1-B0C9-4EA7BD507467";
createNode composeMatrix -n "armHand:ring_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "6CF98EBA-4811-0090-4A7D-18A82A0529FE";
createNode multiplyDivide -n "multiplyDivide26";
	rename -uid "31219B16-4940-3FDF-B56E-B381520406E8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_01_l_sdk_ctrl_constrainR_mm";
	rename -uid "3C39EFC2-4201-E271-17B9-0A9DB78015D7";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_01_l_sdk_ctrl_constrainR_dm";
	rename -uid "98BB8727-4DCC-C65D-FA2F-17AB55C61389";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix18";
	rename -uid "1F299500-41B8-0B92-DDBD-5B957F8B07CD";
createNode composeMatrix -n "armHand:ring_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "D48AE555-4206-7356-A6A9-D9A47B3BDA20";
createNode multiplyDivide -n "multiplyDivide27";
	rename -uid "7EE446BA-4835-584F-42C3-F5B379686F95";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_02_l_sdk_ctrl_constrainR_mm";
	rename -uid "C407EA98-4F09-6D75-EE3F-23A7DA87146A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_02_l_sdk_ctrl_constrainR_dm";
	rename -uid "2AED8610-4B22-469C-FD79-9FBA597CAC0E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix19";
	rename -uid "09644395-40F5-A568-3A5D-2CB0479283A6";
createNode composeMatrix -n "armHand:ring_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "342D14D6-4DA7-F8DC-E096-B49656F320B7";
createNode multiplyDivide -n "multiplyDivide28";
	rename -uid "8D3D68C7-4A4A-1F50-3C04-4DA5688DE8D2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_03_l_sdk_ctrl_constrainR_mm";
	rename -uid "8C2CCFEE-4218-DE14-3EF1-96A04F83552A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_03_l_sdk_ctrl_constrainR_dm";
	rename -uid "2A6A8B97-429C-2504-0396-68A8267923D6";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix20";
	rename -uid "EB5FCC75-4BAC-B651-50D3-10AD6F7947A7";
createNode multiplyDivide -n "multiplyDivide29";
	rename -uid "B254E5C2-45F1-774B-CB5D-28B26FAA4069";
createNode multiplyDivide -n "multiplyDivide30";
	rename -uid "50AB7EA8-4279-67B1-9343-B2BF19CD6A45";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm2";
	rename -uid "A170D6EE-48CA-3734-BA66-89AC733A1C02";
createNode multMatrix -n "armHand:ring_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "428CCAE7-41FA-4708-B959-24BDF88E9E2B";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "8A62C631-42BD-78A4-DF7F-BDBCBCA02F32";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix21";
	rename -uid "A0035163-45D6-AAA9-59A0-4281E671D8F4";
createNode multiplyDivide -n "multiplyDivide31";
	rename -uid "327E11E3-46CC-F5F8-1CBF-1093A78ED13D";
createNode multiplyDivide -n "multiplyDivide32";
	rename -uid "E1D3513E-4642-6415-0273-0595E63E3489";
createNode composeMatrix -n "armHand:ring_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "F70EAE35-4121-0731-16E7-17B232F3A7B3";
createNode multMatrix -n "armHand:ring_01_l_ctrl_constrainR_mm";
	rename -uid "E9A0E9FC-4CDD-C0AB-1F25-3191004019B9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_01_l_ctrl_constrainR_dm";
	rename -uid "541012E0-4DC4-5511-FA7C-13885C181B18";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix22";
	rename -uid "0A42840F-4AED-A21A-1C40-36A413E8C1BD";
createNode multiplyDivide -n "multiplyDivide33";
	rename -uid "6A930540-48A2-825B-D9B0-549C711721B0";
createNode multiplyDivide -n "multiplyDivide34";
	rename -uid "CFFA48C5-4172-CABC-1A32-549E239BCCD6";
createNode composeMatrix -n "armHand:ring_01_l_composeScaleMatrix_cm";
	rename -uid "47858C00-4455-5DAD-47CD-C082BF8CCE69";
createNode multMatrix -n "armHand:ring_02_l_ctrl_constrainR_mm";
	rename -uid "08CB875B-4061-B875-0272-1696D49A1EE3";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_02_l_ctrl_constrainR_dm";
	rename -uid "93968CF5-4144-43B5-E010-75A9F9144D13";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix23";
	rename -uid "222A0EBA-403B-D201-23CA-0580983242FD";
createNode multiplyDivide -n "multiplyDivide35";
	rename -uid "4AF07408-47B3-DAED-6876-0F9A29E5F981";
createNode multiplyDivide -n "multiplyDivide36";
	rename -uid "4AD00079-4F2E-5FF2-537C-32A685405B46";
createNode composeMatrix -n "armHand:ring_02_l_composeScaleMatrix_cm";
	rename -uid "7388BA55-4FB2-F096-EAB9-63B66237D227";
createNode multMatrix -n "armHand:ring_03_l_ctrl_constrainR_mm";
	rename -uid "EA7FE87C-4104-2A98-1CF6-0DB508E238BC";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_03_l_ctrl_constrainR_dm";
	rename -uid "98E5B187-4524-00E0-C483-4F897708678C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix24";
	rename -uid "FBA70333-436F-9F75-CA6F-67BB1A0936E6";
createNode multMatrix -n "armHand:pinky_metacarpal_l_ctrl_matrixSum";
	rename -uid "303FD17F-43CC-C78C-1CCF-478550CD308E";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_matrixSum";
	rename -uid "DC3D3482-4C07-2AAF-E85C-AF9BEC08B5FD";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_matrixSum";
	rename -uid "892A57DB-467D-021A-4F50-2FB37026438A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_matrixSum";
	rename -uid "CC4DD77D-4EEC-965B-BCA8-FEA843FE635B";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_metacarpal_l_sdk_ctrl_matrixSum";
	rename -uid "6D243E3D-4A23-83B4-0DFA-08839DF9C56C";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_01_l_sdk_ctrl_matrixSum";
	rename -uid "5341DCBD-42D7-C82F-BA01-9BBD254614E9";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_02_l_sdk_ctrl_matrixSum";
	rename -uid "AD55595C-4628-24FA-D664-8EBBBEC192A8";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_03_l_sdk_ctrl_matrixSum";
	rename -uid "89D59B7B-4AE3-16A6-27C0-A78A8E9A3CE0";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm3";
	rename -uid "4BDFFABA-46AE-C3F2-2042-628541509F19";
createNode multiplyDivide -n "multiplyDivide37";
	rename -uid "EAC3B4AE-4914-7895-B17F-DCBD87C55A53";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_mm";
	rename -uid "BC78211A-427A-0159-788D-DBACC5A64F39";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_dm";
	rename -uid "FC4D13DA-4875-4D60-819C-0A9847C01160";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix25";
	rename -uid "F0AEA2B8-42DA-DAFE-A074-998443967569";
createNode composeMatrix -n "armHand:pinky_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "0240FDF9-43E0-6610-D085-B3AABCCD45A2";
createNode multiplyDivide -n "multiplyDivide38";
	rename -uid "029B1AB4-41AF-4B9F-4DE8-80B932BC2576";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_01_l_sdk_ctrl_constrainR_mm";
	rename -uid "8618FEB2-4BDA-01AA-52A7-6BBC74AFA3A9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_01_l_sdk_ctrl_constrainR_dm";
	rename -uid "11E28BDD-4AED-3B4B-89C3-BD9985E0EC40";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix26";
	rename -uid "F0DF9250-4E76-59E4-7647-809A6CE5C67E";
createNode composeMatrix -n "armHand:pinky_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "A40109A1-4C3D-042F-564D-059E4E16003C";
createNode multiplyDivide -n "multiplyDivide39";
	rename -uid "4E361921-4D31-EB20-F19D-0FAC64706B36";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_02_l_sdk_ctrl_constrainR_mm";
	rename -uid "7BEE829B-43CA-9A5D-03A4-08B8EAF64D81";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_02_l_sdk_ctrl_constrainR_dm";
	rename -uid "4BC911DE-4109-50CD-76B2-28969913034E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix27";
	rename -uid "865B1973-4974-AE71-F25B-F2BE2E6151C8";
createNode composeMatrix -n "armHand:pinky_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "64111FDD-42F0-68B7-93EE-6A9DEC62E021";
createNode multiplyDivide -n "multiplyDivide40";
	rename -uid "40A91FB0-42BD-9EB8-57DB-199B82B89761";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_03_l_sdk_ctrl_constrainR_mm";
	rename -uid "F48ADEF3-4EEC-63D1-711B-2A885AAED1F5";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_03_l_sdk_ctrl_constrainR_dm";
	rename -uid "FD17B4CE-4B48-8C8F-8F2F-F0B9918C2083";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix28";
	rename -uid "B9046DC6-41BB-9BEA-3B0A-BFB9C53A4A64";
createNode multiplyDivide -n "multiplyDivide41";
	rename -uid "6080E757-431C-EFCE-B009-0D9BB01E3A58";
createNode multiplyDivide -n "multiplyDivide42";
	rename -uid "95EFE25D-449B-EEA1-6608-8AACED58190F";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm3";
	rename -uid "1E464063-4287-87E8-A715-CE939B461A60";
createNode multMatrix -n "armHand:pinky_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "5CFB43F0-494E-1052-E020-C680145259F4";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "C839A77D-4149-9F75-DAD4-30AE9437771D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix29";
	rename -uid "99E1AB8C-4203-1660-E730-809AF33637E5";
createNode multiplyDivide -n "multiplyDivide43";
	rename -uid "6E25416D-48AF-CAD3-8F12-69B0089A16F8";
createNode multiplyDivide -n "multiplyDivide44";
	rename -uid "A6C9070E-4C67-2D0D-B364-88A715C4ED5E";
createNode composeMatrix -n "armHand:pinky_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "3FFED74F-45D8-FB84-5028-F39B07399A95";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_constrainR_mm";
	rename -uid "F365918B-4580-2EAE-D807-28A51F4D49AA";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_01_l_ctrl_constrainR_dm";
	rename -uid "C7077D0F-4A63-1FA8-B121-BBB0C798CE5C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix30";
	rename -uid "0F5BE6BA-4D94-198A-D834-10AAE6AE0818";
createNode multiplyDivide -n "multiplyDivide45";
	rename -uid "05EC4613-4D7B-1665-3E6A-4EA3CCEB9C66";
createNode multiplyDivide -n "multiplyDivide46";
	rename -uid "81A63654-47E9-DD07-3899-5291E409C94B";
createNode composeMatrix -n "armHand:pinky_01_l_composeScaleMatrix_cm";
	rename -uid "133390E0-41C0-B89D-64A5-199701C2D820";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_constrainR_mm";
	rename -uid "72E87338-4252-2C53-8001-809CD1887A57";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_02_l_ctrl_constrainR_dm";
	rename -uid "1421777B-4E96-1CCD-738A-65A9C73D11FD";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix31";
	rename -uid "F2C8BF3A-460E-E658-A3CF-8080D546FC01";
createNode multiplyDivide -n "multiplyDivide47";
	rename -uid "C77705DB-4E89-7D4E-58C7-2B8BF46E69A8";
createNode multiplyDivide -n "multiplyDivide48";
	rename -uid "DFC76A30-43F9-7836-AFC8-ECA9D65F3E1C";
createNode composeMatrix -n "armHand:pinky_02_l_composeScaleMatrix_cm";
	rename -uid "61C503C2-4A36-DA22-B3B9-E5A0CDF2C478";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_constrainR_mm";
	rename -uid "792479CB-4254-7A45-CBDD-5BAFDF5D0629";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_03_l_ctrl_constrainR_dm";
	rename -uid "3A064752-499A-BBC9-162D-EA92F8144BC7";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix32";
	rename -uid "C460A4EA-4E59-D57C-CF3A-83A60E4C818B";
createNode multMatrix -n "armHand:thumb_01_l_ctrl_matrixSum";
	rename -uid "057D2E9B-477F-070F-F159-C39BB5C46795";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_matrixSum";
	rename -uid "F27DECE2-4A08-8D2B-2435-8C820DE607B2";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_matrixSum";
	rename -uid "637DFE95-4C3B-6D72-4BB7-03BCDB6DCB5E";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_01_l_sdk_ctrl_matrixSum";
	rename -uid "44015064-48A4-8E0B-21B8-D794C0E786D6";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_02_l_sdk_ctrl_matrixSum";
	rename -uid "5EE478C4-4464-AC00-D7C8-50BE7C78DD2E";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_03_l_sdk_ctrl_matrixSum";
	rename -uid "A80878D4-42DC-1D6A-092E-0295D784A763";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm4";
	rename -uid "CE65BCF2-4566-6A8A-858C-30B3FDC31D57";
createNode multiplyDivide -n "multiplyDivide49";
	rename -uid "74286340-4A55-9096-7946-A4B2477FA331";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_01_l_sdk_ctrl_constrainR_mm";
	rename -uid "399A390A-4F84-203B-496A-B294D5A420E6";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.77710832533395924 -0.44279297282542418 -0.44725499875694219 0
		 -0.49882119855026075 -2.8471197328650711e-15 -0.86670491626440016 0 0.38377084643512271 0.89662388057447084 -0.22087452141441349 0
		 0 0 0 1;
createNode decomposeMatrix -n "armHand:thumb_01_l_sdk_ctrl_constrainR_dm";
	rename -uid "B8EE2B25-484B-C5BD-F671-3C800F12EFA5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix33";
	rename -uid "7BAB0696-4DDF-8550-2DFF-69A0A519375C";
createNode composeMatrix -n "armHand:thumb_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "29ADDB05-4225-7B91-6CE7-BC9D0C3AD8F1";
createNode multiplyDivide -n "multiplyDivide50";
	rename -uid "3227C7B4-456D-0C0F-DB3D-29B0D19BFD84";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_02_l_sdk_ctrl_constrainR_mm";
	rename -uid "5AC4ABB6-4D27-119A-E324-4190D5A69DCF";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_02_l_sdk_ctrl_constrainR_dm";
	rename -uid "A36F15F6-413B-E71F-D00E-A7BAF8D28DE0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix34";
	rename -uid "ABE981F6-41F0-0595-D840-489F97D3B510";
createNode composeMatrix -n "armHand:thumb_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "B1F0650D-4A8B-C082-7E17-9286C3C464DE";
createNode multiplyDivide -n "multiplyDivide51";
	rename -uid "0AB32BAB-40BC-85A9-928D-48B1921BB15C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_03_l_sdk_ctrl_constrainR_mm";
	rename -uid "9CD4A228-43E1-4234-E7B5-4C9D10D20757";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_03_l_sdk_ctrl_constrainR_dm";
	rename -uid "08322497-4E59-0C14-A79D-EFBBD0CA04DF";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix35";
	rename -uid "A74CA3A1-41FA-CBE2-C77B-2D92D2A6D264";
createNode multiplyDivide -n "multiplyDivide52";
	rename -uid "10FE3FE9-4F16-5202-57AC-E58A64FF0435";
createNode multiplyDivide -n "multiplyDivide53";
	rename -uid "303A04A6-45E1-048C-5C35-2F86812675E6";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm4";
	rename -uid "9DF1E1AE-449E-BB0C-8544-5AABAB7191B0";
createNode multMatrix -n "armHand:thumb_01_l_ctrl_constrainR_mm";
	rename -uid "060F6FD1-47BD-B6B7-A9DF-2D87195A1CF0";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.77710832533395935 -0.44279297282542418 -0.44725499875694213 0
		 -0.49882119855026064 -3.0196724439478043e-15 -0.86670491626440038 0 0.38377084643512283 0.89662388057447096 -0.22087452141441344 0
		 0 0 0 1;
createNode decomposeMatrix -n "armHand:thumb_01_l_ctrl_constrainR_dm";
	rename -uid "EAC022E2-4791-1201-47D9-3B8C4C18A05B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix36";
	rename -uid "32CEE967-4594-F8D0-DE8B-639FD824A4EF";
createNode multiplyDivide -n "multiplyDivide54";
	rename -uid "47A3C21E-425D-E3C2-946A-51AECBE57B39";
createNode multiplyDivide -n "multiplyDivide55";
	rename -uid "80531CA3-4499-610C-7334-C09966D02320";
createNode composeMatrix -n "armHand:thumb_01_l_composeScaleMatrix_cm";
	rename -uid "7D798534-4E90-CEC9-F170-A2B2D05E1548";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_constrainR_mm";
	rename -uid "1D5C2D39-4766-C4E8-6DAA-CE919E9272B4";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_02_l_ctrl_constrainR_dm";
	rename -uid "34230BA2-4430-73FF-DAB2-51AF12EDD38C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix37";
	rename -uid "2DB7E11C-4137-72C2-41EF-14917C2630CD";
createNode multiplyDivide -n "multiplyDivide56";
	rename -uid "55300E7A-4065-4C28-3E48-8A9BD86235A2";
createNode multiplyDivide -n "multiplyDivide57";
	rename -uid "5F44E6B7-41F2-A0F3-18FD-90B57614F429";
createNode composeMatrix -n "armHand:thumb_02_l_composeScaleMatrix_cm";
	rename -uid "23739BC2-4E28-9A4A-BC77-6BBAF889CAEB";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_constrainR_mm";
	rename -uid "C73F0866-44DA-4429-A258-55ADAFA9EE5A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_03_l_ctrl_constrainR_dm";
	rename -uid "F59177E0-4C88-18B6-D011-AB913C864DE4";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix38";
	rename -uid "63C08F65-44F5-CBFC-9A29-D7AF9CF8440C";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "271788A0-4850-7C15-20DC-4EA2542B6F33";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" -483.33331412739307 -385.71427038737767 ;
	setAttr ".tgi[0].vh" -type "double2" 483.33331412739307 384.52379424420684 ;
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
connectAttr "armHandRN.phl[1]" "armHand:index_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[2]" "multiplyDivide5.i1";
connectAttr "armHandRN.phl[3]" "armHand:hand_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[4]" "armHand:middle_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[5]" "multiplyDivide17.i1";
connectAttr "armHandRN.phl[6]" "armHand:hand_l_composeScaleMatrix_cm1.is";
connectAttr "armHandRN.phl[7]" "armHand:ring_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[8]" "multiplyDivide29.i1";
connectAttr "armHandRN.phl[9]" "armHand:hand_l_composeScaleMatrix_cm2.is";
connectAttr "armHandRN.phl[10]" "armHand:pinky_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[11]" "multiplyDivide41.i1";
connectAttr "armHandRN.phl[12]" "armHand:hand_l_composeScaleMatrix_cm3.is";
connectAttr "armHandRN.phl[13]" "armHand:thumb_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[14]" "multiplyDivide52.i1";
connectAttr "armHandRN.phl[15]" "armHand:hand_l_composeScaleMatrix_cm4.is";
connectAttr "armHandRN.phl[16]" "armHand:index_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[17]" "multiplyDivide7.i1";
connectAttr "armHandRN.phl[18]" "armHand:index_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "multiplyDivide6.ox" "armHandRN.phl[19]";
connectAttr "multiplyDivide6.oy" "armHandRN.phl[20]";
connectAttr "multiplyDivide6.oz" "armHandRN.phl[21]";
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[22]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[23]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[24]"
		;
connectAttr "decomposeMatrix5.otx" "armHandRN.phl[25]";
connectAttr "decomposeMatrix5.oty" "armHandRN.phl[26]";
connectAttr "decomposeMatrix5.otz" "armHandRN.phl[27]";
connectAttr "armHandRN.phl[28]" "armHand:index_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[29]" "multiplyDivide9.i1";
connectAttr "armHandRN.phl[30]" "armHand:index_01_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide8.ox" "armHandRN.phl[31]";
connectAttr "multiplyDivide8.oy" "armHandRN.phl[32]";
connectAttr "multiplyDivide8.oz" "armHandRN.phl[33]";
connectAttr "armHand:index_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[34]";
connectAttr "armHand:index_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[35]";
connectAttr "armHand:index_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[36]";
connectAttr "decomposeMatrix6.otx" "armHandRN.phl[37]";
connectAttr "decomposeMatrix6.oty" "armHandRN.phl[38]";
connectAttr "decomposeMatrix6.otz" "armHandRN.phl[39]";
connectAttr "armHandRN.phl[40]" "armHand:index_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[41]" "multiplyDivide11.i1";
connectAttr "armHandRN.phl[42]" "armHand:index_02_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide10.ox" "armHandRN.phl[43]";
connectAttr "multiplyDivide10.oy" "armHandRN.phl[44]";
connectAttr "multiplyDivide10.oz" "armHandRN.phl[45]";
connectAttr "armHand:index_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[46]";
connectAttr "armHand:index_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[47]";
connectAttr "armHand:index_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[48]";
connectAttr "decomposeMatrix7.otx" "armHandRN.phl[49]";
connectAttr "decomposeMatrix7.oty" "armHandRN.phl[50]";
connectAttr "decomposeMatrix7.otz" "armHandRN.phl[51]";
connectAttr "multiplyDivide12.ox" "armHandRN.phl[52]";
connectAttr "multiplyDivide12.oy" "armHandRN.phl[53]";
connectAttr "multiplyDivide12.oz" "armHandRN.phl[54]";
connectAttr "armHand:index_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[55]";
connectAttr "armHand:index_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[56]";
connectAttr "armHand:index_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[57]";
connectAttr "decomposeMatrix8.otx" "armHandRN.phl[58]";
connectAttr "decomposeMatrix8.oty" "armHandRN.phl[59]";
connectAttr "decomposeMatrix8.otz" "armHandRN.phl[60]";
connectAttr "armHandRN.phl[61]" "armHand:middle_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[62]" "multiplyDivide19.i1";
connectAttr "armHandRN.phl[63]" "armHand:middle_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "multiplyDivide18.ox" "armHandRN.phl[64]";
connectAttr "multiplyDivide18.oy" "armHandRN.phl[65]";
connectAttr "multiplyDivide18.oz" "armHandRN.phl[66]";
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[67]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[68]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[69]"
		;
connectAttr "decomposeMatrix13.otx" "armHandRN.phl[70]";
connectAttr "decomposeMatrix13.oty" "armHandRN.phl[71]";
connectAttr "decomposeMatrix13.otz" "armHandRN.phl[72]";
connectAttr "armHandRN.phl[73]" "armHand:middle_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[74]" "multiplyDivide21.i1";
connectAttr "armHandRN.phl[75]" "armHand:middle_01_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide20.ox" "armHandRN.phl[76]";
connectAttr "multiplyDivide20.oy" "armHandRN.phl[77]";
connectAttr "multiplyDivide20.oz" "armHandRN.phl[78]";
connectAttr "armHand:middle_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[79]";
connectAttr "armHand:middle_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[80]";
connectAttr "armHand:middle_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[81]";
connectAttr "decomposeMatrix14.otx" "armHandRN.phl[82]";
connectAttr "decomposeMatrix14.oty" "armHandRN.phl[83]";
connectAttr "decomposeMatrix14.otz" "armHandRN.phl[84]";
connectAttr "armHandRN.phl[85]" "armHand:middle_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[86]" "multiplyDivide23.i1";
connectAttr "armHandRN.phl[87]" "armHand:middle_02_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide22.ox" "armHandRN.phl[88]";
connectAttr "multiplyDivide22.oy" "armHandRN.phl[89]";
connectAttr "multiplyDivide22.oz" "armHandRN.phl[90]";
connectAttr "armHand:middle_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[91]";
connectAttr "armHand:middle_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[92]";
connectAttr "armHand:middle_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[93]";
connectAttr "decomposeMatrix15.otx" "armHandRN.phl[94]";
connectAttr "decomposeMatrix15.oty" "armHandRN.phl[95]";
connectAttr "decomposeMatrix15.otz" "armHandRN.phl[96]";
connectAttr "multiplyDivide24.ox" "armHandRN.phl[97]";
connectAttr "multiplyDivide24.oy" "armHandRN.phl[98]";
connectAttr "multiplyDivide24.oz" "armHandRN.phl[99]";
connectAttr "armHand:middle_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[100]";
connectAttr "armHand:middle_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[101]";
connectAttr "armHand:middle_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[102]";
connectAttr "decomposeMatrix16.otx" "armHandRN.phl[103]";
connectAttr "decomposeMatrix16.oty" "armHandRN.phl[104]";
connectAttr "decomposeMatrix16.otz" "armHandRN.phl[105]";
connectAttr "armHandRN.phl[106]" "armHand:ring_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[107]" "multiplyDivide31.i1";
connectAttr "armHandRN.phl[108]" "armHand:ring_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "multiplyDivide30.ox" "armHandRN.phl[109]";
connectAttr "multiplyDivide30.oy" "armHandRN.phl[110]";
connectAttr "multiplyDivide30.oz" "armHandRN.phl[111]";
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[112]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[113]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[114]"
		;
connectAttr "decomposeMatrix21.otx" "armHandRN.phl[115]";
connectAttr "decomposeMatrix21.oty" "armHandRN.phl[116]";
connectAttr "decomposeMatrix21.otz" "armHandRN.phl[117]";
connectAttr "armHandRN.phl[118]" "armHand:ring_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[119]" "multiplyDivide33.i1";
connectAttr "armHandRN.phl[120]" "armHand:ring_01_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide32.ox" "armHandRN.phl[121]";
connectAttr "multiplyDivide32.oy" "armHandRN.phl[122]";
connectAttr "multiplyDivide32.oz" "armHandRN.phl[123]";
connectAttr "armHand:ring_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[124]";
connectAttr "armHand:ring_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[125]";
connectAttr "armHand:ring_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[126]";
connectAttr "decomposeMatrix22.otx" "armHandRN.phl[127]";
connectAttr "decomposeMatrix22.oty" "armHandRN.phl[128]";
connectAttr "decomposeMatrix22.otz" "armHandRN.phl[129]";
connectAttr "armHandRN.phl[130]" "armHand:ring_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[131]" "multiplyDivide35.i1";
connectAttr "armHandRN.phl[132]" "armHand:ring_02_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide34.ox" "armHandRN.phl[133]";
connectAttr "multiplyDivide34.oy" "armHandRN.phl[134]";
connectAttr "multiplyDivide34.oz" "armHandRN.phl[135]";
connectAttr "armHand:ring_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[136]";
connectAttr "armHand:ring_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[137]";
connectAttr "armHand:ring_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[138]";
connectAttr "decomposeMatrix23.otx" "armHandRN.phl[139]";
connectAttr "decomposeMatrix23.oty" "armHandRN.phl[140]";
connectAttr "decomposeMatrix23.otz" "armHandRN.phl[141]";
connectAttr "multiplyDivide36.ox" "armHandRN.phl[142]";
connectAttr "multiplyDivide36.oy" "armHandRN.phl[143]";
connectAttr "multiplyDivide36.oz" "armHandRN.phl[144]";
connectAttr "armHand:ring_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[145]";
connectAttr "armHand:ring_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[146]";
connectAttr "armHand:ring_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[147]";
connectAttr "decomposeMatrix24.otx" "armHandRN.phl[148]";
connectAttr "decomposeMatrix24.oty" "armHandRN.phl[149]";
connectAttr "decomposeMatrix24.otz" "armHandRN.phl[150]";
connectAttr "armHandRN.phl[151]" "armHand:pinky_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[152]" "multiplyDivide43.i1";
connectAttr "armHandRN.phl[153]" "armHand:pinky_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "multiplyDivide42.ox" "armHandRN.phl[154]";
connectAttr "multiplyDivide42.oy" "armHandRN.phl[155]";
connectAttr "multiplyDivide42.oz" "armHandRN.phl[156]";
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[157]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[158]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[159]"
		;
connectAttr "decomposeMatrix29.otx" "armHandRN.phl[160]";
connectAttr "decomposeMatrix29.oty" "armHandRN.phl[161]";
connectAttr "decomposeMatrix29.otz" "armHandRN.phl[162]";
connectAttr "armHandRN.phl[163]" "armHand:pinky_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[164]" "multiplyDivide45.i1";
connectAttr "armHandRN.phl[165]" "armHand:pinky_01_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide44.ox" "armHandRN.phl[166]";
connectAttr "multiplyDivide44.oy" "armHandRN.phl[167]";
connectAttr "multiplyDivide44.oz" "armHandRN.phl[168]";
connectAttr "armHand:pinky_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[169]";
connectAttr "armHand:pinky_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[170]";
connectAttr "armHand:pinky_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[171]";
connectAttr "decomposeMatrix30.otx" "armHandRN.phl[172]";
connectAttr "decomposeMatrix30.oty" "armHandRN.phl[173]";
connectAttr "decomposeMatrix30.otz" "armHandRN.phl[174]";
connectAttr "armHandRN.phl[175]" "armHand:pinky_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[176]" "multiplyDivide47.i1";
connectAttr "armHandRN.phl[177]" "armHand:pinky_02_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide46.ox" "armHandRN.phl[178]";
connectAttr "multiplyDivide46.oy" "armHandRN.phl[179]";
connectAttr "multiplyDivide46.oz" "armHandRN.phl[180]";
connectAttr "armHand:pinky_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[181]";
connectAttr "armHand:pinky_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[182]";
connectAttr "armHand:pinky_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[183]";
connectAttr "decomposeMatrix31.otx" "armHandRN.phl[184]";
connectAttr "decomposeMatrix31.oty" "armHandRN.phl[185]";
connectAttr "decomposeMatrix31.otz" "armHandRN.phl[186]";
connectAttr "multiplyDivide48.ox" "armHandRN.phl[187]";
connectAttr "multiplyDivide48.oy" "armHandRN.phl[188]";
connectAttr "multiplyDivide48.oz" "armHandRN.phl[189]";
connectAttr "armHand:pinky_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[190]";
connectAttr "armHand:pinky_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[191]";
connectAttr "armHand:pinky_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[192]";
connectAttr "decomposeMatrix32.otx" "armHandRN.phl[193]";
connectAttr "decomposeMatrix32.oty" "armHandRN.phl[194]";
connectAttr "decomposeMatrix32.otz" "armHandRN.phl[195]";
connectAttr "armHandRN.phl[196]" "armHand:thumb_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[197]" "multiplyDivide54.i1";
connectAttr "armHandRN.phl[198]" "armHand:thumb_01_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide53.ox" "armHandRN.phl[199]";
connectAttr "multiplyDivide53.oy" "armHandRN.phl[200]";
connectAttr "multiplyDivide53.oz" "armHandRN.phl[201]";
connectAttr "armHand:thumb_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[202]";
connectAttr "armHand:thumb_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[203]";
connectAttr "armHand:thumb_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[204]";
connectAttr "decomposeMatrix36.otx" "armHandRN.phl[205]";
connectAttr "decomposeMatrix36.oty" "armHandRN.phl[206]";
connectAttr "decomposeMatrix36.otz" "armHandRN.phl[207]";
connectAttr "armHandRN.phl[208]" "armHand:thumb_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[209]" "multiplyDivide56.i1";
connectAttr "armHandRN.phl[210]" "armHand:thumb_02_l_composeScaleMatrix_cm.is";
connectAttr "multiplyDivide55.ox" "armHandRN.phl[211]";
connectAttr "multiplyDivide55.oy" "armHandRN.phl[212]";
connectAttr "multiplyDivide55.oz" "armHandRN.phl[213]";
connectAttr "armHand:thumb_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[214]";
connectAttr "armHand:thumb_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[215]";
connectAttr "armHand:thumb_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[216]";
connectAttr "decomposeMatrix37.otx" "armHandRN.phl[217]";
connectAttr "decomposeMatrix37.oty" "armHandRN.phl[218]";
connectAttr "decomposeMatrix37.otz" "armHandRN.phl[219]";
connectAttr "multiplyDivide57.ox" "armHandRN.phl[220]";
connectAttr "multiplyDivide57.oy" "armHandRN.phl[221]";
connectAttr "multiplyDivide57.oz" "armHandRN.phl[222]";
connectAttr "armHand:thumb_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[223]";
connectAttr "armHand:thumb_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[224]";
connectAttr "armHand:thumb_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[225]";
connectAttr "decomposeMatrix38.otx" "armHandRN.phl[226]";
connectAttr "decomposeMatrix38.oty" "armHandRN.phl[227]";
connectAttr "decomposeMatrix38.otz" "armHandRN.phl[228]";
connectAttr "multiplyDivide1.ox" "armHand:index_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide1.oy" "armHand:index_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide1.oz" "armHand:index_metacarpal_l_sdk.sz";
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_constrainR_dm.orx" "armHand:index_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_constrainR_dm.ory" "armHand:index_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_constrainR_dm.orz" "armHand:index_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix1.otx" "armHand:index_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix1.oty" "armHand:index_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix1.otz" "armHand:index_metacarpal_l_sdk.tz";
connectAttr "armHand:index_metacarpal_l_sdk.s" "armHand:index_01_l_sdk.is";
connectAttr "multiplyDivide2.ox" "armHand:index_01_l_sdk.sx";
connectAttr "multiplyDivide2.oy" "armHand:index_01_l_sdk.sy";
connectAttr "multiplyDivide2.oz" "armHand:index_01_l_sdk.sz";
connectAttr "armHand:index_01_l_sdk_ctrl_constrainR_dm.orx" "armHand:index_01_l_sdk.rx"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_constrainR_dm.ory" "armHand:index_01_l_sdk.ry"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_constrainR_dm.orz" "armHand:index_01_l_sdk.rz"
		;
connectAttr "decomposeMatrix2.otx" "armHand:index_01_l_sdk.tx";
connectAttr "decomposeMatrix2.oty" "armHand:index_01_l_sdk.ty";
connectAttr "decomposeMatrix2.otz" "armHand:index_01_l_sdk.tz";
connectAttr "armHand:index_01_l_sdk.s" "armHand:index_02_l_sdk.is";
connectAttr "multiplyDivide3.ox" "armHand:index_02_l_sdk.sx";
connectAttr "multiplyDivide3.oy" "armHand:index_02_l_sdk.sy";
connectAttr "multiplyDivide3.oz" "armHand:index_02_l_sdk.sz";
connectAttr "armHand:index_02_l_sdk_ctrl_constrainR_dm.orx" "armHand:index_02_l_sdk.rx"
		;
connectAttr "armHand:index_02_l_sdk_ctrl_constrainR_dm.ory" "armHand:index_02_l_sdk.ry"
		;
connectAttr "armHand:index_02_l_sdk_ctrl_constrainR_dm.orz" "armHand:index_02_l_sdk.rz"
		;
connectAttr "decomposeMatrix3.otx" "armHand:index_02_l_sdk.tx";
connectAttr "decomposeMatrix3.oty" "armHand:index_02_l_sdk.ty";
connectAttr "decomposeMatrix3.otz" "armHand:index_02_l_sdk.tz";
connectAttr "armHand:index_02_l_sdk.s" "armHand:index_03_l_sdk.is";
connectAttr "multiplyDivide4.ox" "armHand:index_03_l_sdk.sx";
connectAttr "multiplyDivide4.oy" "armHand:index_03_l_sdk.sy";
connectAttr "multiplyDivide4.oz" "armHand:index_03_l_sdk.sz";
connectAttr "armHand:index_03_l_sdk_ctrl_constrainR_dm.orx" "armHand:index_03_l_sdk.rx"
		;
connectAttr "armHand:index_03_l_sdk_ctrl_constrainR_dm.ory" "armHand:index_03_l_sdk.ry"
		;
connectAttr "armHand:index_03_l_sdk_ctrl_constrainR_dm.orz" "armHand:index_03_l_sdk.rz"
		;
connectAttr "decomposeMatrix4.otx" "armHand:index_03_l_sdk.tx";
connectAttr "decomposeMatrix4.oty" "armHand:index_03_l_sdk.ty";
connectAttr "decomposeMatrix4.otz" "armHand:index_03_l_sdk.tz";
connectAttr "armHand:index_02_l_sdk.s" "armHand:index_03_l_sdk_ctrl_offset.is";
connectAttr "armHand:index_03_l_sdk_ctrl_offset.s" "armHand:index_03_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:index_03_l_sdk_ctrl_matrixSum.o" "armHand:index_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:index_01_l_sdk.s" "armHand:index_02_l_sdk_ctrl_offset.is";
connectAttr "armHand:index_02_l_sdk_ctrl_offset.s" "armHand:index_02_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:index_02_l_sdk_ctrl_matrixSum.o" "armHand:index_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:index_metacarpal_l_sdk.s" "armHand:index_01_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_offset.s" "armHand:index_01_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_matrixSum.o" "armHand:index_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:index_metacarpal_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_offset.s" "armHand:index_metacarpal_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_matrixSum.o" "armHand:index_metacarpal_l_sdk_ctrl.matrixSum"
		;
connectAttr "multiplyDivide13.ox" "armHand:middle_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide13.oy" "armHand:middle_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide13.oz" "armHand:middle_metacarpal_l_sdk.sz";
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_dm.orx" "armHand:middle_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_dm.ory" "armHand:middle_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_dm.orz" "armHand:middle_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix9.otx" "armHand:middle_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix9.oty" "armHand:middle_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix9.otz" "armHand:middle_metacarpal_l_sdk.tz";
connectAttr "armHand:middle_metacarpal_l_sdk.s" "armHand:middle_01_l_sdk.is";
connectAttr "multiplyDivide14.ox" "armHand:middle_01_l_sdk.sx";
connectAttr "multiplyDivide14.oy" "armHand:middle_01_l_sdk.sy";
connectAttr "multiplyDivide14.oz" "armHand:middle_01_l_sdk.sz";
connectAttr "armHand:middle_01_l_sdk_ctrl_constrainR_dm.orx" "armHand:middle_01_l_sdk.rx"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_constrainR_dm.ory" "armHand:middle_01_l_sdk.ry"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_constrainR_dm.orz" "armHand:middle_01_l_sdk.rz"
		;
connectAttr "decomposeMatrix10.otx" "armHand:middle_01_l_sdk.tx";
connectAttr "decomposeMatrix10.oty" "armHand:middle_01_l_sdk.ty";
connectAttr "decomposeMatrix10.otz" "armHand:middle_01_l_sdk.tz";
connectAttr "armHand:middle_01_l_sdk.s" "armHand:middle_02_l_sdk.is";
connectAttr "multiplyDivide15.ox" "armHand:middle_02_l_sdk.sx";
connectAttr "multiplyDivide15.oy" "armHand:middle_02_l_sdk.sy";
connectAttr "multiplyDivide15.oz" "armHand:middle_02_l_sdk.sz";
connectAttr "armHand:middle_02_l_sdk_ctrl_constrainR_dm.orx" "armHand:middle_02_l_sdk.rx"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_constrainR_dm.ory" "armHand:middle_02_l_sdk.ry"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_constrainR_dm.orz" "armHand:middle_02_l_sdk.rz"
		;
connectAttr "decomposeMatrix11.otx" "armHand:middle_02_l_sdk.tx";
connectAttr "decomposeMatrix11.oty" "armHand:middle_02_l_sdk.ty";
connectAttr "decomposeMatrix11.otz" "armHand:middle_02_l_sdk.tz";
connectAttr "armHand:middle_02_l_sdk.s" "armHand:middle_03_l_sdk.is";
connectAttr "multiplyDivide16.ox" "armHand:middle_03_l_sdk.sx";
connectAttr "multiplyDivide16.oy" "armHand:middle_03_l_sdk.sy";
connectAttr "multiplyDivide16.oz" "armHand:middle_03_l_sdk.sz";
connectAttr "armHand:middle_03_l_sdk_ctrl_constrainR_dm.orx" "armHand:middle_03_l_sdk.rx"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_constrainR_dm.ory" "armHand:middle_03_l_sdk.ry"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_constrainR_dm.orz" "armHand:middle_03_l_sdk.rz"
		;
connectAttr "decomposeMatrix12.otx" "armHand:middle_03_l_sdk.tx";
connectAttr "decomposeMatrix12.oty" "armHand:middle_03_l_sdk.ty";
connectAttr "decomposeMatrix12.otz" "armHand:middle_03_l_sdk.tz";
connectAttr "armHand:middle_02_l_sdk.s" "armHand:middle_03_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_offset.s" "armHand:middle_03_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_matrixSum.o" "armHand:middle_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:middle_01_l_sdk.s" "armHand:middle_02_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_offset.s" "armHand:middle_02_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_matrixSum.o" "armHand:middle_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.s" "armHand:middle_01_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_offset.s" "armHand:middle_01_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_matrixSum.o" "armHand:middle_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:middle_metacarpal_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_offset.s" "armHand:middle_metacarpal_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_matrixSum.o" "armHand:middle_metacarpal_l_sdk_ctrl.matrixSum"
		;
connectAttr "multiplyDivide25.ox" "armHand:ring_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide25.oy" "armHand:ring_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide25.oz" "armHand:ring_metacarpal_l_sdk.sz";
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_dm.orx" "armHand:ring_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_dm.ory" "armHand:ring_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_dm.orz" "armHand:ring_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix17.otx" "armHand:ring_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix17.oty" "armHand:ring_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix17.otz" "armHand:ring_metacarpal_l_sdk.tz";
connectAttr "armHand:ring_metacarpal_l_sdk.s" "armHand:ring_01_l_sdk.is";
connectAttr "multiplyDivide26.ox" "armHand:ring_01_l_sdk.sx";
connectAttr "multiplyDivide26.oy" "armHand:ring_01_l_sdk.sy";
connectAttr "multiplyDivide26.oz" "armHand:ring_01_l_sdk.sz";
connectAttr "armHand:ring_01_l_sdk_ctrl_constrainR_dm.orx" "armHand:ring_01_l_sdk.rx"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_constrainR_dm.ory" "armHand:ring_01_l_sdk.ry"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_constrainR_dm.orz" "armHand:ring_01_l_sdk.rz"
		;
connectAttr "decomposeMatrix18.otx" "armHand:ring_01_l_sdk.tx";
connectAttr "decomposeMatrix18.oty" "armHand:ring_01_l_sdk.ty";
connectAttr "decomposeMatrix18.otz" "armHand:ring_01_l_sdk.tz";
connectAttr "armHand:ring_01_l_sdk.s" "armHand:ring_02_l_sdk.is";
connectAttr "multiplyDivide27.ox" "armHand:ring_02_l_sdk.sx";
connectAttr "multiplyDivide27.oy" "armHand:ring_02_l_sdk.sy";
connectAttr "multiplyDivide27.oz" "armHand:ring_02_l_sdk.sz";
connectAttr "armHand:ring_02_l_sdk_ctrl_constrainR_dm.orx" "armHand:ring_02_l_sdk.rx"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl_constrainR_dm.ory" "armHand:ring_02_l_sdk.ry"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl_constrainR_dm.orz" "armHand:ring_02_l_sdk.rz"
		;
connectAttr "decomposeMatrix19.otx" "armHand:ring_02_l_sdk.tx";
connectAttr "decomposeMatrix19.oty" "armHand:ring_02_l_sdk.ty";
connectAttr "decomposeMatrix19.otz" "armHand:ring_02_l_sdk.tz";
connectAttr "armHand:ring_02_l_sdk.s" "armHand:ring_03_l_sdk.is";
connectAttr "multiplyDivide28.ox" "armHand:ring_03_l_sdk.sx";
connectAttr "multiplyDivide28.oy" "armHand:ring_03_l_sdk.sy";
connectAttr "multiplyDivide28.oz" "armHand:ring_03_l_sdk.sz";
connectAttr "armHand:ring_03_l_sdk_ctrl_constrainR_dm.orx" "armHand:ring_03_l_sdk.rx"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl_constrainR_dm.ory" "armHand:ring_03_l_sdk.ry"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl_constrainR_dm.orz" "armHand:ring_03_l_sdk.rz"
		;
connectAttr "decomposeMatrix20.otx" "armHand:ring_03_l_sdk.tx";
connectAttr "decomposeMatrix20.oty" "armHand:ring_03_l_sdk.ty";
connectAttr "decomposeMatrix20.otz" "armHand:ring_03_l_sdk.tz";
connectAttr "armHand:ring_02_l_sdk.s" "armHand:ring_03_l_sdk_ctrl_offset.is";
connectAttr "armHand:ring_03_l_sdk_ctrl_offset.s" "armHand:ring_03_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl_matrixSum.o" "armHand:ring_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:ring_01_l_sdk.s" "armHand:ring_02_l_sdk_ctrl_offset.is";
connectAttr "armHand:ring_02_l_sdk_ctrl_offset.s" "armHand:ring_02_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl_matrixSum.o" "armHand:ring_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.s" "armHand:ring_01_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_offset.s" "armHand:ring_01_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_matrixSum.o" "armHand:ring_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:ring_metacarpal_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_offset.s" "armHand:ring_metacarpal_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_matrixSum.o" "armHand:ring_metacarpal_l_sdk_ctrl.matrixSum"
		;
connectAttr "multiplyDivide37.ox" "armHand:pinky_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide37.oy" "armHand:pinky_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide37.oz" "armHand:pinky_metacarpal_l_sdk.sz";
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_dm.orx" "armHand:pinky_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_dm.ory" "armHand:pinky_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_dm.orz" "armHand:pinky_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix25.otx" "armHand:pinky_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix25.oty" "armHand:pinky_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix25.otz" "armHand:pinky_metacarpal_l_sdk.tz";
connectAttr "armHand:pinky_metacarpal_l_sdk.s" "armHand:pinky_01_l_sdk.is";
connectAttr "multiplyDivide38.ox" "armHand:pinky_01_l_sdk.sx";
connectAttr "multiplyDivide38.oy" "armHand:pinky_01_l_sdk.sy";
connectAttr "multiplyDivide38.oz" "armHand:pinky_01_l_sdk.sz";
connectAttr "armHand:pinky_01_l_sdk_ctrl_constrainR_dm.orx" "armHand:pinky_01_l_sdk.rx"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_constrainR_dm.ory" "armHand:pinky_01_l_sdk.ry"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_constrainR_dm.orz" "armHand:pinky_01_l_sdk.rz"
		;
connectAttr "decomposeMatrix26.otx" "armHand:pinky_01_l_sdk.tx";
connectAttr "decomposeMatrix26.oty" "armHand:pinky_01_l_sdk.ty";
connectAttr "decomposeMatrix26.otz" "armHand:pinky_01_l_sdk.tz";
connectAttr "armHand:pinky_01_l_sdk.s" "armHand:pinky_02_l_sdk.is";
connectAttr "multiplyDivide39.ox" "armHand:pinky_02_l_sdk.sx";
connectAttr "multiplyDivide39.oy" "armHand:pinky_02_l_sdk.sy";
connectAttr "multiplyDivide39.oz" "armHand:pinky_02_l_sdk.sz";
connectAttr "armHand:pinky_02_l_sdk_ctrl_constrainR_dm.orx" "armHand:pinky_02_l_sdk.rx"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl_constrainR_dm.ory" "armHand:pinky_02_l_sdk.ry"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl_constrainR_dm.orz" "armHand:pinky_02_l_sdk.rz"
		;
connectAttr "decomposeMatrix27.otx" "armHand:pinky_02_l_sdk.tx";
connectAttr "decomposeMatrix27.oty" "armHand:pinky_02_l_sdk.ty";
connectAttr "decomposeMatrix27.otz" "armHand:pinky_02_l_sdk.tz";
connectAttr "armHand:pinky_02_l_sdk.s" "armHand:pinky_03_l_sdk.is";
connectAttr "multiplyDivide40.ox" "armHand:pinky_03_l_sdk.sx";
connectAttr "multiplyDivide40.oy" "armHand:pinky_03_l_sdk.sy";
connectAttr "multiplyDivide40.oz" "armHand:pinky_03_l_sdk.sz";
connectAttr "armHand:pinky_03_l_sdk_ctrl_constrainR_dm.orx" "armHand:pinky_03_l_sdk.rx"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl_constrainR_dm.ory" "armHand:pinky_03_l_sdk.ry"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl_constrainR_dm.orz" "armHand:pinky_03_l_sdk.rz"
		;
connectAttr "decomposeMatrix28.otx" "armHand:pinky_03_l_sdk.tx";
connectAttr "decomposeMatrix28.oty" "armHand:pinky_03_l_sdk.ty";
connectAttr "decomposeMatrix28.otz" "armHand:pinky_03_l_sdk.tz";
connectAttr "armHand:pinky_02_l_sdk.s" "armHand:pinky_03_l_sdk_ctrl_offset.is";
connectAttr "armHand:pinky_03_l_sdk_ctrl_offset.s" "armHand:pinky_03_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl_matrixSum.o" "armHand:pinky_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_01_l_sdk.s" "armHand:pinky_02_l_sdk_ctrl_offset.is";
connectAttr "armHand:pinky_02_l_sdk_ctrl_offset.s" "armHand:pinky_02_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl_matrixSum.o" "armHand:pinky_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.s" "armHand:pinky_01_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_offset.s" "armHand:pinky_01_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_matrixSum.o" "armHand:pinky_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:pinky_metacarpal_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_offset.s" "armHand:pinky_metacarpal_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_matrixSum.o" "armHand:pinky_metacarpal_l_sdk_ctrl.matrixSum"
		;
connectAttr "multiplyDivide49.ox" "armHand:thumb_01_l_sdk.sx";
connectAttr "multiplyDivide49.oy" "armHand:thumb_01_l_sdk.sy";
connectAttr "multiplyDivide49.oz" "armHand:thumb_01_l_sdk.sz";
connectAttr "armHand:thumb_01_l_sdk_ctrl_constrainR_dm.orx" "armHand:thumb_01_l_sdk.rx"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_constrainR_dm.ory" "armHand:thumb_01_l_sdk.ry"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_constrainR_dm.orz" "armHand:thumb_01_l_sdk.rz"
		;
connectAttr "decomposeMatrix33.otx" "armHand:thumb_01_l_sdk.tx";
connectAttr "decomposeMatrix33.oty" "armHand:thumb_01_l_sdk.ty";
connectAttr "decomposeMatrix33.otz" "armHand:thumb_01_l_sdk.tz";
connectAttr "armHand:thumb_01_l_sdk.s" "armHand:thumb_02_l_sdk.is";
connectAttr "multiplyDivide50.ox" "armHand:thumb_02_l_sdk.sx";
connectAttr "multiplyDivide50.oy" "armHand:thumb_02_l_sdk.sy";
connectAttr "multiplyDivide50.oz" "armHand:thumb_02_l_sdk.sz";
connectAttr "armHand:thumb_02_l_sdk_ctrl_constrainR_dm.orx" "armHand:thumb_02_l_sdk.rx"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl_constrainR_dm.ory" "armHand:thumb_02_l_sdk.ry"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl_constrainR_dm.orz" "armHand:thumb_02_l_sdk.rz"
		;
connectAttr "decomposeMatrix34.otx" "armHand:thumb_02_l_sdk.tx";
connectAttr "decomposeMatrix34.oty" "armHand:thumb_02_l_sdk.ty";
connectAttr "decomposeMatrix34.otz" "armHand:thumb_02_l_sdk.tz";
connectAttr "armHand:thumb_02_l_sdk.s" "armHand:thumb_03_l_sdk.is";
connectAttr "multiplyDivide51.ox" "armHand:thumb_03_l_sdk.sx";
connectAttr "multiplyDivide51.oy" "armHand:thumb_03_l_sdk.sy";
connectAttr "multiplyDivide51.oz" "armHand:thumb_03_l_sdk.sz";
connectAttr "armHand:thumb_03_l_sdk_ctrl_constrainR_dm.orx" "armHand:thumb_03_l_sdk.rx"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl_constrainR_dm.ory" "armHand:thumb_03_l_sdk.ry"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl_constrainR_dm.orz" "armHand:thumb_03_l_sdk.rz"
		;
connectAttr "decomposeMatrix35.otx" "armHand:thumb_03_l_sdk.tx";
connectAttr "decomposeMatrix35.oty" "armHand:thumb_03_l_sdk.ty";
connectAttr "decomposeMatrix35.otz" "armHand:thumb_03_l_sdk.tz";
connectAttr "armHand:thumb_02_l_sdk.s" "armHand:thumb_03_l_sdk_ctrl_offset.is";
connectAttr "armHand:thumb_03_l_sdk_ctrl_offset.s" "armHand:thumb_03_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl_matrixSum.o" "armHand:thumb_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_01_l_sdk.s" "armHand:thumb_02_l_sdk_ctrl_offset.is";
connectAttr "armHand:thumb_02_l_sdk_ctrl_offset.s" "armHand:thumb_02_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl_matrixSum.o" "armHand:thumb_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:thumb_01_l_sdk_ctrl_offset.is"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_offset.s" "armHand:thumb_01_l_sdk_ctrl_dst.is"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_matrixSum.o" "armHand:thumb_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_01_l_sdk.tx" "armHand:thumb_01_l_ctrl_offset.tx";
connectAttr "armHand:thumb_01_l_sdk.ty" "armHand:thumb_01_l_ctrl_offset.ty";
connectAttr "armHand:thumb_01_l_sdk.tz" "armHand:thumb_01_l_ctrl_offset.tz";
connectAttr "armHand:thumb_01_l_sdk.rx" "armHand:thumb_01_l_ctrl_offset.rx";
connectAttr "armHand:thumb_01_l_sdk.ry" "armHand:thumb_01_l_ctrl_offset.ry";
connectAttr "armHand:thumb_01_l_sdk.rz" "armHand:thumb_01_l_ctrl_offset.rz";
connectAttr "armHand:thumb_01_l_ctrl_offset.s" "armHand:thumb_01_l_ctrl_dst.is";
connectAttr "armHand:thumb_01_l_ctrl_matrixSum.o" "armHand:thumb_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.tx" "armHand:pinky_metacarpal_l_ctrl_offset.tx"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.ty" "armHand:pinky_metacarpal_l_ctrl_offset.ty"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.tz" "armHand:pinky_metacarpal_l_ctrl_offset.tz"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.rx" "armHand:pinky_metacarpal_l_ctrl_offset.rx"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.ry" "armHand:pinky_metacarpal_l_ctrl_offset.ry"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.rz" "armHand:pinky_metacarpal_l_ctrl_offset.rz"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_offset.s" "armHand:pinky_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_matrixSum.o" "armHand:pinky_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.tx" "armHand:ring_metacarpal_l_ctrl_offset.tx"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.ty" "armHand:ring_metacarpal_l_ctrl_offset.ty"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.tz" "armHand:ring_metacarpal_l_ctrl_offset.tz"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.rx" "armHand:ring_metacarpal_l_ctrl_offset.rx"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.ry" "armHand:ring_metacarpal_l_ctrl_offset.ry"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.rz" "armHand:ring_metacarpal_l_ctrl_offset.rz"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_offset.s" "armHand:ring_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_matrixSum.o" "armHand:ring_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.tx" "armHand:middle_metacarpal_l_ctrl_offset.tx"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.ty" "armHand:middle_metacarpal_l_ctrl_offset.ty"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.tz" "armHand:middle_metacarpal_l_ctrl_offset.tz"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.rx" "armHand:middle_metacarpal_l_ctrl_offset.rx"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.ry" "armHand:middle_metacarpal_l_ctrl_offset.ry"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.rz" "armHand:middle_metacarpal_l_ctrl_offset.rz"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_offset.s" "armHand:middle_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_matrixSum.o" "armHand:middle_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_metacarpal_l_sdk.tx" "armHand:index_metacarpal_l_ctrl_offset.tx"
		;
connectAttr "armHand:index_metacarpal_l_sdk.ty" "armHand:index_metacarpal_l_ctrl_offset.ty"
		;
connectAttr "armHand:index_metacarpal_l_sdk.tz" "armHand:index_metacarpal_l_ctrl_offset.tz"
		;
connectAttr "armHand:index_metacarpal_l_sdk.rx" "armHand:index_metacarpal_l_ctrl_offset.rx"
		;
connectAttr "armHand:index_metacarpal_l_sdk.ry" "armHand:index_metacarpal_l_ctrl_offset.ry"
		;
connectAttr "armHand:index_metacarpal_l_sdk.rz" "armHand:index_metacarpal_l_ctrl_offset.rz"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_offset.s" "armHand:index_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_matrixSum.o" "armHand:index_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_02_l_sdk.tx" "armHand:thumb_02_l_ctrl_offset.tx";
connectAttr "armHand:thumb_02_l_sdk.ty" "armHand:thumb_02_l_ctrl_offset.ty";
connectAttr "armHand:thumb_02_l_sdk.tz" "armHand:thumb_02_l_ctrl_offset.tz";
connectAttr "armHand:thumb_02_l_sdk.rx" "armHand:thumb_02_l_ctrl_offset.rx";
connectAttr "armHand:thumb_02_l_sdk.ry" "armHand:thumb_02_l_ctrl_offset.ry";
connectAttr "armHand:thumb_02_l_sdk.rz" "armHand:thumb_02_l_ctrl_offset.rz";
connectAttr "armHand:thumb_02_l_ctrl_offset.s" "armHand:thumb_02_l_ctrl_dst.is";
connectAttr "armHand:thumb_02_l_ctrl_matrixSum.o" "armHand:thumb_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_03_l_sdk.tx" "armHand:thumb_03_l_ctrl_offset.tx";
connectAttr "armHand:thumb_03_l_sdk.ty" "armHand:thumb_03_l_ctrl_offset.ty";
connectAttr "armHand:thumb_03_l_sdk.tz" "armHand:thumb_03_l_ctrl_offset.tz";
connectAttr "armHand:thumb_03_l_sdk.rx" "armHand:thumb_03_l_ctrl_offset.rx";
connectAttr "armHand:thumb_03_l_sdk.ry" "armHand:thumb_03_l_ctrl_offset.ry";
connectAttr "armHand:thumb_03_l_sdk.rz" "armHand:thumb_03_l_ctrl_offset.rz";
connectAttr "armHand:thumb_03_l_ctrl_offset.s" "armHand:thumb_03_l_ctrl_dst.is";
connectAttr "armHand:thumb_03_l_ctrl_matrixSum.o" "armHand:thumb_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_01_l_sdk.tx" "armHand:pinky_01_l_ctrl_offset.tx";
connectAttr "armHand:pinky_01_l_sdk.ty" "armHand:pinky_01_l_ctrl_offset.ty";
connectAttr "armHand:pinky_01_l_sdk.tz" "armHand:pinky_01_l_ctrl_offset.tz";
connectAttr "armHand:pinky_01_l_sdk.rx" "armHand:pinky_01_l_ctrl_offset.rx";
connectAttr "armHand:pinky_01_l_sdk.ry" "armHand:pinky_01_l_ctrl_offset.ry";
connectAttr "armHand:pinky_01_l_sdk.rz" "armHand:pinky_01_l_ctrl_offset.rz";
connectAttr "armHand:pinky_01_l_ctrl_offset.s" "armHand:pinky_01_l_ctrl_dst.is";
connectAttr "armHand:pinky_01_l_ctrl_matrixSum.o" "armHand:pinky_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_02_l_sdk.tx" "armHand:pinky_02_l_ctrl_offset.tx";
connectAttr "armHand:pinky_02_l_sdk.ty" "armHand:pinky_02_l_ctrl_offset.ty";
connectAttr "armHand:pinky_02_l_sdk.tz" "armHand:pinky_02_l_ctrl_offset.tz";
connectAttr "armHand:pinky_02_l_sdk.rx" "armHand:pinky_02_l_ctrl_offset.rx";
connectAttr "armHand:pinky_02_l_sdk.ry" "armHand:pinky_02_l_ctrl_offset.ry";
connectAttr "armHand:pinky_02_l_sdk.rz" "armHand:pinky_02_l_ctrl_offset.rz";
connectAttr "armHand:pinky_02_l_ctrl_offset.s" "armHand:pinky_02_l_ctrl_dst.is";
connectAttr "armHand:pinky_02_l_ctrl_matrixSum.o" "armHand:pinky_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_03_l_sdk.tx" "armHand:pinky_03_l_ctrl_offset.tx";
connectAttr "armHand:pinky_03_l_sdk.ty" "armHand:pinky_03_l_ctrl_offset.ty";
connectAttr "armHand:pinky_03_l_sdk.tz" "armHand:pinky_03_l_ctrl_offset.tz";
connectAttr "armHand:pinky_03_l_sdk.rx" "armHand:pinky_03_l_ctrl_offset.rx";
connectAttr "armHand:pinky_03_l_sdk.ry" "armHand:pinky_03_l_ctrl_offset.ry";
connectAttr "armHand:pinky_03_l_sdk.rz" "armHand:pinky_03_l_ctrl_offset.rz";
connectAttr "armHand:pinky_03_l_ctrl_offset.s" "armHand:pinky_03_l_ctrl_dst.is";
connectAttr "armHand:pinky_03_l_ctrl_matrixSum.o" "armHand:pinky_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_01_l_sdk.tx" "armHand:ring_01_l_ctrl_offset.tx";
connectAttr "armHand:ring_01_l_sdk.ty" "armHand:ring_01_l_ctrl_offset.ty";
connectAttr "armHand:ring_01_l_sdk.tz" "armHand:ring_01_l_ctrl_offset.tz";
connectAttr "armHand:ring_01_l_sdk.rx" "armHand:ring_01_l_ctrl_offset.rx";
connectAttr "armHand:ring_01_l_sdk.ry" "armHand:ring_01_l_ctrl_offset.ry";
connectAttr "armHand:ring_01_l_sdk.rz" "armHand:ring_01_l_ctrl_offset.rz";
connectAttr "armHand:ring_01_l_ctrl_offset.s" "armHand:ring_01_l_ctrl_dst.is";
connectAttr "armHand:ring_01_l_ctrl_matrixSum.o" "armHand:ring_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_02_l_sdk.tx" "armHand:ring_02_l_ctrl_offset.tx";
connectAttr "armHand:ring_02_l_sdk.ty" "armHand:ring_02_l_ctrl_offset.ty";
connectAttr "armHand:ring_02_l_sdk.tz" "armHand:ring_02_l_ctrl_offset.tz";
connectAttr "armHand:ring_02_l_sdk.rx" "armHand:ring_02_l_ctrl_offset.rx";
connectAttr "armHand:ring_02_l_sdk.ry" "armHand:ring_02_l_ctrl_offset.ry";
connectAttr "armHand:ring_02_l_sdk.rz" "armHand:ring_02_l_ctrl_offset.rz";
connectAttr "armHand:ring_02_l_ctrl_offset.s" "armHand:ring_02_l_ctrl_dst.is";
connectAttr "armHand:ring_02_l_ctrl_matrixSum.o" "armHand:ring_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_03_l_sdk.tx" "armHand:ring_03_l_ctrl_offset.tx";
connectAttr "armHand:ring_03_l_sdk.ty" "armHand:ring_03_l_ctrl_offset.ty";
connectAttr "armHand:ring_03_l_sdk.tz" "armHand:ring_03_l_ctrl_offset.tz";
connectAttr "armHand:ring_03_l_sdk.rx" "armHand:ring_03_l_ctrl_offset.rx";
connectAttr "armHand:ring_03_l_sdk.ry" "armHand:ring_03_l_ctrl_offset.ry";
connectAttr "armHand:ring_03_l_sdk.rz" "armHand:ring_03_l_ctrl_offset.rz";
connectAttr "armHand:ring_03_l_ctrl_offset.s" "armHand:ring_03_l_ctrl_dst.is";
connectAttr "armHand:ring_03_l_ctrl_matrixSum.o" "armHand:ring_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_01_l_sdk.tx" "armHand:middle_01_l_ctrl_offset.tx";
connectAttr "armHand:middle_01_l_sdk.ty" "armHand:middle_01_l_ctrl_offset.ty";
connectAttr "armHand:middle_01_l_sdk.tz" "armHand:middle_01_l_ctrl_offset.tz";
connectAttr "armHand:middle_01_l_sdk.rx" "armHand:middle_01_l_ctrl_offset.rx";
connectAttr "armHand:middle_01_l_sdk.ry" "armHand:middle_01_l_ctrl_offset.ry";
connectAttr "armHand:middle_01_l_sdk.rz" "armHand:middle_01_l_ctrl_offset.rz";
connectAttr "armHand:middle_01_l_ctrl_offset.s" "armHand:middle_01_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_01_l_ctrl_matrixSum.o" "armHand:middle_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_02_l_sdk.tx" "armHand:middle_02_l_ctrl_offset.tx";
connectAttr "armHand:middle_02_l_sdk.ty" "armHand:middle_02_l_ctrl_offset.ty";
connectAttr "armHand:middle_02_l_sdk.tz" "armHand:middle_02_l_ctrl_offset.tz";
connectAttr "armHand:middle_02_l_sdk.rx" "armHand:middle_02_l_ctrl_offset.rx";
connectAttr "armHand:middle_02_l_sdk.ry" "armHand:middle_02_l_ctrl_offset.ry";
connectAttr "armHand:middle_02_l_sdk.rz" "armHand:middle_02_l_ctrl_offset.rz";
connectAttr "armHand:middle_02_l_ctrl_offset.s" "armHand:middle_02_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_02_l_ctrl_matrixSum.o" "armHand:middle_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_03_l_sdk.tx" "armHand:middle_03_l_ctrl_offset.tx";
connectAttr "armHand:middle_03_l_sdk.ty" "armHand:middle_03_l_ctrl_offset.ty";
connectAttr "armHand:middle_03_l_sdk.tz" "armHand:middle_03_l_ctrl_offset.tz";
connectAttr "armHand:middle_03_l_sdk.rx" "armHand:middle_03_l_ctrl_offset.rx";
connectAttr "armHand:middle_03_l_sdk.ry" "armHand:middle_03_l_ctrl_offset.ry";
connectAttr "armHand:middle_03_l_sdk.rz" "armHand:middle_03_l_ctrl_offset.rz";
connectAttr "armHand:middle_03_l_ctrl_offset.s" "armHand:middle_03_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_03_l_ctrl_matrixSum.o" "armHand:middle_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_01_l_sdk.tx" "armHand:index_01_l_ctrl_offset.tx";
connectAttr "armHand:index_01_l_sdk.ty" "armHand:index_01_l_ctrl_offset.ty";
connectAttr "armHand:index_01_l_sdk.tz" "armHand:index_01_l_ctrl_offset.tz";
connectAttr "armHand:index_01_l_sdk.rx" "armHand:index_01_l_ctrl_offset.rx";
connectAttr "armHand:index_01_l_sdk.ry" "armHand:index_01_l_ctrl_offset.ry";
connectAttr "armHand:index_01_l_sdk.rz" "armHand:index_01_l_ctrl_offset.rz";
connectAttr "armHand:index_01_l_ctrl_offset.s" "armHand:index_01_l_ctrl_dst.is";
connectAttr "armHand:index_01_l_ctrl_matrixSum.o" "armHand:index_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_02_l_sdk.tx" "armHand:index_02_l_ctrl_offset.tx";
connectAttr "armHand:index_02_l_sdk.ty" "armHand:index_02_l_ctrl_offset.ty";
connectAttr "armHand:index_02_l_sdk.tz" "armHand:index_02_l_ctrl_offset.tz";
connectAttr "armHand:index_02_l_sdk.rx" "armHand:index_02_l_ctrl_offset.rx";
connectAttr "armHand:index_02_l_sdk.ry" "armHand:index_02_l_ctrl_offset.ry";
connectAttr "armHand:index_02_l_sdk.rz" "armHand:index_02_l_ctrl_offset.rz";
connectAttr "armHand:index_02_l_ctrl_offset.s" "armHand:index_02_l_ctrl_dst.is";
connectAttr "armHand:index_02_l_ctrl_matrixSum.o" "armHand:index_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_03_l_sdk.tx" "armHand:index_03_l_ctrl_offset.tx";
connectAttr "armHand:index_03_l_sdk.ty" "armHand:index_03_l_ctrl_offset.ty";
connectAttr "armHand:index_03_l_sdk.tz" "armHand:index_03_l_ctrl_offset.tz";
connectAttr "armHand:index_03_l_sdk.rx" "armHand:index_03_l_ctrl_offset.rx";
connectAttr "armHand:index_03_l_sdk.ry" "armHand:index_03_l_ctrl_offset.ry";
connectAttr "armHand:index_03_l_sdk.rz" "armHand:index_03_l_ctrl_offset.rz";
connectAttr "armHand:index_03_l_ctrl_offset.s" "armHand:index_03_l_ctrl_dst.is";
connectAttr "armHand:index_03_l_ctrl_matrixSum.o" "armHand:index_03_l_ctrl.matrixSum"
		;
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
connectAttr "armHandRNfosterParent1.msg" "armHandRN.fp";
connectAttr "armHand:index_metacarpal_l_ctrl.m" "armHand:index_metacarpal_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_dst.m" "armHand:index_metacarpal_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_offset.m" "armHand:index_metacarpal_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_01_l_ctrl.m" "armHand:index_01_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_01_l_ctrl_dst.m" "armHand:index_01_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_offset.m" "armHand:index_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_02_l_ctrl.m" "armHand:index_02_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_02_l_ctrl_dst.m" "armHand:index_02_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_offset.m" "armHand:index_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_03_l_ctrl.m" "armHand:index_03_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_03_l_ctrl_dst.m" "armHand:index_03_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_offset.m" "armHand:index_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl.m" "armHand:index_metacarpal_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_dst.m" "armHand:index_metacarpal_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_offset.m" "armHand:index_metacarpal_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_01_l_sdk_ctrl.m" "armHand:index_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_dst.m" "armHand:index_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_offset.m" "armHand:index_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_02_l_sdk_ctrl.m" "armHand:index_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_02_l_sdk_ctrl_dst.m" "armHand:index_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_02_l_sdk_ctrl_offset.m" "armHand:index_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:index_03_l_sdk_ctrl.m" "armHand:index_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:index_03_l_sdk_ctrl_dst.m" "armHand:index_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:index_03_l_sdk_ctrl_offset.m" "armHand:index_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide1.i1";
connectAttr "armHand:index_metacarpal_l_sdk_ctrl.s" "multiplyDivide1.i2";
connectAttr "armHand:index_metacarpal_l_sdk_ctrl.matrixSum" "armHand:index_metacarpal_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm.omat" "armHand:index_metacarpal_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl_constrainR_mm.o" "armHand:index_metacarpal_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_metacarpal_l_sdk_ctrl.matrixSum" "decomposeMatrix1.imat"
		;
connectAttr "armHand:index_metacarpal_l_sdk.s" "armHand:index_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:index_metacarpal_l_sdk.s" "multiplyDivide2.i1";
connectAttr "armHand:index_01_l_sdk_ctrl.s" "multiplyDivide2.i2";
connectAttr "armHand:index_01_l_sdk_ctrl.matrixSum" "armHand:index_01_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:index_01_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_01_l_sdk_ctrl_constrainR_mm.o" "armHand:index_01_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_01_l_sdk_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "armHand:index_01_l_sdk.s" "armHand:index_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:index_01_l_sdk.s" "multiplyDivide3.i1";
connectAttr "armHand:index_02_l_sdk_ctrl.s" "multiplyDivide3.i2";
connectAttr "armHand:index_02_l_sdk_ctrl.matrixSum" "armHand:index_02_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:index_02_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_02_l_sdk_ctrl_constrainR_mm.o" "armHand:index_02_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_02_l_sdk_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "armHand:index_02_l_sdk.s" "armHand:index_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:index_02_l_sdk.s" "multiplyDivide4.i1";
connectAttr "armHand:index_03_l_sdk_ctrl.s" "multiplyDivide4.i2";
connectAttr "armHand:index_03_l_sdk_ctrl.matrixSum" "armHand:index_03_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:index_03_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_03_l_sdk_ctrl_constrainR_mm.o" "armHand:index_03_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_03_l_sdk_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "armHand:index_metacarpal_l_ctrl.s" "multiplyDivide5.i2";
connectAttr "multiplyDivide5.o" "multiplyDivide6.i1";
connectAttr "armHand:index_metacarpal_l_sdk_ctrl.s" "multiplyDivide6.i2";
connectAttr "armHand:index_metacarpal_l_ctrl.matrixSum" "armHand:index_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm.omat" "armHand:index_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_mm.o" "armHand:index_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_metacarpal_l_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "armHand:index_01_l_ctrl.s" "multiplyDivide7.i2";
connectAttr "multiplyDivide7.o" "multiplyDivide8.i1";
connectAttr "armHand:index_01_l_sdk_ctrl.s" "multiplyDivide8.i2";
connectAttr "armHand:index_01_l_ctrl.matrixSum" "armHand:index_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:index_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_constrainR_mm.o" "armHand:index_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_01_l_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "armHand:index_02_l_ctrl.s" "multiplyDivide9.i2";
connectAttr "multiplyDivide9.o" "multiplyDivide10.i1";
connectAttr "armHand:index_02_l_sdk_ctrl.s" "multiplyDivide10.i2";
connectAttr "armHand:index_02_l_ctrl.matrixSum" "armHand:index_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_01_l_composeScaleMatrix_cm.omat" "armHand:index_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_constrainR_mm.o" "armHand:index_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_02_l_ctrl.matrixSum" "decomposeMatrix7.imat";
connectAttr "armHand:index_03_l_ctrl.s" "multiplyDivide11.i2";
connectAttr "multiplyDivide11.o" "multiplyDivide12.i1";
connectAttr "armHand:index_03_l_sdk_ctrl.s" "multiplyDivide12.i2";
connectAttr "armHand:index_03_l_ctrl.matrixSum" "armHand:index_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_02_l_composeScaleMatrix_cm.omat" "armHand:index_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_constrainR_mm.o" "armHand:index_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_03_l_ctrl.matrixSum" "decomposeMatrix8.imat";
connectAttr "armHand:middle_metacarpal_l_ctrl.m" "armHand:middle_metacarpal_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_dst.m" "armHand:middle_metacarpal_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_offset.m" "armHand:middle_metacarpal_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_01_l_ctrl.m" "armHand:middle_01_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_01_l_ctrl_dst.m" "armHand:middle_01_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_offset.m" "armHand:middle_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_02_l_ctrl.m" "armHand:middle_02_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_02_l_ctrl_dst.m" "armHand:middle_02_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_offset.m" "armHand:middle_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_03_l_ctrl.m" "armHand:middle_03_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_03_l_ctrl_dst.m" "armHand:middle_03_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_offset.m" "armHand:middle_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl.m" "armHand:middle_metacarpal_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_dst.m" "armHand:middle_metacarpal_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_offset.m" "armHand:middle_metacarpal_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl.m" "armHand:middle_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_dst.m" "armHand:middle_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_offset.m" "armHand:middle_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl.m" "armHand:middle_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_dst.m" "armHand:middle_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_offset.m" "armHand:middle_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl.m" "armHand:middle_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_dst.m" "armHand:middle_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_offset.m" "armHand:middle_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm1.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide13.i1";
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl.s" "multiplyDivide13.i2";
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl.matrixSum" "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm1.omat" "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_mm.o" "armHand:middle_metacarpal_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl.matrixSum" "decomposeMatrix9.imat"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.s" "armHand:middle_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:middle_metacarpal_l_sdk.s" "multiplyDivide14.i1";
connectAttr "armHand:middle_01_l_sdk_ctrl.s" "multiplyDivide14.i2";
connectAttr "armHand:middle_01_l_sdk_ctrl.matrixSum" "armHand:middle_01_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:middle_01_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl_constrainR_mm.o" "armHand:middle_01_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_01_l_sdk_ctrl.matrixSum" "decomposeMatrix10.imat";
connectAttr "armHand:middle_01_l_sdk.s" "armHand:middle_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:middle_01_l_sdk.s" "multiplyDivide15.i1";
connectAttr "armHand:middle_02_l_sdk_ctrl.s" "multiplyDivide15.i2";
connectAttr "armHand:middle_02_l_sdk_ctrl.matrixSum" "armHand:middle_02_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:middle_02_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl_constrainR_mm.o" "armHand:middle_02_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_02_l_sdk_ctrl.matrixSum" "decomposeMatrix11.imat";
connectAttr "armHand:middle_02_l_sdk.s" "armHand:middle_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:middle_02_l_sdk.s" "multiplyDivide16.i1";
connectAttr "armHand:middle_03_l_sdk_ctrl.s" "multiplyDivide16.i2";
connectAttr "armHand:middle_03_l_sdk_ctrl.matrixSum" "armHand:middle_03_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:middle_03_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl_constrainR_mm.o" "armHand:middle_03_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_03_l_sdk_ctrl.matrixSum" "decomposeMatrix12.imat";
connectAttr "armHand:middle_metacarpal_l_ctrl.s" "multiplyDivide17.i2";
connectAttr "multiplyDivide17.o" "multiplyDivide18.i1";
connectAttr "armHand:middle_metacarpal_l_sdk_ctrl.s" "multiplyDivide18.i2";
connectAttr "armHand:middle_metacarpal_l_ctrl.matrixSum" "armHand:middle_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm1.omat" "armHand:middle_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_mm.o" "armHand:middle_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl.matrixSum" "decomposeMatrix13.imat"
		;
connectAttr "armHand:middle_01_l_ctrl.s" "multiplyDivide19.i2";
connectAttr "multiplyDivide19.o" "multiplyDivide20.i1";
connectAttr "armHand:middle_01_l_sdk_ctrl.s" "multiplyDivide20.i2";
connectAttr "armHand:middle_01_l_ctrl.matrixSum" "armHand:middle_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:middle_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_constrainR_mm.o" "armHand:middle_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_01_l_ctrl.matrixSum" "decomposeMatrix14.imat";
connectAttr "armHand:middle_02_l_ctrl.s" "multiplyDivide21.i2";
connectAttr "multiplyDivide21.o" "multiplyDivide22.i1";
connectAttr "armHand:middle_02_l_sdk_ctrl.s" "multiplyDivide22.i2";
connectAttr "armHand:middle_02_l_ctrl.matrixSum" "armHand:middle_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_01_l_composeScaleMatrix_cm.omat" "armHand:middle_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_constrainR_mm.o" "armHand:middle_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_02_l_ctrl.matrixSum" "decomposeMatrix15.imat";
connectAttr "armHand:middle_03_l_ctrl.s" "multiplyDivide23.i2";
connectAttr "multiplyDivide23.o" "multiplyDivide24.i1";
connectAttr "armHand:middle_03_l_sdk_ctrl.s" "multiplyDivide24.i2";
connectAttr "armHand:middle_03_l_ctrl.matrixSum" "armHand:middle_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_02_l_composeScaleMatrix_cm.omat" "armHand:middle_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_constrainR_mm.o" "armHand:middle_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_03_l_ctrl.matrixSum" "decomposeMatrix16.imat";
connectAttr "armHand:ring_metacarpal_l_ctrl.m" "armHand:ring_metacarpal_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_dst.m" "armHand:ring_metacarpal_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_offset.m" "armHand:ring_metacarpal_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_01_l_ctrl.m" "armHand:ring_01_l_ctrl_matrixSum.i[0]";
connectAttr "armHand:ring_01_l_ctrl_dst.m" "armHand:ring_01_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_offset.m" "armHand:ring_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_02_l_ctrl.m" "armHand:ring_02_l_ctrl_matrixSum.i[0]";
connectAttr "armHand:ring_02_l_ctrl_dst.m" "armHand:ring_02_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_offset.m" "armHand:ring_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_03_l_ctrl.m" "armHand:ring_03_l_ctrl_matrixSum.i[0]";
connectAttr "armHand:ring_03_l_ctrl_dst.m" "armHand:ring_03_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_offset.m" "armHand:ring_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl.m" "armHand:ring_metacarpal_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_dst.m" "armHand:ring_metacarpal_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_offset.m" "armHand:ring_metacarpal_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl.m" "armHand:ring_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_dst.m" "armHand:ring_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_offset.m" "armHand:ring_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl.m" "armHand:ring_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl_dst.m" "armHand:ring_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl_offset.m" "armHand:ring_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl.m" "armHand:ring_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl_dst.m" "armHand:ring_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl_offset.m" "armHand:ring_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm2.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide25.i1";
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl.s" "multiplyDivide25.i2";
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl.matrixSum" "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm2.omat" "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_mm.o" "armHand:ring_metacarpal_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl.matrixSum" "decomposeMatrix17.imat"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.s" "armHand:ring_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:ring_metacarpal_l_sdk.s" "multiplyDivide26.i1";
connectAttr "armHand:ring_01_l_sdk_ctrl.s" "multiplyDivide26.i2";
connectAttr "armHand:ring_01_l_sdk_ctrl.matrixSum" "armHand:ring_01_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:ring_01_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl_constrainR_mm.o" "armHand:ring_01_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_01_l_sdk_ctrl.matrixSum" "decomposeMatrix18.imat";
connectAttr "armHand:ring_01_l_sdk.s" "armHand:ring_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:ring_01_l_sdk.s" "multiplyDivide27.i1";
connectAttr "armHand:ring_02_l_sdk_ctrl.s" "multiplyDivide27.i2";
connectAttr "armHand:ring_02_l_sdk_ctrl.matrixSum" "armHand:ring_02_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:ring_02_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl_constrainR_mm.o" "armHand:ring_02_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_02_l_sdk_ctrl.matrixSum" "decomposeMatrix19.imat";
connectAttr "armHand:ring_02_l_sdk.s" "armHand:ring_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:ring_02_l_sdk.s" "multiplyDivide28.i1";
connectAttr "armHand:ring_03_l_sdk_ctrl.s" "multiplyDivide28.i2";
connectAttr "armHand:ring_03_l_sdk_ctrl.matrixSum" "armHand:ring_03_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:ring_03_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl_constrainR_mm.o" "armHand:ring_03_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_03_l_sdk_ctrl.matrixSum" "decomposeMatrix20.imat";
connectAttr "armHand:ring_metacarpal_l_ctrl.s" "multiplyDivide29.i2";
connectAttr "multiplyDivide29.o" "multiplyDivide30.i1";
connectAttr "armHand:ring_metacarpal_l_sdk_ctrl.s" "multiplyDivide30.i2";
connectAttr "armHand:ring_metacarpal_l_ctrl.matrixSum" "armHand:ring_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm2.omat" "armHand:ring_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_mm.o" "armHand:ring_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl.matrixSum" "decomposeMatrix21.imat";
connectAttr "armHand:ring_01_l_ctrl.s" "multiplyDivide31.i2";
connectAttr "multiplyDivide31.o" "multiplyDivide32.i1";
connectAttr "armHand:ring_01_l_sdk_ctrl.s" "multiplyDivide32.i2";
connectAttr "armHand:ring_01_l_ctrl.matrixSum" "armHand:ring_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:ring_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_constrainR_mm.o" "armHand:ring_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_01_l_ctrl.matrixSum" "decomposeMatrix22.imat";
connectAttr "armHand:ring_02_l_ctrl.s" "multiplyDivide33.i2";
connectAttr "multiplyDivide33.o" "multiplyDivide34.i1";
connectAttr "armHand:ring_02_l_sdk_ctrl.s" "multiplyDivide34.i2";
connectAttr "armHand:ring_02_l_ctrl.matrixSum" "armHand:ring_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_01_l_composeScaleMatrix_cm.omat" "armHand:ring_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_constrainR_mm.o" "armHand:ring_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_02_l_ctrl.matrixSum" "decomposeMatrix23.imat";
connectAttr "armHand:ring_03_l_ctrl.s" "multiplyDivide35.i2";
connectAttr "multiplyDivide35.o" "multiplyDivide36.i1";
connectAttr "armHand:ring_03_l_sdk_ctrl.s" "multiplyDivide36.i2";
connectAttr "armHand:ring_03_l_ctrl.matrixSum" "armHand:ring_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_02_l_composeScaleMatrix_cm.omat" "armHand:ring_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_constrainR_mm.o" "armHand:ring_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_03_l_ctrl.matrixSum" "decomposeMatrix24.imat";
connectAttr "armHand:pinky_metacarpal_l_ctrl.m" "armHand:pinky_metacarpal_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_dst.m" "armHand:pinky_metacarpal_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_offset.m" "armHand:pinky_metacarpal_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_01_l_ctrl.m" "armHand:pinky_01_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst.m" "armHand:pinky_01_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset.m" "armHand:pinky_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_02_l_ctrl.m" "armHand:pinky_02_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst.m" "armHand:pinky_02_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset.m" "armHand:pinky_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_03_l_ctrl.m" "armHand:pinky_03_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst.m" "armHand:pinky_03_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset.m" "armHand:pinky_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl.m" "armHand:pinky_metacarpal_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_dst.m" "armHand:pinky_metacarpal_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_offset.m" "armHand:pinky_metacarpal_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl.m" "armHand:pinky_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_dst.m" "armHand:pinky_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_offset.m" "armHand:pinky_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl.m" "armHand:pinky_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl_dst.m" "armHand:pinky_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl_offset.m" "armHand:pinky_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl.m" "armHand:pinky_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl_dst.m" "armHand:pinky_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl_offset.m" "armHand:pinky_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm3.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide37.i1";
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl.s" "multiplyDivide37.i2";
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl.matrixSum" "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm3.omat" "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_mm.o" "armHand:pinky_metacarpal_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl.matrixSum" "decomposeMatrix25.imat"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.s" "armHand:pinky_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk.s" "multiplyDivide38.i1";
connectAttr "armHand:pinky_01_l_sdk_ctrl.s" "multiplyDivide38.i2";
connectAttr "armHand:pinky_01_l_sdk_ctrl.matrixSum" "armHand:pinky_01_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_01_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl_constrainR_mm.o" "armHand:pinky_01_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_01_l_sdk_ctrl.matrixSum" "decomposeMatrix26.imat";
connectAttr "armHand:pinky_01_l_sdk.s" "armHand:pinky_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:pinky_01_l_sdk.s" "multiplyDivide39.i1";
connectAttr "armHand:pinky_02_l_sdk_ctrl.s" "multiplyDivide39.i2";
connectAttr "armHand:pinky_02_l_sdk_ctrl.matrixSum" "armHand:pinky_02_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_02_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl_constrainR_mm.o" "armHand:pinky_02_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_02_l_sdk_ctrl.matrixSum" "decomposeMatrix27.imat";
connectAttr "armHand:pinky_02_l_sdk.s" "armHand:pinky_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:pinky_02_l_sdk.s" "multiplyDivide40.i1";
connectAttr "armHand:pinky_03_l_sdk_ctrl.s" "multiplyDivide40.i2";
connectAttr "armHand:pinky_03_l_sdk_ctrl.matrixSum" "armHand:pinky_03_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_03_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl_constrainR_mm.o" "armHand:pinky_03_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_03_l_sdk_ctrl.matrixSum" "decomposeMatrix28.imat";
connectAttr "armHand:pinky_metacarpal_l_ctrl.s" "multiplyDivide41.i2";
connectAttr "multiplyDivide41.o" "multiplyDivide42.i1";
connectAttr "armHand:pinky_metacarpal_l_sdk_ctrl.s" "multiplyDivide42.i2";
connectAttr "armHand:pinky_metacarpal_l_ctrl.matrixSum" "armHand:pinky_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm3.omat" "armHand:pinky_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_mm.o" "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl.matrixSum" "decomposeMatrix29.imat"
		;
connectAttr "armHand:pinky_01_l_ctrl.s" "multiplyDivide43.i2";
connectAttr "multiplyDivide43.o" "multiplyDivide44.i1";
connectAttr "armHand:pinky_01_l_sdk_ctrl.s" "multiplyDivide44.i2";
connectAttr "armHand:pinky_01_l_ctrl.matrixSum" "armHand:pinky_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:pinky_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_constrainR_mm.o" "armHand:pinky_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_01_l_ctrl.matrixSum" "decomposeMatrix30.imat";
connectAttr "armHand:pinky_02_l_ctrl.s" "multiplyDivide45.i2";
connectAttr "multiplyDivide45.o" "multiplyDivide46.i1";
connectAttr "armHand:pinky_02_l_sdk_ctrl.s" "multiplyDivide46.i2";
connectAttr "armHand:pinky_02_l_ctrl.matrixSum" "armHand:pinky_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_01_l_composeScaleMatrix_cm.omat" "armHand:pinky_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_constrainR_mm.o" "armHand:pinky_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_02_l_ctrl.matrixSum" "decomposeMatrix31.imat";
connectAttr "armHand:pinky_03_l_ctrl.s" "multiplyDivide47.i2";
connectAttr "multiplyDivide47.o" "multiplyDivide48.i1";
connectAttr "armHand:pinky_03_l_sdk_ctrl.s" "multiplyDivide48.i2";
connectAttr "armHand:pinky_03_l_ctrl.matrixSum" "armHand:pinky_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_02_l_composeScaleMatrix_cm.omat" "armHand:pinky_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_constrainR_mm.o" "armHand:pinky_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_03_l_ctrl.matrixSum" "decomposeMatrix32.imat";
connectAttr "armHand:thumb_01_l_ctrl.m" "armHand:thumb_01_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_01_l_ctrl_dst.m" "armHand:thumb_01_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_01_l_ctrl_offset.m" "armHand:thumb_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_02_l_ctrl.m" "armHand:thumb_02_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst.m" "armHand:thumb_02_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset.m" "armHand:thumb_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_03_l_ctrl.m" "armHand:thumb_03_l_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst.m" "armHand:thumb_03_l_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset.m" "armHand:thumb_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl.m" "armHand:thumb_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_dst.m" "armHand:thumb_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_offset.m" "armHand:thumb_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl.m" "armHand:thumb_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl_dst.m" "armHand:thumb_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl_offset.m" "armHand:thumb_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl.m" "armHand:thumb_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl_dst.m" "armHand:thumb_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl_offset.m" "armHand:thumb_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm4.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide49.i1";
connectAttr "armHand:thumb_01_l_sdk_ctrl.s" "multiplyDivide49.i2";
connectAttr "armHand:thumb_01_l_sdk_ctrl.matrixSum" "armHand:thumb_01_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm4.omat" "armHand:thumb_01_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl_constrainR_mm.o" "armHand:thumb_01_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_01_l_sdk_ctrl.matrixSum" "decomposeMatrix33.imat";
connectAttr "armHand:thumb_01_l_sdk.s" "armHand:thumb_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:thumb_01_l_sdk.s" "multiplyDivide50.i1";
connectAttr "armHand:thumb_02_l_sdk_ctrl.s" "multiplyDivide50.i2";
connectAttr "armHand:thumb_02_l_sdk_ctrl.matrixSum" "armHand:thumb_02_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_02_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl_constrainR_mm.o" "armHand:thumb_02_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_02_l_sdk_ctrl.matrixSum" "decomposeMatrix34.imat";
connectAttr "armHand:thumb_02_l_sdk.s" "armHand:thumb_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:thumb_02_l_sdk.s" "multiplyDivide51.i1";
connectAttr "armHand:thumb_03_l_sdk_ctrl.s" "multiplyDivide51.i2";
connectAttr "armHand:thumb_03_l_sdk_ctrl.matrixSum" "armHand:thumb_03_l_sdk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_03_l_sdk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl_constrainR_mm.o" "armHand:thumb_03_l_sdk_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_03_l_sdk_ctrl.matrixSum" "decomposeMatrix35.imat";
connectAttr "armHand:thumb_01_l_ctrl.s" "multiplyDivide52.i2";
connectAttr "multiplyDivide52.o" "multiplyDivide53.i1";
connectAttr "armHand:thumb_01_l_sdk_ctrl.s" "multiplyDivide53.i2";
connectAttr "armHand:thumb_01_l_ctrl.matrixSum" "armHand:thumb_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm4.omat" "armHand:thumb_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_01_l_ctrl_constrainR_mm.o" "armHand:thumb_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_01_l_ctrl.matrixSum" "decomposeMatrix36.imat";
connectAttr "armHand:thumb_02_l_ctrl.s" "multiplyDivide54.i2";
connectAttr "multiplyDivide54.o" "multiplyDivide55.i1";
connectAttr "armHand:thumb_02_l_sdk_ctrl.s" "multiplyDivide55.i2";
connectAttr "armHand:thumb_02_l_ctrl.matrixSum" "armHand:thumb_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_01_l_composeScaleMatrix_cm.omat" "armHand:thumb_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_constrainR_mm.o" "armHand:thumb_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_02_l_ctrl.matrixSum" "decomposeMatrix37.imat";
connectAttr "armHand:thumb_03_l_ctrl.s" "multiplyDivide56.i2";
connectAttr "multiplyDivide56.o" "multiplyDivide57.i1";
connectAttr "armHand:thumb_03_l_sdk_ctrl.s" "multiplyDivide57.i2";
connectAttr "armHand:thumb_03_l_ctrl.matrixSum" "armHand:thumb_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_02_l_composeScaleMatrix_cm.omat" "armHand:thumb_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_constrainR_mm.o" "armHand:thumb_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_03_l_ctrl.matrixSum" "decomposeMatrix38.imat";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of hand.ma
