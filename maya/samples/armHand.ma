//Maya ASCII 2023 scene
//Name: armHand.ma
//Last modified: Mon, Jun 22, 2026 12:14:54 AM
//Codeset: 932
file -rdi 1 -ns "armHand" -rfn "armHandRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/armHand.ma";
file -r -ns "armHand" -dr 1 -rfn "armHandRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/armHand.ma";
requires maya "2023";
requires -nodeType "math_Multiply" "mayaMathNodes" "1.6.0";
requires -nodeType "mue_choiceTransform" -nodeType "mue_ikTwoBone" "mue_maya_plugins" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "B23AC847-44F1-8A79-A7AA-6BBF7E90608C";
createNode transform -s -n "persp";
	rename -uid "F44FAF01-426E-E16D-5EEC-11835E382F74";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 109.87841458107061 116.62419186440938 40.090450549977575 ;
	setAttr ".r" -type "double3" -40.538352729603332 40.600000000000442 -2.0944783839044355e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "DE0930FA-4B15-8733-AFC7-EB8767CC9738";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 124.02262014329652;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "3BDA7380-416E-90E5-8656-5EB44C4DD52A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "03E58B0B-4BCC-8EDD-11C5-A782BC8C84F2";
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
	rename -uid "42C278E3-4DC0-3CDE-6E64-6F8F5E4C6179";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "BFEF402F-4280-5E32-92F5-DCBE73B2052F";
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
	rename -uid "A3B8145F-4E69-5170-A282-DA93B68F52FD";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "9AA914C0-4077-BD36-432F-858A7BC3C5A9";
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
	rename -uid "C23CCEFF-4AFD-5873-076F-E8ADB309A8C8";
	setAttr ".t" -type "double3" 64.771247098229495 49.161221084384835 -10.462854783449714 ;
	setAttr ".r" -type "double3" 0 -6.3611093629270335e-15 0 ;
createNode joint -n "index_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "6710B5D5-4BBB-4F2A-30F4-52A8F4ED2104";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "index_01_l_ctrl_offset_sdk" -p "index_metacarpal_l_sdk";
	rename -uid "183FB705-422C-BB8A-FFEE-14AACB9A7A24";
	setAttr ".ds" 2;
createNode joint -n "index_01_l_ctrl_dst_sdk" -p "index_01_l_ctrl_offset_sdk";
	rename -uid "EC011490-4B86-42E6-A63B-A8A77BA69AB2";
	setAttr ".ds" 2;
createNode joint -n "index_01_l_sdk" -p "index_01_l_ctrl_dst_sdk";
	rename -uid "D6022111-4C1C-BE58-13C3-4295FEF69587";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "index_02_l_ctrl_offset_sdk" -p "index_01_l_sdk";
	rename -uid "21666CF1-437F-FEF4-D615-928CF822A00C";
	setAttr ".ds" 2;
createNode joint -n "index_02_l_ctrl_dst_sdk" -p "index_02_l_ctrl_offset_sdk";
	rename -uid "8D2CF824-4511-E50B-00A5-F28F897177CB";
	setAttr ".ds" 2;
createNode joint -n "index_02_l_sdk" -p "index_02_l_ctrl_dst_sdk";
	rename -uid "A2A266AB-4548-DA75-79C4-3E9FE86B0532";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "index_03_l_ctrl_offset_sdk" -p "index_02_l_sdk";
	rename -uid "6A0A51A4-4399-98F8-4347-4B9D50CB809C";
	setAttr ".ds" 2;
createNode joint -n "index_03_l_ctrl_dst_sdk" -p "index_03_l_ctrl_offset_sdk";
	rename -uid "88CABD34-4489-435A-2CD5-CB89CF53886E";
	setAttr ".ds" 2;
createNode joint -n "index_03_l_sdk" -p "index_03_l_ctrl_dst_sdk";
	rename -uid "84EDF364-4C64-4F68-E2F9-B98FC5D692B0";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:index_03_l_sdk_sdk_offset" -p "index_03_l_ctrl_dst_sdk";
	rename -uid "DF98CF6D-4219-F589-F5B8-9A84C5F381EA";
	setAttr ".ds" 2;
createNode joint -n "armHand:index_03_l_sdk_sdk_dst" -p "armHand:index_03_l_sdk_sdk_offset";
	rename -uid "37543863-4398-7E19-5623-0A92DCC3FCAF";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_03_l_sdk_sdk" -p "armHand:index_03_l_sdk_sdk_dst";
	rename -uid "42A5311B-485E-EBC0-63FC-928A4AF9B579";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_03_l_ctrl_dst_sdk_sdk_offset" -p "index_03_l_ctrl_offset_sdk";
	rename -uid "E80A7A40-4D81-846C-EA1B-2D9BB4BF037A";
	setAttr ".ds" 2;
createNode joint -n "armHand:index_03_l_ctrl_dst_sdk_sdk_dst" -p "armHand:index_03_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "1FB7B9EA-4527-4F87-EFDE-6992A1B27B32";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_03_l_ctrl_dst_sdk_sdk" -p "armHand:index_03_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "37BEC89D-4443-900E-1A29-E09826C8941F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_03_l_ctrl_offset_sdk_sdk_offset" -p "index_02_l_sdk";
	rename -uid "02112DA8-4A85-3480-0E5C-3B8FE23E42BD";
	setAttr ".t" -type "double3" 3 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_03_l_ctrl_offset_sdk_sdk_dst" -p "armHand:index_03_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "73D60FC9-4955-82DC-5735-62BB99B046DA";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_03_l_ctrl_offset_sdk_sdk" -p "armHand:index_03_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "CAC7CDB9-4EDE-9CE9-F20C-B497B07F3495";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_02_l_sdk_sdk_offset" -p "index_02_l_ctrl_dst_sdk";
	rename -uid "94FEAE91-4EF4-D3F1-E201-C8A3BD164369";
	setAttr ".ds" 2;
createNode joint -n "armHand:index_02_l_sdk_sdk_dst" -p "armHand:index_02_l_sdk_sdk_offset";
	rename -uid "B199BE46-4E4C-533B-9828-35991E14AB45";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_02_l_sdk_sdk" -p "armHand:index_02_l_sdk_sdk_dst";
	rename -uid "A4D9B3E5-4458-0E5E-9CFA-9B8F5A8867BB";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_02_l_ctrl_dst_sdk_sdk_offset" -p "index_02_l_ctrl_offset_sdk";
	rename -uid "7A39AD0E-4DFB-22A2-3DDF-25AA08D1325E";
	setAttr ".ds" 2;
createNode joint -n "armHand:index_02_l_ctrl_dst_sdk_sdk_dst" -p "armHand:index_02_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "6838DA97-45A2-98A9-FC99-94A2E4D95B7F";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_02_l_ctrl_dst_sdk_sdk" -p "armHand:index_02_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "3AF73F98-4D56-FD81-6BB0-DEA49213EEAE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_02_l_ctrl_offset_sdk_sdk_offset" -p "index_01_l_sdk";
	rename -uid "CD0757BB-46B2-03AB-59B6-28964077D39D";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_02_l_ctrl_offset_sdk_sdk_dst" -p "armHand:index_02_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "0F1D612F-43FF-2C72-F9FA-8C85B4E7EF93";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_02_l_ctrl_offset_sdk_sdk" -p "armHand:index_02_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "0DDE6434-46E3-A31C-7FA9-CEB363287B6C";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_01_l_sdk_sdk_offset" -p "index_01_l_ctrl_dst_sdk";
	rename -uid "54CAD451-4642-D209-4D8B-BFB26436A694";
	setAttr ".t" -type "double3" 0 0 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_01_l_sdk_sdk_dst" -p "armHand:index_01_l_sdk_sdk_offset";
	rename -uid "B23989DF-40EC-85ED-CEDA-CDB74C678E7E";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_01_l_sdk_sdk" -p "armHand:index_01_l_sdk_sdk_dst";
	rename -uid "2BE87277-47E7-BF5E-54E8-7BBBDAF532BE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_01_l_ctrl_dst_sdk_sdk_offset" -p "index_01_l_ctrl_offset_sdk";
	rename -uid "59AF66A0-4B9B-A5A2-11B7-12AF212EAD3D";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_01_l_ctrl_dst_sdk_sdk_dst" -p "armHand:index_01_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "5DBD72E7-42B5-349C-F314-358F59872DC4";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_01_l_ctrl_dst_sdk_sdk" -p "armHand:index_01_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "C5265662-4FA2-83F1-1ABF-8E87B2C0863B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_01_l_ctrl_offset_sdk_sdk_offset" -p "index_metacarpal_l_sdk";
	rename -uid "80DD2059-4F49-18A1-C3D8-ADAE1E117A07";
	setAttr ".t" -type "double3" 7 0 -2.6645352591003757e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_01_l_ctrl_offset_sdk_sdk_dst" -p "armHand:index_01_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "DDE7B143-403E-E1F8-B94A-0791434C10B5";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_01_l_ctrl_offset_sdk_sdk" -p "armHand:index_01_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "2E5F1407-4881-963C-5A15-9BB6664391C7";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_metacarpal_l_sdk_sdk_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "A99BE238-4903-AF97-5D87-0F95F9B10184";
	setAttr ".t" -type "double3" 2.4204251513175024 0 3.8170228070476409 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_metacarpal_l_sdk_sdk_dst" -p "armHand:index_metacarpal_l_sdk_sdk_offset";
	rename -uid "0B0B0E3C-49FC-E7DB-4FED-5FB8D89CFC6B";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_metacarpal_l_sdk_sdk" -p "armHand:index_metacarpal_l_sdk_sdk_dst";
	rename -uid "337390AA-4420-FE7C-0261-4F9F990F8C2E";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "middle_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "8FF7BA55-4E41-21D7-7AD4-44A9DF6286B1";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "middle_01_l_ctrl_offset_sdk" -p "middle_metacarpal_l_sdk";
	rename -uid "12A23808-4862-DF29-7355-25884D268017";
	setAttr ".ds" 2;
createNode joint -n "middle_01_l_ctrl_dst_sdk" -p "middle_01_l_ctrl_offset_sdk";
	rename -uid "C43BB8AF-4134-A1F1-6D97-78AA3D07EC72";
	setAttr ".ds" 2;
createNode joint -n "middle_01_l_sdk" -p "middle_01_l_ctrl_dst_sdk";
	rename -uid "12C99B75-4901-F75A-03AB-00AF54C2B542";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "middle_02_l_ctrl_offset_sdk" -p "middle_01_l_sdk";
	rename -uid "A2CF7E43-4557-9085-43B9-3A857F7DA384";
	setAttr ".ds" 2;
createNode joint -n "middle_02_l_ctrl_dst_sdk" -p "middle_02_l_ctrl_offset_sdk";
	rename -uid "B401213C-4316-EA74-49DE-AF83F5DDE198";
	setAttr ".ds" 2;
createNode joint -n "middle_02_l_sdk" -p "middle_02_l_ctrl_dst_sdk";
	rename -uid "D1FC0C39-4C5F-15F3-F557-628AA13DDD39";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "middle_03_l_ctrl_offset_sdk" -p "middle_02_l_sdk";
	rename -uid "9BE9D367-4B78-1FC8-026C-1EAB830171C3";
	setAttr ".ds" 2;
createNode joint -n "middle_03_l_ctrl_dst_sdk" -p "middle_03_l_ctrl_offset_sdk";
	rename -uid "F8089A20-4965-2EBC-951A-E8A75514A2AA";
	setAttr ".ds" 2;
createNode joint -n "middle_03_l_sdk" -p "middle_03_l_ctrl_dst_sdk";
	rename -uid "FB2B2437-44F7-96CF-C170-85A0C8A6A272";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:middle_03_l_sdk_sdk_offset" -p "middle_03_l_ctrl_dst_sdk";
	rename -uid "B09E49BD-44A1-48C4-F25A-2C8BCE6AE71F";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_03_l_sdk_sdk_dst" -p "armHand:middle_03_l_sdk_sdk_offset";
	rename -uid "74613AAB-497D-6856-249B-82B69ABB74AE";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_03_l_sdk_sdk" -p "armHand:middle_03_l_sdk_sdk_dst";
	rename -uid "EDF1EEDC-468D-7A97-B885-FFB611896830";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_03_l_ctrl_dst_sdk_sdk_offset" -p "middle_03_l_ctrl_offset_sdk";
	rename -uid "D1A38698-49AB-2BB2-F3AE-E9865DC88843";
	setAttr ".t" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_03_l_ctrl_dst_sdk_sdk_dst" -p "armHand:middle_03_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "DBD075B7-4CEC-1A4E-E156-BDB8B4AC0E72";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_03_l_ctrl_dst_sdk_sdk" -p "armHand:middle_03_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "89DC94F2-4709-EF38-4C68-B9A8F294F650";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_03_l_ctrl_offset_sdk_sdk_offset" -p "middle_02_l_sdk";
	rename -uid "5F823D05-443D-76D9-DCC8-3D9950C6AEC5";
	setAttr ".t" -type "double3" 3 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_03_l_ctrl_offset_sdk_sdk_dst" -p "armHand:middle_03_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "2E7F3CC9-458C-D4D7-BCA1-6595776D7E36";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_03_l_ctrl_offset_sdk_sdk" -p "armHand:middle_03_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "EF0E293A-4293-6625-FD07-9086DE70A565";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_02_l_sdk_sdk_offset" -p "middle_02_l_ctrl_dst_sdk";
	rename -uid "BFD7BCE5-4A0C-22E9-1EFB-51A468D799D0";
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_02_l_sdk_sdk_dst" -p "armHand:middle_02_l_sdk_sdk_offset";
	rename -uid "3B4DA07F-45D0-A346-CBFA-998DD465C0CC";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_02_l_sdk_sdk" -p "armHand:middle_02_l_sdk_sdk_dst";
	rename -uid "5CC23FEF-4FAC-724B-E496-7488C872BDE5";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_02_l_ctrl_dst_sdk_sdk_offset" -p "middle_02_l_ctrl_offset_sdk";
	rename -uid "16B2A6DE-47A7-A19E-A59D-5E86B95AE8B8";
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_02_l_ctrl_dst_sdk_sdk_dst" -p "armHand:middle_02_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "6FF3FD85-4935-5E6C-9770-D5A292BD2F0F";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_02_l_ctrl_dst_sdk_sdk" -p "armHand:middle_02_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "9EA9B2D9-4D44-86A2-7267-AAB710B5D415";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_02_l_ctrl_offset_sdk_sdk_offset" -p "middle_01_l_sdk";
	rename -uid "FAC35F77-4D67-3406-DE5E-FAA97AE9B548";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_02_l_ctrl_offset_sdk_sdk_dst" -p "armHand:middle_02_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "719B07B1-4464-992A-E80A-598168D7369D";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_02_l_ctrl_offset_sdk_sdk" -p "armHand:middle_02_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "3FE878E7-4AE2-FEDD-62AC-9B93F87F67FA";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_01_l_sdk_sdk_offset" -p "middle_01_l_ctrl_dst_sdk";
	rename -uid "D0C74CCB-4297-10FE-3924-BD82E7134059";
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_01_l_sdk_sdk_dst" -p "armHand:middle_01_l_sdk_sdk_offset";
	rename -uid "6317BBF7-4E89-6D3B-09E6-CC8889C4C8CF";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_01_l_sdk_sdk" -p "armHand:middle_01_l_sdk_sdk_dst";
	rename -uid "8DB7AEED-44B8-5DD9-DD86-FD8642A742FD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_01_l_ctrl_dst_sdk_sdk_offset" -p "middle_01_l_ctrl_offset_sdk";
	rename -uid "153DEF58-42DF-A7E4-79FE-F68DF72A942F";
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_01_l_ctrl_dst_sdk_sdk_dst" -p "armHand:middle_01_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "56375325-4E19-B732-203C-6EB868DA5309";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_01_l_ctrl_dst_sdk_sdk" -p "armHand:middle_01_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "E6724160-45F2-FC4C-2ACC-4A8D8EEE73A7";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_01_l_ctrl_offset_sdk_sdk_offset" -p "middle_metacarpal_l_sdk";
	rename -uid "718835D1-43DC-0041-E738-A7AEEA405628";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_01_l_ctrl_offset_sdk_sdk_dst" -p "armHand:middle_01_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "392A95CD-4128-AA07-CAE6-BDBADE26CDE8";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_01_l_ctrl_offset_sdk_sdk" -p "armHand:middle_01_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "EF83A7CC-4587-BFF6-0E12-56A719AACBFE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_metacarpal_l_sdk_sdk_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "DA7641DA-46B0-F42F-EA55-13B545A95EF3";
	setAttr ".t" -type "double3" 2.4204251513175024 0 0.99999999999999822 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_metacarpal_l_sdk_sdk_dst" -p "armHand:middle_metacarpal_l_sdk_sdk_offset";
	rename -uid "447A2DB2-48BA-4AC9-071B-BC8617239543";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_metacarpal_l_sdk_sdk" -p "armHand:middle_metacarpal_l_sdk_sdk_dst";
	rename -uid "3B3E7E9B-4BE8-5380-8727-25A50B2F3AC9";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "ring_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "E7C3A588-4620-EF44-A93F-949DC5CBFAAE";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "ring_01_l_ctrl_offset_sdk" -p "ring_metacarpal_l_sdk";
	rename -uid "69748F69-4B17-38A0-EB64-F5960BF9357D";
	setAttr ".ds" 2;
createNode joint -n "ring_01_l_ctrl_dst_sdk" -p "ring_01_l_ctrl_offset_sdk";
	rename -uid "660E3E53-4FDE-2366-C942-4584676CD414";
	setAttr ".ds" 2;
createNode joint -n "ring_01_l_sdk" -p "ring_01_l_ctrl_dst_sdk";
	rename -uid "0BF1803D-4D84-637F-09E8-C79D30DDB70D";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "ring_02_l_ctrl_offset_sdk" -p "ring_01_l_sdk";
	rename -uid "86AC4B7F-4BEA-214F-FC7D-5AA3BB2F695B";
	setAttr ".ds" 2;
createNode joint -n "ring_02_l_ctrl_dst_sdk" -p "ring_02_l_ctrl_offset_sdk";
	rename -uid "12672EBE-4EB1-95FE-CFB6-B49F054371BA";
	setAttr ".ds" 2;
createNode joint -n "ring_02_l_sdk" -p "ring_02_l_ctrl_dst_sdk";
	rename -uid "C6415610-4325-73FB-ECA7-24A3B5C6C505";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "ring_03_l_ctrl_offset_sdk" -p "ring_02_l_sdk";
	rename -uid "51F9D847-42E0-903D-5AF5-97BBF7E2FCB9";
	setAttr ".ds" 2;
createNode joint -n "ring_03_l_ctrl_dst_sdk" -p "ring_03_l_ctrl_offset_sdk";
	rename -uid "43B141FD-4856-B483-AA21-939F0A09DDA4";
	setAttr ".ds" 2;
createNode joint -n "ring_03_l_sdk" -p "ring_03_l_ctrl_dst_sdk";
	rename -uid "F664ED25-45C1-A682-F1B2-5BAC754CE6F6";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:ring_03_l_sdk_sdk_offset" -p "ring_03_l_ctrl_dst_sdk";
	rename -uid "B2BF536B-4830-78AE-12EC-5DBE24C92ED6";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_03_l_sdk_sdk_dst" -p "armHand:ring_03_l_sdk_sdk_offset";
	rename -uid "33CCDF62-4CD7-3C7E-8CEB-D1A803CC47B6";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_03_l_sdk_sdk" -p "armHand:ring_03_l_sdk_sdk_dst";
	rename -uid "2197EF62-47C4-3D68-F668-D9A8C2C11BCC";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_03_l_ctrl_dst_sdk_sdk_offset" -p "ring_03_l_ctrl_offset_sdk";
	rename -uid "4D75A6B3-4EF1-D2B9-CBF4-09AC4C15A405";
	setAttr ".t" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_03_l_ctrl_dst_sdk_sdk_dst" -p "armHand:ring_03_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "4A717D81-4B3F-C0F7-BEA2-7E939EC4133C";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_03_l_ctrl_dst_sdk_sdk" -p "armHand:ring_03_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "1BAFAD6C-4EFE-2A5A-0CBD-109DC522D65B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_03_l_ctrl_offset_sdk_sdk_offset" -p "ring_02_l_sdk";
	rename -uid "9C236840-4C8F-E800-92BC-98974ADC38E2";
	setAttr ".t" -type "double3" 3 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_03_l_ctrl_offset_sdk_sdk_dst" -p "armHand:ring_03_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "579DB388-4A09-ABF5-E4DE-46B738B3AF77";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_03_l_ctrl_offset_sdk_sdk" -p "armHand:ring_03_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "6D70D1E8-45A6-3260-EBDC-B6AD70AEB782";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_02_l_sdk_sdk_offset" -p "ring_02_l_ctrl_dst_sdk";
	rename -uid "1DF7BACF-4027-7410-4B11-88B2A91F8424";
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_02_l_sdk_sdk_dst" -p "armHand:ring_02_l_sdk_sdk_offset";
	rename -uid "D35B638E-4B99-E0C5-8EBE-2994C7F3B98A";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_02_l_sdk_sdk" -p "armHand:ring_02_l_sdk_sdk_dst";
	rename -uid "BD12D49B-4B74-9F0B-50BE-9B8961A8E301";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_02_l_ctrl_dst_sdk_sdk_offset" -p "ring_02_l_ctrl_offset_sdk";
	rename -uid "DB847177-4426-5D1C-A32A-399DE57112D0";
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_02_l_ctrl_dst_sdk_sdk_dst" -p "armHand:ring_02_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "0FF8FD86-46DF-9401-96D4-9082EF8641BD";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_02_l_ctrl_dst_sdk_sdk" -p "armHand:ring_02_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "12FE7B66-497C-CD2D-8298-3AA0E523AB75";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_02_l_ctrl_offset_sdk_sdk_offset" -p "ring_01_l_sdk";
	rename -uid "42346F5B-4CE4-1CA9-CA29-AD9C8FDD2DCF";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_02_l_ctrl_offset_sdk_sdk_dst" -p "armHand:ring_02_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "5EE51555-4614-F753-AF8C-45AE43B32571";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_02_l_ctrl_offset_sdk_sdk" -p "armHand:ring_02_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "02D7F19D-47A1-C448-78A9-3EA953673FC0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_01_l_sdk_sdk_offset" -p "ring_01_l_ctrl_dst_sdk";
	rename -uid "9EDECA2D-419D-904D-C43A-3CAE38393920";
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_01_l_sdk_sdk_dst" -p "armHand:ring_01_l_sdk_sdk_offset";
	rename -uid "3781C4DA-4EE5-DDFA-D09F-BA913E50BCA2";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_01_l_sdk_sdk" -p "armHand:ring_01_l_sdk_sdk_dst";
	rename -uid "6428B230-4559-32F2-431F-AE8707B13C34";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_01_l_ctrl_dst_sdk_sdk_offset" -p "ring_01_l_ctrl_offset_sdk";
	rename -uid "29ED45EA-4B5F-4694-DBF8-4CA270ECEB53";
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_01_l_ctrl_dst_sdk_sdk_dst" -p "armHand:ring_01_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "B55B111B-4AA7-31F1-9231-98802473F797";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_01_l_ctrl_dst_sdk_sdk" -p "armHand:ring_01_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "650FC532-48EE-BA57-0547-2199FDB635BE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_01_l_ctrl_offset_sdk_sdk_offset" -p "ring_metacarpal_l_sdk";
	rename -uid "90CD75F1-47C2-A115-7362-28B36A861DDB";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_01_l_ctrl_offset_sdk_sdk_dst" -p "armHand:ring_01_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "41778023-4D22-D046-54FB-AF864D6EDAE8";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_01_l_ctrl_offset_sdk_sdk" -p "armHand:ring_01_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "C057E44A-47CA-6326-D6B7-38A7E4605EC8";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_metacarpal_l_sdk_sdk_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "069F6FDC-429B-242F-B741-F58752A1AA22";
	setAttr ".t" -type "double3" 2.4204251513175024 0 -1.9894000860178895 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_metacarpal_l_sdk_sdk_dst" -p "armHand:ring_metacarpal_l_sdk_sdk_offset";
	rename -uid "59497A3D-4FD1-6074-CD9D-C88707952336";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_metacarpal_l_sdk_sdk" -p "armHand:ring_metacarpal_l_sdk_sdk_dst";
	rename -uid "44906644-4FC2-9C43-1A54-58AF518E46C0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "pinky_metacarpal_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "D766514F-4A85-5D7C-4287-C48A6AA71095";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".radi" 0.81034482758620685;
createNode joint -n "pinky_01_l_ctrl_offset_sdk" -p "pinky_metacarpal_l_sdk";
	rename -uid "CF6E4E6E-4C34-A0D5-E663-ECB5FA9277DE";
	setAttr ".ds" 2;
createNode joint -n "pinky_01_l_ctrl_dst_sdk" -p "pinky_01_l_ctrl_offset_sdk";
	rename -uid "A48A9042-4812-5425-B818-1B8CA1FC919C";
	setAttr ".ds" 2;
createNode joint -n "pinky_01_l_sdk" -p "pinky_01_l_ctrl_dst_sdk";
	rename -uid "8C4A6766-4700-F310-E7B7-F1840CD552B9";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "pinky_02_l_ctrl_offset_sdk" -p "pinky_01_l_sdk";
	rename -uid "299EDAAA-4A55-61E7-630F-6B8C353D9A78";
	setAttr ".ds" 2;
createNode joint -n "pinky_02_l_ctrl_dst_sdk" -p "pinky_02_l_ctrl_offset_sdk";
	rename -uid "26FFD018-4AF2-0CA7-A707-C4BF90218246";
	setAttr ".ds" 2;
createNode joint -n "pinky_02_l_sdk" -p "pinky_02_l_ctrl_dst_sdk";
	rename -uid "55BE62BB-4980-B579-B72E-39BEC5512781";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "pinky_03_l_ctrl_offset_sdk" -p "pinky_02_l_sdk";
	rename -uid "C1B993EA-40ED-9A27-93C7-6B9783F1C46C";
	setAttr ".ds" 2;
createNode joint -n "pinky_03_l_ctrl_dst_sdk" -p "pinky_03_l_ctrl_offset_sdk";
	rename -uid "82C64923-4A15-D1E1-F492-BABC578160FF";
	setAttr ".ds" 2;
createNode joint -n "pinky_03_l_sdk" -p "pinky_03_l_ctrl_dst_sdk";
	rename -uid "3972FC80-41C6-4F81-580D-2685200495EB";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "armHand:pinky_03_l_sdk_sdk_offset" -p "pinky_03_l_ctrl_dst_sdk";
	rename -uid "24129F8E-45DC-C48E-F200-BEB865AB47A0";
	setAttr ".t" -type "double3" 0 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_03_l_sdk_sdk_dst" -p "armHand:pinky_03_l_sdk_sdk_offset";
	rename -uid "53A9EE39-4563-81D2-040C-32A2BE40D2A5";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_03_l_sdk_sdk" -p "armHand:pinky_03_l_sdk_sdk_dst";
	rename -uid "2B5A9AF3-4B68-C94A-65EF-08927154663A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_03_l_ctrl_dst_sdk_sdk_offset" -p "pinky_03_l_ctrl_offset_sdk";
	rename -uid "645E7A3A-4EB3-A956-15B2-EDACC78E9C2C";
	setAttr ".t" -type "double3" 0 0 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_03_l_ctrl_dst_sdk_sdk_dst" -p "armHand:pinky_03_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "4E9AEC40-494B-8C61-6A9F-F4B3A62CCBE7";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_03_l_ctrl_dst_sdk_sdk" -p "armHand:pinky_03_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "BDFB7FF6-4BC8-66A1-AF4F-7EBFCDB1E659";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_03_l_ctrl_offset_sdk_sdk_offset" -p "pinky_02_l_sdk";
	rename -uid "B3FD73C2-4DC4-113F-7EE2-27BA22D2120A";
	setAttr ".t" -type "double3" 3 0 -5.3290705182007514e-15 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_03_l_ctrl_offset_sdk_sdk_dst" -p "armHand:pinky_03_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "9A01E7F2-46D2-EDA3-0568-AD9D9DEE952C";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_03_l_ctrl_offset_sdk_sdk" -p "armHand:pinky_03_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "E1FE217F-481F-29C9-07DE-F48F5C73B133";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_02_l_sdk_sdk_offset" -p "pinky_02_l_ctrl_dst_sdk";
	rename -uid "1B43C0B6-4C17-6555-799D-89A4AFE164FF";
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_02_l_sdk_sdk_dst" -p "armHand:pinky_02_l_sdk_sdk_offset";
	rename -uid "54C4420F-4301-260E-5B01-C9B1C6640979";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_02_l_sdk_sdk" -p "armHand:pinky_02_l_sdk_sdk_dst";
	rename -uid "C55ED2EF-4BE1-0544-0D2E-A18C682268CD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_02_l_ctrl_dst_sdk_sdk_offset" -p "pinky_02_l_ctrl_offset_sdk";
	rename -uid "EF7E0482-4F4D-59A7-B267-F2A29B14A4AE";
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_02_l_ctrl_dst_sdk_sdk_dst" -p "armHand:pinky_02_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "34C3C519-4FA8-C11F-4EFD-5095F32406D6";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_02_l_ctrl_dst_sdk_sdk" -p "armHand:pinky_02_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "72554F5E-40D2-8327-39B3-1A91C7CCA62B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_02_l_ctrl_offset_sdk_sdk_offset" -p "pinky_01_l_sdk";
	rename -uid "2B00A35E-4CA9-31BF-B0A7-B5B5E9D75A2C";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_02_l_ctrl_offset_sdk_sdk_dst" -p "armHand:pinky_02_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "2ED014C0-4FC8-0473-5F72-2499F4D8C713";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_02_l_ctrl_offset_sdk_sdk" -p "armHand:pinky_02_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "041F3ADB-4847-1B11-E5AD-9EA009339FFD";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_01_l_sdk_sdk_offset" -p "pinky_01_l_ctrl_dst_sdk";
	rename -uid "519214B6-4D2B-CD98-BD29-8EA61B6C81CF";
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_01_l_sdk_sdk_dst" -p "armHand:pinky_01_l_sdk_sdk_offset";
	rename -uid "7CDE1A92-4439-D7AF-7894-0382B1C4E396";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_01_l_sdk_sdk" -p "armHand:pinky_01_l_sdk_sdk_dst";
	rename -uid "784EDC8B-476E-AEA8-5ABC-8F9975333460";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_01_l_ctrl_dst_sdk_sdk_offset" -p "pinky_01_l_ctrl_offset_sdk";
	rename -uid "1E5A4206-4C01-F5D4-4CB1-49862E075441";
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_01_l_ctrl_dst_sdk_sdk_dst" -p "armHand:pinky_01_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "4F5287D8-4E32-E69F-68E0-AC917379582A";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_01_l_ctrl_dst_sdk_sdk" -p "armHand:pinky_01_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "3D489898-4D0D-EF7F-8464-888DC3CF3B20";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_01_l_ctrl_offset_sdk_sdk_offset" -p "pinky_metacarpal_l_sdk";
	rename -uid "997E7DCC-40BB-1F55-433F-EE811F73ADAD";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_01_l_ctrl_offset_sdk_sdk_dst" -p "armHand:pinky_01_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "A8F58BF0-4CB6-4FFD-2B92-318C031910E6";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_01_l_ctrl_offset_sdk_sdk" -p "armHand:pinky_01_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "ABA0A4AC-4721-BCB7-33D2-76B3F2E8D749";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_metacarpal_l_sdk_sdk_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "818791F5-49FF-96D9-D9F7-7B941B2DE6DA";
	setAttr ".t" -type "double3" 2.4204251513175024 0 -4.6247360590146975 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_metacarpal_l_sdk_sdk_dst" -p "armHand:pinky_metacarpal_l_sdk_sdk_offset";
	rename -uid "63C59F52-49B7-422B-446E-5E9721D24D7E";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_metacarpal_l_sdk_sdk" -p "armHand:pinky_metacarpal_l_sdk_sdk_dst";
	rename -uid "5BA1DD84-4F6E-323D-E07B-4FB0B45002E3";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "thumb_01_l_sdk" -p "armHand:hand_l_setup_grp";
	rename -uid "45DE32BF-4AF7-E412-E056-D1A22760D49A";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 90.000000000000185 -26.282220037564958 0 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "thumb_02_l_ctrl_offset_sdk" -p "thumb_01_l_sdk";
	rename -uid "EE67652D-4355-713F-0A48-6CB57D434656";
	setAttr ".jo" -type "double3" 3.1805546814635176e-15 1.5902773407317584e-15 3.1805546814635168e-15 ;
	setAttr ".ds" 2;
