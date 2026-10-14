//Maya ASCII 2023 scene
//Name: legFoot.ma
//Last modified: Mon, Jun 22, 2026 01:33:27 AM
//Codeset: 932
file -rdi 1 -ns "leg" -rfn "legRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/leg.ma";
file -r -ns "leg" -dr 1 -rfn "legRN" -op "v=0;" -typ "mayaAscii" "D:/mue-maya-scripts/tests/scenes/leg.ma";
requires maya "2023";
requires -nodeType "math_Multiply" "mayaMathNodes" "1.6.0";
requires -nodeType "mue_choiceTransform" -nodeType "mue_ikTwoBone" "mue_maya_plugins" "1.0";
requires "stereoCamera" "10.0";
requires "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "1BE50D57-46C7-FAB6-5382-44BCF7190970";
createNode transform -s -n "persp";
	rename -uid "DBD7F955-4D36-3F9F-3DCA-B8855D8E5B36";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 38.240631404996165 3.7161995768809724 12.506266830129379 ;
	setAttr ".r" -type "double3" 0.26164727039550362 71.400000000002777 0 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "C6008E0F-4903-5A84-C894-55941EE4E4C2";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 36.401368477736575;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 0 6.7531123898910579 4.7206575362661276 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "AEC22CCC-4C40-0553-852B-D5AF6B01B812";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "2BA246D2-472E-2ED9-4B2F-ECBB1C1AED52";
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
	rename -uid "D6D016DD-418D-0062-D23C-22815AAF8644";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "8E05820B-4117-798B-B5BE-C599AB9987AA";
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
	rename -uid "A2E8FA2D-40FB-31C5-AA34-F4A6D73B3414";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "9548AF1E-419B-3E32-BE4D-5CBF6EABF468";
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
createNode transform -n "target_pv";
	rename -uid "B25251B9-440C-D4A8-1EA1-ACB2E5F3DFF7";
	setAttr ".t" -type "double3" 0 7.7253334554077941 10.904951377917078 ;
createNode locator -n "target_pvShape" -p "target_pv";
	rename -uid "2685E680-486B-3531-C965-9AAA340A0C57";
	setAttr -k off ".v";
createNode transform -n "target_heel";
	rename -uid "2DCE3109-454B-02F6-1BE9-88B064B544A8";
createNode locator -n "target_heelShape" -p "target_heel";
	rename -uid "5665B2A6-4261-39AA-99F9-7296599D5A5D";
	setAttr -k off ".v";
createNode transform -n "target_toe";
	rename -uid "F64DEC0E-4686-DC91-15A0-B48E9A698029";
	setAttr ".t" -type "double3" -1.1351742233021486e-17 0.44128162698913842 6.7176966291906091 ;
	setAttr ".r" -type "double3" 0 -79.466987143951329 -90 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 0.99999999999999989 ;
createNode locator -n "target_toeShape" -p "target_toe";
	rename -uid "1E68F60F-466D-2222-AE69-8DADF3F988CF";
	setAttr -k off ".v";
createNode transform -n "leg:leg_l_setup_grp";
	rename -uid "82BD38BE-4AC9-E7ED-238E-30818FEA71DB";
createNode joint -n "leg:upperleg_l_fk" -p "leg:leg_l_setup_grp";
	rename -uid "EEBD4BD0-49A9-DDC6-EA59-BBB6305077CD";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -6.5933085773974058 -90 ;
	setAttr ".radi" 0.86206896551724133;
createNode joint -n "leg:lowerleg_l_fk" -p "leg:upperleg_l_fk";
	rename -uid "1002B2CC-4057-8537-1CB2-B587F4469D22";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 11.675715008280708 0 ;
	setAttr ".radi" 0.7068965517241379;
createNode joint -n "leg:foot_l_fk" -p "leg:lowerleg_l_fk";
	rename -uid "849AD1EC-4C16-FFFA-8E25-559A75B62047";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -58.703213649433387 0 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "leg:ball_l_fk" -p "leg:foot_l_fk";
	rename -uid "5488636F-4C2F-B6B2-B88B-108F7804142D";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -25.846179925401238 0 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "leg:ball_l_fk_ctrl_offset" -p "leg:foot_l_fk";
	rename -uid "D8715037-471B-B0AC-1E1B-A58B3565EEBC";
	setAttr ".t" -type "double3" 3 1.9721522630525295e-31 2.6645352591003757e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0 -25.846179925401252 0 ;
	setAttr ".ds" 2;
createNode joint -n "leg:ball_l_fk_ctrl_dst" -p "leg:ball_l_fk_ctrl_offset";
	rename -uid "99E157E6-43A2-7CA8-AC16-F78FEE21ECBA";
	setAttr ".t" -type "double3" 0 1.0947644252537633e-47 2.2204460492503131e-16 ;
	setAttr ".ds" 2;
createNode transform -n "leg:ball_l_fk_ctrl" -p "leg:ball_l_fk_ctrl_dst";
	rename -uid "ED0C9B61-42D2-9DA1-45AB-ED857D943910";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 0 -1.0947644252537633e-47 0 ;
	setAttr ".sp" -type "double3" 0 -1.0947644252537633e-47 0 ;
	setAttr -av -k on ".fk";
createNode joint -n "leg:foot_l_fk_ctrl_offset" -p "leg:lowerleg_l_fk";
	rename -uid "35FC945A-4720-C06C-A4DA-5F8CEA494707";
	setAttr ".t" -type "double3" 6.0730433140083662 -4.9303806576313205e-32 -8.8817841970012523e-16 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 0 -58.703213649433387 0 ;
	setAttr ".ds" 2;
createNode joint -n "leg:foot_l_fk_ctrl_dst" -p "leg:foot_l_fk_ctrl_offset";
	rename -uid "4267BFCB-4945-0F63-9DBB-6D8110CA82C3";
	setAttr ".t" -type "double3" -7.7715611723760958e-16 0 1.7763568394002505e-15 ;
	setAttr ".ds" 2;
createNode transform -n "leg:foot_l_fk_ctrl" -p "leg:foot_l_fk_ctrl_dst";
	rename -uid "03AE197B-4881-E5F4-05C0-1FACEF4D84AC";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" -3.3306690738754696e-16 2.1895288505075267e-47 -4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" -3.3306690738754696e-16 2.1895288505075267e-47 -4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode joint -n "leg:lowerleg_l_fk_ctrl_offset" -p "leg:upperleg_l_fk";
	rename -uid "7201B442-498F-1A2A-0893-2A83C1ED0C03";
	setAttr ".t" -type "double3" 7.2936704028166961 -9.8607613152626476e-32 -8.8817841970012523e-16 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0 11.675715008280706 0 ;
	setAttr ".ds" 2;
createNode joint -n "leg:lowerleg_l_fk_ctrl_dst" -p "leg:lowerleg_l_fk_ctrl_offset";
	rename -uid "BF3C289C-4089-9AD6-F805-3CA885B9BC99";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 1.0947644252537633e-47 0 ;
	setAttr ".ds" 2;
createNode transform -n "leg:lowerleg_l_fk_ctrl" -p "leg:lowerleg_l_fk_ctrl_dst";
	rename -uid "B05ECCBB-484B-892C-0510-62B0B2427DEA";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 -2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 -2.2204460492503131e-16 ;
	setAttr -k on ".fk";
createNode joint -n "leg:upperleg_l_ik" -p "leg:leg_l_setup_grp";
	rename -uid "8D1B5732-4798-FA03-D15B-24A761C66344";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -6.5933085773974058 -90 ;
	setAttr ".radi" 0.86206896551724133;
createNode joint -n "leg:lowerleg_l_ik" -p "leg:upperleg_l_ik";
	rename -uid "25CDCDEC-464B-432D-9653-869BC4B1FDA0";
	setAttr ".t" -type "double3" 7.2936704028166961 -9.8607613152626476e-32 -8.8817841970012523e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 11.675715008280708 0 ;
	setAttr ".radi" 0.7068965517241379;