createNode joint -n "thumb_02_l_ctrl_dst_sdk" -p "thumb_02_l_ctrl_offset_sdk";
	rename -uid "91368257-436C-48FA-7BBF-8DB43C687996";
	setAttr ".jo" -type "double3" 3.180554681463516e-15 3.975693351829396e-15 1.5902773407317584e-14 ;
	setAttr ".ds" 2;
createNode joint -n "thumb_02_l_sdk" -p "thumb_02_l_ctrl_dst_sdk";
	rename -uid "0619D637-4DCE-FAB9-6AEE-0AB652C5CDD7";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 3.1805546814635176e-15 -1.5902773407317584e-15 9.5416640443905503e-15 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "thumb_03_l_ctrl_offset_sdk" -p "thumb_02_l_sdk";
	rename -uid "24222159-4205-5B6B-6D9E-D2A2C56F98FD";
	setAttr ".jo" -type "double3" 3.1805546814635176e-15 -1.5902773407317584e-15 9.5416640443905503e-15 ;
	setAttr ".ds" 2;
createNode joint -n "thumb_03_l_ctrl_dst_sdk" -p "thumb_03_l_ctrl_offset_sdk";
	rename -uid "F11A0040-404A-1642-5B7B-95B25D7E5145";
	setAttr ".jo" -type "double3" 3.1805546814635176e-15 -7.9513867036587939e-16 3.1805546814635176e-15 ;
	setAttr ".ds" 2;
createNode joint -n "thumb_03_l_sdk" -p "thumb_03_l_ctrl_dst_sdk";
	rename -uid "6AA8982D-4A51-62F8-3062-3C9170BB48AC";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 3.1805546814635176e-15 2.3854160110976384e-15 1.272221872585407e-14 ;
	setAttr ".radi" 0.65517241379310343;
createNode joint -n "armHand:thumb_03_l_sdk_sdk_offset" -p "thumb_03_l_ctrl_dst_sdk";
	rename -uid "EDECF1DD-4263-6826-CC4F-AE93E3322083";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 1 1 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_03_l_sdk_sdk_dst" -p "armHand:thumb_03_l_sdk_sdk_offset";
	rename -uid "EDA699A7-4B04-2B8F-78AA-69BFABF00EA0";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_03_l_sdk_sdk" -p "armHand:thumb_03_l_sdk_sdk_dst";
	rename -uid "5CAD4A95-4C35-A8EA-0720-5BBD7AF00E94";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -7.1054273576010019e-15 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 0 -7.1054273576010019e-15 1.4210854715202004e-14 ;
createNode joint -n "armHand:thumb_03_l_ctrl_dst_sdk_sdk_offset" -p "thumb_03_l_ctrl_offset_sdk";
	rename -uid "85D3BCB1-49FA-A1BD-F070-9F97DD214D29";
	setAttr ".t" -type "double3" 2.1316282072803006e-14 1.4210854715202004e-14 2.8421709430404007e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999956 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_03_l_ctrl_dst_sdk_sdk_dst" -p "armHand:thumb_03_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "4A25A869-47EE-CF01-DB48-9B83B0B6176C";
	setAttr ".t" -type "double3" -1.4210854715202004e-14 -7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_03_l_ctrl_dst_sdk_sdk" -p "armHand:thumb_03_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "E2B22049-48EA-2B4B-33F0-6FB7B879BC65";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 2.1316282072803006e-14 -7.1054273576010019e-15 0 ;
	setAttr ".sp" -type "double3" 2.1316282072803006e-14 -7.1054273576010019e-15 0 ;
createNode joint -n "armHand:thumb_03_l_ctrl_offset_sdk_sdk_offset" -p "thumb_02_l_sdk";
	rename -uid "4BC9CF7C-4955-9922-3027-97B4C57BB903";
	setAttr ".t" -type "double3" 4.825047623806455 -7.1054273576010019e-15 1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999967 0.99999999999999978 0.99999999999999956 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_03_l_ctrl_offset_sdk_sdk_dst" -p "armHand:thumb_03_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "6B173EAD-4C9C-7FCA-9385-1DBC6584D102";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 -7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_03_l_ctrl_offset_sdk_sdk" -p "armHand:thumb_03_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "DEBA176E-4CDA-AA30-A8AB-DE87AFBD761D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -2.1316282072803006e-14 7.1054273576010019e-15 0 ;
	setAttr ".sp" -type "double3" -2.1316282072803006e-14 7.1054273576010019e-15 0 ;
createNode joint -n "armHand:thumb_02_l_sdk_sdk_offset" -p "thumb_02_l_ctrl_dst_sdk";
	rename -uid "C7C5B7AF-468E-C68A-EF51-969D2560572B";
	setAttr ".t" -type "double3" 2.1316282072803006e-14 0 -2.8421709430404007e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999989 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_02_l_sdk_sdk_dst" -p "armHand:thumb_02_l_sdk_sdk_offset";
	rename -uid "715AEA29-41E0-9513-7AC3-3EAA2E6B1E7D";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_02_l_sdk_sdk" -p "armHand:thumb_02_l_sdk_sdk_dst";
	rename -uid "24FC9643-40FC-1002-2B4C-0FA6F227E84B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 -1.4210854715202004e-14 -1.4210854715202004e-14 ;
createNode joint -n "armHand:thumb_02_l_ctrl_dst_sdk_sdk_offset" -p "thumb_02_l_ctrl_offset_sdk";
	rename -uid "C518AD94-4D14-EA68-62C9-128D3C2C0F4D";
	setAttr ".t" -type "double3" -2.8421709430404007e-14 -2.1316282072803006e-14 0 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 1 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_02_l_ctrl_dst_sdk_sdk_dst" -p "armHand:thumb_02_l_ctrl_dst_sdk_sdk_offset";
	rename -uid "FE530516-4D82-2D11-DDA5-889026B01EB5";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_02_l_ctrl_dst_sdk_sdk" -p "armHand:thumb_02_l_ctrl_dst_sdk_sdk_dst";
	rename -uid "4AD0B9F3-4FBD-C542-FCCA-DDA5D4FD1B17";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 7.1054273576010019e-15 0 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 7.1054273576010019e-15 0 ;
createNode joint -n "armHand:thumb_02_l_ctrl_offset_sdk_sdk_offset" -p "thumb_01_l_sdk";
	rename -uid "07A59CBD-4372-D758-B54F-CFB2EE6E7762";
	setAttr ".t" -type "double3" 4.8250476238064124 0 2.8421709430404007e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_02_l_ctrl_offset_sdk_sdk_dst" -p "armHand:thumb_02_l_ctrl_offset_sdk_sdk_offset";
	rename -uid "B694AB7E-4C96-A02D-4CE6-7D80166E89F9";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_02_l_ctrl_offset_sdk_sdk" -p "armHand:thumb_02_l_ctrl_offset_sdk_sdk_dst";
	rename -uid "6B40B8B6-4D52-587B-0AF8-3FA52914582D";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:thumb_01_l_sdk_sdk_offset" -p "armHand:hand_l_setup_grp";
	rename -uid "41407525-4334-ECE2-1B7D-BEAFDF56BBDE";
	setAttr ".t" -type "double3" 2.3910973904148278 -3.1960128943719184 5.4535237997636257 ;
	setAttr ".jo" -type "double3" 103.83871875572878 -22.567454082589315 -32.696163405213255 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_01_l_sdk_sdk_dst" -p "armHand:thumb_01_l_sdk_sdk_offset";
	rename -uid "4A95ECD4-4106-D813-4ADA-B2B9CC67F192";
	setAttr ".t" -type "double3" 0 7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_01_l_sdk_sdk" -p "armHand:thumb_01_l_sdk_sdk_dst";
	rename -uid "CEB2C3D9-40AA-3449-60A8-EFA18139DB81";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 -7.1054273576010019e-15 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 -7.1054273576010019e-15 1.4210854715202004e-14 ;
createNode transform -n "locator1";
	rename -uid "FE3FDB0C-4EEC-FAD1-C772-868724B840A2";
	setAttr ".t" -type "double3" 45.771247098229487 49.161221084384835 -73.716119849122876 ;
createNode locator -n "locatorShape1" -p "locator1";
	rename -uid "97AD9B2B-4C3A-D45A-62FF-188531A4D3DC";
	setAttr -k off ".v";
createNode transform -n "armHand:arm_l_setup_grp";
	rename -uid "3EB32A99-42EC-45C9-6589-F49AB507C48D";
	setAttr ".t" -type "double3" 17.950646146879244 49.161221084384842 -7.9343770116821828 ;
	setAttr ".r" -type "double3" 0 8.040193703468038 0 ;
createNode joint -n "armHand:upperarm_l_fk" -p "armHand:arm_l_setup_grp";
	rename -uid "6E86A42A-4B1F-EAC3-A03A-1CA3B3A9C45E";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 14.339941348491532 0 ;
	setAttr ".radi" 1.3992125678025984;
createNode joint -n "armHand:forearm_l_fk" -p "armHand:upperarm_l_fk";
	rename -uid "1419E746-430E-5899-653B-87B11E50170B";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -39.905703425682425 0 ;
	setAttr ".radi" 1.478872009232997;
createNode joint -n "armHand:hand_l_fk" -p "armHand:forearm_l_fk";
	rename -uid "BE2EBC73-4929-07E0-786D-AD9E203B6A8D";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 17.525568373722852 0 ;
	setAttr ".radi" 1.478872009232997;
createNode joint -n "armHand:hand_l_fk_ctrl_offset" -p "armHand:forearm_l_fk";
	rename -uid "418BA232-4794-A55E-660F-36947C4E68CE";
	setAttr ".t" -type "double3" 19.924858845171293 7.1054273576010019e-15 0 ;
	setAttr ".jo" -type "double3" 0 17.525568373722852 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:hand_l_fk_ctrl_dst" -p "armHand:hand_l_fk_ctrl_offset";
	rename -uid "7A738066-453D-B182-1041-E988264B67C5";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 -1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:hand_l_fk_ctrl" -p "armHand:hand_l_fk_ctrl_dst";
	rename -uid "521C0576-42C4-6C50-74D8-DA8B688E159F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".fk";
createNode joint -n "armHand:forearm_l_fk_ctrl_offset" -p "armHand:upperarm_l_fk";
	rename -uid "CB6FABBA-4B3A-8E1C-691A-BC9695C61D29";
	setAttr ".t" -type "double3" 18.384776310850231 2.1316282072803006e-14 -3.1086244689504383e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0 -39.905703425682425 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:forearm_l_fk_ctrl_dst" -p "armHand:forearm_l_fk_ctrl_offset";
	rename -uid "BF1D42FB-4C62-2FDC-6219-078E7CB4FAB8";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:forearm_l_fk_ctrl" -p "armHand:forearm_l_fk_ctrl_dst";
	rename -uid "E6CCBBFF-494E-A0B2-FD44-8E9C84A677F1";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".fk";
createNode joint -n "armHand:upperarm_l_ik" -p "armHand:arm_l_setup_grp";
	rename -uid "D87AEFAF-417B-E3CF-DB98-8EB0240D394E";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 14.339941348491532 0 ;
	setAttr ".radi" 1.3992125678025984;
createNode joint -n "armHand:forearm_l_ik" -p "armHand:upperarm_l_ik";
	rename -uid "388FEDE2-42FD-D5EF-7680-1E9CFB78A06F";
	setAttr ".t" -type "double3" 18.384776310850231 7.1054273576010019e-15 -3.1086244689504383e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -39.905703425682425 0 ;
	setAttr ".radi" 1.478872009232997;
createNode joint -n "armHand:hand_l_ik" -p "armHand:forearm_l_ik";
	rename -uid "644B8BCD-4AFE-F04D-1FDE-B9AD28098923";
	setAttr ".t" -type "double3" 19.924858845171286 7.1054273576010019e-15 3.5527136788005009e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 17.525568373722852 0 ;
	setAttr ".radi" 1.478872009232997;
createNode joint -n "armHand:forearm_l_ik_ctrl_offset" -p "armHand:upperarm_l_ik";
	rename -uid "CAB4DA5C-479B-0FA1-D107-D6921608E126";
	setAttr ".t" -type "double3" 18.384776310850231 2.1316282072803006e-14 -3.1086244689504383e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999978 1 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0 -39.905703425682425 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:forearm_l_ik_ctrl_dst" -p "armHand:forearm_l_ik_ctrl_offset";
	rename -uid "36853A83-48B5-D873-53E4-1E9342459949";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:forearm_l_ik_ctrl" -p "armHand:forearm_l_ik_ctrl_dst";
	rename -uid "1913CD40-4B28-13E6-F364-998515B475FB";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode fosterParent -n "armHandRNfosterParent1";
	rename -uid "0E94121D-4BE3-DC62-58D4-ADA58B74B33A";
createNode joint -n "armHand:arm_l_ik_pv_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "E7E90328-49A6-9EBC-02AB-0C9E184BC3A3";
	setAttr ".t" -type "double3" 36.74787432172343 -7.1054273576010019e-15 -61.243916113033393 ;
	setAttr ".jo" -type "double3" 0 -8.040193703468038 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:arm_l_ik_pv_ctrl_dst" -p "armHand:arm_l_ik_pv_ctrl_offset";
	rename -uid "34048D1B-47D4-3E3C-6BEC-C093FFF7DCBE";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:arm_l_ik_pv_ctrl" -p "armHand:arm_l_ik_pv_ctrl_dst";
	rename -uid "0182F62C-42FB-0B96-349D-8A9A5E5ADA96";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".lock";
	setAttr -av -k on ".fk";
createNode joint -n "armHand:arm_l_ik_eff_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "F89FBB83-482C-11E9-6C6C-8E8D5F53330E";
	setAttr ".t" -type "double3" 46.714016002058052 7.1054273576010019e-15 4.0450688804232566 ;
	setAttr ".r" -type "double3" 0 -3.1805546814635168e-15 0 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 0 -8.040193703468038 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:arm_l_ik_eff_ctrl_dst" -p "armHand:arm_l_ik_eff_ctrl_offset";
	rename -uid "AC3BA536-4FCB-AF18-6524-B09BE475F047";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:arm_l_ik_eff_ctrl" -p "armHand:arm_l_ik_eff_ctrl_dst";
	rename -uid "64162875-4E06-5A96-6E86-3EB3A6669E44";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 7.1054273576010019e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 7.1054273576010019e-15 1.7763568394002505e-15 ;
	setAttr -k on ".stretch";
	setAttr -k on ".fk";
createNode joint -n "armHand:hand_l_ik_ctrl_offset" -p "armHand:arm_l_ik_eff_ctrl";
	rename -uid "B3BCCC36-425E-62E0-69F9-3194062BCF90";
	setAttr ".t" -type "double3" 0 7.1054273576010019e-15 3.5527136788005009e-15 ;
	setAttr ".s" -type "double3" 1.0000000000000002 1 1.0000000000000002 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:hand_l_ik_ctrl_dst" -p "armHand:hand_l_ik_ctrl_offset";
	rename -uid "18F841E3-4D6B-A50E-2F58-54969BA528AD";
	setAttr ".t" -type "double3" 0 -7.1054273576010019e-15 -1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:hand_l_ik_ctrl" -p "armHand:hand_l_ik_ctrl_dst";
	rename -uid "A6334F1A-488C-690F-B883-8DBFE8DE6D6B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 7.1054273576010019e-15 1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 7.1054273576010019e-15 1.7763568394002505e-15 ;
	setAttr -k on ".fk";
createNode joint -n "armHand:upperarm_l_ik_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "F05E3DED-42E7-C02E-E531-0F911D1217E0";
	setAttr ".t" -type "double3" 10.928021286909598 -7.1054273576010019e-15 8.8817841970012523e-16 ;
	setAttr ".jo" -type "double3" 0 14.339941348491536 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:upperarm_l_ik_ctrl_dst" -p "armHand:upperarm_l_ik_ctrl_offset";
	rename -uid "E39DE6D6-453E-FFE5-E13A-7497F443B00E";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 7.1054273576010019e-15 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:upperarm_l_ik_ctrl" -p "armHand:upperarm_l_ik_ctrl_dst";
	rename -uid "2CACAC58-42B4-D13D-0E56-7EBB4DEFD809";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode joint -n "armHand:upperarm_l_fk_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "8A50E3EF-475E-571D-DEAD-748017E6F3BB";
	setAttr ".t" -type "double3" 10.928021286909598 -7.1054273576010019e-15 8.8817841970012523e-16 ;
	setAttr ".jo" -type "double3" 0 14.339941348491536 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:upperarm_l_fk_ctrl_dst" -p "armHand:upperarm_l_fk_ctrl_offset";
	rename -uid "77EA229C-4A94-96EB-728E-7AAE92B91024";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 7.1054273576010019e-15 4.4408920985006262e-16 ;
	setAttr ".ds" 2;
createNode transform -n "armHand:upperarm_l_fk_ctrl" -p "armHand:upperarm_l_fk_ctrl_dst";
	rename -uid "D1B8931F-47D2-D1B8-8ECB-579B1AFE9C0A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 0 0 4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode joint -n "armHand:index_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "34FFA88C-49B7-EF5B-7282-DABF93F7D7E8";
	setAttr ".t" -type "double3" 2.4204251513175024 0 3.8170228070476409 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_metacarpal_l_ctrl_dst" -p "armHand:index_metacarpal_l_ctrl_offset";
	rename -uid "A05645D4-4A0A-3642-5924-2190D31FF9B7";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_metacarpal_l_ctrl" -p "armHand:index_metacarpal_l_ctrl_dst";
	rename -uid "DFF7C367-4C67-044B-B161-9EA42076A486";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "5A978255-4D10-DF9E-EC88-D09598989489";
	setAttr ".t" -type "double3" 2.4204251513175024 0 0.99999999999999822 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_metacarpal_l_ctrl_dst" -p "armHand:middle_metacarpal_l_ctrl_offset";
	rename -uid "261345A9-498D-EC92-2FAA-0394CFD32A9C";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_metacarpal_l_ctrl" -p "armHand:middle_metacarpal_l_ctrl_dst";
	rename -uid "61D88DA2-4ED6-FF34-4F4A-A6A8B745C8B0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "6C8AC42D-40CB-33D6-1FAB-3A954242E624";
	setAttr ".t" -type "double3" 2.4204251513175024 0 -1.9894000860178895 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_metacarpal_l_ctrl_dst" -p "armHand:ring_metacarpal_l_ctrl_offset";
	rename -uid "77AE28DB-4E85-1794-4C39-B480A5EC20E7";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_metacarpal_l_ctrl" -p "armHand:ring_metacarpal_l_ctrl_dst";
	rename -uid "5AFF7DF0-4C9E-4697-B4A8-3C900094C501";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_metacarpal_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "A848507A-4BF9-C3C1-CC36-38B1AE467262";
	setAttr ".t" -type "double3" 2.4204251513175024 0 -4.6247360590146975 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_metacarpal_l_ctrl_dst" -p "armHand:pinky_metacarpal_l_ctrl_offset";
	rename -uid "98527098-459B-84D9-0AE7-A4A513F3A080";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_metacarpal_l_ctrl" -p "armHand:pinky_metacarpal_l_ctrl_dst";
	rename -uid "C5ADB411-4599-70CE-2064-77AA1CDF738F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:thumb_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "5262F1BC-45D6-C846-6EE4-8C85CA647C3E";
	setAttr ".t" -type "double3" 2.3910973904148278 -3.1960128943719184 5.4535237997636257 ;
	setAttr ".jo" -type "double3" 103.83871875572878 -22.567454082589315 -32.696163405213255 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_01_l_ctrl_dst" -p "armHand:thumb_01_l_ctrl_offset";
	rename -uid "0696AE6B-46F0-6612-E818-0088DAD0F50E";
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_01_l_ctrl" -p "armHand:thumb_01_l_ctrl_dst";
	rename -uid "9C2BA926-47DB-3EB8-4D51-278FEA30D4C0";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:thumb_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "0CB5ACEE-4DC8-DF48-FDB5-4997188AFB82";
	setAttr ".t" -type "double3" 4.8250476238063911 0 1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_02_l_ctrl_dst" -p "armHand:thumb_02_l_ctrl_offset";
	rename -uid "58843CDE-462C-FAC5-31BD-ACA14ECB84E8";
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_02_l_ctrl" -p "armHand:thumb_02_l_ctrl_dst";
	rename -uid "4BC92BD3-45D1-5C33-9668-14B517E4CBB2";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 7.1054273576010019e-15 0 1.4210854715202004e-14 ;
	setAttr ".sp" -type "double3" 7.1054273576010019e-15 0 1.4210854715202004e-14 ;
createNode joint -n "armHand:thumb_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "1C8CE312-4A61-2CBB-8560-3CA12434DB4C";
	setAttr ".t" -type "double3" 4.8250476238064053 0 1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999989 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:thumb_03_l_ctrl_dst" -p "armHand:thumb_03_l_ctrl_offset";
	rename -uid "CBCEA9A4-4407-2E21-5761-85BC60DD87C8";
	setAttr ".ds" 2;
createNode transform -n "armHand:thumb_03_l_ctrl" -p "armHand:thumb_03_l_ctrl_dst";
	rename -uid "C6E00B15-4989-8C24-BEFC-7FB9AB99F4B8";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.4210854715202004e-14 7.1054273576010019e-15 0 ;
	setAttr ".sp" -type "double3" -1.4210854715202004e-14 7.1054273576010019e-15 0 ;
createNode joint -n "armHand:pinky_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "3F7C6D24-4235-4ADD-4AFA-188850E9D458";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_01_l_ctrl_dst" -p "armHand:pinky_01_l_ctrl_offset";
	rename -uid "21A92ADF-4912-7C62-844D-B0A06A3C4462";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_01_l_ctrl" -p "armHand:pinky_01_l_ctrl_dst";
	rename -uid "C90EBAC2-4989-2396-7E43-30BAF4C06BEF";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "261DBCA6-464A-325D-80DF-12868815A483";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_02_l_ctrl_dst" -p "armHand:pinky_02_l_ctrl_offset";
	rename -uid "58834735-4C91-22AD-62E6-F9BA3AB4077D";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_02_l_ctrl" -p "armHand:pinky_02_l_ctrl_dst";
	rename -uid "987C39B2-491D-24FF-7F16-7285F3244A36";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:pinky_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "6CE6754B-40AF-9DB8-BBF6-AB8A37654024";
	setAttr ".t" -type "double3" 3 0 -3.5527136788005009e-15 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:pinky_03_l_ctrl_dst" -p "armHand:pinky_03_l_ctrl_offset";
	rename -uid "0F3F6B43-434A-377C-2B88-58A9C6A4D38E";
	setAttr ".ds" 2;
createNode transform -n "armHand:pinky_03_l_ctrl" -p "armHand:pinky_03_l_ctrl_dst";
	rename -uid "655C8FD9-4196-A174-DA16-84B78BB7F33F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "9DDBDF53-4C09-0AE1-8167-80A9317F0249";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_01_l_ctrl_dst" -p "armHand:ring_01_l_ctrl_offset";
	rename -uid "0650F00F-4818-D5BE-FD28-979708B8A7B9";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_01_l_ctrl" -p "armHand:ring_01_l_ctrl_dst";
	rename -uid "479892B8-4175-2016-8C41-45A4265E8788";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "3C5C9050-40F7-85C1-3CC5-C1ADF566A614";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_02_l_ctrl_dst" -p "armHand:ring_02_l_ctrl_offset";
	rename -uid "C64AEE3C-4348-3D53-A866-9B958F6ABA3A";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_02_l_ctrl" -p "armHand:ring_02_l_ctrl_dst";
	rename -uid "987DF0D0-40F9-B4B3-8A19-A1B5244BA4DE";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:ring_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "70B519FA-4ED8-D4E9-927D-ACAB4BC4A0BD";
	setAttr ".t" -type "double3" 3 0 -3.5527136788005009e-15 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:ring_03_l_ctrl_dst" -p "armHand:ring_03_l_ctrl_offset";
	rename -uid "CD22A12C-41FF-CAF0-C89E-6DA1A2CDFBDE";
	setAttr ".ds" 2;
createNode transform -n "armHand:ring_03_l_ctrl" -p "armHand:ring_03_l_ctrl_dst";
	rename -uid "B5958369-44E6-DE80-625D-2BAEFC0518C6";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "7601964E-4F1F-5904-C611-1F9F2B184E4F";
	setAttr ".t" -type "double3" 7 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_01_l_ctrl_dst" -p "armHand:middle_01_l_ctrl_offset";
	rename -uid "AB82C3B8-4C1E-3FBE-5720-E69FCF1A321F";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_01_l_ctrl" -p "armHand:middle_01_l_ctrl_dst";
	rename -uid "3B9FBAF5-41F5-6AFA-084D-0E92CED3094A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "72914A09-4D7B-1C6B-375B-02994DD8CAEF";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_02_l_ctrl_dst" -p "armHand:middle_02_l_ctrl_offset";
	rename -uid "7545CBAC-494B-BA26-5FF2-848EA390D4AE";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_02_l_ctrl" -p "armHand:middle_02_l_ctrl_dst";
	rename -uid "6A62394D-4C08-2AEA-B3C8-099A81C99DC4";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:middle_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "2E0B1DD4-4A5B-C73B-A4C3-F48693B3F34B";
	setAttr ".t" -type "double3" 3 0 -3.5527136788005009e-15 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:middle_03_l_ctrl_dst" -p "armHand:middle_03_l_ctrl_offset";
	rename -uid "4D4A6183-47F5-1902-7DBA-09A00A50259B";
	setAttr ".ds" 2;
createNode transform -n "armHand:middle_03_l_ctrl" -p "armHand:middle_03_l_ctrl_dst";
	rename -uid "8C8B0371-4135-F966-1843-CE96CBD38231";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_01_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "6A49F786-4343-7DDA-A3F8-D292AC16EA38";
	setAttr ".t" -type "double3" 7 0 -1.7763568394002505e-15 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_01_l_ctrl_dst" -p "armHand:index_01_l_ctrl_offset";
	rename -uid "E56A9A21-47A4-421D-98DF-E8A8E1337BB0";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_01_l_ctrl" -p "armHand:index_01_l_ctrl_dst";
	rename -uid "B08B1D57-4BFB-9D17-2B6B-398AD4F27D5B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_02_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "24889F51-4EF7-5664-5704-D392EEE593A2";
	setAttr ".t" -type "double3" 4 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_02_l_ctrl_dst" -p "armHand:index_02_l_ctrl_offset";
	rename -uid "B018C641-4F2E-C1FD-C81E-1CA3640705D8";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_02_l_ctrl" -p "armHand:index_02_l_ctrl_dst";
	rename -uid "34C22D2C-4BAA-B57B-A4F6-3FA797F848C7";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "armHand:index_03_l_ctrl_offset" -p "armHandRNfosterParent1";
	rename -uid "28883951-4990-F6DF-C1F1-7D9F5D095C21";
	setAttr ".t" -type "double3" 3 0 0 ;
	setAttr ".jo" -type "double3" 0 3.1805546814635168e-15 0 ;
	setAttr ".ds" 2;
createNode joint -n "armHand:index_03_l_ctrl_dst" -p "armHand:index_03_l_ctrl_offset";
	rename -uid "A697704D-4750-5C88-B4DE-79820952DE63";
	setAttr ".ds" 2;
createNode transform -n "armHand:index_03_l_ctrl" -p "armHand:index_03_l_ctrl_dst";
	rename -uid "5DBBBDB2-428D-0153-BA0F-3C8F7963AD5C";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode lightLinker -s -n "lightLinker1";
	rename -uid "161535DF-475A-6FBA-753D-9DBE2C6D833A";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "05786E13-4A3A-60FB-8976-C6A831E152D0";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "A9F5F4A7-4491-0419-69D2-33BC2CA88CFF";
createNode displayLayerManager -n "layerManager";
	rename -uid "FEAC366C-441B-D2F3-3154-52925C61B291";