createNode joint -n "leg:foot_l_ik" -p "leg:lowerleg_l_ik";
	rename -uid "62434D66-4A29-3F0B-22DF-79B787135DE7";
	setAttr ".t" -type "double3" 6.0730433140083626 -4.9303806576313205e-32 -8.8817841970012523e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -58.703213649433387 0 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "leg:ball_l_ik" -p "leg:foot_l_ik";
	rename -uid "123259F2-44F1-FD25-4575-4385587E6258";
	setAttr ".t" -type "double3" 3 1.9721522630525293e-31 2.6645352591003757e-15 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 -25.846179925401238 0 ;
	setAttr ".radi" 0.60344827586206895;
createNode joint -n "leg:lowerleg_l_ik_ctrl_offset" -p "leg:upperleg_l_ik";
	rename -uid "72809493-40C5-6054-3A6C-02B18524D012";
	setAttr ".t" -type "double3" 7.2936704028166961 -9.8607613152626476e-32 -8.8817841970012523e-16 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0 11.675715008280706 0 ;
	setAttr ".ds" 2;
createNode joint -n "leg:lowerleg_l_ik_ctrl_dst" -p "leg:lowerleg_l_ik_ctrl_offset";
	rename -uid "69B09FB5-4782-0D68-9DE0-34BFF26174C8";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 1.0947644252537633e-47 0 ;
	setAttr ".ds" 2;
createNode transform -n "leg:lowerleg_l_ik_ctrl" -p "leg:lowerleg_l_ik_ctrl_dst";
	rename -uid "4F2EB0B1-42BE-67F8-8DC2-1AB6623230E9";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchLow" -ln "stretchLow" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 -2.2204460492503131e-16 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 -2.2204460492503131e-16 ;
	setAttr -k on ".stretchLow";
	setAttr -k on ".fk";
createNode fosterParent -n "legRNfosterParent1";
	rename -uid "147C7D0D-4E75-70DB-9F55-2D81741F50CB";
createNode joint -n "leg:leg_l_ik_pv_ctrl_offset" -p "legRNfosterParent1";
	rename -uid "E779D74A-474C-849D-22FE-82BC8862EB99";
	setAttr ".t" -type "double3" 0 7.7253334554077941 10.904951377917078 ;
	setAttr ".ds" 2;
createNode joint -n "leg:leg_l_ik_pv_ctrl_dst" -p "leg:leg_l_ik_pv_ctrl_offset";
	rename -uid "297AEF8A-4C08-81AA-6A41-FC82509D2FFF";
	setAttr ".ds" 2;
createNode transform -n "leg:leg_l_ik_pv_ctrl" -p "leg:leg_l_ik_pv_ctrl_dst";
	rename -uid "6FA249D6-4063-9018-3851-1EAB1A9A8809";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "lock" -ln "lock" -min 0 -max 1 -en "off:on" -at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".lock";
	setAttr -k on ".fk";
createNode joint -n "leg:leg_l_ik_eff_ctrl_offset" -p "legRNfosterParent1";
	rename -uid "BFD1DF6A-4AF9-6542-EEF6-F19DA617955A";
	setAttr ".t" -type "double3" -1.4482993181792009e-31 2.769067357101485 1.3529196581814737 ;
	setAttr ".jo" -type "double3" 0 -53.620807218550077 -90 ;
	setAttr ".ds" 2;
createNode joint -n "leg:leg_l_ik_eff_ctrl_dst" -p "leg:leg_l_ik_eff_ctrl_offset";
	rename -uid "25325326-49BA-3DA3-5986-D18898F798ED";
	setAttr ".t" -type "double3" -3.3306690738754696e-16 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "leg:leg_l_ik_eff_ctrl" -p "leg:leg_l_ik_eff_ctrl_dst";
	rename -uid "BCCCFABB-4463-3290-4D03-72BAB34184C5";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretch" -ln "stretch" -min 0 -max 1 -en "off:on" 
		-at "enum";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" -1.1102230246251565e-16 0 0 ;
	setAttr ".sp" -type "double3" -1.1102230246251565e-16 0 0 ;
	setAttr -k on ".stretch";
	setAttr -k on ".fk";
createNode joint -n "leg:foot_l_ik_ctrl_offset" -p "leg:leg_l_ik_eff_ctrl";
	rename -uid "C32F8AF4-4252-823D-90A4-F29A764F5329";
	setAttr ".t" -type "double3" -1.1102230246251565e-16 0 -4.4408920985006262e-16 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "leg:foot_l_ik_ctrl_dst" -p "leg:foot_l_ik_ctrl_offset";
	rename -uid "D6A073FD-4882-0C9D-3B7F-7BA854363A99";
	setAttr ".t" -type "double3" 1.1102230246251565e-16 4.3790577010150533e-47 0 ;
	setAttr ".ds" 2;
createNode transform -n "leg:foot_l_ik_ctrl" -p "leg:foot_l_ik_ctrl_dst";
	rename -uid "C03054A0-4C2D-E956-6C8F-059B9708B81E";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr ".rp" -type "double3" 1.1102230246251565e-16 -4.3790577010150533e-47 4.4408920985006262e-16 ;
	setAttr ".sp" -type "double3" 1.1102230246251565e-16 -4.3790577010150533e-47 4.4408920985006262e-16 ;
	setAttr -k on ".fk";
createNode joint -n "target_heel_ctrl_offset" -p "leg:foot_l_ik_ctrl";
	rename -uid "4F695BD7-41B7-EAFE-482C-4096C8AFA93F";
	setAttr ".t" -type "double3" 0.55315923184352522 1.4482993181792005e-31 -3.0318542995805635 ;
	setAttr ".r" -type "double3" -6.3611093629270335e-15 0 0 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999978 ;
	setAttr ".jo" -type "double3" 53.620807218550077 0 90 ;
	setAttr ".ds" 2;
createNode joint -n "target_heel_ctrl_dst" -p "target_heel_ctrl_offset";
	rename -uid "02CEA330-4C12-C647-A44E-B8BAD65FF461";
	setAttr ".t" -type "double3" 0 -4.4408920985006262e-16 -2.2204460492503146e-16 ;
	setAttr ".ds" 2;
createNode transform -n "target_heel_ctrl" -p "target_heel_ctrl_dst";
	rename -uid "E5C16B5C-4539-C72B-28F8-309927AB314B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "target_toe_ctrl_offset" -p "target_heel_ctrl";
	rename -uid "1B46A258-487B-A1C2-76FF-A59741531974";
	setAttr ".t" -type "double3" -1.1351742233021486e-17 0.44128162698913825 6.7176966291906091 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999978 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 0 -79.466987143951329 -90 ;
	setAttr ".ds" 2;
createNode joint -n "target_toe_ctrl_dst" -p "target_toe_ctrl_offset";
	rename -uid "4F742382-401A-6EF7-A747-CBB8430708F9";
	setAttr ".t" -type "double3" 0 0 -2.2204460492503131e-16 ;
	setAttr ".ds" 2;
createNode transform -n "target_toe_ctrl" -p "target_toe_ctrl_dst";
	rename -uid "B6F2CDEF-4298-7458-455C-DF97403AB324";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -8.8817841970012523e-16 0 0 ;
	setAttr ".sp" -type "double3" -8.8817841970012523e-16 0 0 ;
createNode joint -n "leg:ball_l_ctrl_offset" -p "target_toe_ctrl";
	rename -uid "298C47C9-4EB9-6CA5-9754-E2BB5197389D";
	setAttr ".t" -type "double3" -2.9999999999999867 1.1351742233021539e-17 -2.2204460492503131e-16 ;
	setAttr ".s" -type "double3" 0.99999999999999989 0.99999999999999956 0.99999999999999978 ;
	setAttr ".ds" 2;
createNode joint -n "leg:ball_l_ctrl_dst" -p "leg:ball_l_ctrl_offset";
	rename -uid "13CD8CE0-446C-FAE9-2670-ACA656F41BA8";
	setAttr ".t" -type "double3" 8.8817841970012523e-16 -1.0947644252537633e-47 2.2204460492503131e-16 ;
	setAttr ".ds" 2;