createNode displayLayer -n "defaultLayer";
	rename -uid "DBB2EE64-431C-86D3-B160-A7BC82BFFCE9";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "704B8E3E-4A6D-A15F-659C-13B5315D318F";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "B6FDF1CC-4101-C685-CB1D-319D5117CBCF";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "75DCE1DA-4508-9E83-CAA5-AA87C131EBB5";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "19D6A22B-4619-2FBE-95B0-158FC7FEE1FA";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "334CCFA5-48FF-0DB0-755D-589EB4AFBDCF";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "A17CF42A-489F-FD7D-257C-E7AC421D5696";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode reference -n "armHandRN";
	rename -uid "FB84443D-48F0-B25D-8C7E-3299B50B6EC9";
	setAttr -s 260 ".phl";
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
	setAttr ".phl[229]" 0;
	setAttr ".phl[230]" 0;
	setAttr ".phl[231]" 0;
	setAttr ".phl[232]" 0;
	setAttr ".phl[233]" 0;
	setAttr ".phl[234]" 0;
	setAttr ".phl[235]" 0;
	setAttr ".phl[236]" 0;
	setAttr ".phl[237]" 0;
	setAttr ".phl[238]" 0;
	setAttr ".phl[239]" 0;
	setAttr ".phl[240]" 0;
	setAttr ".phl[241]" 0;
	setAttr ".phl[242]" 0;
	setAttr ".phl[243]" 0;
	setAttr ".phl[244]" 0;
	setAttr ".phl[245]" 0;
	setAttr ".phl[246]" 0;
	setAttr ".phl[247]" 0;
	setAttr ".phl[248]" 0;
	setAttr ".phl[249]" 0;
	setAttr ".phl[250]" 0;
	setAttr ".phl[251]" 0;
	setAttr ".phl[252]" 0;
	setAttr ".phl[253]" 0;
	setAttr ".phl[254]" 0;
	setAttr ".phl[255]" 0;
	setAttr ".phl[256]" 0;
	setAttr ".phl[257]" 0;
	setAttr ".phl[258]" 0;
	setAttr ".phl[259]" 0;
	setAttr ".phl[260]" 0;
	setAttr ".ed" -type "dataReferenceEdits" 
		"armHandRN"
		"armHandRN" 0
		"armHandRN" 284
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
		0 "|armHandRNfosterParent1|armHand:thumb_01_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:pinky_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:ring_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:middle_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:index_metacarpal_l_ctrl_offset" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:upperarm_l_fk_ctrl_offset" "|armHand:clavicle_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:upperarm_l_ik_ctrl_offset" "|armHand:clavicle_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:arm_l_ik_eff_ctrl_offset" "|armHand:clavicle_l" 
		"-s -r "
		0 "|armHandRNfosterParent1|armHand:arm_l_ik_pv_ctrl_offset" "|armHand:clavicle_l" 
		"-s -r "
		2 "|armHand:clavicle_l" "rotate" " -type \"double3\" 0 0 0"
		5 3 "armHandRN" "|armHand:clavicle_l.scale" "armHandRN.placeHolderList[1]" 
		""
		5 3 "armHandRN" "|armHand:clavicle_l.scale" "armHandRN.placeHolderList[2]" 
		""
		5 3 "armHandRN" "|armHand:clavicle_l.scale" "armHandRN.placeHolderList[3]" 
		""
		5 3 "armHandRN" "|armHand:clavicle_l.scale" "armHandRN.placeHolderList[4]" 
		""
		5 3 "armHandRN" "|armHand:clavicle_l.scale" "armHandRN.placeHolderList[5]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.scaleX" "armHandRN.placeHolderList[6]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.scaleY" "armHandRN.placeHolderList[7]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.scaleZ" "armHandRN.placeHolderList[8]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.translateX" 
		"armHandRN.placeHolderList[9]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.translateY" 
		"armHandRN.placeHolderList[10]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.translateZ" 
		"armHandRN.placeHolderList[11]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.rotateX" "armHandRN.placeHolderList[12]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.rotateY" "armHandRN.placeHolderList[13]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l.rotateZ" "armHandRN.placeHolderList[14]" 
		""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.scaleX" 
		"armHandRN.placeHolderList[15]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.scaleY" 
		"armHandRN.placeHolderList[16]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.scaleZ" 
		"armHandRN.placeHolderList[17]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.translateX" 
		"armHandRN.placeHolderList[18]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.translateY" 
		"armHandRN.placeHolderList[19]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.translateZ" 
		"armHandRN.placeHolderList[20]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.rotateX" 
		"armHandRN.placeHolderList[21]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.rotateY" 
		"armHandRN.placeHolderList[22]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l.rotateZ" 
		"armHandRN.placeHolderList[23]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[24]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[25]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[26]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[27]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[28]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[29]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[30]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[31]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[32]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[33]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[34]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[35]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[36]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[37]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scale" 
		"armHandRN.placeHolderList[38]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scaleX" 
		"armHandRN.placeHolderList[39]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scaleY" 
		"armHandRN.placeHolderList[40]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.scaleZ" 
		"armHandRN.placeHolderList[41]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.translateX" 
		"armHandRN.placeHolderList[42]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.translateY" 
		"armHandRN.placeHolderList[43]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.translateZ" 
		"armHandRN.placeHolderList[44]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.rotateX" 
		"armHandRN.placeHolderList[45]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.rotateY" 
		"armHandRN.placeHolderList[46]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l.rotateZ" 
		"armHandRN.placeHolderList[47]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scale" 
		"armHandRN.placeHolderList[48]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scale" 
		"armHandRN.placeHolderList[49]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scale" 
		"armHandRN.placeHolderList[50]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[51]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[52]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[53]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[54]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[55]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[56]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[57]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[58]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[59]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scale" 
		"armHandRN.placeHolderList[60]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scale" 
		"armHandRN.placeHolderList[61]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scale" 
		"armHandRN.placeHolderList[62]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scaleX" 
		"armHandRN.placeHolderList[63]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scaleY" 
		"armHandRN.placeHolderList[64]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.scaleZ" 
		"armHandRN.placeHolderList[65]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.rotateX" 
		"armHandRN.placeHolderList[66]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.rotateY" 
		"armHandRN.placeHolderList[67]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.rotateZ" 
		"armHandRN.placeHolderList[68]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.translateX" 
		"armHandRN.placeHolderList[69]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.translateY" 
		"armHandRN.placeHolderList[70]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l.translateZ" 
		"armHandRN.placeHolderList[71]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scale" 
		"armHandRN.placeHolderList[72]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scale" 
		"armHandRN.placeHolderList[73]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scale" 
		"armHandRN.placeHolderList[74]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scaleX" 
		"armHandRN.placeHolderList[75]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scaleY" 
		"armHandRN.placeHolderList[76]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.scaleZ" 
		"armHandRN.placeHolderList[77]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.rotateX" 
		"armHandRN.placeHolderList[78]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.rotateY" 
		"armHandRN.placeHolderList[79]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.rotateZ" 
		"armHandRN.placeHolderList[80]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.translateX" 
		"armHandRN.placeHolderList[81]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.translateY" 
		"armHandRN.placeHolderList[82]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l.translateZ" 
		"armHandRN.placeHolderList[83]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.scaleX" 
		"armHandRN.placeHolderList[84]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.scaleY" 
		"armHandRN.placeHolderList[85]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.scaleZ" 
		"armHandRN.placeHolderList[86]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.rotateX" 
		"armHandRN.placeHolderList[87]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.rotateY" 
		"armHandRN.placeHolderList[88]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.rotateZ" 
		"armHandRN.placeHolderList[89]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.translateX" 
		"armHandRN.placeHolderList[90]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.translateY" 
		"armHandRN.placeHolderList[91]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:index_metacarpal_l|armHand:index_01_l|armHand:index_02_l|armHand:index_03_l.translateZ" 
		"armHandRN.placeHolderList[92]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scale" 
		"armHandRN.placeHolderList[93]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scale" 
		"armHandRN.placeHolderList[94]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scale" 
		"armHandRN.placeHolderList[95]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[96]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[97]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[98]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[99]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[100]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[101]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[102]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[103]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[104]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scale" 
		"armHandRN.placeHolderList[105]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scale" 
		"armHandRN.placeHolderList[106]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scale" 
		"armHandRN.placeHolderList[107]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scaleX" 
		"armHandRN.placeHolderList[108]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scaleY" 
		"armHandRN.placeHolderList[109]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.scaleZ" 
		"armHandRN.placeHolderList[110]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.rotateX" 
		"armHandRN.placeHolderList[111]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.rotateY" 
		"armHandRN.placeHolderList[112]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.rotateZ" 
		"armHandRN.placeHolderList[113]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.translateX" 
		"armHandRN.placeHolderList[114]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.translateY" 
		"armHandRN.placeHolderList[115]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l.translateZ" 
		"armHandRN.placeHolderList[116]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scale" 
		"armHandRN.placeHolderList[117]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scale" 
		"armHandRN.placeHolderList[118]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scale" 
		"armHandRN.placeHolderList[119]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scaleX" 
		"armHandRN.placeHolderList[120]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scaleY" 
		"armHandRN.placeHolderList[121]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.scaleZ" 
		"armHandRN.placeHolderList[122]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.rotateX" 
		"armHandRN.placeHolderList[123]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.rotateY" 
		"armHandRN.placeHolderList[124]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.rotateZ" 
		"armHandRN.placeHolderList[125]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.translateX" 
		"armHandRN.placeHolderList[126]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.translateY" 
		"armHandRN.placeHolderList[127]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l.translateZ" 
		"armHandRN.placeHolderList[128]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.scaleX" 
		"armHandRN.placeHolderList[129]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.scaleY" 
		"armHandRN.placeHolderList[130]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.scaleZ" 
		"armHandRN.placeHolderList[131]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.rotateX" 
		"armHandRN.placeHolderList[132]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.rotateY" 
		"armHandRN.placeHolderList[133]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.rotateZ" 
		"armHandRN.placeHolderList[134]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.translateX" 
		"armHandRN.placeHolderList[135]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.translateY" 
		"armHandRN.placeHolderList[136]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:middle_metacarpal_l|armHand:middle_01_l|armHand:middle_02_l|armHand:middle_03_l.translateZ" 
		"armHandRN.placeHolderList[137]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scale" 
		"armHandRN.placeHolderList[138]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scale" 
		"armHandRN.placeHolderList[139]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scale" 
		"armHandRN.placeHolderList[140]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[141]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[142]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[143]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[144]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[145]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[146]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[147]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[148]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[149]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scale" 
		"armHandRN.placeHolderList[150]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scale" 
		"armHandRN.placeHolderList[151]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scale" 
		"armHandRN.placeHolderList[152]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scaleX" 
		"armHandRN.placeHolderList[153]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scaleY" 
		"armHandRN.placeHolderList[154]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.scaleZ" 
		"armHandRN.placeHolderList[155]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.rotateX" 
		"armHandRN.placeHolderList[156]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.rotateY" 
		"armHandRN.placeHolderList[157]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.rotateZ" 
		"armHandRN.placeHolderList[158]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.translateX" 
		"armHandRN.placeHolderList[159]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.translateY" 
		"armHandRN.placeHolderList[160]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l.translateZ" 
		"armHandRN.placeHolderList[161]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scale" 
		"armHandRN.placeHolderList[162]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scale" 
		"armHandRN.placeHolderList[163]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scale" 
		"armHandRN.placeHolderList[164]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scaleX" 
		"armHandRN.placeHolderList[165]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scaleY" 
		"armHandRN.placeHolderList[166]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.scaleZ" 
		"armHandRN.placeHolderList[167]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.rotateX" 
		"armHandRN.placeHolderList[168]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.rotateY" 
		"armHandRN.placeHolderList[169]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.rotateZ" 
		"armHandRN.placeHolderList[170]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.translateX" 
		"armHandRN.placeHolderList[171]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.translateY" 
		"armHandRN.placeHolderList[172]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l.translateZ" 
		"armHandRN.placeHolderList[173]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.scaleX" 
		"armHandRN.placeHolderList[174]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.scaleY" 
		"armHandRN.placeHolderList[175]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.scaleZ" 
		"armHandRN.placeHolderList[176]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.rotateX" 
		"armHandRN.placeHolderList[177]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.rotateY" 
		"armHandRN.placeHolderList[178]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.rotateZ" 
		"armHandRN.placeHolderList[179]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.translateX" 
		"armHandRN.placeHolderList[180]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.translateY" 
		"armHandRN.placeHolderList[181]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:ring_metacarpal_l|armHand:ring_01_l|armHand:ring_02_l|armHand:ring_03_l.translateZ" 
		"armHandRN.placeHolderList[182]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scale" 
		"armHandRN.placeHolderList[183]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scale" 
		"armHandRN.placeHolderList[184]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scale" 
		"armHandRN.placeHolderList[185]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scaleX" 
		"armHandRN.placeHolderList[186]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scaleY" 
		"armHandRN.placeHolderList[187]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.scaleZ" 
		"armHandRN.placeHolderList[188]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.rotateX" 
		"armHandRN.placeHolderList[189]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.rotateY" 
		"armHandRN.placeHolderList[190]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.rotateZ" 
		"armHandRN.placeHolderList[191]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.translateX" 
		"armHandRN.placeHolderList[192]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.translateY" 
		"armHandRN.placeHolderList[193]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l.translateZ" 
		"armHandRN.placeHolderList[194]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scale" 
		"armHandRN.placeHolderList[195]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scale" 
		"armHandRN.placeHolderList[196]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scale" 
		"armHandRN.placeHolderList[197]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scaleX" 
		"armHandRN.placeHolderList[198]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scaleY" 
		"armHandRN.placeHolderList[199]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.scaleZ" 
		"armHandRN.placeHolderList[200]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.rotateX" 
		"armHandRN.placeHolderList[201]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.rotateY" 
		"armHandRN.placeHolderList[202]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.rotateZ" 
		"armHandRN.placeHolderList[203]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.translateX" 
		"armHandRN.placeHolderList[204]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.translateY" 
		"armHandRN.placeHolderList[205]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l.translateZ" 
		"armHandRN.placeHolderList[206]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scale" 
		"armHandRN.placeHolderList[207]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scale" 
		"armHandRN.placeHolderList[208]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scale" 
		"armHandRN.placeHolderList[209]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scaleX" 
		"armHandRN.placeHolderList[210]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scaleY" 
		"armHandRN.placeHolderList[211]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.scaleZ" 
		"armHandRN.placeHolderList[212]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.rotateX" 
		"armHandRN.placeHolderList[213]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.rotateY" 
		"armHandRN.placeHolderList[214]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.rotateZ" 
		"armHandRN.placeHolderList[215]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.translateX" 
		"armHandRN.placeHolderList[216]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.translateY" 
		"armHandRN.placeHolderList[217]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l.translateZ" 
		"armHandRN.placeHolderList[218]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.scaleX" 
		"armHandRN.placeHolderList[219]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.scaleY" 
		"armHandRN.placeHolderList[220]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.scaleZ" 
		"armHandRN.placeHolderList[221]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.rotateX" 
		"armHandRN.placeHolderList[222]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.rotateY" 
		"armHandRN.placeHolderList[223]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.rotateZ" 
		"armHandRN.placeHolderList[224]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.translateX" 
		"armHandRN.placeHolderList[225]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.translateY" 
		"armHandRN.placeHolderList[226]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:pinky_metacarpal_l|armHand:pinky_01_l|armHand:pinky_02_l|armHand:pinky_03_l.translateZ" 
		"armHandRN.placeHolderList[227]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scale" 
		"armHandRN.placeHolderList[228]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scale" 
		"armHandRN.placeHolderList[229]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scale" 
		"armHandRN.placeHolderList[230]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scaleX" 
		"armHandRN.placeHolderList[231]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scaleY" 
		"armHandRN.placeHolderList[232]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.scaleZ" 
		"armHandRN.placeHolderList[233]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.rotateX" 
		"armHandRN.placeHolderList[234]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.rotateY" 
		"armHandRN.placeHolderList[235]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.rotateZ" 
		"armHandRN.placeHolderList[236]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.translateX" 
		"armHandRN.placeHolderList[237]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.translateY" 
		"armHandRN.placeHolderList[238]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l.translateZ" 
		"armHandRN.placeHolderList[239]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scale" 
		"armHandRN.placeHolderList[240]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scale" 
		"armHandRN.placeHolderList[241]" ""
		5 3 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scale" 
		"armHandRN.placeHolderList[242]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scaleX" 
		"armHandRN.placeHolderList[243]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scaleY" 
		"armHandRN.placeHolderList[244]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.scaleZ" 
		"armHandRN.placeHolderList[245]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.rotateX" 
		"armHandRN.placeHolderList[246]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.rotateY" 
		"armHandRN.placeHolderList[247]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.rotateZ" 
		"armHandRN.placeHolderList[248]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.translateX" 
		"armHandRN.placeHolderList[249]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.translateY" 
		"armHandRN.placeHolderList[250]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l.translateZ" 
		"armHandRN.placeHolderList[251]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.scaleX" 
		"armHandRN.placeHolderList[252]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.scaleY" 
		"armHandRN.placeHolderList[253]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.scaleZ" 
		"armHandRN.placeHolderList[254]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.rotateX" 
		"armHandRN.placeHolderList[255]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.rotateY" 
		"armHandRN.placeHolderList[256]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.rotateZ" 
		"armHandRN.placeHolderList[257]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.translateX" 
		"armHandRN.placeHolderList[258]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.translateY" 
		"armHandRN.placeHolderList[259]" ""
		5 4 "armHandRN" "|armHand:clavicle_l|armHand:upperarm_l|armHand:forearm_l|armHand:hand_l|armHand:thumb_01_l|armHand:thumb_02_l|armHand:thumb_03_l.translateZ" 
		"armHandRN.placeHolderList[260]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode multMatrix -n "armHand:index_metacarpal_l_ctrl_matrixSum";
	rename -uid "B374FEBB-4AE3-594D-9B06-C1B87B15AA64";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_01_l_ctrl_matrixSum";
	rename -uid "EB0D8DA3-4E27-9098-3014-38BCDE8CAE96";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_02_l_ctrl_matrixSum";
	rename -uid "D89E3522-4144-310C-2BC9-178CBA8FAC75";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_03_l_ctrl_matrixSum";
	rename -uid "7E922A25-4851-55B1-3876-189F444EB730";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_metacarpal_l_sdk_sdk_matrixSum";
	rename -uid "3288EF15-4657-8AE1-CC93-44A8085AD242";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_01_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "F1C591D6-46DD-226B-2551-39BEDF683E3F";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_01_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "D1A061DA-40BA-6BC0-5A76-CE9B2DCF2589";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_01_l_sdk_sdk_matrixSum";
	rename -uid "DA991B81-4FC4-D709-5FF3-558A5478D645";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_02_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "38FC33B9-4FCA-61C1-A324-2EA924C753A3";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_02_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "5F5E51E8-42EC-D7D3-1981-05845FD838CF";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_02_l_sdk_sdk_matrixSum";
	rename -uid "6D04ADE8-44DB-24AE-A3D7-ABAB7A4EBC5A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_03_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "881AC71D-47FE-C03D-FC5D-7381DD039EB4";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_03_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "31A5E9D4-4B5B-18BB-D679-B1ABAE1682F9";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:index_03_l_sdk_sdk_matrixSum";
	rename -uid "37690B4E-44AE-36AC-A0BD-B29D948B09AC";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm";
	rename -uid "D61EBCE5-4EE2-373D-C067-62AAC77F752F";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "CD849944-45DF-170A-7C2E-868F165DD320";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_metacarpal_l_sdk_sdk_constrainR_mm";
	rename -uid "E4E1E836-46C0-E0E8-68AF-E584426B7D48";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_metacarpal_l_sdk_sdk_constrainR_dm";
	rename -uid "C4BF5468-444C-FB15-4B7A-5F9418876540";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "3C0FE8D3-446C-BB7F-ECB0-1E9FDB2852E7";
createNode composeMatrix -n "armHand:index_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "295C08A7-45E3-895F-B5DC-D5BB81A00161";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "CF9EA823-4256-DA3C-C9D8-C5AB4B7620E5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "2AD51D16-4833-3C01-15C9-82A2EBE648B1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "FB499B9D-4D13-30EA-02CF-9BBC09DDE5F0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "CD666D45-46FC-A2FF-704C-E2A469FF6C4B";
createNode composeMatrix -n "armHand:index_01_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "9E5042E5-48AA-F4A3-9792-8CAC41E0D99F";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "95A66195-40EB-8618-B572-C8915890BC8B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "50763C2C-4F6B-1732-8678-ACBDB6BF7DC3";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "45985F14-4D56-511E-71DF-3C8D67702F1E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "71152DC3-4277-1DFF-8280-668158382123";
createNode composeMatrix -n "armHand:index_01_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "B13EBDAC-4127-38B5-2FF8-CE854E1C9514";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "761D0E1A-40D8-5414-5AC6-919B012B4AAE";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_01_l_sdk_sdk_constrainR_mm";
	rename -uid "51F20398-470B-F588-5496-B1AC2E9A7650";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_01_l_sdk_sdk_constrainR_dm";
	rename -uid "6DBE1F0F-4797-6230-4252-7A985BE186A1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "28DC51CB-4CCC-D3A9-E05C-D5B5DAFB0900";
createNode composeMatrix -n "armHand:index_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "DC6CB6EC-4210-2730-26CD-518F13AA7264";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "ACD7A200-47D9-E123-C8DF-C2879257547B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "A147F7A7-4A1C-5550-05D6-ED84C840E761";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "80E8B886-4BE4-640B-748B-55B878CB3F68";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "11466A6A-48BC-39BA-72EF-1B845530FC19";
createNode composeMatrix -n "armHand:index_02_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "5C5D016E-4AD9-94E4-E435-9B8B4A079EC9";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "6B8361A4-42D6-F4E1-E75B-46883D86B841";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "031C3543-41F9-493D-D082-42978BEC652B";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "F7476588-4709-4341-0EBD-A5AE7E37CB36";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "71E064C5-4204-8268-27AC-20919A9C6A8A";
createNode composeMatrix -n "armHand:index_02_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "266CF59F-4FC5-85C0-DFA9-D48834844ADF";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "E7112A51-445C-AC23-5988-B4AB79EB3AD6";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_02_l_sdk_sdk_constrainR_mm";
	rename -uid "1FB77A0A-48C0-54BE-254E-BF8B88FC1010";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_02_l_sdk_sdk_constrainR_dm";
	rename -uid "7EFC30A7-40F7-1D23-E65C-E58D808E24B1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "E15A6F61-46A2-C16B-4153-94A6E318BEDE";
createNode composeMatrix -n "armHand:index_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "CA3AF032-43C4-1146-A568-C088B6AA3CD9";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "BF939E6F-49CD-B6C5-92D5-7B9EECA7C171";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "7015E382-4830-5AFA-CD1D-DB82295D9C5F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "25364D93-42B1-7BB3-74DE-289B65F9A649";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "47EFDCB0-4466-2425-40B9-4F87BA5F2B38";
createNode composeMatrix -n "armHand:index_03_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "3A751193-4B9F-B358-90D6-D18CD2BDEE23";
createNode multiplyDivide -n "multiplyDivide9";
	rename -uid "A186B069-463E-BC17-1002-039B943E9A14";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "FB31312F-4AD7-FAF9-588D-D09B38AB0EE4";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "6CB4FC91-4722-5851-D417-E1A08C442DC3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "EF44D945-492B-954A-11C0-A29473BDF947";
createNode composeMatrix -n "armHand:index_03_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "9BC33B61-4BF1-E198-9E51-348C8A1F80D4";
createNode multiplyDivide -n "multiplyDivide10";
	rename -uid "40D2205C-4683-A2E0-6138-8C82AA911CC2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:index_03_l_sdk_sdk_constrainR_mm";
	rename -uid "726B1927-40D9-5810-1269-1D89DBB123F9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_03_l_sdk_sdk_constrainR_dm";
	rename -uid "F5339861-4215-441D-0A95-18A3A38BFE75";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "237D117E-4EFC-B01F-AAEC-5CA7FD0872D4";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm";
	rename -uid "CAB38016-4686-5B1E-9AD0-1CA21A1E4E0F";
createNode multiplyDivide -n "multiplyDivide11";
	rename -uid "EF798E2C-4257-4548-A605-ED856D3E86CB";
createNode multiplyDivide -n "multiplyDivide12";
	rename -uid "85497BDC-4169-0876-1782-B0A63AE7140C";
createNode multMatrix -n "armHand:index_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "682A74AF-49DB-9CBD-615D-3C820649DA20";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "7D0F1D1B-4DD2-5000-DC58-5B917B3569E9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "646AB18F-49F6-EBA4-239F-7DA0AB9E9B98";
createNode composeMatrix -n "armHand:index_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "FB205AC6-4F21-8F3D-CE25-70B15779FD23";
createNode multiplyDivide -n "multiplyDivide13";
	rename -uid "95F98657-4A6E-D461-6384-F0A3EACE5764";
createNode multiplyDivide -n "multiplyDivide14";
	rename -uid "5567FDF8-4611-F990-FFD9-6FA14A234E67";
createNode multMatrix -n "armHand:index_01_l_ctrl_constrainR_mm";
	rename -uid "1385AC00-430F-35E0-EA7A-7FB6C7F7DE12";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_01_l_ctrl_constrainR_dm";
	rename -uid "CD6AAF73-4A23-8B3C-9477-F8B0C9D06022";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix12";
	rename -uid "E938D11D-4D33-086D-C39A-8993ADEA4C1C";
createNode composeMatrix -n "armHand:index_01_l_composeScaleMatrix_cm";
	rename -uid "152CB23E-4E69-8D6A-1A3D-06A8D4E44E15";
createNode multiplyDivide -n "multiplyDivide15";
	rename -uid "811DE7F9-4A56-7A80-8FC5-C58639261D20";
createNode multiplyDivide -n "multiplyDivide16";
	rename -uid "1D91AEC9-4AA8-7967-1F4D-9FB84C52D6ED";
createNode multMatrix -n "armHand:index_02_l_ctrl_constrainR_mm";
	rename -uid "4E557A74-4849-21BB-924B-EDBD8DA28B33";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_02_l_ctrl_constrainR_dm";
	rename -uid "380F7097-4349-B2CA-4372-868FFA244D2D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix13";
	rename -uid "D6FFBAE9-470A-636E-2F0B-58ABDCA9D4E2";
createNode composeMatrix -n "armHand:index_02_l_composeScaleMatrix_cm";
	rename -uid "EBEDF1C8-4051-EC40-534A-49A916BD01FF";
createNode multiplyDivide -n "multiplyDivide17";
	rename -uid "8A7A877E-4412-339D-9BBE-FBB402632809";
createNode multiplyDivide -n "multiplyDivide18";
	rename -uid "DDB1AFA4-4571-7BCB-F4A7-BF858F19D3E9";
createNode multMatrix -n "armHand:index_03_l_ctrl_constrainR_mm";
	rename -uid "D32E3ABC-4788-3B0B-ACE7-6ABF2D8C3D31";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:index_03_l_ctrl_constrainR_dm";
	rename -uid "A48AB9A8-41EC-03E9-2954-74BCB4EC8785";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix14";
	rename -uid "AF5708D3-488B-5FAD-ED8E-68BEB5441B94";
createNode multMatrix -n "armHand:middle_metacarpal_l_ctrl_matrixSum";
	rename -uid "81BA007F-47F3-A09B-A383-7F969BA10507";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_01_l_ctrl_matrixSum";
	rename -uid "E075ACDE-4051-7D6B-5569-BDA36C2459D8";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_02_l_ctrl_matrixSum";
	rename -uid "4BD843BB-423B-B5C8-C25C-9E9E35FF160D";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_03_l_ctrl_matrixSum";
	rename -uid "EFE80059-4987-BD6E-BB82-77AC390254B0";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_metacarpal_l_sdk_sdk_matrixSum";
	rename -uid "1C881356-4727-EA12-6218-DF9265321438";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_01_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "7B7BFECA-4FF9-3A27-EDCF-199998F70B00";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_01_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "62B7E9CC-4063-5587-BD14-16BD10CFB63C";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_01_l_sdk_sdk_matrixSum";
	rename -uid "06EA8004-447B-3E45-E392-2C91FB5AFA46";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_02_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "D3607BB1-490D-208A-9B86-FE8E175C84F9";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_02_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "5A82D0C3-4658-59A2-CA56-B291334420E0";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_02_l_sdk_sdk_matrixSum";
	rename -uid "0707174A-4625-56EC-9F6C-00AF4DE05D1A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_03_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "71803350-460F-D318-CBD9-13988B2F43C4";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_03_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "0B37AE46-4FC7-D4FD-60C6-788C0D85B329";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:middle_03_l_sdk_sdk_matrixSum";
	rename -uid "C255F20E-4E9A-F966-A783-C889139D7833";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm1";
	rename -uid "70D8B9B7-487E-D092-1D15-8098934620CE";
createNode multiplyDivide -n "multiplyDivide19";
	rename -uid "B903FFF7-4AEB-8517-2237-878596AC5D9D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_metacarpal_l_sdk_sdk_constrainR_mm";
	rename -uid "1138D907-4387-66A8-28A3-40B30A9DC71B";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_metacarpal_l_sdk_sdk_constrainR_dm";
	rename -uid "E6789E69-44C6-38DF-8DE8-578614817D62";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix15";
	rename -uid "A8FAE6C3-4F38-5AA6-19F9-FA80F2127D7B";
createNode composeMatrix -n "armHand:middle_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "C2D264DD-4245-CA05-B4BD-0FAD799AFAFD";
createNode multiplyDivide -n "multiplyDivide20";
	rename -uid "1673A555-4D21-114C-6F9C-8F8049F81938";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "0ECFC371-4E58-A9DA-068D-79BCFA1F8E93";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "BF04E41F-4AD6-125C-B525-B4A41A794D0C";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix16";
	rename -uid "E02B0877-4383-5151-A061-C2933864EB68";
createNode composeMatrix -n "armHand:middle_01_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "D885D2CC-4040-2316-0ABE-F7B05748E767";
createNode multiplyDivide -n "multiplyDivide21";
	rename -uid "C7A04119-4EA2-4857-F8E4-F8B730CE0795";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "998CC2E6-419F-6026-B6A4-DFAC07FDA286";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "2C2782E9-497E-2CBB-F55B-ECB37CE607D7";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix17";
	rename -uid "876EB675-4A95-392D-786C-13B92B8A229D";
createNode composeMatrix -n "armHand:middle_01_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "421440B7-4D28-DD8A-3497-A5BE486F1287";
createNode multiplyDivide -n "multiplyDivide22";
	rename -uid "68C98F84-451E-DAF6-A1B4-A08BFD21F5EA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_01_l_sdk_sdk_constrainR_mm";
	rename -uid "DF1E46D6-4C0A-DC50-833B-809D2752606F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_01_l_sdk_sdk_constrainR_dm";
	rename -uid "811D1D01-47B5-2890-248C-51AA104700DF";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix18";
	rename -uid "0E200F05-430E-89EF-605D-D0BD75D691C3";
createNode composeMatrix -n "armHand:middle_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "08BC58D6-499A-A1BF-4D44-8A9344ADF74F";
createNode multiplyDivide -n "multiplyDivide23";
	rename -uid "BEA3DF10-4E21-6730-64C2-599A2D97BF62";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "03771127-4886-E0B6-472B-0181D95AD63D";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "A2667BC2-4652-05CE-25C1-C3B26FE54A37";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix19";
	rename -uid "CF77D257-48EC-B85E-DA1E-71AD9F1CFE01";
createNode composeMatrix -n "armHand:middle_02_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "D9AA6130-49F1-CEA9-1725-9DA18FABBC69";
createNode multiplyDivide -n "multiplyDivide24";
	rename -uid "93F05536-4741-E944-A375-008A7EB97FBA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "B1F68283-46E7-8829-5246-BF89BF2016FD";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "6C63FE29-4620-0156-D506-5FA7FA3A9C01";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix20";
	rename -uid "3795EF26-4B1C-CD22-7188-3992E82B0FF1";
createNode composeMatrix -n "armHand:middle_02_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "B3DB60C1-462E-84AE-D3EB-A3BAE6CDC194";
createNode multiplyDivide -n "multiplyDivide25";
	rename -uid "F9D89DCB-4E5C-0189-8006-25BFBA399DF2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_02_l_sdk_sdk_constrainR_mm";
	rename -uid "45E330E8-4EEB-F009-67C4-158970D56789";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_02_l_sdk_sdk_constrainR_dm";
	rename -uid "B9FE3F41-4066-3FDC-5C04-FA9E8E7F6D49";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix21";
	rename -uid "2EF50D18-4E6C-0E39-2563-4188340BE58D";
createNode composeMatrix -n "armHand:middle_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "4831E837-4B44-66D5-3524-2C94052075C0";
createNode multiplyDivide -n "multiplyDivide26";
	rename -uid "53559760-4319-C6A0-BAAF-6796D2ECE4EA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "5F0081F4-408A-B6F4-3AE3-429339A52F77";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "3396E25D-4A26-C2A6-194E-DC80A4E09AA0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix22";
	rename -uid "0DBDC1A1-4035-1388-CCF9-CEA363B8F49C";
createNode composeMatrix -n "armHand:middle_03_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "58C51B75-424B-462B-AB4E-22969CEA6006";
createNode multiplyDivide -n "multiplyDivide27";
	rename -uid "3AF4A7B0-46E8-7C8D-B39B-989070694461";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "8E72CF01-478C-B37C-DC3E-D69C0C524481";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "EBF31B4B-446F-05EC-D6C4-3484F18B6903";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix23";
	rename -uid "9E6BC29E-4814-9FAA-8A36-AE8174DAF345";
createNode composeMatrix -n "armHand:middle_03_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "433E54AA-456D-CFEE-B88C-FAA83F453A8C";
createNode multiplyDivide -n "multiplyDivide28";
	rename -uid "F141BE1B-4F55-2D6E-287E-3FB73DD250E1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:middle_03_l_sdk_sdk_constrainR_mm";
	rename -uid "CC68926F-4CC1-20AC-BFC9-8781A40B375F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_03_l_sdk_sdk_constrainR_dm";
	rename -uid "5EB90A3B-4042-459C-7F15-DB9AE5095D51";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix24";
	rename -uid "C8E250C0-4239-05CA-92EC-0AA3B0384530";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm1";
	rename -uid "69107EE3-412B-F4BE-00AF-D5A50F4444FC";
createNode multiplyDivide -n "multiplyDivide29";
	rename -uid "385F640F-4251-C97B-C971-C3BCF3177DBD";
createNode multiplyDivide -n "multiplyDivide30";
	rename -uid "D4729FC2-4279-205A-ADC8-28BA8CB6109E";
createNode multMatrix -n "armHand:middle_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "38428EDB-41A4-1B22-EC64-F89E345AD338";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "FD12CD43-4D18-BA0D-E14D-48B05C470F55";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix25";
	rename -uid "755AD47B-4CE2-CD33-EBEE-FA9793F1641A";
createNode composeMatrix -n "armHand:middle_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "A0144656-444B-F14E-6A5A-2E933AEC8598";
createNode multiplyDivide -n "multiplyDivide31";
	rename -uid "748A2599-4F8E-814B-48D8-4BA48003F0C6";
createNode multiplyDivide -n "multiplyDivide32";
	rename -uid "4AE413E7-4455-89A3-7F57-2BB1B499C239";
createNode multMatrix -n "armHand:middle_01_l_ctrl_constrainR_mm";
	rename -uid "C3DE6AE9-4321-A15A-FD33-6FAF1DC002EA";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_01_l_ctrl_constrainR_dm";
	rename -uid "2497F9CB-48B0-7D8B-29DE-248195A3FFD8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix26";
	rename -uid "031866AE-46BB-E2D4-1922-48AE318C2767";
createNode composeMatrix -n "armHand:middle_01_l_composeScaleMatrix_cm";
	rename -uid "160CF138-4B69-BDF4-55A8-B09FB8E934CF";