createNode transform -n "leg:ball_l_ctrl" -p "leg:ball_l_ctrl_dst";
	rename -uid "9DB7C7D2-4B4D-B5A6-DA3D-95805893C19B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -4.4408920985006262e-16 1.0947644252537633e-47 0 ;
	setAttr ".sp" -type "double3" -4.4408920985006262e-16 1.0947644252537633e-47 0 ;
createNode transform -n "leg:leg_l_ik_eff" -p "leg:ball_l_ctrl";
	rename -uid "CB133B3B-423F-6DEA-0699-5DA78E49138C";
	setAttr ".t" -type "double3" -2.6999030589974637 -1.9721522630525291e-31 1.3078698222744192 ;
	setAttr ".r" -type "double3" 0 25.846179925401248 0 ;
	setAttr ".s" -type "double3" 0.99999999999999956 1 0.99999999999999967 ;
createNode locator -n "leg:leg_l_ik_effShape" -p "leg:leg_l_ik_eff";
	rename -uid "6F3FFFED-4F9D-1D3E-626D-D181BE2DF507";
	setAttr -k off ".v";
createNode joint -n "leg:upperleg_l_ik_ctrl_offset" -p "legRNfosterParent1";
	rename -uid "64089424-430E-CCB8-0CF5-AEBCF47B0994";
	setAttr ".t" -type "double3" 3.0814879110195774e-33 16.063664771304218 1.0534535836935199 ;
	setAttr ".jo" -type "double3" 0 -6.5933085773974076 -90 ;
	setAttr ".ds" 2;
createNode joint -n "leg:upperleg_l_ik_ctrl_dst" -p "leg:upperleg_l_ik_ctrl_offset";
	rename -uid "6A6AFB73-4C5B-88CE-C693-259D97A6F2A0";
	setAttr ".ds" 2;
createNode transform -n "leg:upperleg_l_ik_ctrl" -p "leg:upperleg_l_ik_ctrl_dst";
	rename -uid "565A81E0-44CF-9CC0-CCFC-9C8A81C6522E";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "stretchUp" -ln "stretchUp" -dv 1 -at "double";
	addAttr -uap -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".stretchUp";
	setAttr -k on ".fk";
createNode joint -n "leg:upperleg_l_fk_ctrl_offset" -p "legRNfosterParent1";
	rename -uid "00ECB600-4E96-442B-FE75-869EEEC84934";
	setAttr ".t" -type "double3" 3.0814879110195774e-33 16.063664771304218 1.0534535836935199 ;
	setAttr ".jo" -type "double3" 0 -6.5933085773974076 -90 ;
	setAttr ".ds" 2;
createNode joint -n "leg:upperleg_l_fk_ctrl_dst" -p "leg:upperleg_l_fk_ctrl_offset";
	rename -uid "6C0F5EF8-45A5-C76E-2564-83819E1B0A8A";
	setAttr ".ds" 2;
createNode transform -n "leg:upperleg_l_fk_ctrl" -p "leg:upperleg_l_fk_ctrl_dst";
	rename -uid "0762664B-4267-11AA-03D5-79908AA0EEBB";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fk" -ln "fk" -min 0 -max 1 -at "bool";
	setAttr -k on ".fk" yes;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "009137C1-4C0D-7935-11ED-298A201D20C2";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "882D7F77-4961-3A16-1F9D-CC8C94BEA5CB";
createNode displayLayer -n "defaultLayer";
	rename -uid "9605B023-45BE-7A7C-EBC2-82A68CAB1FC5";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "6F2A37C9-409C-1383-9351-8383E40453A9";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "FC8868ED-4F9A-3BC0-9B7E-4C8B2472A211";
	setAttr ".g" yes;
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "29A851A0-431A-D707-BF72-1DB27484F3DC";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "150CBDD7-4B0B-0CE6-96BB-89BF3BA44900";
createNode reference -n "legRN";
	rename -uid "1B8D7CB8-4246-FCDB-54B8-C6BAB95006F4";
	setAttr -s 40 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"legRN"
		"legRN" 0
		"legRN" 48
		0 "|legRNfosterParent1|leg:upperleg_l_fk_ctrl_offset" "|leg:root" "-s -r "
		
		0 "|legRNfosterParent1|leg:upperleg_l_ik_ctrl_offset" "|leg:root" "-s -r "
		
		0 "|legRNfosterParent1|leg:leg_l_ik_eff_ctrl_offset" "|leg:root" "-s -r "
		
		0 "|legRNfosterParent1|leg:leg_l_ik_pv_ctrl_offset" "|leg:root" "-s -r "
		2 "|leg:root" "translate" " -type \"double3\" 0 0 0"
		2 "|leg:root" "rotate" " -type \"double3\" 0 0 0"
		2 "|leg:root|leg:upperleg_l" "visibility" " 1"
		2 "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l|leg:toe_l" 
		"rotate" " -type \"double3\" 0 0 0"
		5 3 "legRN" "|leg:root.scale" "legRN.placeHolderList[1]" ""
		5 3 "legRN" "|leg:root.scale" "legRN.placeHolderList[2]" ""
		5 3 "legRN" "|leg:root.scale" "legRN.placeHolderList[3]" ""
		5 3 "legRN" "|leg:root.scale" "legRN.placeHolderList[4]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l.scaleX" "legRN.placeHolderList[5]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.scaleY" "legRN.placeHolderList[6]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.scaleZ" "legRN.placeHolderList[7]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.translateX" "legRN.placeHolderList[8]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.translateY" "legRN.placeHolderList[9]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.translateZ" "legRN.placeHolderList[10]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.rotateX" "legRN.placeHolderList[11]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.rotateY" "legRN.placeHolderList[12]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l.rotateZ" "legRN.placeHolderList[13]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.scaleX" "legRN.placeHolderList[14]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.scaleY" "legRN.placeHolderList[15]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.scaleZ" "legRN.placeHolderList[16]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.translateX" "legRN.placeHolderList[17]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.translateY" "legRN.placeHolderList[18]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.translateZ" "legRN.placeHolderList[19]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.rotateX" "legRN.placeHolderList[20]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.rotateY" "legRN.placeHolderList[21]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l.rotateZ" "legRN.placeHolderList[22]" 
		""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.scaleX" 
		"legRN.placeHolderList[23]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.scaleY" 
		"legRN.placeHolderList[24]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.scaleZ" 
		"legRN.placeHolderList[25]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.translateX" 
		"legRN.placeHolderList[26]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.translateY" 
		"legRN.placeHolderList[27]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.translateZ" 
		"legRN.placeHolderList[28]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.rotateX" 
		"legRN.placeHolderList[29]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.rotateY" 
		"legRN.placeHolderList[30]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l.rotateZ" 
		"legRN.placeHolderList[31]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.scaleX" 
		"legRN.placeHolderList[32]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.scaleY" 
		"legRN.placeHolderList[33]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.scaleZ" 
		"legRN.placeHolderList[34]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.rotateY" 
		"legRN.placeHolderList[35]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.rotateX" 
		"legRN.placeHolderList[36]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.rotateZ" 
		"legRN.placeHolderList[37]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.translateX" 
		"legRN.placeHolderList[38]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.translateY" 
		"legRN.placeHolderList[39]" ""
		5 4 "legRN" "|leg:root|leg:upperleg_l|leg:lowerleg_l|leg:foot_l|leg:ball_l.translateZ" 
		"legRN.placeHolderList[40]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode multMatrix -n "leg:upperleg_l_fk_ctrl_matrixSum";
	rename -uid "A61AF2B6-4CAB-2FB5-FE6B-30AA6FB34EF1";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:lowerleg_l_fk_ctrl_matrixSum";
	rename -uid "2495206E-4FCD-58BA-8D7C-4F9812825295";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:foot_l_fk_ctrl_matrixSum";
	rename -uid "05039C52-4819-F727-907B-54B261A9361E";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:ball_l_fk_ctrl_matrixSum";
	rename -uid "0C9C20FF-476E-8C26-C190-0797364EE1F8";
	setAttr -s 3 ".i";
createNode composeMatrix -n "leg:root_composeScaleMatrix_cm";
	rename -uid "D72A699D-4CF2-1D82-B0A2-F0B32180F74C";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "05F66304-446E-1817-4279-0CA447643E31";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "leg:upperleg_l_fk_ctrl_constrainR_mm";
	rename -uid "07167FD7-40AE-B249-B2A3-BFB62376DDD7";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0 1 0 0 -0.99338618203183693 0 0.11482113633042584 0
		 0.11482113633042584 0 0.99338618203183682 0 0 0 0 1;
createNode decomposeMatrix -n "leg:upperleg_l_fk_ctrl_constrainR_dm";
	rename -uid "5F2B8AF4-49C6-DE6C-7D9D-C098AC2EE5A4";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "AB2375E3-4B43-A3DF-CBC4-D5BD4ED489E0";
createNode composeMatrix -n "leg:upperleg_l_fk_composeScaleMatrix_cm";
	rename -uid "07A6F3C6-4603-C3F0-6901-C3BA9A309D29";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "C8697CDC-4523-4A1A-6559-B58861A92CDD";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "leg:lowerleg_l_fk_ctrl_constrainR_mm";
	rename -uid "C63B78D2-48F7-540A-4F99-F3A6B5E3D912";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.97930867467635152 0 0.20237223056449194 0 0 1 0 0
		 -0.20237223056449194 0 0.97930867467635152 0 0 0 0 1;
createNode decomposeMatrix -n "leg:lowerleg_l_fk_ctrl_constrainR_dm";
	rename -uid "EE694819-41C1-9FBE-3C60-C2A0C735E5C5";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "346A0E61-49A9-ED7A-4346-989E50AAE6FD";
createNode composeMatrix -n "leg:lowerleg_l_fk_composeScaleMatrix_cm";
	rename -uid "40CB3EA0-46C5-32A2-F844-5B909B0BBFC4";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "C7BAC5C4-4425-B9AE-A5F9-09945F4F77FB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "leg:foot_l_fk_ctrl_constrainR_mm";
	rename -uid "F2C31101-4A68-F458-9B68-DBA733822011";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.51947118552299998 0 -0.85448796797341098 0 0 1 0 0
		 0.85448796797341098 0 0.51947118552299998 0 0 0 0 1;
createNode decomposeMatrix -n "leg:foot_l_fk_ctrl_constrainR_dm";
	rename -uid "201DFEE3-4459-8E99-C873-4C89799D5024";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "58ECA39B-4AC4-EAF3-F5CE-A8B7E05898EB";
createNode composeMatrix -n "leg:foot_l_fk_composeScaleMatrix_cm";
	rename -uid "BBA5B883-4CED-9A3C-2A8B-3BA2911E9E28";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "B1DAD339-45EB-B53B-AF02-9C91C43151DB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "leg:ball_l_fk_ctrl_constrainR_mm";
	rename -uid "DA6CEC20-4DC4-1076-936C-C5BEB47A170B";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89996768633248847 0 -0.43595660742480724 0 0 1 0 0
		 0.43595660742480724 0 0.89996768633248858 0 0 0 0 1;
createNode decomposeMatrix -n "leg:ball_l_fk_ctrl_constrainR_dm";
	rename -uid "4B51BFFB-4EFD-C6F8-321B-7BB1000F6D4E";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "B94CB23D-4D38-F4BA-3674-C7B10E34E54C";
createNode multMatrix -n "leg:upperleg_l_ik_ctrl_matrixSum";
	rename -uid "BA97C584-4BCE-F015-7AF1-FCB809A0BFA6";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:lowerleg_l_ik_ctrl_matrixSum";
	rename -uid "339B1C55-4170-5ED6-FE5B-9BB52A4F41AC";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:leg_l_ik_eff_ctrl_matrixSum";
	rename -uid "EF9FD993-4E24-D498-3495-C888C05DBB4A";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:foot_l_ik_ctrl_matrixSum";
	rename -uid "2F5F1A1C-41F7-16E6-A490-EC88271417C2";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:leg_l_ik_pv_ctrl_matrixSum";
	rename -uid "1AABA4A5-4260-F4A6-E372-C3A3125DAE5B";
	setAttr -s 3 ".i";
createNode multMatrix -n "target_heel_ctrl_matrixSum";
	rename -uid "BE6162C3-4728-B4F4-FE9C-E2BDFCD27D9D";
	setAttr -s 3 ".i";
createNode multMatrix -n "target_toe_ctrl_matrixSum";
	rename -uid "89DA3DDE-48D7-2A40-824E-CCA5BD6A46D3";
	setAttr -s 3 ".i";
createNode multMatrix -n "leg:ball_l_ctrl_matrixSum";
	rename -uid "EEE319CB-4530-05E0-3620-B2B868D5483D";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "207FD06D-4820-87A0-1750-8E9C9B4D5782";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "F0643DF7-4DD6-8D42-05D8-149CC6B9422F";
createNode multMatrix -n "multMatrix1";
	rename -uid "C215D005-4ABB-3F15-B9E4-C6A9D26CDA22";
	setAttr -s 6 ".i";
	setAttr ".i[0]" -type "matrix" 0.89996768633248803 0 -0.43595660742480724 0 0 1 0 0
		 0.43595660742480724 0 0.89996768633248814 0 -2.6999030589974637 -1.9721522630525291e-31 1.3078698222744192 1;
createNode mue_ikTwoBone -n "mue_ikTwoBone1";
	rename -uid "24461C19-4D70-ED1F-4166-12A224D2B87F";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "F8396BF3-42ED-455A-919B-F6BADD893576";
createNode math_Multiply -n "len_up";
	rename -uid "7605FEF5-4468-9557-7F24-C69BA21715C6";
	setAttr ".input2" 7.2936704028166961;
createNode math_Multiply -n "len_low";
	rename -uid "46E33EB8-4F53-044B-D927-D68FD131933E";
	setAttr ".input2" 6.0730433140083626;
createNode composeMatrix -n "composeMatrix1";
	rename -uid "D2C6C4A6-440D-C56F-92FA-89B03EB32CAB";
createNode multMatrix -n "multMatrix2";
	rename -uid "13513140-403B-7252-0AD2-208E0BDF0463";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0 1 0 0 -0.99338618203183693 0 0.11482113633042584 0
		 0.11482113633042584 0 0.99338618203183682 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "9A68403F-4573-188B-B7C7-70B2290AFE53";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "F1065E24-48D0-E744-0811-6C95E051B3E8";
createNode multMatrix -n "multMatrix3";
	rename -uid "235D88AF-4A59-5A05-7762-D08EBBDC8210";
	setAttr -s 2 ".i";
	setAttr ".i[1]" -type "matrix" 0.97930867467635152 0 0.20237223056449194 0 0 1 0 0
		 -0.20237223056449194 0 0.97930867467635152 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix9";
	rename -uid "B5DA4738-48A6-B75C-1E49-F8967DF16861";
createNode multMatrix -n "multMatrix4";
	rename -uid "5A08BB3E-43C8-D742-E1D0-3F901D2E7946";
	setAttr -s 5 ".i";
	setAttr ".i[5]" -type "matrix" 0.51947118552299998 0 -0.85448796797341098 0 0 1 0 0
		 0.85448796797341098 0 0.51947118552299998 0 0 0 0 1;
createNode composeMatrix -n "composeMatrix3";
	rename -uid "BB8BA73B-4ABF-56C7-615E-C19F89846662";
createNode decomposeMatrix -n "decomposeMatrix10";
	rename -uid "8BE86E98-4B4A-621C-3FA7-DFBA160FEAE4";
createNode multMatrix -n "multMatrix5";
	rename -uid "87877A8F-4629-43F6-1B90-83B2BD87D495";
	setAttr -s 8 ".i";
	setAttr ".i[7]" -type "matrix" 0.89996768633248847 0 -0.43595660742480724 0 0 1 0 0
		 0.43595660742480724 0 0.89996768633248858 0 0 0 0 1;