createNode multiplyDivide -n "multiplyDivide33";
	rename -uid "A8147D55-4CCC-7EEF-5040-E8A417EEA854";
createNode multiplyDivide -n "multiplyDivide34";
	rename -uid "47DC1EAC-480C-BF6C-46E8-C792CD7E814E";
createNode multMatrix -n "armHand:middle_02_l_ctrl_constrainR_mm";
	rename -uid "57BC416E-49FE-9F4F-440B-02968E61FB4D";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_02_l_ctrl_constrainR_dm";
	rename -uid "4F94F4AF-4B53-3C53-21A3-3FA37095CE74";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix27";
	rename -uid "2C6506BB-440A-8BE4-9108-2BAD2D738A59";
createNode composeMatrix -n "armHand:middle_02_l_composeScaleMatrix_cm";
	rename -uid "DF1E8C24-4BD9-8C72-84DB-16B6443C6DC3";
createNode multiplyDivide -n "multiplyDivide35";
	rename -uid "925C5877-44DF-CFC0-1364-B4A5B6880D0F";
createNode multiplyDivide -n "multiplyDivide36";
	rename -uid "1AE8E3A4-4834-8832-A521-AFA5018DEB74";
createNode multMatrix -n "armHand:middle_03_l_ctrl_constrainR_mm";
	rename -uid "76AD9187-4C3B-D8B2-E8F9-16AF3B2FF362";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:middle_03_l_ctrl_constrainR_dm";
	rename -uid "4185D81C-49FF-323C-16CD-C2862000CAF3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix28";
	rename -uid "C92479FE-450E-0802-6282-32AEF28A4583";
createNode multMatrix -n "armHand:ring_metacarpal_l_ctrl_matrixSum";
	rename -uid "C18BEC38-4C54-D3F2-3E95-AE84AD7F70EE";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_01_l_ctrl_matrixSum";
	rename -uid "38C8C72C-4A42-ADE7-A7F4-9085E50A0B8A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_02_l_ctrl_matrixSum";
	rename -uid "8F511086-4D5A-D401-A53A-83A6B531B420";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_03_l_ctrl_matrixSum";
	rename -uid "4D6A80F1-4009-0E4D-0BFB-8C8136CFBFC5";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_metacarpal_l_sdk_sdk_matrixSum";
	rename -uid "61970965-4F81-81A8-84A5-AEA53E6D6E7F";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_01_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "23B6C28A-4409-8454-1712-A89373448F2A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_01_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "97044F14-437B-4C20-EDE7-EA8F1023D089";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_01_l_sdk_sdk_matrixSum";
	rename -uid "7C453429-4F26-1832-A7E0-B0909CB284AE";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_02_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "30759882-42E0-F18E-65AD-03B63C9AF16F";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_02_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "E1E8A61C-4381-FFBD-4043-D8B759F9ABC8";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_02_l_sdk_sdk_matrixSum";
	rename -uid "B8B395C9-4948-5FAB-5D9A-5F903DD24850";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_03_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "A8E475D8-4390-E8F2-5C90-5FA03755CD56";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_03_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "29291E59-4EDF-DB2C-BD9F-CCAD96B4BAA4";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:ring_03_l_sdk_sdk_matrixSum";
	rename -uid "677EF3DC-4CD7-1F7F-5CDA-0A9D506230D7";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm2";
	rename -uid "4C4BC584-49B2-C96F-DFA3-C1ABD9AEF337";
createNode multiplyDivide -n "multiplyDivide37";
	rename -uid "0E6F143C-4D44-201B-63DA-3AADD3B95738";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_metacarpal_l_sdk_sdk_constrainR_mm";
	rename -uid "F615519A-4057-2E24-ADB5-A8A2FA23BA1A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_metacarpal_l_sdk_sdk_constrainR_dm";
	rename -uid "BE117004-468F-9CA5-0C30-4C823D6B84A6";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix29";
	rename -uid "712A4630-48E7-CDCE-91FA-3A8D2A50F74D";
createNode composeMatrix -n "armHand:ring_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "A5DFA7B0-4405-0A26-9A6B-F68D84B1E193";
createNode multiplyDivide -n "multiplyDivide38";
	rename -uid "2E91D21C-41F9-8809-61AD-E6ABB37C42BF";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "8AEC31BC-4197-CA0A-CD16-7295A59D3E41";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "9DA24D7A-47F5-120F-5248-289ADF3D1F43";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix30";
	rename -uid "7E36AACA-4C34-EF7E-F7FF-BDBC770FFF84";
createNode composeMatrix -n "armHand:ring_01_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "919EFECC-478A-4704-DFA4-E494E7E6EC00";
createNode multiplyDivide -n "multiplyDivide39";
	rename -uid "A4C6BC5F-494E-B831-D33C-8DAD5D49709A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "016F7267-4F40-0040-B5DD-28B9349334E6";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "1FE4C3D4-4561-5462-F5BF-B8931F75A818";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix31";
	rename -uid "7455F6AC-48B0-CAD4-6B38-D4B609C9673C";
createNode composeMatrix -n "armHand:ring_01_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "0AB41B90-4AE9-B658-240B-59983B0575AE";
createNode multiplyDivide -n "multiplyDivide40";
	rename -uid "0B38F94B-4BEC-8EBA-4FD6-36B492164DF2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_01_l_sdk_sdk_constrainR_mm";
	rename -uid "7B7E8BD9-472E-9E7F-C506-DC958D5037A2";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_01_l_sdk_sdk_constrainR_dm";
	rename -uid "1AAAFAE4-43FD-7085-EC17-13B07A1852A5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix32";
	rename -uid "E4E284DF-46E3-7189-3CA5-5FA7C38454CF";
createNode composeMatrix -n "armHand:ring_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "25095C79-4C27-A545-E215-F9942E4F5FC2";
createNode multiplyDivide -n "multiplyDivide41";
	rename -uid "CF981B53-40F8-393E-FACD-8FA735524950";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "465863C5-4AE4-CD2F-F576-BEB7FEA0DDE8";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "B2C82EE2-436D-F815-A847-F1B1A8F20DAF";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix33";
	rename -uid "E0DE11D1-42AF-B109-4892-1593DB628A60";
createNode composeMatrix -n "armHand:ring_02_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "B9B79D8C-4D61-148D-0415-579D25F3C8C5";
createNode multiplyDivide -n "multiplyDivide42";
	rename -uid "20336CF2-4166-D420-A722-C3BB418E5CD9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "382C0D73-4645-B92E-3624-358ADC2996D6";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "0029B505-45CB-07B7-1E9D-0FBF3D30E269";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix34";
	rename -uid "46858991-4731-54A6-10EC-D8921F308579";
createNode composeMatrix -n "armHand:ring_02_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "9C5E1145-41DE-21D9-D896-12BAC9D941AB";
createNode multiplyDivide -n "multiplyDivide43";
	rename -uid "5D9B0AC8-4C6D-1FE7-DA25-82BD52D81D81";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_02_l_sdk_sdk_constrainR_mm";
	rename -uid "57804CD7-4900-7B29-F416-AC937685AF34";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_02_l_sdk_sdk_constrainR_dm";
	rename -uid "F95D7968-4A45-ED0A-8FD9-8798990EDBF1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix35";
	rename -uid "FC124711-4BED-5D98-E354-91987AD446B6";
createNode composeMatrix -n "armHand:ring_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "722D744B-4097-2713-7D8A-9CB483EDA51D";
createNode multiplyDivide -n "multiplyDivide44";
	rename -uid "5A780E4F-4FB1-4678-69E1-A89D935FD6D8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "57CFFCD5-40EA-661F-CA5B-CD8617B6A788";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "22D07D39-4EEA-CC58-9BCC-EBA113726D4E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix36";
	rename -uid "1F678817-49B0-3B61-F0E5-D09AD2BB6A86";
createNode composeMatrix -n "armHand:ring_03_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "6F270360-4AB3-3160-DF07-F1B700B7F248";
createNode multiplyDivide -n "multiplyDivide45";
	rename -uid "9F9B24D5-4D19-A7AB-AA9D-E4A52F33A0FB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "24FCEA7B-4C93-FDD1-5E26-6CBE13560801";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "E64A6CDE-46CA-7568-F9F9-949885374BCB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix37";
	rename -uid "1AB42AD6-4657-C213-BA5C-A19FA252A80A";
createNode composeMatrix -n "armHand:ring_03_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "E5F52B69-45D4-5E85-D17A-9597911F1C19";
createNode multiplyDivide -n "multiplyDivide46";
	rename -uid "CF82E724-4109-41A6-356E-F6ADFEAF2CB2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:ring_03_l_sdk_sdk_constrainR_mm";
	rename -uid "73BEDB61-47A6-2D2B-BD39-6E85AF8CF954";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_03_l_sdk_sdk_constrainR_dm";
	rename -uid "5E89DBD9-4FA0-CA30-E868-DFAE7656C48B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix38";
	rename -uid "AA87FF34-44AD-4530-BC0E-F1B8C0A5F4EA";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm2";
	rename -uid "3B9C1106-44A6-B4C4-1A83-53A88CFC4077";
createNode multiplyDivide -n "multiplyDivide47";
	rename -uid "6D1D6B0C-4D87-8490-7B43-AFBAF1764DF8";
createNode multiplyDivide -n "multiplyDivide48";
	rename -uid "E65BB9AC-4B06-6B34-DE1C-8CADC6C7BDEA";
createNode multMatrix -n "armHand:ring_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "66481108-4705-1575-5DDB-6BB34B57A204";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "7CA8AB20-4D5D-B0BA-8D22-F6A1FADBA458";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix39";
	rename -uid "493F140A-45DB-15D1-4780-63B09635D590";
createNode composeMatrix -n "armHand:ring_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "5F149A58-4962-0226-B948-B6AC846700B7";
createNode multiplyDivide -n "multiplyDivide49";
	rename -uid "527DA386-46B7-FBF5-B2ED-189D87962562";
createNode multiplyDivide -n "multiplyDivide50";
	rename -uid "03C2B30D-41C8-98B2-B9FD-7090E6BAD15F";
createNode multMatrix -n "armHand:ring_01_l_ctrl_constrainR_mm";
	rename -uid "351F4147-49DA-E201-5DFB-E8B37DC53DD8";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_01_l_ctrl_constrainR_dm";
	rename -uid "A1A28D3E-4F92-99ED-9A5E-09918D662EEC";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix40";
	rename -uid "D127E112-4443-A990-C701-0A8C3D059A88";
createNode composeMatrix -n "armHand:ring_01_l_composeScaleMatrix_cm";
	rename -uid "2A690BD3-4395-668A-50F1-B7A2F7047210";
createNode multiplyDivide -n "multiplyDivide51";
	rename -uid "523A11C1-4C11-10FF-8E98-82A15EEE1C04";
createNode multiplyDivide -n "multiplyDivide52";
	rename -uid "AFF2209D-4BF2-1580-C6AA-338A438AC872";
createNode multMatrix -n "armHand:ring_02_l_ctrl_constrainR_mm";
	rename -uid "C33A8F1A-456C-8121-8015-BF916F6F2DA8";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_02_l_ctrl_constrainR_dm";
	rename -uid "A5739455-4147-F714-4064-63933ACA0545";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix41";
	rename -uid "E2076745-44E4-9F03-8A0A-208E5BE92122";
createNode composeMatrix -n "armHand:ring_02_l_composeScaleMatrix_cm";
	rename -uid "79AF22ED-4718-32D8-3DEC-6096DC496FCC";
createNode multiplyDivide -n "multiplyDivide53";
	rename -uid "9110DE0D-4569-5702-C56D-E093D198D206";
createNode multiplyDivide -n "multiplyDivide54";
	rename -uid "E502CC20-478B-6D73-B450-C293AB35DFE6";
createNode multMatrix -n "armHand:ring_03_l_ctrl_constrainR_mm";
	rename -uid "17D55B5D-4B46-6F9C-F00E-1EA4477A01D0";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:ring_03_l_ctrl_constrainR_dm";
	rename -uid "540EF518-47C9-8AF7-A321-8BBCEC818A9B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix42";
	rename -uid "C276548F-4D67-9BF4-91DB-59B666096E78";
createNode multMatrix -n "armHand:pinky_metacarpal_l_ctrl_matrixSum";
	rename -uid "80E72B0C-49D7-9E57-C7B3-589F5406BC46";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_matrixSum";
	rename -uid "F389F82B-4EF6-2D4C-0C50-F8AF80F934D3";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_matrixSum";
	rename -uid "A2697120-4F40-5DD7-BA52-A6884A96338A";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_matrixSum";
	rename -uid "AC99C331-4706-CAD7-4270-EFAFEA02666E";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_metacarpal_l_sdk_sdk_matrixSum";
	rename -uid "C5305D8F-416C-7ECC-E1CD-A89ECF298E86";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "4BDDAFD4-46D1-93EA-A83A-19B7E2C9B59B";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "435F9092-4974-AA20-F4C2-5AB42889CDC6";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_01_l_sdk_sdk_matrixSum";
	rename -uid "ED0F4146-4AAC-9A09-925C-31865BE6D47E";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "8CEE67B5-4E62-EB9D-796B-3F8FCE641137";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "17926E5A-4985-C8A4-A83C-B2B484E42A5F";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_02_l_sdk_sdk_matrixSum";
	rename -uid "B54F2A7B-4BF9-82B7-5888-E590A6C2BEA9";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "3143D2DA-489E-7056-8603-56BB91E25157";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "8B6E395E-444B-3800-23DB-3EA76A37F32B";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:pinky_03_l_sdk_sdk_matrixSum";
	rename -uid "CE74BB3C-4C21-C169-93CF-EB9B412F6208";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm3";
	rename -uid "3590D023-4C87-EF56-3086-5694B30E9FCE";
createNode multiplyDivide -n "multiplyDivide55";
	rename -uid "BCFD2140-457C-98E9-F417-B68306DCA170";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_mm";
	rename -uid "47F40575-4CBD-0F08-7751-2C825422E268";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_dm";
	rename -uid "E2756C66-4134-BE58-0C63-4EA84FB47A55";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix43";
	rename -uid "35940AC7-4DD7-4727-7880-50AB7B27AD04";
createNode composeMatrix -n "armHand:pinky_metacarpal_l_sdk_composeScaleMatrix_cm";
	rename -uid "797D39DE-4CCB-2EE1-135F-D0887AEBC03D";
createNode multiplyDivide -n "multiplyDivide56";
	rename -uid "ED45BA49-402D-48ED-5F7C-22917C88CE82";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "6D3F5F05-4D87-9084-07B0-68B1F82B8BE3";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "CDBF6422-493F-0AB0-E728-A7B3AE7B1852";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix44";
	rename -uid "204BFC1A-41CD-BA12-862F-7E9BB7740BA0";
createNode composeMatrix -n "armHand:pinky_01_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "1C37D7E0-4B69-1140-01F5-CCA191DB80F1";
createNode multiplyDivide -n "multiplyDivide57";
	rename -uid "20058DD2-4CCE-8BBB-E442-52BFCF79F567";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "E437C897-4F82-2C48-70C2-67BF510475E7";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "91AA1B42-4A26-40C8-85CC-D9A2875E27F2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix45";
	rename -uid "EAE36C32-4F0B-75B8-EEE9-E88779A5C537";
createNode composeMatrix -n "armHand:pinky_01_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "8CADFA78-4A8D-7A34-139A-5B8BB9363BF3";
createNode multiplyDivide -n "multiplyDivide58";
	rename -uid "43C755D7-4069-E914-95AF-809B21817D17";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_01_l_sdk_sdk_constrainR_mm";
	rename -uid "46D00E59-4B12-4F0D-7B7F-F2A22FA91D9C";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_01_l_sdk_sdk_constrainR_dm";
	rename -uid "C5DF3B37-4FA6-7485-76DF-F39CDBF54721";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix46";
	rename -uid "C0819B1F-4F7A-03C6-92F0-A7959AA145A8";
createNode composeMatrix -n "armHand:pinky_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "F0D25413-4EA5-B811-8074-65A8E57E8C2C";
createNode multiplyDivide -n "multiplyDivide59";
	rename -uid "484E1443-4FD8-481B-CBD2-EF99F6FE83E5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "AF005CF9-46C6-2E28-665A-82B41A376960";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "A909219C-4788-E901-5DE0-6F966CE89215";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix47";
	rename -uid "5B299BEC-44C3-C6DA-035C-119D9E09816B";
createNode composeMatrix -n "armHand:pinky_02_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "30415399-4A15-2457-171A-F88E7D21B912";
createNode multiplyDivide -n "multiplyDivide60";
	rename -uid "071D61E5-493E-0402-A6B1-DD8C2FA19464";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "2A8701FB-4964-E42D-6B29-6A9162F43DFE";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "463A59DA-4E66-4ED9-BDBD-908B7F514914";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix48";
	rename -uid "05A7A70A-4F65-6990-C097-C7B036619907";
createNode composeMatrix -n "armHand:pinky_02_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "6DF850AF-4597-4528-545B-A08DE2BAC1EA";
createNode multiplyDivide -n "multiplyDivide61";
	rename -uid "3BB8863D-4E21-91CC-A913-DBB6708234F7";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_02_l_sdk_sdk_constrainR_mm";
	rename -uid "3C2CE78D-4154-9DEA-4D23-EBBDBE6B4BA9";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_02_l_sdk_sdk_constrainR_dm";
	rename -uid "A14832DE-4712-D2DD-CECB-0F85C954EA9D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix49";
	rename -uid "74FDA265-4CD4-CA23-5EA2-809E626525F5";
createNode composeMatrix -n "armHand:pinky_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "A46F37BF-4BE6-93BC-79B6-EAB0EB7C5FB6";
createNode multiplyDivide -n "multiplyDivide62";
	rename -uid "193D5683-4C24-4D95-9D57-E7B61F4DF6EB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "38704CC4-40AC-2951-ACF5-80B23190FE45";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "DF8A1878-423A-2831-7079-E78FB00598E8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix50";
	rename -uid "E5E2D1B0-4788-7027-4475-3296C8A1A6AF";
createNode composeMatrix -n "armHand:pinky_03_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "3005D95D-44C5-D75D-5014-5AAF10BB0C27";
createNode multiplyDivide -n "multiplyDivide63";
	rename -uid "3A3A03ED-4397-260A-E236-36B25D5D19C2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "4EBC25D6-4602-C2B8-79D6-38A561AF8E22";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "A033FB92-469D-C748-E7D5-D683EEC03818";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix51";
	rename -uid "B8D06050-480C-1D33-D3CD-D594BD724331";
createNode composeMatrix -n "armHand:pinky_03_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "0E94718B-41C4-3219-8FEF-A2B1A546AC86";
createNode multiplyDivide -n "multiplyDivide64";
	rename -uid "05488BBA-413A-0763-8ABA-44875372C810";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:pinky_03_l_sdk_sdk_constrainR_mm";
	rename -uid "91A14018-4042-7F76-560E-5393EC45B4E5";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_03_l_sdk_sdk_constrainR_dm";
	rename -uid "AF020EC6-473D-7568-EBEE-0190CD60D8BB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix52";
	rename -uid "EF302FC7-4B1D-13C2-F2C7-5BA2840EDFC1";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm3";
	rename -uid "1EE1118C-4D2F-6DFD-01F8-44B6BC73D7E3";
createNode multiplyDivide -n "multiplyDivide65";
	rename -uid "1BE2FE7E-4994-903F-7E37-78B57C2E37A9";
createNode multiplyDivide -n "multiplyDivide66";
	rename -uid "E269AEA5-4D1C-D952-F0D6-879583D21182";
createNode multMatrix -n "armHand:pinky_metacarpal_l_ctrl_constrainR_mm";
	rename -uid "11DE768B-48F9-7F2D-76D7-23AB7EBD370D";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_metacarpal_l_ctrl_constrainR_dm";
	rename -uid "68323D5D-42DC-E0F7-4FC4-279831BF031A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix53";
	rename -uid "7807C3A2-479C-111D-AE1B-B781725271C1";
createNode composeMatrix -n "armHand:pinky_metacarpal_l_composeScaleMatrix_cm";
	rename -uid "46DA72D8-43B4-E6CD-E425-999E05084349";
createNode multiplyDivide -n "multiplyDivide67";
	rename -uid "B96C5B6B-464B-9790-0F68-E39FF9CA8C7E";
createNode multiplyDivide -n "multiplyDivide68";
	rename -uid "3040ADB4-489E-B8E0-F0DD-A68A9AAB57DD";
createNode multMatrix -n "armHand:pinky_01_l_ctrl_constrainR_mm";
	rename -uid "56FB9E72-40E7-3BC7-0780-208A2913BDCF";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_01_l_ctrl_constrainR_dm";
	rename -uid "CCD86CB3-4D50-B532-F317-779469DA6029";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix54";
	rename -uid "FDA798BF-4CD0-A37D-61A5-98A394C939C4";
createNode composeMatrix -n "armHand:pinky_01_l_composeScaleMatrix_cm";
	rename -uid "0AE50B23-4F0E-9688-A45F-168B8F8ECC91";
createNode multiplyDivide -n "multiplyDivide69";
	rename -uid "D6DD771E-415C-3A6F-86BB-68AC36A8A9C9";
createNode multiplyDivide -n "multiplyDivide70";
	rename -uid "E79097C4-4835-05F1-4922-DB89531B2405";
createNode multMatrix -n "armHand:pinky_02_l_ctrl_constrainR_mm";
	rename -uid "43B3C099-44AE-45A7-0CAB-6EBC3C130326";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_02_l_ctrl_constrainR_dm";
	rename -uid "8798104C-48E3-D7FC-2F15-D4B0D907B4EC";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix55";
	rename -uid "8500170F-4183-FF09-A9B4-66819F22D7A0";
createNode composeMatrix -n "armHand:pinky_02_l_composeScaleMatrix_cm";
	rename -uid "DAAF21C7-4585-F811-3E39-5FA57070FA23";
createNode multiplyDivide -n "multiplyDivide71";
	rename -uid "70F67FF3-4BB7-8977-0DFF-F1B22B0D0219";
createNode multiplyDivide -n "multiplyDivide72";
	rename -uid "4E19FF15-4169-1B3E-3BB0-CDA0F87FB2BF";
createNode multMatrix -n "armHand:pinky_03_l_ctrl_constrainR_mm";
	rename -uid "A4908DDE-458D-11E1-8887-69934DFCB33D";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:pinky_03_l_ctrl_constrainR_dm";
	rename -uid "6C5C9DA6-493B-4BE0-2D55-389B71F193B7";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix56";
	rename -uid "05C32CA5-4CF7-7738-9162-038AA7D7CD24";
createNode multMatrix -n "armHand:thumb_01_l_ctrl_matrixSum";
	rename -uid "4ACAC0A7-4E65-79E5-9F19-60837AA520F5";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_matrixSum";
	rename -uid "D77D9A0D-4E35-9E66-A6D5-8EAFF097A324";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_matrixSum";
	rename -uid "AC7075A9-4122-A488-D4F9-71BE88CD4B30";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_01_l_sdk_sdk_matrixSum";
	rename -uid "752C5146-4978-ADC5-5EA4-F8AF5D25F5A3";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "623FCB05-4BA2-1DE1-C7C9-CCB4ACC44EDD";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "1D984425-4BCF-AC95-4FAE-218D501CB8D0";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_02_l_sdk_sdk_matrixSum";
	rename -uid "D556B0E8-4D47-8A63-758C-07859B6B0E43";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_offset_sdk_sdk_matrixSum";
	rename -uid "3D982DCF-4469-82D4-D2A0-D4B144944B74";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_dst_sdk_sdk_matrixSum";
	rename -uid "F5D160FE-478D-19FB-A638-B79F591BDB75";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:thumb_03_l_sdk_sdk_matrixSum";
	rename -uid "E93C2E8A-4167-03D4-176B-39A88C21A671";
	setAttr -s 3 ".i";
createNode composeMatrix -n "armHand:hand_l_setup_grp_composeScaleMatrix_cm4";
	rename -uid "EB336C9C-4862-F00C-7274-2E94A1A8A455";
createNode multiplyDivide -n "multiplyDivide73";
	rename -uid "9CB624A9-4465-BDBF-99AB-EC87D970E02A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_01_l_sdk_sdk_constrainR_mm";
	rename -uid "A75F8B75-42A8-FCAC-6403-ACAEE25509BF";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89662388057447118 -0.44279297282542401 1.37647707000442e-15 0
		 1.5930940345476578e-17 -3.2272550789154997e-15 -1.0000000000000002 0 0.44279297282542401 0.89662388057447118 -2.7872669345990975e-15 0
		 0 0 0 1;
createNode decomposeMatrix -n "armHand:thumb_01_l_sdk_sdk_constrainR_dm";
	rename -uid "97BB841B-42FD-BD92-C39F-5E82C60AC175";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix57";
	rename -uid "FE7BBF2B-4921-5E9E-57A1-8E8B3DECCD49";
createNode composeMatrix -n "armHand:thumb_01_l_sdk_composeScaleMatrix_cm";
	rename -uid "61E8FB65-48E8-D702-5231-1D95737463C9";
createNode multiplyDivide -n "multiplyDivide74";
	rename -uid "B222C1AD-42CC-FF25-B29B-7BBBD42D60D8";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "717421B3-446A-6A91-5D9D-13ACAAF3215C";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "A14C3DC2-45D9-96DB-F63C-379B695E20C1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix58";
	rename -uid "175AFF3F-4B7F-330D-8C87-398BA59CEFD4";
createNode composeMatrix -n "armHand:thumb_02_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "4AF6C25C-4A21-320C-FFF1-9BA6C68FCB15";
createNode multiplyDivide -n "multiplyDivide75";
	rename -uid "4254B1FE-4283-16D9-2C63-FF9C92212EE2";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "60D642D5-4D9D-8AA8-608C-768D5C6F4C50";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "5E58A699-4320-73DF-6B20-89AC08A5A26E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix59";
	rename -uid "F7E0B8C9-4C1F-A8CB-9232-69AB082293D0";
createNode composeMatrix -n "armHand:thumb_02_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "8B3FE9C1-485C-A0C5-D757-64BAA93847EE";
createNode multiplyDivide -n "multiplyDivide76";
	rename -uid "C1F817B3-478E-687F-B0BA-288AAD9980A0";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_02_l_sdk_sdk_constrainR_mm";
	rename -uid "72F0CC55-4B1B-675C-45F7-9D936F685DD1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_02_l_sdk_sdk_constrainR_dm";
	rename -uid "925DCF40-4750-311B-BC42-5CA414242F2D";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix60";
	rename -uid "47FE8ED1-4418-02C0-BEFB-BB908CDBC92A";
createNode composeMatrix -n "armHand:thumb_02_l_sdk_composeScaleMatrix_cm";
	rename -uid "C77C66DE-4C89-29E4-6FF7-C688F145E7B1";
createNode multiplyDivide -n "multiplyDivide77";
	rename -uid "0CD34359-4497-58E1-51A0-7CA3A8661386";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_mm";
	rename -uid "B171ECE9-4E88-75BD-D76A-3CA1F63008BB";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_dm";
	rename -uid "C3EA6C29-48E4-82AE-1DEC-01B75A8FA8E9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix61";
	rename -uid "CD73C214-4FDF-E7B9-3F4A-DDAE9CB9697F";
createNode composeMatrix -n "armHand:thumb_03_l_ctrl_offset_sdk_composeScaleMatrix_cm";
	rename -uid "83C729EE-4E44-B8ED-5C2B-CAA9DBE16840";
createNode multiplyDivide -n "multiplyDivide78";
	rename -uid "C709E361-4687-1E17-1549-4EB0687EB96A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_mm";
	rename -uid "E57531A5-4EE8-4253-C542-6F9EDA5F9172";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_dm";
	rename -uid "6179BCC0-4A30-A757-7EF6-ACBAC5EE58F6";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix62";
	rename -uid "55034523-4D65-7525-624C-60B02CE99A26";
createNode composeMatrix -n "armHand:thumb_03_l_ctrl_dst_sdk_composeScaleMatrix_cm";
	rename -uid "0E52C096-4902-7607-387D-90AD8DA3B84B";
createNode multiplyDivide -n "multiplyDivide79";
	rename -uid "6243F64D-4262-EF24-F188-D799AF916609";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "armHand:thumb_03_l_sdk_sdk_constrainR_mm";
	rename -uid "623CE2C7-4613-0D03-9D1A-42ADDAAE9D60";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_03_l_sdk_sdk_constrainR_dm";
	rename -uid "E18101A4-49EF-B9F1-1D5F-26BA52E1C94A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix63";
	rename -uid "9AFCD3E1-4A47-C1B2-6E26-4D8166C9B65D";
createNode composeMatrix -n "armHand:hand_l_composeScaleMatrix_cm4";
	rename -uid "7041622E-4B18-B7CF-E4CB-83B207B2A6E1";
createNode multiplyDivide -n "multiplyDivide80";
	rename -uid "53B2A75C-4C5F-E6A2-0B02-5C8D875AFDF5";
createNode multiplyDivide -n "multiplyDivide81";
	rename -uid "3002A69A-4D32-215A-9835-8EB0369C3FCE";
createNode multMatrix -n "armHand:thumb_01_l_ctrl_constrainR_mm";
	rename -uid "EE980543-4A75-BBEF-3132-BEB7CBD481F7";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89662388057447107 -0.44279297282542407 1.4262496938365468e-15 0
		 4.0817252261539617e-17 -3.239545052754825e-15 -1.0000000000000002 0 0.44279297282542412 0.89662388057447118 -2.7626869869204469e-15 0
		 0 0 0 1;
createNode decomposeMatrix -n "armHand:thumb_01_l_ctrl_constrainR_dm";
	rename -uid "7F3D5746-4C4B-3554-B1EF-738E264633BA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix64";
	rename -uid "0BFE4F70-475E-1064-7575-C18A825D6B03";
createNode composeMatrix -n "armHand:thumb_01_l_composeScaleMatrix_cm";
	rename -uid "5CF843F9-4D8E-CBC0-8D26-54A76512DE3F";
createNode multiplyDivide -n "multiplyDivide82";
	rename -uid "19C3B3BF-43B2-188E-D553-A7A8C249DEDF";
createNode multiplyDivide -n "multiplyDivide83";
	rename -uid "67307A8F-4C9D-ABC3-9334-B9873CC5FECC";
createNode multMatrix -n "armHand:thumb_02_l_ctrl_constrainR_mm";
	rename -uid "891CE9D2-4B03-0609-64BA-6DA6914D9549";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_02_l_ctrl_constrainR_dm";
	rename -uid "4D6C102B-4108-CCB8-0A54-E18148D26B77";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix65";
	rename -uid "1E6B5157-4948-7F7A-3FAC-818780C8DCF5";
createNode composeMatrix -n "armHand:thumb_02_l_composeScaleMatrix_cm";
	rename -uid "C3CB4F7B-44E0-A17F-6D70-E7B50F8FE432";
createNode multiplyDivide -n "multiplyDivide84";
	rename -uid "4EAAF48C-4A6D-5BDA-2062-BB9D68AFEAA5";
createNode multiplyDivide -n "multiplyDivide85";
	rename -uid "1E82ED29-4348-F5BB-780E-FD9A4045A8CE";
createNode multMatrix -n "armHand:thumb_03_l_ctrl_constrainR_mm";
	rename -uid "810AB0DD-4EDB-3EBA-A8CA-2C9EA1F0BA4F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "armHand:thumb_03_l_ctrl_constrainR_dm";
	rename -uid "95622A53-4415-8655-1A06-B8A254D1454A";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix66";
	rename -uid "6BD89ACC-4474-8210-B967-518214B7638E";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "232CA12B-482A-870A-83CF-0BB72DC319F3";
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
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1126\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1126\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "EBF8F626-46C8-B543-0DBA-71A00C222FCC";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode multMatrix -n "armHand:upperarm_l_fk_ctrl_matrixSum";
	rename -uid "157FAC57-4642-D401-F9A6-CCB9885E3FC4";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:forearm_l_fk_ctrl_matrixSum";
	rename -uid "9FC2128C-404D-446C-2729-EEA7248B96D6";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:hand_l_fk_ctrl_matrixSum";
	rename -uid "1F1DB829-4566-4AC0-7B7F-629E71A02242";
	setAttr -s 3 ".i";