createNode decomposeMatrix -n "decomposeMatrix11";
	rename -uid "C6CFBA1F-4337-BC28-DAA1-4DA32F7C7BE6";
createNode multMatrix -n "leg:upperleg_l_ik_ctrl_constrainT_mm";
	rename -uid "930B8F8F-4BCD-2A01-2E88-F4BC9E615A0C";
createNode decomposeMatrix -n "leg:upperleg_l_ik_ctrl_constrainT_dm";
	rename -uid "49F26836-469F-E22C-6439-A490AB9CAAE4";
	addAttr -s false -ci true -h true -sn "MUE_Module_Arm" -ln "MUE_Module_Arm" -at "message";
createNode distanceBetween -n "distanceBetween1";
	rename -uid "90BB13DA-47E9-B730-241C-4FBEA2081AAD";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "A2E33EF0-4B8B-BB76-B4E4-A0A6E09BE049";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 13.366714 1 1 ;
createNode condition -n "condition1";
	rename -uid "1A422EBE-4486-2DB3-00A5-7FAAF3D8391C";
	setAttr ".op" 2;
	setAttr ".st" 13.366713523864746;
createNode mue_choiceTransform -n "mue_choiceTransform1";
	rename -uid "0EBC5967-42ED-68AD-AA9F-FA8782249D6D";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "277970ED-4F29-1FBC-73CB-69B5D503B8F9";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "6AB1E64B-4E2A-9F5C-A494-98B7CC359D42";
createNode distanceBetween -n "distanceBetween2";
	rename -uid "9FA4FE0C-41E0-264A-C9E8-D6A054708406";
createNode distanceBetween -n "distanceBetween3";
	rename -uid "5A8244C8-4CC3-A92C-0016-15AFD30C20B7";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "DFDB5FB5-4060-D700-6E47-23B4413C88A7";
	setAttr ".op" 2;
	setAttr ".i2" -type "float3" 7.2936702 6.0730433 1 ;
createNode mue_choiceTransform -n "mue_choiceTransform2";
	rename -uid "83ADA27F-4580-7D3E-ECDB-3CA0C38EC09A";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform3";
	rename -uid "47AC1166-4F29-E607-DF8E-80AE3BDDD91D";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform4";
	rename -uid "684BC2B2-4FBF-FAF4-3E77-959BEAADB817";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform5";
	rename -uid "82B142F6-4A82-559E-F730-2CA9A5F07D11";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform6";
	rename -uid "D9D6BA6F-457C-9CCC-5C8C-4C80EC1CA802";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode mue_choiceTransform -n "mue_choiceTransform7";
	rename -uid "16C660C8-4848-9114-0EAD-1F9A0809A778";
	setAttr -s 2 ".t";
	setAttr -s 2 ".t";
	setAttr -s 2 ".r";
	setAttr -s 2 ".r";
	setAttr -s 2 ".s";
	setAttr -s 2 ".s";