createNode multiplyDivide -n "armHand:upperarm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "AF3E3B3A-4858-885D-B618-70BBAC0C59DC";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multiplyDivide -n "armHand:forearm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "F8DEAE9A-4712-9F70-CB70-8DB81F3D9EC1";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multiplyDivide -n "armHand:hand_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md";
	rename -uid "37D71D49-4DAB-3A16-767B-3AB64E6140F9";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode multMatrix -n "armHand:upperarm_l_fk_ctrl_constrainT_mm";
	rename -uid "CA4A6A24-476C-11F8-B4D0-18947A9ECBED";
createNode decomposeMatrix -n "armHand:upperarm_l_fk_ctrl_constrainT_dm";
	rename -uid "B3366F83-4DBA-DD26-6095-509448CC6638";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "armHand:forearm_l_fk_ctrl_constrainT_mm";
	rename -uid "87A226E9-4CA0-6F8B-90F7-3AB15D546FB7";
createNode decomposeMatrix -n "armHand:forearm_l_fk_ctrl_constrainT_dm";
	rename -uid "D04A6FB2-47B6-730C-0E7A-D1B7CDA1850B";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "armHand:hand_l_fk_ctrl_constrainT_mm";
	rename -uid "6AD92F4F-4C66-7BDC-5729-2EB58D906148";
createNode decomposeMatrix -n "armHand:hand_l_fk_ctrl_constrainT_dm";
	rename -uid "D9117B80-40E1-AA05-692D-16871DB8D061";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "armHand:upperarm_l_ik_ctrl_matrixSum";
	rename -uid "CF0CE08D-473F-734C-69A8-5882A5BDA1E2";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:forearm_l_ik_ctrl_matrixSum";
	rename -uid "B1970452-41DF-B31C-6040-C993310F9B27";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:arm_l_ik_eff_ctrl_matrixSum";
	rename -uid "60091BB7-4C2A-AC4A-7E7D-F0A0E67740A0";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:hand_l_ik_ctrl_matrixSum";
	rename -uid "C7B6E8B0-4851-62E5-CD25-70BE860AF9D0";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:arm_l_ik_pv_ctrl_matrixSum";
	rename -uid "0846FF91-4F8B-720D-D6A7-F4951F31DDED";
	setAttr -s 3 ".i";
createNode multMatrix -n "armHand:upperarm_l_ik_ctrl_constrainT_mm";
	rename -uid "BE108469-4D9E-E4F2-B204-16BE7F8F1836";
createNode decomposeMatrix -n "armHand:upperarm_l_ik_ctrl_constrainT_dm";
	rename -uid "A764B063-489B-80AB-C928-529DC6DBC176";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode decomposeMatrix -n "decomposeMatrix67";
	rename -uid "6A3BF530-4459-9C27-B33D-5BA94A833FC6";
createNode decomposeMatrix -n "decomposeMatrix68";
	rename -uid "8F7E789F-40AD-79D9-4A48-1CA2FECB15DF";
createNode decomposeMatrix -n "decomposeMatrix69";
	rename -uid "0B40B85B-4CD1-61C7-92E5-73869BD256AB";
createNode mue_ikTwoBone -n "mue_ikTwoBone1";
	rename -uid "447063FB-44E4-9F99-ACBF-EAA04FEF91BA";
createNode math_Multiply -n "len_up";
	rename -uid "EC78C3CC-42D2-27C5-88C1-82AFB5CAEA49";
	setAttr ".input2" 18.384776310850231;
createNode math_Multiply -n "len_low";
	rename -uid "47771039-4078-38BC-DCFB-A2A2D493FC76";
	setAttr ".input2" 19.924858845171286;
createNode composeMatrix -n "composeMatrix1";
	rename -uid "5D8E7006-4817-7494-5EC3-2FABCE3F614D";
createNode multMatrix -n "multMatrix1";
	rename -uid "2B3480EE-4FD1-F057-7A5D-C4B687233026";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.96884331097220711 0 0.24767446130840987 0 0 1 0 0
		 -0.24767446130840987 0 0.96884331097220722 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix70";
	rename -uid "B2FCA0EF-4A33-3AC1-9C26-9491A3E4931D";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "120C7E57-44CA-93E3-F02E-088339B3504A";
createNode multMatrix -n "multMatrix2";
	rename -uid "15CFFF09-44ED-D9F1-36A1-D3BDF397DA80";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.76710129583668085 0 -0.64152599473886085 0 0 1 0 0
		 0.64152599473886085 0 0.76710129583668085 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix71";
	rename -uid "935B7C03-4CB9-D89D-E1CA-CF97A39BB108";
createNode multMatrix -n "armHand:hand_l_ik_ctrl_constrainR_mm";
	rename -uid "205527C8-4935-87ED-80A5-C5B84EE517ED";
	setAttr -s 6 ".i";
	setAttr ".i[5]" -type "matrix" 0.9535826651341418 0 0.30113136793709705 0 0 1 0 0
		 -0.30113136793709705 0 0.95358266513414169 0 0 0 0 1;
createNode composeMatrix -n "composeMatrix3";
	rename -uid "E6AB7796-4E1E-DE3F-307A-88A22CB61A45";
createNode decomposeMatrix -n "armHand:hand_l_ik_ctrl_constrainR_dm";
	rename -uid "9491D809-404C-9608-25F9-6D90C1D7014D";
createNode distanceBetween -n "distanceBetween1";
	rename -uid "87023FA7-4A36-0DA2-12ED-AEB87C8F7AC0";
createNode multiplyDivide -n "multiplyDivide86";
	rename -uid "76D914FD-48B2-B3FD-626D-16928B389229";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 38.309635 1 1 ;
createNode condition -n "condition1";
	rename -uid "EA81C4D5-4171-4D2A-0DF2-15BAC9F9A581";
	setAttr ".op" 2;
	setAttr ".st" 38.309635162353516;
createNode mue_choiceTransform -n "mue_choiceTransform1";
	rename -uid "1931C2BE-467E-E486-7330-70BD3427DF4B";
createNode multiplyDivide -n "multiplyDivide87";
	rename -uid "648F5C68-47A4-FD88-D53E-8DA6B618F269";
createNode multiplyDivide -n "multiplyDivide88";
	rename -uid "C1A9204A-409A-C981-B58E-DC870153CE2E";
createNode distanceBetween -n "distanceBetween2";
	rename -uid "C7299E03-4448-139C-4E13-518695F04CF3";
createNode distanceBetween -n "distanceBetween3";
	rename -uid "1647E267-4797-A1B5-3BA0-3AA80D8C4FCD";
createNode multiplyDivide -n "multiplyDivide89";
	rename -uid "F673C9B3-4328-7BC1-4DDB-F29BB10FDF88";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 18.384777 19.924858 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform2";
	rename -uid "870996EF-4E33-3F9D-9E53-BD9EB4CEF0EA";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform3";
	rename -uid "C9BA36A9-4A0D-BE2E-8A8D-D695FB6CCFF2";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform4";
	rename -uid "8D6B56E5-433E-D3D5-BB6B-C19B9A45AC0E";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform5";
	rename -uid "BEAA6E38-4E97-3BDF-A578-12B2B4877D74";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform6";
	rename -uid "1B6F1A44-41C6-BF0F-BB96-269CBC30ABA0";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse1";
	rename -uid "814126B7-48D0-40EF-55E9-9B8A4CDAF186";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "3CE58707-4B76-A19E-8DAA-E1A030CA8C67";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 84.075561873054511 -257.35658617832212 ;
	setAttr ".tgi[0].vh" -type "double2" 813.53313663965559 31.01272601389331 ;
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
connectAttr "armHandRN.phl[1]" "armHand:upperarm_l_fk_ctrl_offset.is";
connectAttr "armHandRN.phl[2]" "armHand:upperarm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "armHandRN.phl[3]" "armHand:upperarm_l_ik_ctrl_offset.is";
connectAttr "armHandRN.phl[4]" "armHand:arm_l_ik_eff_ctrl_offset.is";
connectAttr "armHandRN.phl[5]" "armHand:arm_l_ik_pv_ctrl_offset.is";
connectAttr "mue_choiceTransform4.osx" "armHandRN.phl[6]";
connectAttr "mue_choiceTransform4.osy" "armHandRN.phl[7]";
connectAttr "mue_choiceTransform4.osz" "armHandRN.phl[8]";
connectAttr "mue_choiceTransform4.otx" "armHandRN.phl[9]";
connectAttr "mue_choiceTransform4.oty" "armHandRN.phl[10]";
connectAttr "mue_choiceTransform4.otz" "armHandRN.phl[11]";
connectAttr "mue_choiceTransform4.orx" "armHandRN.phl[12]";
connectAttr "mue_choiceTransform4.ory" "armHandRN.phl[13]";
connectAttr "mue_choiceTransform4.orz" "armHandRN.phl[14]";
connectAttr "mue_choiceTransform5.osx" "armHandRN.phl[15]";
connectAttr "mue_choiceTransform5.osy" "armHandRN.phl[16]";
connectAttr "mue_choiceTransform5.osz" "armHandRN.phl[17]";
connectAttr "mue_choiceTransform5.otx" "armHandRN.phl[18]";
connectAttr "mue_choiceTransform5.oty" "armHandRN.phl[19]";
connectAttr "mue_choiceTransform5.otz" "armHandRN.phl[20]";
connectAttr "mue_choiceTransform5.orx" "armHandRN.phl[21]";
connectAttr "mue_choiceTransform5.ory" "armHandRN.phl[22]";
connectAttr "mue_choiceTransform5.orz" "armHandRN.phl[23]";
connectAttr "armHandRN.phl[24]" "armHand:index_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[25]" "armHand:hand_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[26]" "multiplyDivide11.i1";
connectAttr "armHandRN.phl[27]" "armHand:middle_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[28]" "armHand:hand_l_composeScaleMatrix_cm1.is";
connectAttr "armHandRN.phl[29]" "multiplyDivide29.i1";
connectAttr "armHandRN.phl[30]" "armHand:ring_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[31]" "armHand:hand_l_composeScaleMatrix_cm2.is";
connectAttr "armHandRN.phl[32]" "multiplyDivide47.i1";
connectAttr "armHandRN.phl[33]" "armHand:pinky_metacarpal_l_ctrl_offset.is";
connectAttr "armHandRN.phl[34]" "armHand:hand_l_composeScaleMatrix_cm3.is";
connectAttr "armHandRN.phl[35]" "multiplyDivide65.i1";
connectAttr "armHandRN.phl[36]" "armHand:thumb_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[37]" "armHand:hand_l_composeScaleMatrix_cm4.is";
connectAttr "armHandRN.phl[38]" "multiplyDivide80.i1";
connectAttr "mue_choiceTransform6.osx" "armHandRN.phl[39]";
connectAttr "mue_choiceTransform6.osy" "armHandRN.phl[40]";
connectAttr "mue_choiceTransform6.osz" "armHandRN.phl[41]";
connectAttr "mue_choiceTransform6.otx" "armHandRN.phl[42]";
connectAttr "mue_choiceTransform6.oty" "armHandRN.phl[43]";
connectAttr "mue_choiceTransform6.otz" "armHandRN.phl[44]";
connectAttr "mue_choiceTransform6.orx" "armHandRN.phl[45]";
connectAttr "mue_choiceTransform6.ory" "armHandRN.phl[46]";
connectAttr "mue_choiceTransform6.orz" "armHandRN.phl[47]";
connectAttr "armHandRN.phl[48]" "armHand:index_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[49]" "armHand:index_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "armHandRN.phl[50]" "multiplyDivide13.i1";
connectAttr "multiplyDivide12.ox" "armHandRN.phl[51]";
connectAttr "multiplyDivide12.oy" "armHandRN.phl[52]";
connectAttr "multiplyDivide12.oz" "armHandRN.phl[53]";
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[54]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[55]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[56]"
		;
connectAttr "decomposeMatrix11.otx" "armHandRN.phl[57]";
connectAttr "decomposeMatrix11.oty" "armHandRN.phl[58]";
connectAttr "decomposeMatrix11.otz" "armHandRN.phl[59]";
connectAttr "armHandRN.phl[60]" "armHand:index_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[61]" "armHand:index_01_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[62]" "multiplyDivide15.i1";
connectAttr "multiplyDivide14.ox" "armHandRN.phl[63]";
connectAttr "multiplyDivide14.oy" "armHandRN.phl[64]";
connectAttr "multiplyDivide14.oz" "armHandRN.phl[65]";
connectAttr "armHand:index_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[66]";
connectAttr "armHand:index_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[67]";
connectAttr "armHand:index_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[68]";
connectAttr "decomposeMatrix12.otx" "armHandRN.phl[69]";
connectAttr "decomposeMatrix12.oty" "armHandRN.phl[70]";
connectAttr "decomposeMatrix12.otz" "armHandRN.phl[71]";
connectAttr "armHandRN.phl[72]" "armHand:index_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[73]" "armHand:index_02_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[74]" "multiplyDivide17.i1";
connectAttr "multiplyDivide16.ox" "armHandRN.phl[75]";
connectAttr "multiplyDivide16.oy" "armHandRN.phl[76]";
connectAttr "multiplyDivide16.oz" "armHandRN.phl[77]";
connectAttr "armHand:index_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[78]";
connectAttr "armHand:index_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[79]";
connectAttr "armHand:index_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[80]";
connectAttr "decomposeMatrix13.otx" "armHandRN.phl[81]";
connectAttr "decomposeMatrix13.oty" "armHandRN.phl[82]";
connectAttr "decomposeMatrix13.otz" "armHandRN.phl[83]";
connectAttr "multiplyDivide18.ox" "armHandRN.phl[84]";
connectAttr "multiplyDivide18.oy" "armHandRN.phl[85]";
connectAttr "multiplyDivide18.oz" "armHandRN.phl[86]";
connectAttr "armHand:index_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[87]";
connectAttr "armHand:index_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[88]";
connectAttr "armHand:index_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[89]";
connectAttr "decomposeMatrix14.otx" "armHandRN.phl[90]";
connectAttr "decomposeMatrix14.oty" "armHandRN.phl[91]";
connectAttr "decomposeMatrix14.otz" "armHandRN.phl[92]";
connectAttr "armHandRN.phl[93]" "armHand:middle_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[94]" "armHand:middle_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "armHandRN.phl[95]" "multiplyDivide31.i1";
connectAttr "multiplyDivide30.ox" "armHandRN.phl[96]";
connectAttr "multiplyDivide30.oy" "armHandRN.phl[97]";
connectAttr "multiplyDivide30.oz" "armHandRN.phl[98]";
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[99]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[100]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[101]"
		;
connectAttr "decomposeMatrix25.otx" "armHandRN.phl[102]";
connectAttr "decomposeMatrix25.oty" "armHandRN.phl[103]";
connectAttr "decomposeMatrix25.otz" "armHandRN.phl[104]";
connectAttr "armHandRN.phl[105]" "armHand:middle_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[106]" "armHand:middle_01_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[107]" "multiplyDivide33.i1";
connectAttr "multiplyDivide32.ox" "armHandRN.phl[108]";
connectAttr "multiplyDivide32.oy" "armHandRN.phl[109]";
connectAttr "multiplyDivide32.oz" "armHandRN.phl[110]";
connectAttr "armHand:middle_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[111]";
connectAttr "armHand:middle_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[112]";
connectAttr "armHand:middle_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[113]";
connectAttr "decomposeMatrix26.otx" "armHandRN.phl[114]";
connectAttr "decomposeMatrix26.oty" "armHandRN.phl[115]";
connectAttr "decomposeMatrix26.otz" "armHandRN.phl[116]";
connectAttr "armHandRN.phl[117]" "armHand:middle_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[118]" "armHand:middle_02_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[119]" "multiplyDivide35.i1";
connectAttr "multiplyDivide34.ox" "armHandRN.phl[120]";
connectAttr "multiplyDivide34.oy" "armHandRN.phl[121]";
connectAttr "multiplyDivide34.oz" "armHandRN.phl[122]";
connectAttr "armHand:middle_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[123]";
connectAttr "armHand:middle_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[124]";
connectAttr "armHand:middle_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[125]";
connectAttr "decomposeMatrix27.otx" "armHandRN.phl[126]";
connectAttr "decomposeMatrix27.oty" "armHandRN.phl[127]";
connectAttr "decomposeMatrix27.otz" "armHandRN.phl[128]";
connectAttr "multiplyDivide36.ox" "armHandRN.phl[129]";
connectAttr "multiplyDivide36.oy" "armHandRN.phl[130]";
connectAttr "multiplyDivide36.oz" "armHandRN.phl[131]";
connectAttr "armHand:middle_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[132]";
connectAttr "armHand:middle_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[133]";
connectAttr "armHand:middle_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[134]";
connectAttr "decomposeMatrix28.otx" "armHandRN.phl[135]";
connectAttr "decomposeMatrix28.oty" "armHandRN.phl[136]";
connectAttr "decomposeMatrix28.otz" "armHandRN.phl[137]";
connectAttr "armHandRN.phl[138]" "armHand:ring_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[139]" "armHand:ring_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "armHandRN.phl[140]" "multiplyDivide49.i1";
connectAttr "multiplyDivide48.ox" "armHandRN.phl[141]";
connectAttr "multiplyDivide48.oy" "armHandRN.phl[142]";
connectAttr "multiplyDivide48.oz" "armHandRN.phl[143]";
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[144]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[145]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[146]"
		;
connectAttr "decomposeMatrix39.otx" "armHandRN.phl[147]";
connectAttr "decomposeMatrix39.oty" "armHandRN.phl[148]";
connectAttr "decomposeMatrix39.otz" "armHandRN.phl[149]";
connectAttr "armHandRN.phl[150]" "armHand:ring_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[151]" "armHand:ring_01_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[152]" "multiplyDivide51.i1";
connectAttr "multiplyDivide50.ox" "armHandRN.phl[153]";
connectAttr "multiplyDivide50.oy" "armHandRN.phl[154]";
connectAttr "multiplyDivide50.oz" "armHandRN.phl[155]";
connectAttr "armHand:ring_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[156]";
connectAttr "armHand:ring_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[157]";
connectAttr "armHand:ring_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[158]";
connectAttr "decomposeMatrix40.otx" "armHandRN.phl[159]";
connectAttr "decomposeMatrix40.oty" "armHandRN.phl[160]";
connectAttr "decomposeMatrix40.otz" "armHandRN.phl[161]";
connectAttr "armHandRN.phl[162]" "armHand:ring_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[163]" "armHand:ring_02_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[164]" "multiplyDivide53.i1";
connectAttr "multiplyDivide52.ox" "armHandRN.phl[165]";
connectAttr "multiplyDivide52.oy" "armHandRN.phl[166]";
connectAttr "multiplyDivide52.oz" "armHandRN.phl[167]";
connectAttr "armHand:ring_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[168]";
connectAttr "armHand:ring_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[169]";
connectAttr "armHand:ring_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[170]";
connectAttr "decomposeMatrix41.otx" "armHandRN.phl[171]";
connectAttr "decomposeMatrix41.oty" "armHandRN.phl[172]";
connectAttr "decomposeMatrix41.otz" "armHandRN.phl[173]";
connectAttr "multiplyDivide54.ox" "armHandRN.phl[174]";
connectAttr "multiplyDivide54.oy" "armHandRN.phl[175]";
connectAttr "multiplyDivide54.oz" "armHandRN.phl[176]";
connectAttr "armHand:ring_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[177]";
connectAttr "armHand:ring_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[178]";
connectAttr "armHand:ring_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[179]";
connectAttr "decomposeMatrix42.otx" "armHandRN.phl[180]";
connectAttr "decomposeMatrix42.oty" "armHandRN.phl[181]";
connectAttr "decomposeMatrix42.otz" "armHandRN.phl[182]";
connectAttr "armHandRN.phl[183]" "armHand:pinky_01_l_ctrl_offset.is";
connectAttr "armHandRN.phl[184]" "armHand:pinky_metacarpal_l_composeScaleMatrix_cm.is"
		;
connectAttr "armHandRN.phl[185]" "multiplyDivide67.i1";
connectAttr "multiplyDivide66.ox" "armHandRN.phl[186]";
connectAttr "multiplyDivide66.oy" "armHandRN.phl[187]";
connectAttr "multiplyDivide66.oz" "armHandRN.phl[188]";
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.orx" "armHandRN.phl[189]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.ory" "armHandRN.phl[190]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.orz" "armHandRN.phl[191]"
		;
connectAttr "decomposeMatrix53.otx" "armHandRN.phl[192]";
connectAttr "decomposeMatrix53.oty" "armHandRN.phl[193]";
connectAttr "decomposeMatrix53.otz" "armHandRN.phl[194]";
connectAttr "armHandRN.phl[195]" "armHand:pinky_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[196]" "armHand:pinky_01_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[197]" "multiplyDivide69.i1";
connectAttr "multiplyDivide68.ox" "armHandRN.phl[198]";
connectAttr "multiplyDivide68.oy" "armHandRN.phl[199]";
connectAttr "multiplyDivide68.oz" "armHandRN.phl[200]";
connectAttr "armHand:pinky_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[201]";
connectAttr "armHand:pinky_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[202]";
connectAttr "armHand:pinky_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[203]";
connectAttr "decomposeMatrix54.otx" "armHandRN.phl[204]";
connectAttr "decomposeMatrix54.oty" "armHandRN.phl[205]";
connectAttr "decomposeMatrix54.otz" "armHandRN.phl[206]";
connectAttr "armHandRN.phl[207]" "armHand:pinky_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[208]" "armHand:pinky_02_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[209]" "multiplyDivide71.i1";
connectAttr "multiplyDivide70.ox" "armHandRN.phl[210]";
connectAttr "multiplyDivide70.oy" "armHandRN.phl[211]";
connectAttr "multiplyDivide70.oz" "armHandRN.phl[212]";
connectAttr "armHand:pinky_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[213]";
connectAttr "armHand:pinky_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[214]";
connectAttr "armHand:pinky_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[215]";
connectAttr "decomposeMatrix55.otx" "armHandRN.phl[216]";
connectAttr "decomposeMatrix55.oty" "armHandRN.phl[217]";
connectAttr "decomposeMatrix55.otz" "armHandRN.phl[218]";
connectAttr "multiplyDivide72.ox" "armHandRN.phl[219]";
connectAttr "multiplyDivide72.oy" "armHandRN.phl[220]";
connectAttr "multiplyDivide72.oz" "armHandRN.phl[221]";
connectAttr "armHand:pinky_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[222]";
connectAttr "armHand:pinky_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[223]";
connectAttr "armHand:pinky_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[224]";
connectAttr "decomposeMatrix56.otx" "armHandRN.phl[225]";
connectAttr "decomposeMatrix56.oty" "armHandRN.phl[226]";
connectAttr "decomposeMatrix56.otz" "armHandRN.phl[227]";
connectAttr "armHandRN.phl[228]" "armHand:thumb_02_l_ctrl_offset.is";
connectAttr "armHandRN.phl[229]" "armHand:thumb_01_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[230]" "multiplyDivide82.i1";
connectAttr "multiplyDivide81.ox" "armHandRN.phl[231]";
connectAttr "multiplyDivide81.oy" "armHandRN.phl[232]";
connectAttr "multiplyDivide81.oz" "armHandRN.phl[233]";
connectAttr "armHand:thumb_01_l_ctrl_constrainR_dm.orx" "armHandRN.phl[234]";
connectAttr "armHand:thumb_01_l_ctrl_constrainR_dm.ory" "armHandRN.phl[235]";
connectAttr "armHand:thumb_01_l_ctrl_constrainR_dm.orz" "armHandRN.phl[236]";
connectAttr "decomposeMatrix64.otx" "armHandRN.phl[237]";
connectAttr "decomposeMatrix64.oty" "armHandRN.phl[238]";
connectAttr "decomposeMatrix64.otz" "armHandRN.phl[239]";
connectAttr "armHandRN.phl[240]" "armHand:thumb_03_l_ctrl_offset.is";
connectAttr "armHandRN.phl[241]" "armHand:thumb_02_l_composeScaleMatrix_cm.is";
connectAttr "armHandRN.phl[242]" "multiplyDivide84.i1";
connectAttr "multiplyDivide83.ox" "armHandRN.phl[243]";
connectAttr "multiplyDivide83.oy" "armHandRN.phl[244]";
connectAttr "multiplyDivide83.oz" "armHandRN.phl[245]";
connectAttr "armHand:thumb_02_l_ctrl_constrainR_dm.orx" "armHandRN.phl[246]";
connectAttr "armHand:thumb_02_l_ctrl_constrainR_dm.ory" "armHandRN.phl[247]";
connectAttr "armHand:thumb_02_l_ctrl_constrainR_dm.orz" "armHandRN.phl[248]";
connectAttr "decomposeMatrix65.otx" "armHandRN.phl[249]";
connectAttr "decomposeMatrix65.oty" "armHandRN.phl[250]";
connectAttr "decomposeMatrix65.otz" "armHandRN.phl[251]";
connectAttr "multiplyDivide85.ox" "armHandRN.phl[252]";
connectAttr "multiplyDivide85.oy" "armHandRN.phl[253]";
connectAttr "multiplyDivide85.oz" "armHandRN.phl[254]";
connectAttr "armHand:thumb_03_l_ctrl_constrainR_dm.orx" "armHandRN.phl[255]";
connectAttr "armHand:thumb_03_l_ctrl_constrainR_dm.ory" "armHandRN.phl[256]";
connectAttr "armHand:thumb_03_l_ctrl_constrainR_dm.orz" "armHandRN.phl[257]";
connectAttr "decomposeMatrix66.otx" "armHandRN.phl[258]";
connectAttr "decomposeMatrix66.oty" "armHandRN.phl[259]";
connectAttr "decomposeMatrix66.otz" "armHandRN.phl[260]";
connectAttr "multiplyDivide1.ox" "index_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide1.oy" "index_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide1.oz" "index_metacarpal_l_sdk.sz";
connectAttr "armHand:index_metacarpal_l_sdk_sdk_constrainR_dm.orx" "index_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_constrainR_dm.ory" "index_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_constrainR_dm.orz" "index_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix1.otx" "index_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix1.oty" "index_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix1.otz" "index_metacarpal_l_sdk.tz";
connectAttr "multiplyDivide2.ox" "index_01_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide2.oy" "index_01_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide2.oz" "index_01_l_ctrl_offset_sdk.sz";
connectAttr "index_metacarpal_l_sdk.s" "index_01_l_ctrl_offset_sdk.is";
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "index_01_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "index_01_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "index_01_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix2.otx" "index_01_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix2.oty" "index_01_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix2.otz" "index_01_l_ctrl_offset_sdk.tz";
connectAttr "index_01_l_ctrl_offset_sdk.s" "index_01_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide3.ox" "index_01_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide3.oy" "index_01_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide3.oz" "index_01_l_ctrl_dst_sdk.sz";
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "index_01_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "index_01_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "index_01_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix3.otx" "index_01_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix3.oty" "index_01_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix3.otz" "index_01_l_ctrl_dst_sdk.tz";
connectAttr "index_01_l_ctrl_dst_sdk.s" "index_01_l_sdk.is";
connectAttr "multiplyDivide4.ox" "index_01_l_sdk.sx";
connectAttr "multiplyDivide4.oy" "index_01_l_sdk.sy";
connectAttr "multiplyDivide4.oz" "index_01_l_sdk.sz";
connectAttr "armHand:index_01_l_sdk_sdk_constrainR_dm.orx" "index_01_l_sdk.rx";
connectAttr "armHand:index_01_l_sdk_sdk_constrainR_dm.ory" "index_01_l_sdk.ry";
connectAttr "armHand:index_01_l_sdk_sdk_constrainR_dm.orz" "index_01_l_sdk.rz";
connectAttr "decomposeMatrix4.otx" "index_01_l_sdk.tx";
connectAttr "decomposeMatrix4.oty" "index_01_l_sdk.ty";
connectAttr "decomposeMatrix4.otz" "index_01_l_sdk.tz";
connectAttr "multiplyDivide5.ox" "index_02_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide5.oy" "index_02_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide5.oz" "index_02_l_ctrl_offset_sdk.sz";
connectAttr "index_01_l_sdk.s" "index_02_l_ctrl_offset_sdk.is";
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "index_02_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "index_02_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "index_02_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix5.otx" "index_02_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix5.oty" "index_02_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix5.otz" "index_02_l_ctrl_offset_sdk.tz";
connectAttr "index_02_l_ctrl_offset_sdk.s" "index_02_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide6.ox" "index_02_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide6.oy" "index_02_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide6.oz" "index_02_l_ctrl_dst_sdk.sz";
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "index_02_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "index_02_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "index_02_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix6.otx" "index_02_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix6.oty" "index_02_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix6.otz" "index_02_l_ctrl_dst_sdk.tz";
connectAttr "index_02_l_ctrl_dst_sdk.s" "index_02_l_sdk.is";
connectAttr "multiplyDivide7.ox" "index_02_l_sdk.sx";
connectAttr "multiplyDivide7.oy" "index_02_l_sdk.sy";
connectAttr "multiplyDivide7.oz" "index_02_l_sdk.sz";
connectAttr "armHand:index_02_l_sdk_sdk_constrainR_dm.orx" "index_02_l_sdk.rx";
connectAttr "armHand:index_02_l_sdk_sdk_constrainR_dm.ory" "index_02_l_sdk.ry";
connectAttr "armHand:index_02_l_sdk_sdk_constrainR_dm.orz" "index_02_l_sdk.rz";
connectAttr "decomposeMatrix7.otx" "index_02_l_sdk.tx";
connectAttr "decomposeMatrix7.oty" "index_02_l_sdk.ty";
connectAttr "decomposeMatrix7.otz" "index_02_l_sdk.tz";
connectAttr "multiplyDivide8.ox" "index_03_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide8.oy" "index_03_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide8.oz" "index_03_l_ctrl_offset_sdk.sz";
connectAttr "index_02_l_sdk.s" "index_03_l_ctrl_offset_sdk.is";
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "index_03_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "index_03_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "index_03_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix8.otx" "index_03_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix8.oty" "index_03_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix8.otz" "index_03_l_ctrl_offset_sdk.tz";
connectAttr "index_03_l_ctrl_offset_sdk.s" "index_03_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide9.ox" "index_03_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide9.oy" "index_03_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide9.oz" "index_03_l_ctrl_dst_sdk.sz";
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "index_03_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "index_03_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "index_03_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix9.otx" "index_03_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix9.oty" "index_03_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix9.otz" "index_03_l_ctrl_dst_sdk.tz";
connectAttr "index_03_l_ctrl_dst_sdk.s" "index_03_l_sdk.is";
connectAttr "multiplyDivide10.ox" "index_03_l_sdk.sx";
connectAttr "multiplyDivide10.oy" "index_03_l_sdk.sy";
connectAttr "multiplyDivide10.oz" "index_03_l_sdk.sz";
connectAttr "armHand:index_03_l_sdk_sdk_constrainR_dm.orx" "index_03_l_sdk.rx";
connectAttr "armHand:index_03_l_sdk_sdk_constrainR_dm.ory" "index_03_l_sdk.ry";
connectAttr "armHand:index_03_l_sdk_sdk_constrainR_dm.orz" "index_03_l_sdk.rz";
connectAttr "decomposeMatrix10.otx" "index_03_l_sdk.tx";
connectAttr "decomposeMatrix10.oty" "index_03_l_sdk.ty";
connectAttr "decomposeMatrix10.otz" "index_03_l_sdk.tz";
connectAttr "index_03_l_ctrl_dst_sdk.s" "armHand:index_03_l_sdk_sdk_offset.is";
connectAttr "armHand:index_03_l_sdk_sdk_offset.s" "armHand:index_03_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_03_l_sdk_sdk_matrixSum.o" "armHand:index_03_l_sdk_sdk.matrixSum"
		;
connectAttr "index_03_l_ctrl_offset_sdk.s" "armHand:index_03_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_offset.s" "armHand:index_03_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:index_03_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "index_02_l_sdk.s" "armHand:index_03_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_offset.s" "armHand:index_03_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:index_03_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "index_02_l_ctrl_dst_sdk.s" "armHand:index_02_l_sdk_sdk_offset.is";
connectAttr "armHand:index_02_l_sdk_sdk_offset.s" "armHand:index_02_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_02_l_sdk_sdk_matrixSum.o" "armHand:index_02_l_sdk_sdk.matrixSum"
		;
connectAttr "index_02_l_ctrl_offset_sdk.s" "armHand:index_02_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_offset.s" "armHand:index_02_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:index_02_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "index_01_l_sdk.s" "armHand:index_02_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_offset.s" "armHand:index_02_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:index_02_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "index_01_l_ctrl_dst_sdk.s" "armHand:index_01_l_sdk_sdk_offset.is";
connectAttr "armHand:index_01_l_sdk_sdk_offset.s" "armHand:index_01_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_01_l_sdk_sdk_matrixSum.o" "armHand:index_01_l_sdk_sdk.matrixSum"
		;
connectAttr "index_01_l_ctrl_offset_sdk.s" "armHand:index_01_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_offset.s" "armHand:index_01_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:index_01_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "index_metacarpal_l_sdk.s" "armHand:index_01_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_offset.s" "armHand:index_01_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:index_01_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:index_metacarpal_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_offset.s" "armHand:index_metacarpal_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_matrixSum.o" "armHand:index_metacarpal_l_sdk_sdk.matrixSum"
		;
connectAttr "multiplyDivide19.ox" "middle_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide19.oy" "middle_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide19.oz" "middle_metacarpal_l_sdk.sz";
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_constrainR_dm.orx" "middle_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_constrainR_dm.ory" "middle_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_constrainR_dm.orz" "middle_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix15.otx" "middle_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix15.oty" "middle_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix15.otz" "middle_metacarpal_l_sdk.tz";
connectAttr "multiplyDivide20.ox" "middle_01_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide20.oy" "middle_01_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide20.oz" "middle_01_l_ctrl_offset_sdk.sz";
connectAttr "middle_metacarpal_l_sdk.s" "middle_01_l_ctrl_offset_sdk.is";
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "middle_01_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "middle_01_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "middle_01_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix16.otx" "middle_01_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix16.oty" "middle_01_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix16.otz" "middle_01_l_ctrl_offset_sdk.tz";
connectAttr "middle_01_l_ctrl_offset_sdk.s" "middle_01_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide21.ox" "middle_01_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide21.oy" "middle_01_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide21.oz" "middle_01_l_ctrl_dst_sdk.sz";
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "middle_01_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "middle_01_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "middle_01_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix17.otx" "middle_01_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix17.oty" "middle_01_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix17.otz" "middle_01_l_ctrl_dst_sdk.tz";
connectAttr "middle_01_l_ctrl_dst_sdk.s" "middle_01_l_sdk.is";
connectAttr "multiplyDivide22.ox" "middle_01_l_sdk.sx";
connectAttr "multiplyDivide22.oy" "middle_01_l_sdk.sy";
connectAttr "multiplyDivide22.oz" "middle_01_l_sdk.sz";
connectAttr "armHand:middle_01_l_sdk_sdk_constrainR_dm.orx" "middle_01_l_sdk.rx"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_constrainR_dm.ory" "middle_01_l_sdk.ry"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_constrainR_dm.orz" "middle_01_l_sdk.rz"
		;
connectAttr "decomposeMatrix18.otx" "middle_01_l_sdk.tx";
connectAttr "decomposeMatrix18.oty" "middle_01_l_sdk.ty";
connectAttr "decomposeMatrix18.otz" "middle_01_l_sdk.tz";
connectAttr "multiplyDivide23.ox" "middle_02_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide23.oy" "middle_02_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide23.oz" "middle_02_l_ctrl_offset_sdk.sz";
connectAttr "middle_01_l_sdk.s" "middle_02_l_ctrl_offset_sdk.is";
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "middle_02_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "middle_02_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "middle_02_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix19.otx" "middle_02_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix19.oty" "middle_02_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix19.otz" "middle_02_l_ctrl_offset_sdk.tz";
connectAttr "middle_02_l_ctrl_offset_sdk.s" "middle_02_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide24.ox" "middle_02_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide24.oy" "middle_02_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide24.oz" "middle_02_l_ctrl_dst_sdk.sz";
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "middle_02_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "middle_02_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "middle_02_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix20.otx" "middle_02_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix20.oty" "middle_02_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix20.otz" "middle_02_l_ctrl_dst_sdk.tz";
connectAttr "middle_02_l_ctrl_dst_sdk.s" "middle_02_l_sdk.is";
connectAttr "multiplyDivide25.ox" "middle_02_l_sdk.sx";
connectAttr "multiplyDivide25.oy" "middle_02_l_sdk.sy";
connectAttr "multiplyDivide25.oz" "middle_02_l_sdk.sz";
connectAttr "armHand:middle_02_l_sdk_sdk_constrainR_dm.orx" "middle_02_l_sdk.rx"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_constrainR_dm.ory" "middle_02_l_sdk.ry"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_constrainR_dm.orz" "middle_02_l_sdk.rz"
		;
connectAttr "decomposeMatrix21.otx" "middle_02_l_sdk.tx";
connectAttr "decomposeMatrix21.oty" "middle_02_l_sdk.ty";
connectAttr "decomposeMatrix21.otz" "middle_02_l_sdk.tz";
connectAttr "multiplyDivide26.ox" "middle_03_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide26.oy" "middle_03_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide26.oz" "middle_03_l_ctrl_offset_sdk.sz";
connectAttr "middle_02_l_sdk.s" "middle_03_l_ctrl_offset_sdk.is";
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "middle_03_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "middle_03_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "middle_03_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix22.otx" "middle_03_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix22.oty" "middle_03_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix22.otz" "middle_03_l_ctrl_offset_sdk.tz";
connectAttr "middle_03_l_ctrl_offset_sdk.s" "middle_03_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide27.ox" "middle_03_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide27.oy" "middle_03_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide27.oz" "middle_03_l_ctrl_dst_sdk.sz";
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "middle_03_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "middle_03_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "middle_03_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix23.otx" "middle_03_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix23.oty" "middle_03_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix23.otz" "middle_03_l_ctrl_dst_sdk.tz";
connectAttr "middle_03_l_ctrl_dst_sdk.s" "middle_03_l_sdk.is";
connectAttr "multiplyDivide28.ox" "middle_03_l_sdk.sx";
connectAttr "multiplyDivide28.oy" "middle_03_l_sdk.sy";
connectAttr "multiplyDivide28.oz" "middle_03_l_sdk.sz";
connectAttr "armHand:middle_03_l_sdk_sdk_constrainR_dm.orx" "middle_03_l_sdk.rx"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_constrainR_dm.ory" "middle_03_l_sdk.ry"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_constrainR_dm.orz" "middle_03_l_sdk.rz"
		;
connectAttr "decomposeMatrix24.otx" "middle_03_l_sdk.tx";
connectAttr "decomposeMatrix24.oty" "middle_03_l_sdk.ty";
connectAttr "decomposeMatrix24.otz" "middle_03_l_sdk.tz";
connectAttr "middle_03_l_ctrl_dst_sdk.s" "armHand:middle_03_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_offset.s" "armHand:middle_03_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_matrixSum.o" "armHand:middle_03_l_sdk_sdk.matrixSum"
		;
connectAttr "middle_03_l_ctrl_offset_sdk.s" "armHand:middle_03_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_offset.s" "armHand:middle_03_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:middle_03_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "middle_02_l_sdk.s" "armHand:middle_03_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_offset.s" "armHand:middle_03_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:middle_03_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "middle_02_l_ctrl_dst_sdk.s" "armHand:middle_02_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_offset.s" "armHand:middle_02_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_matrixSum.o" "armHand:middle_02_l_sdk_sdk.matrixSum"
		;
connectAttr "middle_02_l_ctrl_offset_sdk.s" "armHand:middle_02_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_offset.s" "armHand:middle_02_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:middle_02_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "middle_01_l_sdk.s" "armHand:middle_02_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_offset.s" "armHand:middle_02_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:middle_02_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "middle_01_l_ctrl_dst_sdk.s" "armHand:middle_01_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_offset.s" "armHand:middle_01_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_matrixSum.o" "armHand:middle_01_l_sdk_sdk.matrixSum"
		;
connectAttr "middle_01_l_ctrl_offset_sdk.s" "armHand:middle_01_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_offset.s" "armHand:middle_01_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:middle_01_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "middle_metacarpal_l_sdk.s" "armHand:middle_01_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_offset.s" "armHand:middle_01_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:middle_01_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:middle_metacarpal_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_offset.s" "armHand:middle_metacarpal_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_matrixSum.o" "armHand:middle_metacarpal_l_sdk_sdk.matrixSum"
		;
connectAttr "multiplyDivide37.ox" "ring_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide37.oy" "ring_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide37.oz" "ring_metacarpal_l_sdk.sz";
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_constrainR_dm.orx" "ring_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_constrainR_dm.ory" "ring_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_constrainR_dm.orz" "ring_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix29.otx" "ring_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix29.oty" "ring_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix29.otz" "ring_metacarpal_l_sdk.tz";
connectAttr "multiplyDivide38.ox" "ring_01_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide38.oy" "ring_01_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide38.oz" "ring_01_l_ctrl_offset_sdk.sz";
connectAttr "ring_metacarpal_l_sdk.s" "ring_01_l_ctrl_offset_sdk.is";
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "ring_01_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "ring_01_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "ring_01_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix30.otx" "ring_01_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix30.oty" "ring_01_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix30.otz" "ring_01_l_ctrl_offset_sdk.tz";
connectAttr "ring_01_l_ctrl_offset_sdk.s" "ring_01_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide39.ox" "ring_01_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide39.oy" "ring_01_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide39.oz" "ring_01_l_ctrl_dst_sdk.sz";
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "ring_01_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "ring_01_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "ring_01_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix31.otx" "ring_01_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix31.oty" "ring_01_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix31.otz" "ring_01_l_ctrl_dst_sdk.tz";
connectAttr "ring_01_l_ctrl_dst_sdk.s" "ring_01_l_sdk.is";
connectAttr "multiplyDivide40.ox" "ring_01_l_sdk.sx";
connectAttr "multiplyDivide40.oy" "ring_01_l_sdk.sy";
connectAttr "multiplyDivide40.oz" "ring_01_l_sdk.sz";
connectAttr "armHand:ring_01_l_sdk_sdk_constrainR_dm.orx" "ring_01_l_sdk.rx";
connectAttr "armHand:ring_01_l_sdk_sdk_constrainR_dm.ory" "ring_01_l_sdk.ry";
connectAttr "armHand:ring_01_l_sdk_sdk_constrainR_dm.orz" "ring_01_l_sdk.rz";
connectAttr "decomposeMatrix32.otx" "ring_01_l_sdk.tx";
connectAttr "decomposeMatrix32.oty" "ring_01_l_sdk.ty";
connectAttr "decomposeMatrix32.otz" "ring_01_l_sdk.tz";
connectAttr "multiplyDivide41.ox" "ring_02_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide41.oy" "ring_02_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide41.oz" "ring_02_l_ctrl_offset_sdk.sz";
connectAttr "ring_01_l_sdk.s" "ring_02_l_ctrl_offset_sdk.is";
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "ring_02_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "ring_02_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "ring_02_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix33.otx" "ring_02_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix33.oty" "ring_02_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix33.otz" "ring_02_l_ctrl_offset_sdk.tz";
connectAttr "ring_02_l_ctrl_offset_sdk.s" "ring_02_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide42.ox" "ring_02_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide42.oy" "ring_02_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide42.oz" "ring_02_l_ctrl_dst_sdk.sz";
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "ring_02_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "ring_02_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "ring_02_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix34.otx" "ring_02_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix34.oty" "ring_02_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix34.otz" "ring_02_l_ctrl_dst_sdk.tz";
connectAttr "ring_02_l_ctrl_dst_sdk.s" "ring_02_l_sdk.is";
connectAttr "multiplyDivide43.ox" "ring_02_l_sdk.sx";
connectAttr "multiplyDivide43.oy" "ring_02_l_sdk.sy";
connectAttr "multiplyDivide43.oz" "ring_02_l_sdk.sz";
connectAttr "armHand:ring_02_l_sdk_sdk_constrainR_dm.orx" "ring_02_l_sdk.rx";
connectAttr "armHand:ring_02_l_sdk_sdk_constrainR_dm.ory" "ring_02_l_sdk.ry";
connectAttr "armHand:ring_02_l_sdk_sdk_constrainR_dm.orz" "ring_02_l_sdk.rz";
connectAttr "decomposeMatrix35.otx" "ring_02_l_sdk.tx";
connectAttr "decomposeMatrix35.oty" "ring_02_l_sdk.ty";
connectAttr "decomposeMatrix35.otz" "ring_02_l_sdk.tz";
connectAttr "multiplyDivide44.ox" "ring_03_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide44.oy" "ring_03_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide44.oz" "ring_03_l_ctrl_offset_sdk.sz";
connectAttr "ring_02_l_sdk.s" "ring_03_l_ctrl_offset_sdk.is";
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "ring_03_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "ring_03_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "ring_03_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix36.otx" "ring_03_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix36.oty" "ring_03_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix36.otz" "ring_03_l_ctrl_offset_sdk.tz";
connectAttr "ring_03_l_ctrl_offset_sdk.s" "ring_03_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide45.ox" "ring_03_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide45.oy" "ring_03_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide45.oz" "ring_03_l_ctrl_dst_sdk.sz";
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "ring_03_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "ring_03_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "ring_03_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix37.otx" "ring_03_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix37.oty" "ring_03_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix37.otz" "ring_03_l_ctrl_dst_sdk.tz";
connectAttr "ring_03_l_ctrl_dst_sdk.s" "ring_03_l_sdk.is";
connectAttr "multiplyDivide46.ox" "ring_03_l_sdk.sx";
connectAttr "multiplyDivide46.oy" "ring_03_l_sdk.sy";
connectAttr "multiplyDivide46.oz" "ring_03_l_sdk.sz";
connectAttr "armHand:ring_03_l_sdk_sdk_constrainR_dm.orx" "ring_03_l_sdk.rx";
connectAttr "armHand:ring_03_l_sdk_sdk_constrainR_dm.ory" "ring_03_l_sdk.ry";
connectAttr "armHand:ring_03_l_sdk_sdk_constrainR_dm.orz" "ring_03_l_sdk.rz";
connectAttr "decomposeMatrix38.otx" "ring_03_l_sdk.tx";
connectAttr "decomposeMatrix38.oty" "ring_03_l_sdk.ty";
connectAttr "decomposeMatrix38.otz" "ring_03_l_sdk.tz";
connectAttr "ring_03_l_ctrl_dst_sdk.s" "armHand:ring_03_l_sdk_sdk_offset.is";
connectAttr "armHand:ring_03_l_sdk_sdk_offset.s" "armHand:ring_03_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_03_l_sdk_sdk_matrixSum.o" "armHand:ring_03_l_sdk_sdk.matrixSum"
		;
connectAttr "ring_03_l_ctrl_offset_sdk.s" "armHand:ring_03_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_offset.s" "armHand:ring_03_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:ring_03_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "ring_02_l_sdk.s" "armHand:ring_03_l_ctrl_offset_sdk_sdk_offset.is";
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_offset.s" "armHand:ring_03_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:ring_03_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "ring_02_l_ctrl_dst_sdk.s" "armHand:ring_02_l_sdk_sdk_offset.is";
connectAttr "armHand:ring_02_l_sdk_sdk_offset.s" "armHand:ring_02_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_02_l_sdk_sdk_matrixSum.o" "armHand:ring_02_l_sdk_sdk.matrixSum"
		;
connectAttr "ring_02_l_ctrl_offset_sdk.s" "armHand:ring_02_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_offset.s" "armHand:ring_02_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:ring_02_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "ring_01_l_sdk.s" "armHand:ring_02_l_ctrl_offset_sdk_sdk_offset.is";
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_offset.s" "armHand:ring_02_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:ring_02_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "ring_01_l_ctrl_dst_sdk.s" "armHand:ring_01_l_sdk_sdk_offset.is";
connectAttr "armHand:ring_01_l_sdk_sdk_offset.s" "armHand:ring_01_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_01_l_sdk_sdk_matrixSum.o" "armHand:ring_01_l_sdk_sdk.matrixSum"
		;
connectAttr "ring_01_l_ctrl_offset_sdk.s" "armHand:ring_01_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_offset.s" "armHand:ring_01_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:ring_01_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "ring_metacarpal_l_sdk.s" "armHand:ring_01_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_offset.s" "armHand:ring_01_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:ring_01_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:ring_metacarpal_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_offset.s" "armHand:ring_metacarpal_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_matrixSum.o" "armHand:ring_metacarpal_l_sdk_sdk.matrixSum"
		;
connectAttr "multiplyDivide55.ox" "pinky_metacarpal_l_sdk.sx";
connectAttr "multiplyDivide55.oy" "pinky_metacarpal_l_sdk.sy";
connectAttr "multiplyDivide55.oz" "pinky_metacarpal_l_sdk.sz";
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_dm.orx" "pinky_metacarpal_l_sdk.rx"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_dm.ory" "pinky_metacarpal_l_sdk.ry"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_dm.orz" "pinky_metacarpal_l_sdk.rz"
		;
connectAttr "decomposeMatrix43.otx" "pinky_metacarpal_l_sdk.tx";
connectAttr "decomposeMatrix43.oty" "pinky_metacarpal_l_sdk.ty";
connectAttr "decomposeMatrix43.otz" "pinky_metacarpal_l_sdk.tz";
connectAttr "multiplyDivide56.ox" "pinky_01_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide56.oy" "pinky_01_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide56.oz" "pinky_01_l_ctrl_offset_sdk.sz";
connectAttr "pinky_metacarpal_l_sdk.s" "pinky_01_l_ctrl_offset_sdk.is";
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "pinky_01_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "pinky_01_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "pinky_01_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix44.otx" "pinky_01_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix44.oty" "pinky_01_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix44.otz" "pinky_01_l_ctrl_offset_sdk.tz";
connectAttr "pinky_01_l_ctrl_offset_sdk.s" "pinky_01_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide57.ox" "pinky_01_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide57.oy" "pinky_01_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide57.oz" "pinky_01_l_ctrl_dst_sdk.sz";
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "pinky_01_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "pinky_01_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "pinky_01_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix45.otx" "pinky_01_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix45.oty" "pinky_01_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix45.otz" "pinky_01_l_ctrl_dst_sdk.tz";
connectAttr "pinky_01_l_ctrl_dst_sdk.s" "pinky_01_l_sdk.is";
connectAttr "multiplyDivide58.ox" "pinky_01_l_sdk.sx";
connectAttr "multiplyDivide58.oy" "pinky_01_l_sdk.sy";
connectAttr "multiplyDivide58.oz" "pinky_01_l_sdk.sz";
connectAttr "armHand:pinky_01_l_sdk_sdk_constrainR_dm.orx" "pinky_01_l_sdk.rx";
connectAttr "armHand:pinky_01_l_sdk_sdk_constrainR_dm.ory" "pinky_01_l_sdk.ry";
connectAttr "armHand:pinky_01_l_sdk_sdk_constrainR_dm.orz" "pinky_01_l_sdk.rz";
connectAttr "decomposeMatrix46.otx" "pinky_01_l_sdk.tx";
connectAttr "decomposeMatrix46.oty" "pinky_01_l_sdk.ty";
connectAttr "decomposeMatrix46.otz" "pinky_01_l_sdk.tz";
connectAttr "multiplyDivide59.ox" "pinky_02_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide59.oy" "pinky_02_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide59.oz" "pinky_02_l_ctrl_offset_sdk.sz";
connectAttr "pinky_01_l_sdk.s" "pinky_02_l_ctrl_offset_sdk.is";
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "pinky_02_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "pinky_02_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "pinky_02_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix47.otx" "pinky_02_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix47.oty" "pinky_02_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix47.otz" "pinky_02_l_ctrl_offset_sdk.tz";
connectAttr "pinky_02_l_ctrl_offset_sdk.s" "pinky_02_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide60.ox" "pinky_02_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide60.oy" "pinky_02_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide60.oz" "pinky_02_l_ctrl_dst_sdk.sz";
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "pinky_02_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "pinky_02_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "pinky_02_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix48.otx" "pinky_02_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix48.oty" "pinky_02_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix48.otz" "pinky_02_l_ctrl_dst_sdk.tz";
connectAttr "pinky_02_l_ctrl_dst_sdk.s" "pinky_02_l_sdk.is";
connectAttr "multiplyDivide61.ox" "pinky_02_l_sdk.sx";
connectAttr "multiplyDivide61.oy" "pinky_02_l_sdk.sy";
connectAttr "multiplyDivide61.oz" "pinky_02_l_sdk.sz";
connectAttr "armHand:pinky_02_l_sdk_sdk_constrainR_dm.orx" "pinky_02_l_sdk.rx";
connectAttr "armHand:pinky_02_l_sdk_sdk_constrainR_dm.ory" "pinky_02_l_sdk.ry";
connectAttr "armHand:pinky_02_l_sdk_sdk_constrainR_dm.orz" "pinky_02_l_sdk.rz";
connectAttr "decomposeMatrix49.otx" "pinky_02_l_sdk.tx";
connectAttr "decomposeMatrix49.oty" "pinky_02_l_sdk.ty";
connectAttr "decomposeMatrix49.otz" "pinky_02_l_sdk.tz";
connectAttr "multiplyDivide62.ox" "pinky_03_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide62.oy" "pinky_03_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide62.oz" "pinky_03_l_ctrl_offset_sdk.sz";
connectAttr "pinky_02_l_sdk.s" "pinky_03_l_ctrl_offset_sdk.is";
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "pinky_03_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "pinky_03_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "pinky_03_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix50.otx" "pinky_03_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix50.oty" "pinky_03_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix50.otz" "pinky_03_l_ctrl_offset_sdk.tz";
connectAttr "pinky_03_l_ctrl_offset_sdk.s" "pinky_03_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide63.ox" "pinky_03_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide63.oy" "pinky_03_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide63.oz" "pinky_03_l_ctrl_dst_sdk.sz";
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "pinky_03_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "pinky_03_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "pinky_03_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix51.otx" "pinky_03_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix51.oty" "pinky_03_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix51.otz" "pinky_03_l_ctrl_dst_sdk.tz";
connectAttr "pinky_03_l_ctrl_dst_sdk.s" "pinky_03_l_sdk.is";
connectAttr "multiplyDivide64.ox" "pinky_03_l_sdk.sx";
connectAttr "multiplyDivide64.oy" "pinky_03_l_sdk.sy";
connectAttr "multiplyDivide64.oz" "pinky_03_l_sdk.sz";
connectAttr "armHand:pinky_03_l_sdk_sdk_constrainR_dm.orx" "pinky_03_l_sdk.rx";
connectAttr "armHand:pinky_03_l_sdk_sdk_constrainR_dm.ory" "pinky_03_l_sdk.ry";
connectAttr "armHand:pinky_03_l_sdk_sdk_constrainR_dm.orz" "pinky_03_l_sdk.rz";
connectAttr "decomposeMatrix52.otx" "pinky_03_l_sdk.tx";
connectAttr "decomposeMatrix52.oty" "pinky_03_l_sdk.ty";
connectAttr "decomposeMatrix52.otz" "pinky_03_l_sdk.tz";
connectAttr "pinky_03_l_ctrl_dst_sdk.s" "armHand:pinky_03_l_sdk_sdk_offset.is";
connectAttr "armHand:pinky_03_l_sdk_sdk_offset.s" "armHand:pinky_03_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_03_l_sdk_sdk_matrixSum.o" "armHand:pinky_03_l_sdk_sdk.matrixSum"
		;
connectAttr "pinky_03_l_ctrl_offset_sdk.s" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_offset.s" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:pinky_03_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "pinky_02_l_sdk.s" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_offset.s" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:pinky_03_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "pinky_02_l_ctrl_dst_sdk.s" "armHand:pinky_02_l_sdk_sdk_offset.is";
connectAttr "armHand:pinky_02_l_sdk_sdk_offset.s" "armHand:pinky_02_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_02_l_sdk_sdk_matrixSum.o" "armHand:pinky_02_l_sdk_sdk.matrixSum"
		;
connectAttr "pinky_02_l_ctrl_offset_sdk.s" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_offset.s" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:pinky_02_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "pinky_01_l_sdk.s" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_offset.s" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:pinky_02_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "pinky_01_l_ctrl_dst_sdk.s" "armHand:pinky_01_l_sdk_sdk_offset.is";
connectAttr "armHand:pinky_01_l_sdk_sdk_offset.s" "armHand:pinky_01_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_01_l_sdk_sdk_matrixSum.o" "armHand:pinky_01_l_sdk_sdk.matrixSum"
		;
connectAttr "pinky_01_l_ctrl_offset_sdk.s" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_offset.s" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:pinky_01_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "pinky_metacarpal_l_sdk.s" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_offset.s" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:pinky_01_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:pinky_metacarpal_l_sdk_sdk_offset.is"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_offset.s" "armHand:pinky_metacarpal_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_matrixSum.o" "armHand:pinky_metacarpal_l_sdk_sdk.matrixSum"
		;
connectAttr "multiplyDivide73.ox" "thumb_01_l_sdk.sx";
connectAttr "multiplyDivide73.oy" "thumb_01_l_sdk.sy";
connectAttr "multiplyDivide73.oz" "thumb_01_l_sdk.sz";
connectAttr "armHand:thumb_01_l_sdk_sdk_constrainR_dm.orx" "thumb_01_l_sdk.rx";
connectAttr "armHand:thumb_01_l_sdk_sdk_constrainR_dm.ory" "thumb_01_l_sdk.ry";
connectAttr "armHand:thumb_01_l_sdk_sdk_constrainR_dm.orz" "thumb_01_l_sdk.rz";
connectAttr "decomposeMatrix57.otx" "thumb_01_l_sdk.tx";
connectAttr "decomposeMatrix57.oty" "thumb_01_l_sdk.ty";
connectAttr "decomposeMatrix57.otz" "thumb_01_l_sdk.tz";
connectAttr "multiplyDivide74.ox" "thumb_02_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide74.oy" "thumb_02_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide74.oz" "thumb_02_l_ctrl_offset_sdk.sz";
connectAttr "thumb_01_l_sdk.s" "thumb_02_l_ctrl_offset_sdk.is";
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "thumb_02_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "thumb_02_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "thumb_02_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix58.otx" "thumb_02_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix58.oty" "thumb_02_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix58.otz" "thumb_02_l_ctrl_offset_sdk.tz";
connectAttr "thumb_02_l_ctrl_offset_sdk.s" "thumb_02_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide75.ox" "thumb_02_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide75.oy" "thumb_02_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide75.oz" "thumb_02_l_ctrl_dst_sdk.sz";
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "thumb_02_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "thumb_02_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "thumb_02_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix59.otx" "thumb_02_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix59.oty" "thumb_02_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix59.otz" "thumb_02_l_ctrl_dst_sdk.tz";
connectAttr "thumb_02_l_ctrl_dst_sdk.s" "thumb_02_l_sdk.is";
connectAttr "multiplyDivide76.ox" "thumb_02_l_sdk.sx";
connectAttr "multiplyDivide76.oy" "thumb_02_l_sdk.sy";
connectAttr "multiplyDivide76.oz" "thumb_02_l_sdk.sz";
connectAttr "armHand:thumb_02_l_sdk_sdk_constrainR_dm.orx" "thumb_02_l_sdk.rx";
connectAttr "armHand:thumb_02_l_sdk_sdk_constrainR_dm.ory" "thumb_02_l_sdk.ry";
connectAttr "armHand:thumb_02_l_sdk_sdk_constrainR_dm.orz" "thumb_02_l_sdk.rz";
connectAttr "decomposeMatrix60.otx" "thumb_02_l_sdk.tx";
connectAttr "decomposeMatrix60.oty" "thumb_02_l_sdk.ty";
connectAttr "decomposeMatrix60.otz" "thumb_02_l_sdk.tz";
connectAttr "multiplyDivide77.ox" "thumb_03_l_ctrl_offset_sdk.sx";
connectAttr "multiplyDivide77.oy" "thumb_03_l_ctrl_offset_sdk.sy";
connectAttr "multiplyDivide77.oz" "thumb_03_l_ctrl_offset_sdk.sz";
connectAttr "thumb_02_l_sdk.s" "thumb_03_l_ctrl_offset_sdk.is";
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orx" "thumb_03_l_ctrl_offset_sdk.rx"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_dm.ory" "thumb_03_l_ctrl_offset_sdk.ry"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_dm.orz" "thumb_03_l_ctrl_offset_sdk.rz"
		;
connectAttr "decomposeMatrix61.otx" "thumb_03_l_ctrl_offset_sdk.tx";
connectAttr "decomposeMatrix61.oty" "thumb_03_l_ctrl_offset_sdk.ty";
connectAttr "decomposeMatrix61.otz" "thumb_03_l_ctrl_offset_sdk.tz";
connectAttr "thumb_03_l_ctrl_offset_sdk.s" "thumb_03_l_ctrl_dst_sdk.is";
connectAttr "multiplyDivide78.ox" "thumb_03_l_ctrl_dst_sdk.sx";
connectAttr "multiplyDivide78.oy" "thumb_03_l_ctrl_dst_sdk.sy";
connectAttr "multiplyDivide78.oz" "thumb_03_l_ctrl_dst_sdk.sz";
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orx" "thumb_03_l_ctrl_dst_sdk.rx"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_dm.ory" "thumb_03_l_ctrl_dst_sdk.ry"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_dm.orz" "thumb_03_l_ctrl_dst_sdk.rz"
		;
connectAttr "decomposeMatrix62.otx" "thumb_03_l_ctrl_dst_sdk.tx";
connectAttr "decomposeMatrix62.oty" "thumb_03_l_ctrl_dst_sdk.ty";
connectAttr "decomposeMatrix62.otz" "thumb_03_l_ctrl_dst_sdk.tz";
connectAttr "thumb_03_l_ctrl_dst_sdk.s" "thumb_03_l_sdk.is";
connectAttr "multiplyDivide79.ox" "thumb_03_l_sdk.sx";
connectAttr "multiplyDivide79.oy" "thumb_03_l_sdk.sy";
connectAttr "multiplyDivide79.oz" "thumb_03_l_sdk.sz";
connectAttr "armHand:thumb_03_l_sdk_sdk_constrainR_dm.orx" "thumb_03_l_sdk.rx";
connectAttr "armHand:thumb_03_l_sdk_sdk_constrainR_dm.ory" "thumb_03_l_sdk.ry";
connectAttr "armHand:thumb_03_l_sdk_sdk_constrainR_dm.orz" "thumb_03_l_sdk.rz";
connectAttr "decomposeMatrix63.otx" "thumb_03_l_sdk.tx";
connectAttr "decomposeMatrix63.oty" "thumb_03_l_sdk.ty";
connectAttr "decomposeMatrix63.otz" "thumb_03_l_sdk.tz";
connectAttr "thumb_03_l_ctrl_dst_sdk.s" "armHand:thumb_03_l_sdk_sdk_offset.is";
connectAttr "armHand:thumb_03_l_sdk_sdk_offset.s" "armHand:thumb_03_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_03_l_sdk_sdk_matrixSum.o" "armHand:thumb_03_l_sdk_sdk.matrixSum"
		;
connectAttr "thumb_03_l_ctrl_offset_sdk.s" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_offset.s" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:thumb_03_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "thumb_02_l_sdk.s" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_offset.s" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:thumb_03_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "thumb_02_l_ctrl_dst_sdk.s" "armHand:thumb_02_l_sdk_sdk_offset.is";
connectAttr "armHand:thumb_02_l_sdk_sdk_offset.s" "armHand:thumb_02_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_02_l_sdk_sdk_matrixSum.o" "armHand:thumb_02_l_sdk_sdk.matrixSum"
		;