createNode reverse -n "reverse1";
	rename -uid "FA657D0A-4106-BB96-19C1-129892A49641";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "0EB00222-4E0D-684D-272B-08865180D8E0";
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
		+ "            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 1\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n"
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
		+ "                -traversalDepthLimit 2\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n"
		+ "                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 2\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 1\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1134\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 1\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1134\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "5A69A951-4D25-275A-7CB1-EFA57A8A84C0";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "A597FA8B-44D6-03F8-22D7-D1B814E3D0D7";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 4645.5384876693033 -372.22433557568553 ;
	setAttr ".tgi[0].vh" -type "double2" 5908.0685917758747 633.75716363238337 ;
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
connectAttr "legRN.phl[1]" "leg:root_composeScaleMatrix_cm.is";
connectAttr "legRN.phl[2]" "leg:upperleg_l_fk_ctrl_offset.is";
connectAttr "legRN.phl[3]" "multiplyDivide1.i1";
connectAttr "legRN.phl[4]" "leg:upperleg_l_ik_ctrl_offset.is";
connectAttr "mue_choiceTransform4.osx" "legRN.phl[5]";
connectAttr "mue_choiceTransform4.osy" "legRN.phl[6]";
connectAttr "mue_choiceTransform4.osz" "legRN.phl[7]";
connectAttr "mue_choiceTransform4.otx" "legRN.phl[8]";
connectAttr "mue_choiceTransform4.oty" "legRN.phl[9]";
connectAttr "mue_choiceTransform4.otz" "legRN.phl[10]";
connectAttr "mue_choiceTransform4.orx" "legRN.phl[11]";
connectAttr "mue_choiceTransform4.ory" "legRN.phl[12]";
connectAttr "mue_choiceTransform4.orz" "legRN.phl[13]";
connectAttr "mue_choiceTransform5.osx" "legRN.phl[14]";
connectAttr "mue_choiceTransform5.osy" "legRN.phl[15]";
connectAttr "mue_choiceTransform5.osz" "legRN.phl[16]";
connectAttr "mue_choiceTransform5.otx" "legRN.phl[17]";
connectAttr "mue_choiceTransform5.oty" "legRN.phl[18]";
connectAttr "mue_choiceTransform5.otz" "legRN.phl[19]";
connectAttr "mue_choiceTransform5.orx" "legRN.phl[20]";
connectAttr "mue_choiceTransform5.ory" "legRN.phl[21]";
connectAttr "mue_choiceTransform5.orz" "legRN.phl[22]";
connectAttr "mue_choiceTransform6.osx" "legRN.phl[23]";
connectAttr "mue_choiceTransform6.osy" "legRN.phl[24]";
connectAttr "mue_choiceTransform6.osz" "legRN.phl[25]";
connectAttr "mue_choiceTransform6.otx" "legRN.phl[26]";
connectAttr "mue_choiceTransform6.oty" "legRN.phl[27]";
connectAttr "mue_choiceTransform6.otz" "legRN.phl[28]";
connectAttr "mue_choiceTransform6.orx" "legRN.phl[29]";
connectAttr "mue_choiceTransform6.ory" "legRN.phl[30]";
connectAttr "mue_choiceTransform6.orz" "legRN.phl[31]";
connectAttr "mue_choiceTransform7.osx" "legRN.phl[32]";
connectAttr "mue_choiceTransform7.osy" "legRN.phl[33]";
connectAttr "mue_choiceTransform7.osz" "legRN.phl[34]";
connectAttr "mue_choiceTransform7.ory" "legRN.phl[35]";
connectAttr "mue_choiceTransform7.orx" "legRN.phl[36]";
connectAttr "mue_choiceTransform7.orz" "legRN.phl[37]";
connectAttr "mue_choiceTransform7.otx" "legRN.phl[38]";
connectAttr "mue_choiceTransform7.oty" "legRN.phl[39]";
connectAttr "mue_choiceTransform7.otz" "legRN.phl[40]";
connectAttr "multiplyDivide1.ox" "leg:upperleg_l_fk.sx";
connectAttr "multiplyDivide1.oy" "leg:upperleg_l_fk.sy";
connectAttr "multiplyDivide1.oz" "leg:upperleg_l_fk.sz";
connectAttr "decomposeMatrix1.otx" "leg:upperleg_l_fk.tx";
connectAttr "decomposeMatrix1.oty" "leg:upperleg_l_fk.ty";
connectAttr "decomposeMatrix1.otz" "leg:upperleg_l_fk.tz";
connectAttr "leg:upperleg_l_fk_ctrl_constrainR_dm.orx" "leg:upperleg_l_fk.rx";
connectAttr "leg:upperleg_l_fk_ctrl_constrainR_dm.ory" "leg:upperleg_l_fk.ry";
connectAttr "leg:upperleg_l_fk_ctrl_constrainR_dm.orz" "leg:upperleg_l_fk.rz";
connectAttr "leg:upperleg_l_fk.s" "leg:lowerleg_l_fk.is";
connectAttr "multiplyDivide2.ox" "leg:lowerleg_l_fk.sx";
connectAttr "multiplyDivide2.oy" "leg:lowerleg_l_fk.sy";
connectAttr "multiplyDivide2.oz" "leg:lowerleg_l_fk.sz";
connectAttr "decomposeMatrix2.otx" "leg:lowerleg_l_fk.tx";
connectAttr "decomposeMatrix2.oty" "leg:lowerleg_l_fk.ty";
connectAttr "decomposeMatrix2.otz" "leg:lowerleg_l_fk.tz";
connectAttr "leg:lowerleg_l_fk_ctrl_constrainR_dm.orx" "leg:lowerleg_l_fk.rx";
connectAttr "leg:lowerleg_l_fk_ctrl_constrainR_dm.ory" "leg:lowerleg_l_fk.ry";
connectAttr "leg:lowerleg_l_fk_ctrl_constrainR_dm.orz" "leg:lowerleg_l_fk.rz";
connectAttr "leg:lowerleg_l_fk.s" "leg:foot_l_fk.is";
connectAttr "multiplyDivide3.ox" "leg:foot_l_fk.sx";
connectAttr "multiplyDivide3.oy" "leg:foot_l_fk.sy";
connectAttr "multiplyDivide3.oz" "leg:foot_l_fk.sz";
connectAttr "decomposeMatrix3.otx" "leg:foot_l_fk.tx";
connectAttr "decomposeMatrix3.oty" "leg:foot_l_fk.ty";
connectAttr "decomposeMatrix3.otz" "leg:foot_l_fk.tz";
connectAttr "leg:foot_l_fk_ctrl_constrainR_dm.orx" "leg:foot_l_fk.rx";
connectAttr "leg:foot_l_fk_ctrl_constrainR_dm.ory" "leg:foot_l_fk.ry";
connectAttr "leg:foot_l_fk_ctrl_constrainR_dm.orz" "leg:foot_l_fk.rz";
connectAttr "leg:foot_l_fk.s" "leg:ball_l_fk.is";
connectAttr "multiplyDivide4.ox" "leg:ball_l_fk.sx";
connectAttr "multiplyDivide4.oy" "leg:ball_l_fk.sy";
connectAttr "multiplyDivide4.oz" "leg:ball_l_fk.sz";
connectAttr "leg:ball_l_fk_ctrl_constrainR_dm.ory" "leg:ball_l_fk.ry";
connectAttr "leg:ball_l_fk_ctrl_constrainR_dm.orx" "leg:ball_l_fk.rx";
connectAttr "leg:ball_l_fk_ctrl_constrainR_dm.orz" "leg:ball_l_fk.rz";
connectAttr "decomposeMatrix4.otx" "leg:ball_l_fk.tx";
connectAttr "decomposeMatrix4.oty" "leg:ball_l_fk.ty";
connectAttr "decomposeMatrix4.otz" "leg:ball_l_fk.tz";
connectAttr "leg:foot_l_fk.s" "leg:ball_l_fk_ctrl_offset.is";
connectAttr "leg:ball_l_fk_ctrl_offset.s" "leg:ball_l_fk_ctrl_dst.is";
connectAttr "leg:ball_l_fk_ctrl_matrixSum.o" "leg:ball_l_fk_ctrl.matrixSum";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:ball_l_fk_ctrl.fk";
connectAttr "leg:lowerleg_l_fk.s" "leg:foot_l_fk_ctrl_offset.is";
connectAttr "leg:foot_l_fk_ctrl_offset.s" "leg:foot_l_fk_ctrl_dst.is";
connectAttr "leg:foot_l_fk_ctrl_matrixSum.o" "leg:foot_l_fk_ctrl.matrixSum";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:foot_l_fk_ctrl.fk";
connectAttr "leg:upperleg_l_fk.s" "leg:lowerleg_l_fk_ctrl_offset.is";
connectAttr "leg:lowerleg_l_fk_ctrl_offset.s" "leg:lowerleg_l_fk_ctrl_dst.is";
connectAttr "leg:lowerleg_l_fk_ctrl_matrixSum.o" "leg:lowerleg_l_fk_ctrl.matrixSum"
		;
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:lowerleg_l_fk_ctrl.fk";
connectAttr "mue_choiceTransform2.osx" "leg:upperleg_l_ik.sx";
connectAttr "leg:upperleg_l_ik_ctrl_constrainT_dm.otx" "leg:upperleg_l_ik.tx";
connectAttr "leg:upperleg_l_ik_ctrl_constrainT_dm.oty" "leg:upperleg_l_ik.ty";
connectAttr "leg:upperleg_l_ik_ctrl_constrainT_dm.otz" "leg:upperleg_l_ik.tz";
connectAttr "decomposeMatrix8.orx" "leg:upperleg_l_ik.rx";
connectAttr "decomposeMatrix8.ory" "leg:upperleg_l_ik.ry";
connectAttr "decomposeMatrix8.orz" "leg:upperleg_l_ik.rz";
connectAttr "leg:upperleg_l_ik.s" "leg:lowerleg_l_ik.is";
connectAttr "mue_choiceTransform3.osx" "leg:lowerleg_l_ik.sx";
connectAttr "decomposeMatrix9.orx" "leg:lowerleg_l_ik.rx";
connectAttr "decomposeMatrix9.ory" "leg:lowerleg_l_ik.ry";
connectAttr "decomposeMatrix9.orz" "leg:lowerleg_l_ik.rz";
connectAttr "leg:lowerleg_l_ik.s" "leg:foot_l_ik.is";
connectAttr "decomposeMatrix10.orx" "leg:foot_l_ik.rx";
connectAttr "decomposeMatrix10.ory" "leg:foot_l_ik.ry";
connectAttr "decomposeMatrix10.orz" "leg:foot_l_ik.rz";
connectAttr "leg:foot_l_ik.s" "leg:ball_l_ik.is";
connectAttr "decomposeMatrix11.ory" "leg:ball_l_ik.ry";
connectAttr "decomposeMatrix11.orx" "leg:ball_l_ik.rx";
connectAttr "decomposeMatrix11.orz" "leg:ball_l_ik.rz";
connectAttr "leg:upperleg_l_ik.s" "leg:lowerleg_l_ik_ctrl_offset.is";
connectAttr "leg:lowerleg_l_ik_ctrl_offset.s" "leg:lowerleg_l_ik_ctrl_dst.is";
connectAttr "leg:lowerleg_l_ik_ctrl_matrixSum.o" "leg:lowerleg_l_ik_ctrl.matrixSum"
		;
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:lowerleg_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "leg:lowerleg_l_ik_ctrl.v";
connectAttr "leg:leg_l_ik_pv_ctrl_offset.s" "leg:leg_l_ik_pv_ctrl_dst.is";
connectAttr "leg:leg_l_ik_pv_ctrl_matrixSum.o" "leg:leg_l_ik_pv_ctrl.matrixSum";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:leg_l_ik_pv_ctrl.fk";
connectAttr "reverse1.ox" "leg:leg_l_ik_pv_ctrl.v";
connectAttr "leg:leg_l_ik_eff_ctrl_offset.s" "leg:leg_l_ik_eff_ctrl_dst.is";
connectAttr "leg:leg_l_ik_eff_ctrl_matrixSum.o" "leg:leg_l_ik_eff_ctrl.matrixSum"
		;
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:leg_l_ik_eff_ctrl.fk";
connectAttr "reverse1.ox" "leg:leg_l_ik_eff_ctrl.v";
connectAttr "leg:foot_l_ik_ctrl_offset.s" "leg:foot_l_ik_ctrl_dst.is";
connectAttr "leg:foot_l_ik_ctrl_matrixSum.o" "leg:foot_l_ik_ctrl.matrixSum";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:foot_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "leg:foot_l_ik_ctrl.v";
connectAttr "target_heel_ctrl_offset.s" "target_heel_ctrl_dst.is";
connectAttr "target_heel_ctrl_matrixSum.o" "target_heel_ctrl.matrixSum";
connectAttr "target_toe_ctrl_offset.s" "target_toe_ctrl_dst.is";
connectAttr "target_toe_ctrl_matrixSum.o" "target_toe_ctrl.matrixSum";
connectAttr "leg:ball_l_ctrl_offset.s" "leg:ball_l_ctrl_dst.is";
connectAttr "leg:ball_l_ctrl_matrixSum.o" "leg:ball_l_ctrl.matrixSum";
connectAttr "leg:upperleg_l_ik_ctrl_offset.s" "leg:upperleg_l_ik_ctrl_dst.is";
connectAttr "leg:upperleg_l_ik_ctrl_matrixSum.o" "leg:upperleg_l_ik_ctrl.matrixSum"
		;
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:upperleg_l_ik_ctrl.fk";
connectAttr "reverse1.ox" "leg:upperleg_l_ik_ctrl.v";
connectAttr "leg:upperleg_l_fk_ctrl_offset.s" "leg:upperleg_l_fk_ctrl_dst.is";
connectAttr "leg:upperleg_l_fk_ctrl_matrixSum.o" "leg:upperleg_l_fk_ctrl.matrixSum"
		;