connectAttr "thumb_02_l_ctrl_offset_sdk.s" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_offset.is"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_offset.s" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_matrixSum.o" "armHand:thumb_02_l_ctrl_dst_sdk_sdk.matrixSum"
		;
connectAttr "thumb_01_l_sdk.s" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_offset.is"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_offset.s" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_matrixSum.o" "armHand:thumb_02_l_ctrl_offset_sdk_sdk.matrixSum"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:thumb_01_l_sdk_sdk_offset.is";
connectAttr "armHand:thumb_01_l_sdk_sdk_offset.s" "armHand:thumb_01_l_sdk_sdk_dst.is"
		;
connectAttr "armHand:thumb_01_l_sdk_sdk_matrixSum.o" "armHand:thumb_01_l_sdk_sdk.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "armHand:upperarm_l_fk.sx"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "armHand:upperarm_l_fk.sy"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "armHand:upperarm_l_fk.sz"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_constrainT_dm.otx" "armHand:upperarm_l_fk.tx"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_constrainT_dm.oty" "armHand:upperarm_l_fk.ty"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_constrainT_dm.otz" "armHand:upperarm_l_fk.tz"
		;
connectAttr "armHand:upperarm_l_fk.s" "armHand:forearm_l_fk.is";
connectAttr "armHand:forearm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "armHand:forearm_l_fk.sx"
		;
connectAttr "armHand:forearm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "armHand:forearm_l_fk.sy"
		;
connectAttr "armHand:forearm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "armHand:forearm_l_fk.sz"
		;
connectAttr "armHand:forearm_l_fk_ctrl_constrainT_dm.otx" "armHand:forearm_l_fk.tx"
		;
connectAttr "armHand:forearm_l_fk_ctrl_constrainT_dm.oty" "armHand:forearm_l_fk.ty"
		;
connectAttr "armHand:forearm_l_fk_ctrl_constrainT_dm.otz" "armHand:forearm_l_fk.tz"
		;
connectAttr "armHand:forearm_l_fk.s" "armHand:hand_l_fk.is";
connectAttr "armHand:hand_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.ox" "armHand:hand_l_fk.sx"
		;
connectAttr "armHand:hand_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oy" "armHand:hand_l_fk.sy"
		;
connectAttr "armHand:hand_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.oz" "armHand:hand_l_fk.sz"
		;
connectAttr "armHand:hand_l_fk_ctrl_constrainT_dm.otx" "armHand:hand_l_fk.tx";
connectAttr "armHand:hand_l_fk_ctrl_constrainT_dm.oty" "armHand:hand_l_fk.ty";
connectAttr "armHand:hand_l_fk_ctrl_constrainT_dm.otz" "armHand:hand_l_fk.tz";
connectAttr "armHand:forearm_l_fk.s" "armHand:hand_l_fk_ctrl_offset.is";
connectAttr "armHand:hand_l_fk_ctrl_offset.s" "armHand:hand_l_fk_ctrl_dst.is";
connectAttr "armHand:hand_l_fk_ctrl_matrixSum.o" "armHand:hand_l_fk_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:hand_l_fk_ctrl.fk";
connectAttr "armHand:upperarm_l_fk.s" "armHand:forearm_l_fk_ctrl_offset.is";
connectAttr "armHand:forearm_l_fk_ctrl_offset.s" "armHand:forearm_l_fk_ctrl_dst.is"
		;
connectAttr "armHand:forearm_l_fk_ctrl_matrixSum.o" "armHand:forearm_l_fk_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:forearm_l_fk_ctrl.fk";
connectAttr "mue_choiceTransform2.osx" "armHand:upperarm_l_ik.sx";
connectAttr "armHand:upperarm_l_ik_ctrl_constrainT_dm.otx" "armHand:upperarm_l_ik.tx"
		;
connectAttr "armHand:upperarm_l_ik_ctrl_constrainT_dm.oty" "armHand:upperarm_l_ik.ty"
		;
connectAttr "armHand:upperarm_l_ik_ctrl_constrainT_dm.otz" "armHand:upperarm_l_ik.tz"
		;
connectAttr "decomposeMatrix70.orx" "armHand:upperarm_l_ik.rx";
connectAttr "decomposeMatrix70.ory" "armHand:upperarm_l_ik.ry";
connectAttr "decomposeMatrix70.orz" "armHand:upperarm_l_ik.rz";
connectAttr "armHand:upperarm_l_ik.s" "armHand:forearm_l_ik.is";
connectAttr "mue_choiceTransform3.osx" "armHand:forearm_l_ik.sx";
connectAttr "decomposeMatrix71.orx" "armHand:forearm_l_ik.rx";
connectAttr "decomposeMatrix71.ory" "armHand:forearm_l_ik.ry";
connectAttr "decomposeMatrix71.orz" "armHand:forearm_l_ik.rz";
connectAttr "armHand:forearm_l_ik.s" "armHand:hand_l_ik.is";
connectAttr "armHand:hand_l_ik_ctrl_constrainR_dm.orx" "armHand:hand_l_ik.rx";
connectAttr "armHand:hand_l_ik_ctrl_constrainR_dm.ory" "armHand:hand_l_ik.ry";
connectAttr "armHand:hand_l_ik_ctrl_constrainR_dm.orz" "armHand:hand_l_ik.rz";
connectAttr "armHand:upperarm_l_ik.s" "armHand:forearm_l_ik_ctrl_offset.is";
connectAttr "armHand:forearm_l_ik_ctrl_offset.s" "armHand:forearm_l_ik_ctrl_dst.is"
		;
connectAttr "armHand:forearm_l_ik_ctrl_matrixSum.o" "armHand:forearm_l_ik_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:forearm_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "armHand:forearm_l_ik_ctrl.v";
connectAttr "armHand:arm_l_ik_pv_ctrl_offset.s" "armHand:arm_l_ik_pv_ctrl_dst.is"
		;
connectAttr "armHand:arm_l_ik_pv_ctrl_matrixSum.o" "armHand:arm_l_ik_pv_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:arm_l_ik_pv_ctrl.fk";
connectAttr "reverse1.ox" "armHand:arm_l_ik_pv_ctrl.v";
connectAttr "armHand:arm_l_ik_eff_ctrl_offset.s" "armHand:arm_l_ik_eff_ctrl_dst.is"
		;
connectAttr "armHand:arm_l_ik_eff_ctrl_matrixSum.o" "armHand:arm_l_ik_eff_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:arm_l_ik_eff_ctrl.fk";
connectAttr "reverse1.ox" "armHand:arm_l_ik_eff_ctrl.v";
connectAttr "armHand:hand_l_ik_ctrl_offset.s" "armHand:hand_l_ik_ctrl_dst.is";
connectAttr "armHand:hand_l_ik_ctrl_matrixSum.o" "armHand:hand_l_ik_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:hand_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "armHand:hand_l_ik_ctrl.v";
connectAttr "armHand:upperarm_l_ik_ctrl_offset.s" "armHand:upperarm_l_ik_ctrl_dst.is"
		;
connectAttr "armHand:upperarm_l_ik_ctrl_matrixSum.o" "armHand:upperarm_l_ik_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:upperarm_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "armHand:upperarm_l_ik_ctrl.v";
connectAttr "armHand:upperarm_l_fk_ctrl_offset.s" "armHand:upperarm_l_fk_ctrl_dst.is"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_matrixSum.o" "armHand:upperarm_l_fk_ctrl.matrixSum"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "armHand:upperarm_l_fk_ctrl.v";
connectAttr "armHand:index_metacarpal_l_ctrl_offset.s" "armHand:index_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.tx" "armHand:index_metacarpal_l_ctrl_dst.tx"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.ty" "armHand:index_metacarpal_l_ctrl_dst.ty"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.tz" "armHand:index_metacarpal_l_ctrl_dst.tz"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.rx" "armHand:index_metacarpal_l_ctrl_dst.rx"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.ry" "armHand:index_metacarpal_l_ctrl_dst.ry"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.rz" "armHand:index_metacarpal_l_ctrl_dst.rz"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_matrixSum.o" "armHand:index_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_offset.s" "armHand:middle_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.tx" "armHand:middle_metacarpal_l_ctrl_dst.tx"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.ty" "armHand:middle_metacarpal_l_ctrl_dst.ty"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.tz" "armHand:middle_metacarpal_l_ctrl_dst.tz"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.rx" "armHand:middle_metacarpal_l_ctrl_dst.rx"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.ry" "armHand:middle_metacarpal_l_ctrl_dst.ry"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.rz" "armHand:middle_metacarpal_l_ctrl_dst.rz"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_matrixSum.o" "armHand:middle_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_offset.s" "armHand:ring_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.tx" "armHand:ring_metacarpal_l_ctrl_dst.tx"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.ty" "armHand:ring_metacarpal_l_ctrl_dst.ty"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.tz" "armHand:ring_metacarpal_l_ctrl_dst.tz"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.rx" "armHand:ring_metacarpal_l_ctrl_dst.rx"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.ry" "armHand:ring_metacarpal_l_ctrl_dst.ry"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.rz" "armHand:ring_metacarpal_l_ctrl_dst.rz"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_matrixSum.o" "armHand:ring_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_offset.s" "armHand:pinky_metacarpal_l_ctrl_dst.is"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.tx" "armHand:pinky_metacarpal_l_ctrl_dst.tx"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.ty" "armHand:pinky_metacarpal_l_ctrl_dst.ty"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.tz" "armHand:pinky_metacarpal_l_ctrl_dst.tz"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.rx" "armHand:pinky_metacarpal_l_ctrl_dst.rx"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.ry" "armHand:pinky_metacarpal_l_ctrl_dst.ry"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.rz" "armHand:pinky_metacarpal_l_ctrl_dst.rz"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_matrixSum.o" "armHand:pinky_metacarpal_l_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_01_l_ctrl_offset.s" "armHand:thumb_01_l_ctrl_dst.is";
connectAttr "armHand:thumb_01_l_sdk_sdk.tx" "armHand:thumb_01_l_ctrl_dst.tx";
connectAttr "armHand:thumb_01_l_sdk_sdk.ty" "armHand:thumb_01_l_ctrl_dst.ty";
connectAttr "armHand:thumb_01_l_sdk_sdk.tz" "armHand:thumb_01_l_ctrl_dst.tz";
connectAttr "armHand:thumb_01_l_sdk_sdk.rx" "armHand:thumb_01_l_ctrl_dst.rx";
connectAttr "armHand:thumb_01_l_sdk_sdk.ry" "armHand:thumb_01_l_ctrl_dst.ry";
connectAttr "armHand:thumb_01_l_sdk_sdk.rz" "armHand:thumb_01_l_ctrl_dst.rz";
connectAttr "armHand:thumb_01_l_ctrl_matrixSum.o" "armHand:thumb_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset.s" "armHand:thumb_02_l_ctrl_dst.is";
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.tx" "armHand:thumb_02_l_ctrl_dst.tx"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.ty" "armHand:thumb_02_l_ctrl_dst.ty"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.tz" "armHand:thumb_02_l_ctrl_dst.tz"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.rx" "armHand:thumb_02_l_ctrl_dst.rx"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.ry" "armHand:thumb_02_l_ctrl_dst.ry"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.rz" "armHand:thumb_02_l_ctrl_dst.rz"
		;
connectAttr "armHand:thumb_02_l_ctrl_matrixSum.o" "armHand:thumb_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset.s" "armHand:thumb_03_l_ctrl_dst.is";
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.tx" "armHand:thumb_03_l_ctrl_dst.tx"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.ty" "armHand:thumb_03_l_ctrl_dst.ty"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.tz" "armHand:thumb_03_l_ctrl_dst.tz"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.rx" "armHand:thumb_03_l_ctrl_dst.rx"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.ry" "armHand:thumb_03_l_ctrl_dst.ry"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.rz" "armHand:thumb_03_l_ctrl_dst.rz"
		;
connectAttr "armHand:thumb_03_l_ctrl_matrixSum.o" "armHand:thumb_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset.s" "armHand:pinky_01_l_ctrl_dst.is";
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.tx" "armHand:pinky_01_l_ctrl_dst.tx"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.ty" "armHand:pinky_01_l_ctrl_dst.ty"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.tz" "armHand:pinky_01_l_ctrl_dst.tz"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.rx" "armHand:pinky_01_l_ctrl_dst.rx"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.ry" "armHand:pinky_01_l_ctrl_dst.ry"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.rz" "armHand:pinky_01_l_ctrl_dst.rz"
		;
connectAttr "armHand:pinky_01_l_ctrl_matrixSum.o" "armHand:pinky_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset.s" "armHand:pinky_02_l_ctrl_dst.is";
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.tx" "armHand:pinky_02_l_ctrl_dst.tx"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.ty" "armHand:pinky_02_l_ctrl_dst.ty"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.tz" "armHand:pinky_02_l_ctrl_dst.tz"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.rx" "armHand:pinky_02_l_ctrl_dst.rx"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.ry" "armHand:pinky_02_l_ctrl_dst.ry"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.rz" "armHand:pinky_02_l_ctrl_dst.rz"
		;
connectAttr "armHand:pinky_02_l_ctrl_matrixSum.o" "armHand:pinky_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset.s" "armHand:pinky_03_l_ctrl_dst.is";
connectAttr "armHand:pinky_01_l_sdk_sdk.tx" "armHand:pinky_03_l_ctrl_dst.tx";
connectAttr "armHand:pinky_01_l_sdk_sdk.ty" "armHand:pinky_03_l_ctrl_dst.ty";
connectAttr "armHand:pinky_01_l_sdk_sdk.tz" "armHand:pinky_03_l_ctrl_dst.tz";
connectAttr "armHand:pinky_01_l_sdk_sdk.rx" "armHand:pinky_03_l_ctrl_dst.rx";
connectAttr "armHand:pinky_01_l_sdk_sdk.ry" "armHand:pinky_03_l_ctrl_dst.ry";
connectAttr "armHand:pinky_01_l_sdk_sdk.rz" "armHand:pinky_03_l_ctrl_dst.rz";
connectAttr "armHand:pinky_03_l_ctrl_matrixSum.o" "armHand:pinky_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_01_l_ctrl_offset.s" "armHand:ring_01_l_ctrl_dst.is";
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.tx" "armHand:ring_01_l_ctrl_dst.tx"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.ty" "armHand:ring_01_l_ctrl_dst.ty"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.tz" "armHand:ring_01_l_ctrl_dst.tz"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.rx" "armHand:ring_01_l_ctrl_dst.rx"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.ry" "armHand:ring_01_l_ctrl_dst.ry"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.rz" "armHand:ring_01_l_ctrl_dst.rz"
		;
connectAttr "armHand:ring_01_l_ctrl_matrixSum.o" "armHand:ring_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_02_l_ctrl_offset.s" "armHand:ring_02_l_ctrl_dst.is";
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.tx" "armHand:ring_02_l_ctrl_dst.tx"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.ty" "armHand:ring_02_l_ctrl_dst.ty"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.tz" "armHand:ring_02_l_ctrl_dst.tz"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.rx" "armHand:ring_02_l_ctrl_dst.rx"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.ry" "armHand:ring_02_l_ctrl_dst.ry"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.rz" "armHand:ring_02_l_ctrl_dst.rz"
		;
connectAttr "armHand:ring_02_l_ctrl_matrixSum.o" "armHand:ring_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:ring_03_l_ctrl_offset.s" "armHand:ring_03_l_ctrl_dst.is";
connectAttr "armHand:ring_01_l_sdk_sdk.tx" "armHand:ring_03_l_ctrl_dst.tx";
connectAttr "armHand:ring_01_l_sdk_sdk.ty" "armHand:ring_03_l_ctrl_dst.ty";
connectAttr "armHand:ring_01_l_sdk_sdk.tz" "armHand:ring_03_l_ctrl_dst.tz";
connectAttr "armHand:ring_01_l_sdk_sdk.rx" "armHand:ring_03_l_ctrl_dst.rx";
connectAttr "armHand:ring_01_l_sdk_sdk.ry" "armHand:ring_03_l_ctrl_dst.ry";
connectAttr "armHand:ring_01_l_sdk_sdk.rz" "armHand:ring_03_l_ctrl_dst.rz";
connectAttr "armHand:ring_03_l_ctrl_matrixSum.o" "armHand:ring_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_01_l_ctrl_offset.s" "armHand:middle_01_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.tx" "armHand:middle_01_l_ctrl_dst.tx"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.ty" "armHand:middle_01_l_ctrl_dst.ty"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.tz" "armHand:middle_01_l_ctrl_dst.tz"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.rx" "armHand:middle_01_l_ctrl_dst.rx"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.ry" "armHand:middle_01_l_ctrl_dst.ry"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.rz" "armHand:middle_01_l_ctrl_dst.rz"
		;
connectAttr "armHand:middle_01_l_ctrl_matrixSum.o" "armHand:middle_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_02_l_ctrl_offset.s" "armHand:middle_02_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.tx" "armHand:middle_02_l_ctrl_dst.tx"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.ty" "armHand:middle_02_l_ctrl_dst.ty"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.tz" "armHand:middle_02_l_ctrl_dst.tz"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.rx" "armHand:middle_02_l_ctrl_dst.rx"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.ry" "armHand:middle_02_l_ctrl_dst.ry"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.rz" "armHand:middle_02_l_ctrl_dst.rz"
		;
connectAttr "armHand:middle_02_l_ctrl_matrixSum.o" "armHand:middle_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:middle_03_l_ctrl_offset.s" "armHand:middle_03_l_ctrl_dst.is"
		;
connectAttr "armHand:middle_01_l_sdk_sdk.tx" "armHand:middle_03_l_ctrl_dst.tx";
connectAttr "armHand:middle_01_l_sdk_sdk.ty" "armHand:middle_03_l_ctrl_dst.ty";
connectAttr "armHand:middle_01_l_sdk_sdk.tz" "armHand:middle_03_l_ctrl_dst.tz";
connectAttr "armHand:middle_01_l_sdk_sdk.rx" "armHand:middle_03_l_ctrl_dst.rx";
connectAttr "armHand:middle_01_l_sdk_sdk.ry" "armHand:middle_03_l_ctrl_dst.ry";
connectAttr "armHand:middle_01_l_sdk_sdk.rz" "armHand:middle_03_l_ctrl_dst.rz";
connectAttr "armHand:middle_03_l_ctrl_matrixSum.o" "armHand:middle_03_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_01_l_ctrl_offset.s" "armHand:index_01_l_ctrl_dst.is";
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.tx" "armHand:index_01_l_ctrl_dst.tx"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.ty" "armHand:index_01_l_ctrl_dst.ty"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.tz" "armHand:index_01_l_ctrl_dst.tz"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.rx" "armHand:index_01_l_ctrl_dst.rx"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.ry" "armHand:index_01_l_ctrl_dst.ry"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.rz" "armHand:index_01_l_ctrl_dst.rz"
		;
connectAttr "armHand:index_01_l_ctrl_matrixSum.o" "armHand:index_01_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_02_l_ctrl_offset.s" "armHand:index_02_l_ctrl_dst.is";
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.tx" "armHand:index_02_l_ctrl_dst.tx"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.ty" "armHand:index_02_l_ctrl_dst.ty"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.tz" "armHand:index_02_l_ctrl_dst.tz"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.rx" "armHand:index_02_l_ctrl_dst.rx"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.ry" "armHand:index_02_l_ctrl_dst.ry"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.rz" "armHand:index_02_l_ctrl_dst.rz"
		;
connectAttr "armHand:index_02_l_ctrl_matrixSum.o" "armHand:index_02_l_ctrl.matrixSum"
		;
connectAttr "armHand:index_03_l_ctrl_offset.s" "armHand:index_03_l_ctrl_dst.is";
connectAttr "armHand:index_01_l_sdk_sdk.tx" "armHand:index_03_l_ctrl_dst.tx";
connectAttr "armHand:index_01_l_sdk_sdk.ty" "armHand:index_03_l_ctrl_dst.ty";
connectAttr "armHand:index_01_l_sdk_sdk.tz" "armHand:index_03_l_ctrl_dst.tz";
connectAttr "armHand:index_01_l_sdk_sdk.rx" "armHand:index_03_l_ctrl_dst.rx";
connectAttr "armHand:index_01_l_sdk_sdk.ry" "armHand:index_03_l_ctrl_dst.ry";
connectAttr "armHand:index_01_l_sdk_sdk.rz" "armHand:index_03_l_ctrl_dst.rz";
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
connectAttr "armHand:index_metacarpal_l_sdk_sdk.m" "armHand:index_metacarpal_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_dst.m" "armHand:index_metacarpal_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_offset.m" "armHand:index_metacarpal_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.m" "armHand:index_01_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_dst.m" "armHand:index_01_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_offset.m" "armHand:index_01_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.m" "armHand:index_01_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_dst.m" "armHand:index_01_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_offset.m" "armHand:index_01_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_01_l_sdk_sdk.m" "armHand:index_01_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_01_l_sdk_sdk_dst.m" "armHand:index_01_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_01_l_sdk_sdk_offset.m" "armHand:index_01_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk.m" "armHand:index_02_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_dst.m" "armHand:index_02_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_offset.m" "armHand:index_02_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk.m" "armHand:index_02_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_dst.m" "armHand:index_02_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_offset.m" "armHand:index_02_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_02_l_sdk_sdk.m" "armHand:index_02_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_02_l_sdk_sdk_dst.m" "armHand:index_02_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_02_l_sdk_sdk_offset.m" "armHand:index_02_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk.m" "armHand:index_03_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_dst.m" "armHand:index_03_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_offset.m" "armHand:index_03_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk.m" "armHand:index_03_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_dst.m" "armHand:index_03_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_offset.m" "armHand:index_03_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:index_03_l_sdk_sdk.m" "armHand:index_03_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:index_03_l_sdk_sdk_dst.m" "armHand:index_03_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:index_03_l_sdk_sdk_offset.m" "armHand:index_03_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide1.i1";
connectAttr "armHand:index_metacarpal_l_sdk_sdk.s" "multiplyDivide1.i2";
connectAttr "armHand:index_metacarpal_l_sdk_sdk.matrixSum" "armHand:index_metacarpal_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm.omat" "armHand:index_metacarpal_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk_constrainR_mm.o" "armHand:index_metacarpal_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_metacarpal_l_sdk_sdk.matrixSum" "decomposeMatrix1.imat"
		;
connectAttr "index_metacarpal_l_sdk.s" "armHand:index_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_metacarpal_l_sdk.s" "multiplyDivide2.i1";
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide2.i2";
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:index_01_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix2.imat"
		;
connectAttr "index_01_l_ctrl_offset_sdk.s" "armHand:index_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_01_l_ctrl_offset_sdk.s" "multiplyDivide3.i1";
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide3.i2";
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:index_01_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix3.imat"
		;
connectAttr "index_01_l_ctrl_dst_sdk.s" "armHand:index_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_01_l_ctrl_dst_sdk.s" "multiplyDivide4.i1";
connectAttr "armHand:index_01_l_sdk_sdk.s" "multiplyDivide4.i2";
connectAttr "armHand:index_01_l_sdk_sdk.matrixSum" "armHand:index_01_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:index_01_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_01_l_sdk_sdk_constrainR_mm.o" "armHand:index_01_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_01_l_sdk_sdk.matrixSum" "decomposeMatrix4.imat";
connectAttr "index_01_l_sdk.s" "armHand:index_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_01_l_sdk.s" "multiplyDivide5.i1";
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk.s" "multiplyDivide5.i2";
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:index_02_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix5.imat"
		;
connectAttr "index_02_l_ctrl_offset_sdk.s" "armHand:index_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_02_l_ctrl_offset_sdk.s" "multiplyDivide6.i1";
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk.s" "multiplyDivide6.i2";
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:index_02_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix6.imat"
		;
connectAttr "index_02_l_ctrl_dst_sdk.s" "armHand:index_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_02_l_ctrl_dst_sdk.s" "multiplyDivide7.i1";
connectAttr "armHand:index_02_l_sdk_sdk.s" "multiplyDivide7.i2";
connectAttr "armHand:index_02_l_sdk_sdk.matrixSum" "armHand:index_02_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:index_02_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_02_l_sdk_sdk_constrainR_mm.o" "armHand:index_02_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_02_l_sdk_sdk.matrixSum" "decomposeMatrix7.imat";
connectAttr "index_02_l_sdk.s" "armHand:index_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_02_l_sdk.s" "multiplyDivide8.i1";
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk.s" "multiplyDivide8.i2";
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:index_03_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix8.imat"
		;
connectAttr "index_03_l_ctrl_offset_sdk.s" "armHand:index_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_03_l_ctrl_offset_sdk.s" "multiplyDivide9.i1";
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk.s" "multiplyDivide9.i2";
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:index_03_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix9.imat"
		;
connectAttr "index_03_l_ctrl_dst_sdk.s" "armHand:index_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "index_03_l_ctrl_dst_sdk.s" "multiplyDivide10.i1";
connectAttr "armHand:index_03_l_sdk_sdk.s" "multiplyDivide10.i2";
connectAttr "armHand:index_03_l_sdk_sdk.matrixSum" "armHand:index_03_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:index_03_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_03_l_sdk_sdk_constrainR_mm.o" "armHand:index_03_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:index_03_l_sdk_sdk.matrixSum" "decomposeMatrix10.imat";
connectAttr "armHand:index_metacarpal_l_ctrl.s" "multiplyDivide11.i2";
connectAttr "multiplyDivide11.o" "multiplyDivide12.i1";
connectAttr "armHand:index_metacarpal_l_sdk_sdk.s" "multiplyDivide12.i2";
connectAttr "armHand:index_metacarpal_l_ctrl.matrixSum" "armHand:index_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm.omat" "armHand:index_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_metacarpal_l_ctrl_constrainR_mm.o" "armHand:index_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_metacarpal_l_ctrl.matrixSum" "decomposeMatrix11.imat"
		;
connectAttr "armHand:index_01_l_ctrl.s" "multiplyDivide13.i2";
connectAttr "multiplyDivide13.o" "multiplyDivide14.i1";
connectAttr "armHand:index_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide14.i2";
connectAttr "armHand:index_01_l_ctrl.matrixSum" "armHand:index_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:index_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_01_l_ctrl_constrainR_mm.o" "armHand:index_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_01_l_ctrl.matrixSum" "decomposeMatrix12.imat";
connectAttr "armHand:index_02_l_ctrl.s" "multiplyDivide15.i2";
connectAttr "multiplyDivide15.o" "multiplyDivide16.i1";
connectAttr "armHand:index_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide16.i2";
connectAttr "armHand:index_02_l_ctrl.matrixSum" "armHand:index_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_01_l_composeScaleMatrix_cm.omat" "armHand:index_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_02_l_ctrl_constrainR_mm.o" "armHand:index_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_02_l_ctrl.matrixSum" "decomposeMatrix13.imat";
connectAttr "armHand:index_03_l_ctrl.s" "multiplyDivide17.i2";
connectAttr "multiplyDivide17.o" "multiplyDivide18.i1";
connectAttr "armHand:index_01_l_sdk_sdk.s" "multiplyDivide18.i2";
connectAttr "armHand:index_03_l_ctrl.matrixSum" "armHand:index_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:index_02_l_composeScaleMatrix_cm.omat" "armHand:index_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:index_03_l_ctrl_constrainR_mm.o" "armHand:index_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:index_03_l_ctrl.matrixSum" "decomposeMatrix14.imat";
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
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.m" "armHand:middle_metacarpal_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_dst.m" "armHand:middle_metacarpal_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_offset.m" "armHand:middle_metacarpal_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.m" "armHand:middle_01_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_dst.m" "armHand:middle_01_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_offset.m" "armHand:middle_01_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.m" "armHand:middle_01_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_dst.m" "armHand:middle_01_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_offset.m" "armHand:middle_01_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_01_l_sdk_sdk.m" "armHand:middle_01_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_dst.m" "armHand:middle_01_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_offset.m" "armHand:middle_01_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk.m" "armHand:middle_02_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_dst.m" "armHand:middle_02_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_offset.m" "armHand:middle_02_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk.m" "armHand:middle_02_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_dst.m" "armHand:middle_02_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_offset.m" "armHand:middle_02_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_02_l_sdk_sdk.m" "armHand:middle_02_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_dst.m" "armHand:middle_02_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_offset.m" "armHand:middle_02_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk.m" "armHand:middle_03_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_dst.m" "armHand:middle_03_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_offset.m" "armHand:middle_03_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk.m" "armHand:middle_03_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_dst.m" "armHand:middle_03_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_offset.m" "armHand:middle_03_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:middle_03_l_sdk_sdk.m" "armHand:middle_03_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_dst.m" "armHand:middle_03_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_offset.m" "armHand:middle_03_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm1.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide19.i1";
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.s" "multiplyDivide19.i2";
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.matrixSum" "armHand:middle_metacarpal_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm1.omat" "armHand:middle_metacarpal_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk_constrainR_mm.o" "armHand:middle_metacarpal_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.matrixSum" "decomposeMatrix15.imat"
		;
connectAttr "middle_metacarpal_l_sdk.s" "armHand:middle_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_metacarpal_l_sdk.s" "multiplyDivide20.i1";
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide20.i2";
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:middle_01_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix16.imat"
		;
connectAttr "middle_01_l_ctrl_offset_sdk.s" "armHand:middle_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_01_l_ctrl_offset_sdk.s" "multiplyDivide21.i1";
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide21.i2";
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:middle_01_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix17.imat"
		;
connectAttr "middle_01_l_ctrl_dst_sdk.s" "armHand:middle_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_01_l_ctrl_dst_sdk.s" "multiplyDivide22.i1";
connectAttr "armHand:middle_01_l_sdk_sdk.s" "multiplyDivide22.i2";
connectAttr "armHand:middle_01_l_sdk_sdk.matrixSum" "armHand:middle_01_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:middle_01_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_01_l_sdk_sdk_constrainR_mm.o" "armHand:middle_01_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_01_l_sdk_sdk.matrixSum" "decomposeMatrix18.imat";
connectAttr "middle_01_l_sdk.s" "armHand:middle_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_01_l_sdk.s" "multiplyDivide23.i1";
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk.s" "multiplyDivide23.i2";
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:middle_02_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix19.imat"
		;
connectAttr "middle_02_l_ctrl_offset_sdk.s" "armHand:middle_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_02_l_ctrl_offset_sdk.s" "multiplyDivide24.i1";
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk.s" "multiplyDivide24.i2";
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:middle_02_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix20.imat"
		;
connectAttr "middle_02_l_ctrl_dst_sdk.s" "armHand:middle_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_02_l_ctrl_dst_sdk.s" "multiplyDivide25.i1";
connectAttr "armHand:middle_02_l_sdk_sdk.s" "multiplyDivide25.i2";
connectAttr "armHand:middle_02_l_sdk_sdk.matrixSum" "armHand:middle_02_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:middle_02_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_02_l_sdk_sdk_constrainR_mm.o" "armHand:middle_02_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_02_l_sdk_sdk.matrixSum" "decomposeMatrix21.imat";
connectAttr "middle_02_l_sdk.s" "armHand:middle_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_02_l_sdk.s" "multiplyDivide26.i1";
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk.s" "multiplyDivide26.i2";
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:middle_03_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix22.imat"
		;
connectAttr "middle_03_l_ctrl_offset_sdk.s" "armHand:middle_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_03_l_ctrl_offset_sdk.s" "multiplyDivide27.i1";
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk.s" "multiplyDivide27.i2";
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:middle_03_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix23.imat"
		;
connectAttr "middle_03_l_ctrl_dst_sdk.s" "armHand:middle_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "middle_03_l_ctrl_dst_sdk.s" "multiplyDivide28.i1";
connectAttr "armHand:middle_03_l_sdk_sdk.s" "multiplyDivide28.i2";
connectAttr "armHand:middle_03_l_sdk_sdk.matrixSum" "armHand:middle_03_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:middle_03_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_03_l_sdk_sdk_constrainR_mm.o" "armHand:middle_03_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:middle_03_l_sdk_sdk.matrixSum" "decomposeMatrix24.imat";
connectAttr "armHand:middle_metacarpal_l_ctrl.s" "multiplyDivide29.i2";
connectAttr "multiplyDivide29.o" "multiplyDivide30.i1";
connectAttr "armHand:middle_metacarpal_l_sdk_sdk.s" "multiplyDivide30.i2";
connectAttr "armHand:middle_metacarpal_l_ctrl.matrixSum" "armHand:middle_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm1.omat" "armHand:middle_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl_constrainR_mm.o" "armHand:middle_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_metacarpal_l_ctrl.matrixSum" "decomposeMatrix25.imat"
		;