connectAttr "leg:upperleg_l_fk_ctrl.fk" "leg:upperleg_l_fk_ctrl.v";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "legRNfosterParent1.msg" "legRN.fp";
connectAttr "leg:upperleg_l_fk_ctrl.m" "leg:upperleg_l_fk_ctrl_matrixSum.i[0]";
connectAttr "leg:upperleg_l_fk_ctrl_dst.m" "leg:upperleg_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "leg:upperleg_l_fk_ctrl_offset.m" "leg:upperleg_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "leg:lowerleg_l_fk_ctrl.m" "leg:lowerleg_l_fk_ctrl_matrixSum.i[0]";
connectAttr "leg:lowerleg_l_fk_ctrl_dst.m" "leg:lowerleg_l_fk_ctrl_matrixSum.i[1]"
		;
connectAttr "leg:lowerleg_l_fk_ctrl_offset.m" "leg:lowerleg_l_fk_ctrl_matrixSum.i[2]"
		;
connectAttr "leg:foot_l_fk_ctrl.m" "leg:foot_l_fk_ctrl_matrixSum.i[0]";
connectAttr "leg:foot_l_fk_ctrl_dst.m" "leg:foot_l_fk_ctrl_matrixSum.i[1]";
connectAttr "leg:foot_l_fk_ctrl_offset.m" "leg:foot_l_fk_ctrl_matrixSum.i[2]";
connectAttr "leg:ball_l_fk_ctrl.m" "leg:ball_l_fk_ctrl_matrixSum.i[0]";
connectAttr "leg:ball_l_fk_ctrl_dst.m" "leg:ball_l_fk_ctrl_matrixSum.i[1]";
connectAttr "leg:ball_l_fk_ctrl_offset.m" "leg:ball_l_fk_ctrl_matrixSum.i[2]";
connectAttr "leg:upperleg_l_fk_ctrl.s" "multiplyDivide1.i2";
connectAttr "leg:upperleg_l_fk_ctrl.matrixSum" "leg:upperleg_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "leg:root_composeScaleMatrix_cm.omat" "leg:upperleg_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "leg:upperleg_l_fk_ctrl_constrainR_mm.o" "leg:upperleg_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "leg:upperleg_l_fk_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "leg:upperleg_l_fk.s" "leg:upperleg_l_fk_composeScaleMatrix_cm.is";
connectAttr "leg:upperleg_l_fk.s" "multiplyDivide2.i1";
connectAttr "leg:lowerleg_l_fk_ctrl.s" "multiplyDivide2.i2";
connectAttr "leg:lowerleg_l_fk_ctrl.matrixSum" "leg:lowerleg_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "leg:upperleg_l_fk_composeScaleMatrix_cm.omat" "leg:lowerleg_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "leg:lowerleg_l_fk_ctrl_constrainR_mm.o" "leg:lowerleg_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "leg:lowerleg_l_fk_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "leg:lowerleg_l_fk.s" "leg:lowerleg_l_fk_composeScaleMatrix_cm.is";
connectAttr "leg:lowerleg_l_fk.s" "multiplyDivide3.i1";
connectAttr "leg:foot_l_fk_ctrl.s" "multiplyDivide3.i2";
connectAttr "leg:foot_l_fk_ctrl.matrixSum" "leg:foot_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "leg:lowerleg_l_fk_composeScaleMatrix_cm.omat" "leg:foot_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "leg:foot_l_fk_ctrl_constrainR_mm.o" "leg:foot_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "leg:foot_l_fk_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "leg:foot_l_fk.s" "leg:foot_l_fk_composeScaleMatrix_cm.is";
connectAttr "leg:foot_l_fk.s" "multiplyDivide4.i1";
connectAttr "leg:ball_l_fk_ctrl.s" "multiplyDivide4.i2";
connectAttr "leg:ball_l_fk_ctrl.matrixSum" "leg:ball_l_fk_ctrl_constrainR_mm.i[0]"
		;
connectAttr "leg:foot_l_fk_composeScaleMatrix_cm.omat" "leg:ball_l_fk_ctrl_constrainR_mm.i[1]"
		;
connectAttr "leg:ball_l_fk_ctrl_constrainR_mm.o" "leg:ball_l_fk_ctrl_constrainR_dm.imat"
		;
connectAttr "leg:ball_l_fk_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "leg:upperleg_l_ik_ctrl.m" "leg:upperleg_l_ik_ctrl_matrixSum.i[0]";
connectAttr "leg:upperleg_l_ik_ctrl_dst.m" "leg:upperleg_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "leg:upperleg_l_ik_ctrl_offset.m" "leg:upperleg_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "leg:lowerleg_l_ik_ctrl.m" "leg:lowerleg_l_ik_ctrl_matrixSum.i[0]";
connectAttr "leg:lowerleg_l_ik_ctrl_dst.m" "leg:lowerleg_l_ik_ctrl_matrixSum.i[1]"
		;
connectAttr "leg:lowerleg_l_ik_ctrl_offset.m" "leg:lowerleg_l_ik_ctrl_matrixSum.i[2]"
		;
connectAttr "leg:leg_l_ik_eff_ctrl.m" "leg:leg_l_ik_eff_ctrl_matrixSum.i[0]";
connectAttr "leg:leg_l_ik_eff_ctrl_dst.m" "leg:leg_l_ik_eff_ctrl_matrixSum.i[1]"
		;
connectAttr "leg:leg_l_ik_eff_ctrl_offset.m" "leg:leg_l_ik_eff_ctrl_matrixSum.i[2]"
		;
connectAttr "leg:foot_l_ik_ctrl.m" "leg:foot_l_ik_ctrl_matrixSum.i[0]";
connectAttr "leg:foot_l_ik_ctrl_dst.m" "leg:foot_l_ik_ctrl_matrixSum.i[1]";
connectAttr "leg:foot_l_ik_ctrl_offset.m" "leg:foot_l_ik_ctrl_matrixSum.i[2]";
connectAttr "leg:leg_l_ik_pv_ctrl.m" "leg:leg_l_ik_pv_ctrl_matrixSum.i[0]";
connectAttr "leg:leg_l_ik_pv_ctrl_dst.m" "leg:leg_l_ik_pv_ctrl_matrixSum.i[1]";
connectAttr "leg:leg_l_ik_pv_ctrl_offset.m" "leg:leg_l_ik_pv_ctrl_matrixSum.i[2]"
		;
connectAttr "target_heel_ctrl.m" "target_heel_ctrl_matrixSum.i[0]";
connectAttr "target_heel_ctrl_dst.m" "target_heel_ctrl_matrixSum.i[1]";
connectAttr "target_heel_ctrl_offset.m" "target_heel_ctrl_matrixSum.i[2]";
connectAttr "target_toe_ctrl.m" "target_toe_ctrl_matrixSum.i[0]";
connectAttr "target_toe_ctrl_dst.m" "target_toe_ctrl_matrixSum.i[1]";
connectAttr "target_toe_ctrl_offset.m" "target_toe_ctrl_matrixSum.i[2]";
connectAttr "leg:ball_l_ctrl.m" "leg:ball_l_ctrl_matrixSum.i[0]";
connectAttr "leg:ball_l_ctrl_dst.m" "leg:ball_l_ctrl_matrixSum.i[1]";
connectAttr "leg:ball_l_ctrl_offset.m" "leg:ball_l_ctrl_matrixSum.i[2]";
connectAttr "leg:upperleg_l_ik_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "leg:leg_l_ik_pv_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "leg:ball_l_ctrl.matrixSum" "multMatrix1.i[1]";
connectAttr "target_toe_ctrl.matrixSum" "multMatrix1.i[2]";
connectAttr "target_heel_ctrl.matrixSum" "multMatrix1.i[3]";
connectAttr "leg:foot_l_ik_ctrl.matrixSum" "multMatrix1.i[4]";
connectAttr "leg:leg_l_ik_eff_ctrl.matrixSum" "multMatrix1.i[5]";
connectAttr "decomposeMatrix5.ot" "mue_ikTwoBone1.tup";
connectAttr "decomposeMatrix7.ot" "mue_ikTwoBone1.teff";
connectAttr "decomposeMatrix6.ot" "mue_ikTwoBone1.tpv";
connectAttr "len_up.output" "mue_ikTwoBone1.lenup";
connectAttr "len_low.output" "mue_ikTwoBone1.lenlow";
connectAttr "multMatrix1.o" "decomposeMatrix7.imat";
connectAttr "leg:upperleg_l_ik.sx" "len_up.input1";
connectAttr "leg:lowerleg_l_ik.sx" "len_low.input1";
connectAttr "mue_ikTwoBone1.rroot" "composeMatrix1.ir";
connectAttr "composeMatrix1.omat" "multMatrix2.i[0]";
connectAttr "multMatrix2.o" "decomposeMatrix8.imat";
connectAttr "mue_ikTwoBone1.rmid" "composeMatrix2.ir";
connectAttr "composeMatrix2.omat" "multMatrix3.i[0]";
connectAttr "multMatrix3.o" "decomposeMatrix9.imat";
connectAttr "multMatrix1.o" "multMatrix4.i[0]";
connectAttr "leg:upperleg_l_ik.im" "multMatrix4.i[1]";
connectAttr "leg:lowerleg_l_ik.im" "multMatrix4.i[2]";
connectAttr "composeMatrix3.omat" "multMatrix4.i[3]";
connectAttr "leg:lowerleg_l_ik.s" "composeMatrix3.is";
connectAttr "multMatrix4.o" "decomposeMatrix10.imat";
connectAttr "target_toe_ctrl.matrixSum" "multMatrix5.i[0]";
connectAttr "target_heel_ctrl.matrixSum" "multMatrix5.i[1]";
connectAttr "leg:foot_l_ik_ctrl.matrixSum" "multMatrix5.i[2]";
connectAttr "leg:leg_l_ik_eff_ctrl.matrixSum" "multMatrix5.i[3]";
connectAttr "leg:upperleg_l_ik.im" "multMatrix5.i[4]";
connectAttr "leg:lowerleg_l_ik.im" "multMatrix5.i[5]";
connectAttr "leg:foot_l_ik.im" "multMatrix5.i[6]";
connectAttr "multMatrix5.o" "decomposeMatrix11.imat";
connectAttr "leg:upperleg_l_ik_ctrl.matrixSum" "leg:upperleg_l_ik_ctrl_constrainT_mm.i[0]"
		;
connectAttr "leg:upperleg_l_ik_ctrl_constrainT_mm.o" "leg:upperleg_l_ik_ctrl_constrainT_dm.imat"
		;
connectAttr "leg:upperleg_l_ik_ctrl.matrixSum" "distanceBetween1.im1";
connectAttr "leg:leg_l_ik_eff_ctrl.matrixSum" "distanceBetween1.im2";
connectAttr "distanceBetween1.d" "multiplyDivide5.i1x";
connectAttr "distanceBetween1.d" "condition1.ft";
connectAttr "multiplyDivide5.ox" "condition1.ctr";
connectAttr "leg:leg_l_ik_eff_ctrl.stretch" "mue_choiceTransform1.sel";
connectAttr "condition1.ocr" "mue_choiceTransform1.s[1].sx";
connectAttr "leg:upperleg_l_ik_ctrl.stretchUp" "multiplyDivide6.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide6.i2x";
connectAttr "leg:lowerleg_l_ik_ctrl.stretchLow" "multiplyDivide7.i1x";
connectAttr "mue_choiceTransform1.osx" "multiplyDivide7.i2x";
connectAttr "leg:upperleg_l_ik_ctrl.matrixSum" "distanceBetween2.im1";
connectAttr "leg:leg_l_ik_pv_ctrl.matrixSum" "distanceBetween2.im2";
connectAttr "leg:leg_l_ik_pv_ctrl.matrixSum" "distanceBetween3.im1";
connectAttr "leg:leg_l_ik_eff_ctrl.matrixSum" "distanceBetween3.im2";
connectAttr "distanceBetween2.d" "multiplyDivide8.i1x";
connectAttr "distanceBetween3.d" "multiplyDivide8.i1y";
connectAttr "multiplyDivide6.ox" "mue_choiceTransform2.s[0].sx";
connectAttr "multiplyDivide8.ox" "mue_choiceTransform2.s[1].sx";
connectAttr "leg:leg_l_ik_pv_ctrl.lock" "mue_choiceTransform2.sel";
connectAttr "multiplyDivide7.ox" "mue_choiceTransform3.s[0].sx";
connectAttr "multiplyDivide8.oy" "mue_choiceTransform3.s[1].sx";
connectAttr "leg:leg_l_ik_pv_ctrl.lock" "mue_choiceTransform3.sel";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "mue_choiceTransform4.sel";
connectAttr "leg:upperleg_l_ik.t" "mue_choiceTransform4.t[0]";
connectAttr "leg:upperleg_l_fk.t" "mue_choiceTransform4.t[1]";
connectAttr "leg:upperleg_l_ik.r" "mue_choiceTransform4.r[0]";
connectAttr "leg:upperleg_l_fk.r" "mue_choiceTransform4.r[1]";
connectAttr "leg:upperleg_l_ik.s" "mue_choiceTransform4.s[0]";
connectAttr "leg:upperleg_l_fk.s" "mue_choiceTransform4.s[1]";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "mue_choiceTransform5.sel";
connectAttr "leg:lowerleg_l_ik.t" "mue_choiceTransform5.t[0]";
connectAttr "leg:lowerleg_l_fk.t" "mue_choiceTransform5.t[1]";
connectAttr "leg:lowerleg_l_ik.r" "mue_choiceTransform5.r[0]";
connectAttr "leg:lowerleg_l_fk.r" "mue_choiceTransform5.r[1]";
connectAttr "leg:lowerleg_l_ik.s" "mue_choiceTransform5.s[0]";
connectAttr "leg:lowerleg_l_fk.s" "mue_choiceTransform5.s[1]";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "mue_choiceTransform6.sel";
connectAttr "leg:foot_l_ik.t" "mue_choiceTransform6.t[0]";
connectAttr "leg:foot_l_fk.t" "mue_choiceTransform6.t[1]";
connectAttr "leg:foot_l_ik.r" "mue_choiceTransform6.r[0]";
connectAttr "leg:foot_l_fk.r" "mue_choiceTransform6.r[1]";
connectAttr "leg:foot_l_ik.s" "mue_choiceTransform6.s[0]";
connectAttr "leg:foot_l_fk.s" "mue_choiceTransform6.s[1]";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "mue_choiceTransform7.sel";
connectAttr "leg:ball_l_ik.t" "mue_choiceTransform7.t[0]";
connectAttr "leg:ball_l_fk.t" "mue_choiceTransform7.t[1]";
connectAttr "leg:ball_l_ik.r" "mue_choiceTransform7.r[0]";
connectAttr "leg:ball_l_fk.r" "mue_choiceTransform7.r[1]";
connectAttr "leg:ball_l_ik.s" "mue_choiceTransform7.s[0]";
connectAttr "leg:ball_l_fk.s" "mue_choiceTransform7.s[1]";
connectAttr "leg:upperleg_l_fk_ctrl.fk" "reverse1.ix";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of legFoot.ma