connectAttr "armHand:middle_01_l_ctrl.s" "multiplyDivide31.i2";
connectAttr "multiplyDivide31.o" "multiplyDivide32.i1";
connectAttr "armHand:middle_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide32.i2";
connectAttr "armHand:middle_01_l_ctrl.matrixSum" "armHand:middle_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:middle_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_01_l_ctrl_constrainR_mm.o" "armHand:middle_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_01_l_ctrl.matrixSum" "decomposeMatrix26.imat";
connectAttr "armHand:middle_02_l_ctrl.s" "multiplyDivide33.i2";
connectAttr "multiplyDivide33.o" "multiplyDivide34.i1";
connectAttr "armHand:middle_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide34.i2";
connectAttr "armHand:middle_02_l_ctrl.matrixSum" "armHand:middle_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_01_l_composeScaleMatrix_cm.omat" "armHand:middle_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_02_l_ctrl_constrainR_mm.o" "armHand:middle_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_02_l_ctrl.matrixSum" "decomposeMatrix27.imat";
connectAttr "armHand:middle_03_l_ctrl.s" "multiplyDivide35.i2";
connectAttr "multiplyDivide35.o" "multiplyDivide36.i1";
connectAttr "armHand:middle_01_l_sdk_sdk.s" "multiplyDivide36.i2";
connectAttr "armHand:middle_03_l_ctrl.matrixSum" "armHand:middle_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:middle_02_l_composeScaleMatrix_cm.omat" "armHand:middle_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:middle_03_l_ctrl_constrainR_mm.o" "armHand:middle_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:middle_03_l_ctrl.matrixSum" "decomposeMatrix28.imat";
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
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.m" "armHand:ring_metacarpal_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_dst.m" "armHand:ring_metacarpal_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_offset.m" "armHand:ring_metacarpal_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.m" "armHand:ring_01_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_dst.m" "armHand:ring_01_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_offset.m" "armHand:ring_01_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.m" "armHand:ring_01_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_dst.m" "armHand:ring_01_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_offset.m" "armHand:ring_01_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_01_l_sdk_sdk.m" "armHand:ring_01_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_01_l_sdk_sdk_dst.m" "armHand:ring_01_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_01_l_sdk_sdk_offset.m" "armHand:ring_01_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk.m" "armHand:ring_02_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_dst.m" "armHand:ring_02_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_offset.m" "armHand:ring_02_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk.m" "armHand:ring_02_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_dst.m" "armHand:ring_02_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_offset.m" "armHand:ring_02_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_02_l_sdk_sdk.m" "armHand:ring_02_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_02_l_sdk_sdk_dst.m" "armHand:ring_02_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_02_l_sdk_sdk_offset.m" "armHand:ring_02_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk.m" "armHand:ring_03_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_dst.m" "armHand:ring_03_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_offset.m" "armHand:ring_03_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk.m" "armHand:ring_03_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_dst.m" "armHand:ring_03_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_offset.m" "armHand:ring_03_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:ring_03_l_sdk_sdk.m" "armHand:ring_03_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:ring_03_l_sdk_sdk_dst.m" "armHand:ring_03_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:ring_03_l_sdk_sdk_offset.m" "armHand:ring_03_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm2.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide37.i1";
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.s" "multiplyDivide37.i2";
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.matrixSum" "armHand:ring_metacarpal_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm2.omat" "armHand:ring_metacarpal_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk_constrainR_mm.o" "armHand:ring_metacarpal_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.matrixSum" "decomposeMatrix29.imat"
		;
connectAttr "ring_metacarpal_l_sdk.s" "armHand:ring_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_metacarpal_l_sdk.s" "multiplyDivide38.i1";
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide38.i2";
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:ring_01_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix30.imat"
		;
connectAttr "ring_01_l_ctrl_offset_sdk.s" "armHand:ring_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_01_l_ctrl_offset_sdk.s" "multiplyDivide39.i1";
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide39.i2";
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:ring_01_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix31.imat"
		;
connectAttr "ring_01_l_ctrl_dst_sdk.s" "armHand:ring_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_01_l_ctrl_dst_sdk.s" "multiplyDivide40.i1";
connectAttr "armHand:ring_01_l_sdk_sdk.s" "multiplyDivide40.i2";
connectAttr "armHand:ring_01_l_sdk_sdk.matrixSum" "armHand:ring_01_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:ring_01_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_01_l_sdk_sdk_constrainR_mm.o" "armHand:ring_01_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_01_l_sdk_sdk.matrixSum" "decomposeMatrix32.imat";
connectAttr "ring_01_l_sdk.s" "armHand:ring_01_l_sdk_composeScaleMatrix_cm.is";
connectAttr "ring_01_l_sdk.s" "multiplyDivide41.i1";
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk.s" "multiplyDivide41.i2";
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:ring_02_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix33.imat"
		;
connectAttr "ring_02_l_ctrl_offset_sdk.s" "armHand:ring_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_02_l_ctrl_offset_sdk.s" "multiplyDivide42.i1";
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk.s" "multiplyDivide42.i2";
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:ring_02_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix34.imat"
		;
connectAttr "ring_02_l_ctrl_dst_sdk.s" "armHand:ring_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_02_l_ctrl_dst_sdk.s" "multiplyDivide43.i1";
connectAttr "armHand:ring_02_l_sdk_sdk.s" "multiplyDivide43.i2";
connectAttr "armHand:ring_02_l_sdk_sdk.matrixSum" "armHand:ring_02_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:ring_02_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_02_l_sdk_sdk_constrainR_mm.o" "armHand:ring_02_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_02_l_sdk_sdk.matrixSum" "decomposeMatrix35.imat";
connectAttr "ring_02_l_sdk.s" "armHand:ring_02_l_sdk_composeScaleMatrix_cm.is";
connectAttr "ring_02_l_sdk.s" "multiplyDivide44.i1";
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk.s" "multiplyDivide44.i2";
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:ring_03_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix36.imat"
		;
connectAttr "ring_03_l_ctrl_offset_sdk.s" "armHand:ring_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_03_l_ctrl_offset_sdk.s" "multiplyDivide45.i1";
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk.s" "multiplyDivide45.i2";
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:ring_03_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix37.imat"
		;
connectAttr "ring_03_l_ctrl_dst_sdk.s" "armHand:ring_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "ring_03_l_ctrl_dst_sdk.s" "multiplyDivide46.i1";
connectAttr "armHand:ring_03_l_sdk_sdk.s" "multiplyDivide46.i2";
connectAttr "armHand:ring_03_l_sdk_sdk.matrixSum" "armHand:ring_03_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:ring_03_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_03_l_sdk_sdk_constrainR_mm.o" "armHand:ring_03_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:ring_03_l_sdk_sdk.matrixSum" "decomposeMatrix38.imat";
connectAttr "armHand:ring_metacarpal_l_ctrl.s" "multiplyDivide47.i2";
connectAttr "multiplyDivide47.o" "multiplyDivide48.i1";
connectAttr "armHand:ring_metacarpal_l_sdk_sdk.s" "multiplyDivide48.i2";
connectAttr "armHand:ring_metacarpal_l_ctrl.matrixSum" "armHand:ring_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm2.omat" "armHand:ring_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl_constrainR_mm.o" "armHand:ring_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_metacarpal_l_ctrl.matrixSum" "decomposeMatrix39.imat";
connectAttr "armHand:ring_01_l_ctrl.s" "multiplyDivide49.i2";
connectAttr "multiplyDivide49.o" "multiplyDivide50.i1";
connectAttr "armHand:ring_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide50.i2";
connectAttr "armHand:ring_01_l_ctrl.matrixSum" "armHand:ring_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:ring_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_01_l_ctrl_constrainR_mm.o" "armHand:ring_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_01_l_ctrl.matrixSum" "decomposeMatrix40.imat";
connectAttr "armHand:ring_02_l_ctrl.s" "multiplyDivide51.i2";
connectAttr "multiplyDivide51.o" "multiplyDivide52.i1";
connectAttr "armHand:ring_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide52.i2";
connectAttr "armHand:ring_02_l_ctrl.matrixSum" "armHand:ring_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_01_l_composeScaleMatrix_cm.omat" "armHand:ring_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_02_l_ctrl_constrainR_mm.o" "armHand:ring_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_02_l_ctrl.matrixSum" "decomposeMatrix41.imat";
connectAttr "armHand:ring_03_l_ctrl.s" "multiplyDivide53.i2";
connectAttr "multiplyDivide53.o" "multiplyDivide54.i1";
connectAttr "armHand:ring_01_l_sdk_sdk.s" "multiplyDivide54.i2";
connectAttr "armHand:ring_03_l_ctrl.matrixSum" "armHand:ring_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:ring_02_l_composeScaleMatrix_cm.omat" "armHand:ring_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:ring_03_l_ctrl_constrainR_mm.o" "armHand:ring_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:ring_03_l_ctrl.matrixSum" "decomposeMatrix42.imat";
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
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.m" "armHand:pinky_metacarpal_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_dst.m" "armHand:pinky_metacarpal_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_offset.m" "armHand:pinky_metacarpal_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.m" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_dst.m" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_offset.m" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.m" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_dst.m" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_offset.m" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_01_l_sdk_sdk.m" "armHand:pinky_01_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_01_l_sdk_sdk_dst.m" "armHand:pinky_01_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_01_l_sdk_sdk_offset.m" "armHand:pinky_01_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk.m" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_dst.m" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_offset.m" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk.m" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_dst.m" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_offset.m" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_02_l_sdk_sdk.m" "armHand:pinky_02_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_02_l_sdk_sdk_dst.m" "armHand:pinky_02_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_02_l_sdk_sdk_offset.m" "armHand:pinky_02_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk.m" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_dst.m" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_offset.m" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk.m" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_dst.m" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_offset.m" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:pinky_03_l_sdk_sdk.m" "armHand:pinky_03_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:pinky_03_l_sdk_sdk_dst.m" "armHand:pinky_03_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:pinky_03_l_sdk_sdk_offset.m" "armHand:pinky_03_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm3.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide55.i1";
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.s" "multiplyDivide55.i2";
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.matrixSum" "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm3.omat" "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_mm.o" "armHand:pinky_metacarpal_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.matrixSum" "decomposeMatrix43.imat"
		;
connectAttr "pinky_metacarpal_l_sdk.s" "armHand:pinky_metacarpal_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_metacarpal_l_sdk.s" "multiplyDivide56.i1";
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide56.i2";
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:pinky_01_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix44.imat"
		;
connectAttr "pinky_01_l_ctrl_offset_sdk.s" "armHand:pinky_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_01_l_ctrl_offset_sdk.s" "multiplyDivide57.i1";
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide57.i2";
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:pinky_01_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix45.imat"
		;
connectAttr "pinky_01_l_ctrl_dst_sdk.s" "armHand:pinky_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_01_l_ctrl_dst_sdk.s" "multiplyDivide58.i1";
connectAttr "armHand:pinky_01_l_sdk_sdk.s" "multiplyDivide58.i2";
connectAttr "armHand:pinky_01_l_sdk_sdk.matrixSum" "armHand:pinky_01_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_01_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_01_l_sdk_sdk_constrainR_mm.o" "armHand:pinky_01_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_01_l_sdk_sdk.matrixSum" "decomposeMatrix46.imat";
connectAttr "pinky_01_l_sdk.s" "armHand:pinky_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_01_l_sdk.s" "multiplyDivide59.i1";
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk.s" "multiplyDivide59.i2";
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:pinky_02_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix47.imat"
		;
connectAttr "pinky_02_l_ctrl_offset_sdk.s" "armHand:pinky_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_02_l_ctrl_offset_sdk.s" "multiplyDivide60.i1";
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk.s" "multiplyDivide60.i2";
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:pinky_02_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix48.imat"
		;
connectAttr "pinky_02_l_ctrl_dst_sdk.s" "armHand:pinky_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_02_l_ctrl_dst_sdk.s" "multiplyDivide61.i1";
connectAttr "armHand:pinky_02_l_sdk_sdk.s" "multiplyDivide61.i2";
connectAttr "armHand:pinky_02_l_sdk_sdk.matrixSum" "armHand:pinky_02_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_02_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_02_l_sdk_sdk_constrainR_mm.o" "armHand:pinky_02_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_02_l_sdk_sdk.matrixSum" "decomposeMatrix49.imat";
connectAttr "pinky_02_l_sdk.s" "armHand:pinky_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_02_l_sdk.s" "multiplyDivide62.i1";
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk.s" "multiplyDivide62.i2";
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:pinky_03_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix50.imat"
		;
connectAttr "pinky_03_l_ctrl_offset_sdk.s" "armHand:pinky_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_03_l_ctrl_offset_sdk.s" "multiplyDivide63.i1";
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk.s" "multiplyDivide63.i2";
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:pinky_03_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix51.imat"
		;
connectAttr "pinky_03_l_ctrl_dst_sdk.s" "armHand:pinky_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "pinky_03_l_ctrl_dst_sdk.s" "multiplyDivide64.i1";
connectAttr "armHand:pinky_03_l_sdk_sdk.s" "multiplyDivide64.i2";
connectAttr "armHand:pinky_03_l_sdk_sdk.matrixSum" "armHand:pinky_03_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:pinky_03_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_03_l_sdk_sdk_constrainR_mm.o" "armHand:pinky_03_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_03_l_sdk_sdk.matrixSum" "decomposeMatrix52.imat";
connectAttr "armHand:pinky_metacarpal_l_ctrl.s" "multiplyDivide65.i2";
connectAttr "multiplyDivide65.o" "multiplyDivide66.i1";
connectAttr "armHand:pinky_metacarpal_l_sdk_sdk.s" "multiplyDivide66.i2";
connectAttr "armHand:pinky_metacarpal_l_ctrl.matrixSum" "armHand:pinky_metacarpal_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm3.omat" "armHand:pinky_metacarpal_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl_constrainR_mm.o" "armHand:pinky_metacarpal_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_metacarpal_l_ctrl.matrixSum" "decomposeMatrix53.imat"
		;
connectAttr "armHand:pinky_01_l_ctrl.s" "multiplyDivide67.i2";
connectAttr "multiplyDivide67.o" "multiplyDivide68.i1";
connectAttr "armHand:pinky_01_l_ctrl_offset_sdk_sdk.s" "multiplyDivide68.i2";
connectAttr "armHand:pinky_01_l_ctrl.matrixSum" "armHand:pinky_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_metacarpal_l_composeScaleMatrix_cm.omat" "armHand:pinky_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_01_l_ctrl_constrainR_mm.o" "armHand:pinky_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_01_l_ctrl.matrixSum" "decomposeMatrix54.imat";
connectAttr "armHand:pinky_02_l_ctrl.s" "multiplyDivide69.i2";
connectAttr "multiplyDivide69.o" "multiplyDivide70.i1";
connectAttr "armHand:pinky_01_l_ctrl_dst_sdk_sdk.s" "multiplyDivide70.i2";
connectAttr "armHand:pinky_02_l_ctrl.matrixSum" "armHand:pinky_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_01_l_composeScaleMatrix_cm.omat" "armHand:pinky_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_02_l_ctrl_constrainR_mm.o" "armHand:pinky_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_02_l_ctrl.matrixSum" "decomposeMatrix55.imat";
connectAttr "armHand:pinky_03_l_ctrl.s" "multiplyDivide71.i2";
connectAttr "multiplyDivide71.o" "multiplyDivide72.i1";
connectAttr "armHand:pinky_01_l_sdk_sdk.s" "multiplyDivide72.i2";
connectAttr "armHand:pinky_03_l_ctrl.matrixSum" "armHand:pinky_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:pinky_02_l_composeScaleMatrix_cm.omat" "armHand:pinky_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:pinky_03_l_ctrl_constrainR_mm.o" "armHand:pinky_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:pinky_03_l_ctrl.matrixSum" "decomposeMatrix56.imat";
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
connectAttr "armHand:thumb_01_l_sdk_sdk.m" "armHand:thumb_01_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_01_l_sdk_sdk_dst.m" "armHand:thumb_01_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_01_l_sdk_sdk_offset.m" "armHand:thumb_01_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.m" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_dst.m" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_offset.m" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.m" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_dst.m" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_offset.m" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_02_l_sdk_sdk.m" "armHand:thumb_02_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_02_l_sdk_sdk_dst.m" "armHand:thumb_02_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_02_l_sdk_sdk_offset.m" "armHand:thumb_02_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk.m" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_dst.m" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_offset.m" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk.m" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_dst.m" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_offset.m" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:thumb_03_l_sdk_sdk.m" "armHand:thumb_03_l_sdk_sdk_matrixSum.i[0]"
		;
connectAttr "armHand:thumb_03_l_sdk_sdk_dst.m" "armHand:thumb_03_l_sdk_sdk_matrixSum.i[1]"
		;
connectAttr "armHand:thumb_03_l_sdk_sdk_offset.m" "armHand:thumb_03_l_sdk_sdk_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_setup_grp.s" "armHand:hand_l_setup_grp_composeScaleMatrix_cm4.is"
		;
connectAttr "armHand:hand_l_setup_grp.s" "multiplyDivide73.i1";
connectAttr "armHand:thumb_01_l_sdk_sdk.s" "multiplyDivide73.i2";
connectAttr "armHand:thumb_01_l_sdk_sdk.matrixSum" "armHand:thumb_01_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_setup_grp_composeScaleMatrix_cm4.omat" "armHand:thumb_01_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_01_l_sdk_sdk_constrainR_mm.o" "armHand:thumb_01_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_01_l_sdk_sdk.matrixSum" "decomposeMatrix57.imat";
connectAttr "thumb_01_l_sdk.s" "armHand:thumb_01_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "thumb_01_l_sdk.s" "multiplyDivide74.i1";
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.s" "multiplyDivide74.i2";
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_01_l_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:thumb_02_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix58.imat"
		;
connectAttr "thumb_02_l_ctrl_offset_sdk.s" "armHand:thumb_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "thumb_02_l_ctrl_offset_sdk.s" "multiplyDivide75.i1";
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.s" "multiplyDivide75.i2";
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:thumb_02_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix59.imat"
		;
connectAttr "thumb_02_l_ctrl_dst_sdk.s" "armHand:thumb_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "thumb_02_l_ctrl_dst_sdk.s" "multiplyDivide76.i1";
connectAttr "armHand:thumb_02_l_sdk_sdk.s" "multiplyDivide76.i2";
connectAttr "armHand:thumb_02_l_sdk_sdk.matrixSum" "armHand:thumb_02_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_02_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_02_l_sdk_sdk_constrainR_mm.o" "armHand:thumb_02_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_02_l_sdk_sdk.matrixSum" "decomposeMatrix60.imat";
connectAttr "thumb_02_l_sdk.s" "armHand:thumb_02_l_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "thumb_02_l_sdk.s" "multiplyDivide77.i1";
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk.s" "multiplyDivide77.i2";
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk.matrixSum" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_02_l_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_mm.o" "armHand:thumb_03_l_ctrl_offset_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_sdk.matrixSum" "decomposeMatrix61.imat"
		;
connectAttr "thumb_03_l_ctrl_offset_sdk.s" "armHand:thumb_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "thumb_03_l_ctrl_offset_sdk.s" "multiplyDivide78.i1";
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk.s" "multiplyDivide78.i2";
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk.matrixSum" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_03_l_ctrl_offset_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_mm.o" "armHand:thumb_03_l_ctrl_dst_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_sdk.matrixSum" "decomposeMatrix62.imat"
		;
connectAttr "thumb_03_l_ctrl_dst_sdk.s" "armHand:thumb_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.is"
		;
connectAttr "thumb_03_l_ctrl_dst_sdk.s" "multiplyDivide79.i1";
connectAttr "armHand:thumb_03_l_sdk_sdk.s" "multiplyDivide79.i2";
connectAttr "armHand:thumb_03_l_sdk_sdk.matrixSum" "armHand:thumb_03_l_sdk_sdk_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_03_l_ctrl_dst_sdk_composeScaleMatrix_cm.omat" "armHand:thumb_03_l_sdk_sdk_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_03_l_sdk_sdk_constrainR_mm.o" "armHand:thumb_03_l_sdk_sdk_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_03_l_sdk_sdk.matrixSum" "decomposeMatrix63.imat";
connectAttr "armHand:thumb_01_l_ctrl.s" "multiplyDivide80.i2";
connectAttr "multiplyDivide80.o" "multiplyDivide81.i1";
connectAttr "armHand:thumb_01_l_sdk_sdk.s" "multiplyDivide81.i2";
connectAttr "armHand:thumb_01_l_ctrl.matrixSum" "armHand:thumb_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:hand_l_composeScaleMatrix_cm4.omat" "armHand:thumb_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_01_l_ctrl_constrainR_mm.o" "armHand:thumb_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_01_l_ctrl.matrixSum" "decomposeMatrix64.imat";
connectAttr "armHand:thumb_02_l_ctrl.s" "multiplyDivide82.i2";
connectAttr "multiplyDivide82.o" "multiplyDivide83.i1";
connectAttr "armHand:thumb_02_l_ctrl_offset_sdk_sdk.s" "multiplyDivide83.i2";
connectAttr "armHand:thumb_02_l_ctrl.matrixSum" "armHand:thumb_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_01_l_composeScaleMatrix_cm.omat" "armHand:thumb_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_02_l_ctrl_constrainR_mm.o" "armHand:thumb_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_02_l_ctrl.matrixSum" "decomposeMatrix65.imat";
connectAttr "armHand:thumb_03_l_ctrl.s" "multiplyDivide84.i2";
connectAttr "multiplyDivide84.o" "multiplyDivide85.i1";
connectAttr "armHand:thumb_02_l_ctrl_dst_sdk_sdk.s" "multiplyDivide85.i2";
connectAttr "armHand:thumb_03_l_ctrl.matrixSum" "armHand:thumb_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:thumb_02_l_composeScaleMatrix_cm.omat" "armHand:thumb_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:thumb_03_l_ctrl_constrainR_mm.o" "armHand:thumb_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:thumb_03_l_ctrl.matrixSum" "decomposeMatrix66.imat";
connectAttr "armHand:upperarm_l_fk_ctrl.m" "armHand:upperarm_l_fk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_dst.m" "armHand:upperarm_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_offset.m" "armHand:upperarm_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:forearm_l_fk_ctrl.m" "armHand:forearm_l_fk_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:forearm_l_fk_ctrl_dst.m" "armHand:forearm_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:forearm_l_fk_ctrl_offset.m" "armHand:forearm_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_fk_ctrl.m" "armHand:hand_l_fk_ctrl_matrixSum.i[0]";
connectAttr "armHand:hand_l_fk_ctrl_dst.m" "armHand:hand_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:hand_l_fk_ctrl_offset.m" "armHand:hand_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.s" "armHand:upperarm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.s" "armHand:forearm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "armHand:forearm_l_fk_ctrl.s" "armHand:forearm_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "armHand:forearm_l_fk_ctrl.s" "armHand:hand_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i1"
		;
connectAttr "armHand:hand_l_fk_ctrl.s" "armHand:hand_l_fk_ctrl_multiplyScaleCtrlCtrlParent_md.i2"
		;
connectAttr "armHand:upperarm_l_fk_ctrl.matrixSum" "armHand:upperarm_l_fk_ctrl_constrainT_mm.i[0]"
		;
connectAttr "armHand:upperarm_l_fk_ctrl_constrainT_mm.o" "armHand:upperarm_l_fk_ctrl_constrainT_dm.imat"
		;
connectAttr "armHand:forearm_l_fk_ctrl.matrixSum" "armHand:forearm_l_fk_ctrl_constrainT_mm.i[0]"
		;
connectAttr "armHand:forearm_l_fk_ctrl_constrainT_mm.o" "armHand:forearm_l_fk_ctrl_constrainT_dm.imat"
		;
connectAttr "armHand:hand_l_fk_ctrl.matrixSum" "armHand:hand_l_fk_ctrl_constrainT_mm.i[0]"
		;
connectAttr "armHand:hand_l_fk_ctrl_constrainT_mm.o" "armHand:hand_l_fk_ctrl_constrainT_dm.imat"
		;
connectAttr "armHand:upperarm_l_ik_ctrl.m" "armHand:upperarm_l_ik_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:upperarm_l_ik_ctrl_dst.m" "armHand:upperarm_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:upperarm_l_ik_ctrl_offset.m" "armHand:upperarm_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:forearm_l_ik_ctrl.m" "armHand:forearm_l_ik_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:forearm_l_ik_ctrl_dst.m" "armHand:forearm_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:forearm_l_ik_ctrl_offset.m" "armHand:forearm_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:arm_l_ik_eff_ctrl.m" "armHand:arm_l_ik_eff_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:arm_l_ik_eff_ctrl_dst.m" "armHand:arm_l_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:arm_l_ik_eff_ctrl_offset.m" "armHand:arm_l_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:hand_l_ik_ctrl.m" "armHand:hand_l_ik_ctrl_matrixSum.i[0]";
connectAttr "armHand:hand_l_ik_ctrl_dst.m" "armHand:hand_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:hand_l_ik_ctrl_offset.m" "armHand:hand_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:arm_l_ik_pv_ctrl.m" "armHand:arm_l_ik_pv_ctrl_matrixSum.i[0]"
		;
connectAttr "armHand:arm_l_ik_pv_ctrl_dst.m" "armHand:arm_l_ik_pv_ctrl_matrixSum.i[1]"
		;
connectAttr "armHand:arm_l_ik_pv_ctrl_offset.m" "armHand:arm_l_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "armHand:upperarm_l_ik_ctrl.matrixSum" "armHand:upperarm_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "armHand:upperarm_l_ik_ctrl_constrainT_mm.o" "armHand:upperarm_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "armHand:upperarm_l_ik_ctrl.matrixSum" "decomposeMatrix67.imat";
connectAttr "armHand:arm_l_ik_eff_ctrl.matrixSum" "decomposeMatrix68.imat";
connectAttr "armHand:arm_l_ik_pv_ctrl.matrixSum" "decomposeMatrix69.imat";
connectAttr "decomposeMatrix67.ot" "mue_ikTwoBone1.tup";
connectAttr "decomposeMatrix68.ot" "mue_ikTwoBone1.teff";
connectAttr "decomposeMatrix69.ot" "mue_ikTwoBone1.tpv";
connectAttr "len_up.output" "mue_ikTwoBone1.lenup";
connectAttr "len_low.output" "mue_ikTwoBone1.lenlow";
connectAttr "armHand:upperarm_l_ik.sx" "len_up.input1";
connectAttr "armHand:forearm_l_ik.sx" "len_low.input1";
connectAttr "mue_ikTwoBone1.rroot" "composeMatrix1.ir";
connectAttr "composeMatrix1.omat" "multMatrix1.i[0]";
connectAttr "multMatrix1.o" "decomposeMatrix70.imat";
connectAttr "mue_ikTwoBone1.rmid" "composeMatrix2.ir";
connectAttr "composeMatrix2.omat" "multMatrix2.i[0]";
connectAttr "multMatrix2.o" "decomposeMatrix71.imat";
connectAttr "armHand:hand_l_ik_ctrl.matrixSum" "armHand:hand_l_ik_ctrl_constrainR_mm.i[0]"
		;
connectAttr "armHand:arm_l_ik_eff_ctrl.matrixSum" "armHand:hand_l_ik_ctrl_constrainR_mm.i[1]"
		;
connectAttr "armHand:upperarm_l_ik.im" "armHand:hand_l_ik_ctrl_constrainR_mm.i[2]"
		;
connectAttr "armHand:forearm_l_ik.im" "armHand:hand_l_ik_ctrl_constrainR_mm.i[3]"
		;
connectAttr "composeMatrix3.omat" "armHand:hand_l_ik_ctrl_constrainR_mm.i[4]";
connectAttr "armHand:forearm_l_ik.s" "composeMatrix3.is";
connectAttr "armHand:hand_l_ik_ctrl_constrainR_mm.o" "armHand:hand_l_ik_ctrl_constrainR_dm.imat"
		;
connectAttr "armHand:upperarm_l_ik_ctrl.matrixSum" "distanceBetween1.im1";
connectAttr "armHand:arm_l_ik_eff_ctrl.matrixSum" "distanceBetween1.im2";
connectAttr "distanceBetween1.d" "multiplyDivide86.i1x";
connectAttr "distanceBetween1.d" "condition1.ft";
connectAttr "multiplyDivide86.ox" "condition1.ctr";
connectAttr "armHand:arm_l_ik_eff_ctrl.stretch" "mue_choiceTransform1.sel";
connectAttr "condition1.ocr" "mue_choiceTransform1.s[1].sx";
connectAttr "armHand:upperarm_l_ik_ctrl.stretchUp" "multiplyDivide87.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide87.i2x";
connectAttr "armHand:forearm_l_ik_ctrl.stretchLow" "multiplyDivide88.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide88.i2x";
connectAttr "armHand:upperarm_l_ik_ctrl.matrixSum" "distanceBetween2.im1";
connectAttr "armHand:arm_l_ik_pv_ctrl.matrixSum" "distanceBetween2.im2";
connectAttr "armHand:arm_l_ik_pv_ctrl.matrixSum" "distanceBetween3.im1";
connectAttr "armHand:arm_l_ik_eff_ctrl.matrixSum" "distanceBetween3.im2";
connectAttr "distanceBetween2.d" "multiplyDivide89.i1x";
connectAttr "distanceBetween3.d" "multiplyDivide89.i1y";
connectAttr "multiplyDivide87.ox" "mue_choiceTransform2.s[0].sx";
connectAttr "multiplyDivide89.ox" "mue_choiceTransform2.s[1].sx";
connectAttr "armHand:arm_l_ik_pv_ctrl.lock" "mue_choiceTransform2.sel";
connectAttr "multiplyDivide88.ox" "mue_choiceTransform3.s[0].sx";
connectAttr "multiplyDivide89.oy" "mue_choiceTransform3.s[1].sx";
connectAttr "armHand:arm_l_ik_pv_ctrl.lock" "mue_choiceTransform3.sel";
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "mue_choiceTransform4.sel";
connectAttr "armHand:upperarm_l_ik.t" "mue_choiceTransform4.t[0]";
connectAttr "armHand:upperarm_l_fk.t" "mue_choiceTransform4.t[1]";
connectAttr "armHand:upperarm_l_ik.r" "mue_choiceTransform4.r[0]";
connectAttr "armHand:upperarm_l_fk.r" "mue_choiceTransform4.r[1]";
connectAttr "armHand:upperarm_l_ik.s" "mue_choiceTransform4.s[0]";
connectAttr "armHand:upperarm_l_fk.s" "mue_choiceTransform4.s[1]";
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "mue_choiceTransform5.sel";
connectAttr "armHand:forearm_l_ik.t" "mue_choiceTransform5.t[0]";
connectAttr "armHand:forearm_l_fk.t" "mue_choiceTransform5.t[1]";
connectAttr "armHand:forearm_l_ik.r" "mue_choiceTransform5.r[0]";
connectAttr "armHand:forearm_l_fk.r" "mue_choiceTransform5.r[1]";
connectAttr "armHand:forearm_l_ik.s" "mue_choiceTransform5.s[0]";
connectAttr "armHand:forearm_l_fk.s" "mue_choiceTransform5.s[1]";
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "mue_choiceTransform6.sel";
connectAttr "armHand:hand_l_ik.t" "mue_choiceTransform6.t[0]";
connectAttr "armHand:hand_l_fk.t" "mue_choiceTransform6.t[1]";
connectAttr "armHand:hand_l_ik.r" "mue_choiceTransform6.r[0]";
connectAttr "armHand:hand_l_fk.r" "mue_choiceTransform6.r[1]";
connectAttr "armHand:hand_l_ik.s" "mue_choiceTransform6.s[0]";
connectAttr "armHand:hand_l_fk.s" "mue_choiceTransform6.s[1]";
connectAttr "armHand:upperarm_l_fk_ctrl.fk" "reverse1.ix";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of armHand.ma
