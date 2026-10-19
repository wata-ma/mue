//Maya ASCII 2023 scene
//Name: mouth.ma
//Last modified: Tue, Jul 28, 2026 03:15:12 PM
//Codeset: 932
requires maya "2023";
requires -nodeType "math_LerpMatrix" -nodeType "math_LerpVector" "mayaMathNodes" "1.6.0";
requires -nodeType "inverseMatrix" "matrixNodes" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "floatCondition" "lookdevKit" "1.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "CBAACE5C-4C25-DDD8-E3DF-259ED95BED41";
createNode transform -s -n "persp";
	rename -uid "EDBBE740-427E-03CF-0085-98A43A89FBF0";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -9.0529084873138963 24.632671024226696 53.844433615551083 ;
	setAttr ".r" -type "double3" -7.6004042981437836 -17.855468819708872 -2.0884405965578588e-16 ;
	setAttr ".rp" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".rpt" -type "double3" 8.3814939335035767e-16 2.2649896461719454e-15 3.1297134667874818e-15 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "5D75C733-49D1-1FFE-F02D-1DA9418A7AA6";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999979;
	setAttr ".coi" 60.481929401493673;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "16C90456-4E50-DDCD-0EB5-4F9B200BD093";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "0493E100-448E-CE0E-057C-FE9C5DCF3BA8";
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
	rename -uid "54AB61F2-488A-7A6E-1625-83896F56D32A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0.96301737338796289 24.54339059780304 1000.1971508145474 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "4E05A69C-4485-C930-8745-39B748BD4A42";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1971508145474;
	setAttr ".ow" 25.115628459378794;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".tp" -type "double3" 0 18.064085447263018 0 ;
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "E9496D42-4614-D8C0-7898-7EAAEE0BE026";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1547022984533 23.758744620832275 6.6436972579619926 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "4D70598B-41DA-A0A3-7B91-72B6A8480C37";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1547022984533;
	setAttr ".ow" 15.575084048502578;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 0 23.758744620832275 6.6436972579619926 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode joint -n "root";
	rename -uid "A8A87F51-4BCB-89A1-50B5-CE989594E1D1";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
createNode joint -n "lip_up" -p "root";
	rename -uid "4C0B93CC-4F4C-1C95-34B9-8DB437C4D6F8";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 27.684354142946443 7.1966298427834943 1;
createNode joint -n "lip_up_01_l" -p "root";
	rename -uid "CADA0066-48D7-4125-811A-809ECC78F2C3";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.1571238348868174 27.404726979164824 6.9315978436432406 1;
createNode joint -n "lip_up_02_l" -p "root";
	rename -uid "669DB8AB-4A87-44CB-3900-DAA3059D0DF1";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.4340878828229044 26.64573896318613 6.1234608132227617 1;
createNode joint -n "lip_up_03_l" -p "root";
	rename -uid "8297C5D2-45B8-9DBA-5DCB-98A163881E6B";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 25.167709668911829 4.7956786801959197 1;
createNode joint -n "lip_bottom" -p "root";
	rename -uid "819BB0CA-45A0-AAAF-1658-A4A8F6932044";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".dla" yes;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 20.17436745852568 7.1966298427834978 1;
createNode joint -n "lip_bottom_01_l" -p "root";
	rename -uid "4DD9C1EE-4CE5-580A-9D86-D19AD5B6B3A2";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.2769640479360862 20.613781573039653 6.9315978436432442 1;
createNode joint -n "lip_bottom_02_l" -p "root";
	rename -uid "6FF9609A-40DA-14E4-7CF6-DF873D24B921";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.5938748335552617 21.093142425236728 6.1234608132227635 1;
createNode joint -n "lip_bottom_03_l" -p "root";
	rename -uid "DFDB905F-421F-4A27-EC26-5DBB6E8A7FCC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 22.371438031095582 4.795678680195917 1;
createNode joint -n "lip_up_01_r" -p "root";
	rename -uid "11811CDE-4736-3DC8-4F94-C88FBE43B611";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.1571199999999995 27.404726885955764 6.9315978436432388 1;
createNode joint -n "lip_up_02_r" -p "root";
	rename -uid "5C36A03E-49C4-0588-111E-048B9674AE8E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4340900000000003 26.645736885955767 6.1234608132227617 1;
createNode joint -n "lip_up_03_r" -p "root";
	rename -uid "89627740-47EC-BB81-0187-8FBF843D5A7A";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311600000000004 25.16770688595577 4.7956786801959161 1;
createNode joint -n "lip_bottom_01_r" -p "root";
	rename -uid "8C014586-4BC5-6968-700C-53B0B94A0AFC";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.277000000000001 20.613781573039656 6.9315978436432424 1;
createNode joint -n "lip_bottom_02_r" -p "root";
	rename -uid "D419D86C-49A9-864A-0AA3-029C62BB08CA";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.5940000000000003 21.093142425236728 6.1234608132227635 1;
createNode joint -n "lip_bottom_03_r" -p "root";
	rename -uid "71183105-4822-62F3-BB24-3EB72697A0AF";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".bps" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6309999999999993 22.371438031095582 4.795678680195917 1;
createNode joint -n "jaw" -p "root";
	rename -uid "58120CC1-4914-9731-3EC4-7BB049F6705E";
	addAttr -ci true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 1 -at "bool";
	setAttr ".uoc" 1;
	setAttr ".oc" 1;
	setAttr ".t" -type "double3" 0 21.338128624816161 0.32196966617824962 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 90 -61.771223818630467 -90 ;
	setAttr ".bps" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 21.338128624816161 0.32196966617824962 1;
	setAttr ".radi" 0.80581632838317041;
createNode joint -n "jaw_tip" -p "jaw";
	rename -uid "8828EDA5-4191-5610-50B9-84B221089791";
	setAttr ".uoc" 1;
	setAttr ".oc" 2;
	setAttr ".t" -type "double3" 6.9124490154079634 -8.8817841970012523e-16 0 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.80581632838317041;
createNode transform -n "null1";
	rename -uid "EF031E09-4A28-B962-DF9E-EF934F720EA4";
createNode joint -n "root_ctrl_offset" -p "null1";
	rename -uid "3FE84CD2-40B4-5DB1-F9A1-B18B09B7BE4D";
	setAttr ".ds" 2;
createNode joint -n "root_ctrl_dst" -p "root_ctrl_offset";
	rename -uid "40CC540C-4C4C-FC9C-1E24-9A80E6DCD548";
	setAttr ".ds" 2;
createNode transform -n "root_ctrl" -p "root_ctrl_dst";
	rename -uid "0250B510-4B3A-CA1E-8069-AFB1ADBD182C";
	addAttr -s false -ci true -h true -sn "controllerTag" -ln "controllerTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "root_ctrlShape" -p "root_ctrl";
	rename -uid "41592132-4C87-DDAF-B8E9-DCBF2010B769";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-21.180214934403622 3.0198066269804258e-14 10.709802336647106
		-21.180214934403605 3.6415315207705135e-14 -8.177888736663558
		2.2204460492503134e-14 3.4255525927344328e-14 -17.621734273318868
		21.180214934403658 3.8191672047105385e-14 -8.1778887366635544
		21.180214934403629 3.3750779948604759e-14 10.70980233664709
		2.3092638912203256e-14 3.4255525927344278e-14 20.153647873302472
		-21.180214934403622 3.0198066269804258e-14 10.709802336647106
		;
createNode joint -n "mouth_master_ctrl_offset" -p "root_ctrl";
	rename -uid "F0DE4F27-4613-67FE-4807-6FB4013F3C47";
	setAttr ".t" -type "double3" 4.0432751727159655e-05 23.769503872232388 4.795678680195917 ;
	setAttr ".ds" 2;
createNode joint -n "mouth_master_ctrl_dst" -p "mouth_master_ctrl_offset";
	rename -uid "1247038B-4E93-EDFF-0727-66A217E390D6";
	setAttr ".ds" 2;
createNode transform -n "mouth_master_ctrl" -p "mouth_master_ctrl_dst";
	rename -uid "0828328F-4C76-5EC5-8AA2-7DA388B9A82A";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "mouth_master_ctrlShape" -p "mouth_master_ctrl";
	rename -uid "CCFDC351-440E-6EB7-3AB5-7098F8F67CC7";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 9.0527602971423349 4.4408920985006262e-16
		-6.4012681945656906 6.4012681945656906 3.1401849173675503e-16
		-9.0527602971423349 5.543216960671801e-16 2.7192621468937821e-32
		-6.4012681945656906 -6.4012681945656897 -3.1401849173675498e-16
		-1.1086433921343602e-15 -9.0527602971423349 -4.4408920985006262e-16
		6.4012681945656897 -6.4012681945656915 -3.1401849173675508e-16
		9.0527602971423349 -1.6629650882015403e-15 -8.1577864406813458e-32
		6.4012681945656915 6.401268194565688 3.1401849173675493e-16
		0 9.0527602971423349 4.4408920985006262e-16
		;
createNode joint -n "jaw_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "A857D757-4D6C-16F7-233D-A6AE730CDCB3";
	setAttr ".t" -type "double3" -4.0432751727159655e-05 -2.4313752474162271 -4.4737090140176674 ;
	setAttr ".jo" -type "double3" 90 -61.771223818630467 -90 ;
	setAttr ".ds" 2;
createNode joint -n "jaw_ctrl_dst" -p "jaw_ctrl_offset";
	rename -uid "E9665FD4-4636-1CEE-0D50-F382DE877C81";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "jaw_ctrl" -p "jaw_ctrl_dst";
	rename -uid "C17A5E5D-449B-337E-88B9-2CB1C11148AA";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "fixLip" -ln "fixLip" -at "double";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -3.5527136788005009e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -3.5527136788005009e-15 0 ;
	setAttr -k on ".fixLip";
createNode nurbsCurve -n "jaw_ctrlShape" -p "jaw_ctrl";
	rename -uid "AE133496-4C73-FE25-96DB-34A14E0A305C";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0 -3.0175867657141118 -3.0175867657141118
		20.737347046223888 -3.0175867657141118 -3.0175867657141118
		20.737347046223888 -3.0175867657141118 3.0175867657141118
		0 -3.0175867657141118 3.0175867657141118
		0 -3.0175867657141118 -3.0175867657141118
		0 3.0175867657141118 -3.0175867657141118
		0 3.0175867657141118 3.0175867657141118
		20.737347046223888 3.0175867657141118 3.0175867657141118
		20.737347046223888 3.0175867657141118 -3.0175867657141118
		0 3.0175867657141118 -3.0175867657141118
		20.737347046223888 3.0175867657141118 -3.0175867657141118
		20.737347046223888 -3.0175867657141118 -3.0175867657141118
		20.737347046223888 -3.0175867657141118 3.0175867657141118
		20.737347046223888 3.0175867657141118 3.0175867657141118
		0 3.0175867657141118 3.0175867657141118
		0 -3.0175867657141118 3.0175867657141118
		;
createNode joint -n "lip_l_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "849D17A5-4B10-6E6E-4C3A-28A92FA685B4";
	setAttr ".t" -type "double3" 9.0527602968718703 6.9977771318008308e-05 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "lip_l_main_ctrl_dst" -p "lip_l_main_ctrl_offset";
	rename -uid "3119509D-418C-16D0-0153-18ADB020C3DA";
	setAttr ".ds" 2;
createNode transform -n "lip_l_main_ctrl" -p "lip_l_main_ctrl_dst";
	rename -uid "A9D8F469-4197-3FD0-0E37-92A3CA8003D3";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_l_main_ctrlShape" -p "lip_l_main_ctrl";
	rename -uid "54204567-40AF-9377-48B7-28A96240C021";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		1.7333333492279053 -1 0
		1.7333333492279053 1 0
		0 0 0
		1.7333333492279053 -1 0
		1.7333333492279053 0 0
		1.7333333492279053 0 1
		0 0 0
		1.7333333492279053 0 -1
		1.7333333492279053 0 0
		;
createNode joint -n "lip_r_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "4ADE25BF-406C-20E7-D801-1FA8D984A4C0";
	setAttr ".t" -type "double3" -9.0527602968718703 -6.9977771318008308e-05 -8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "lip_r_main_ctrl_dst" -p "lip_r_main_ctrl_offset";
	rename -uid "EE36BD94-4B12-0E4C-C61C-A5A35A14D66C";
	setAttr ".ds" 2;
createNode transform -n "lip_r_main_ctrl" -p "lip_r_main_ctrl_dst";
	rename -uid "D3A9D9AF-4085-CB3F-819F-12BCB2EB9706";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_r_main_ctrlShape" -p "lip_r_main_ctrl";
	rename -uid "C2BC4DAA-4750-8BE7-28E7-FB9F2A8627BC";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		-1.7333333492279053 -1 0
		-1.7333333492279053 1 0
		0 0 0
		-1.7333333492279053 -1 0
		-1.7333333492279053 0 0
		-1.7333333492279053 0 1
		0 0 0
		-1.7333333492279053 0 -1
		-1.7333333492279053 0 0
		;
createNode joint -n "lip_up_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "22C9F54E-43A1-5C36-8294-61B7A2E1AD9D";
	setAttr ".t" -type "double3" -4.0432751727159655e-05 3.9148502707140551 2.4009511625875772 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_main_ctrl_dst" -p "lip_up_main_ctrl_offset";
	rename -uid "8A880A05-4951-E460-18D3-B69CC35A0441";
	setAttr ".ds" 2;
createNode transform -n "lip_up_main_ctrl" -p "lip_up_main_ctrl_dst";
	rename -uid "02A66D74-44F3-B1C2-DE38-6D9964606829";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_up_main_ctrlShape" -p "lip_up_main_ctrl";
	rename -uid "CDCDAEDD-407F-7E1B-38B4-6BAA26877ADA";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		1.0000000000000002 1.7333333492279051 0
		-0.99999999999999978 1.7333333492279055 0
		0 0 0
		1.0000000000000002 1.7333333492279051 0
		2.1227211379873155e-16 1.7333333492279053 0
		2.1227211379873155e-16 1.7333333492279053 1
		0 0 0
		2.1227211379873155e-16 1.7333333492279053 -1
		2.1227211379873155e-16 1.7333333492279053 0
		;
createNode joint -n "lip_bottom_main_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "88D259CC-4F94-9AF9-EC16-EF89F102AB88";
	setAttr ".t" -type "double3" -4.0432751727159655e-05 -3.5951364137067081 2.4009511625875808 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_main_ctrl_dst" -p "lip_bottom_main_ctrl_offset";
	rename -uid "9B92AA8A-4C2E-8149-2CA8-58A85A3A4F20";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_main_ctrl" -p "lip_bottom_main_ctrl_dst";
	rename -uid "40D9049A-4094-9B3D-6452-5AA65C914BF0";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode nurbsCurve -n "lip_bottom_main_ctrlShape" -p "lip_bottom_main_ctrl";
	rename -uid "B99B7FA6-407C-5138-F276-50B09EBD3F92";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2.0005554082040669 3.0011108164081337 4.0014810885441783 5.0018513606802228
		 6.0022216328162674 7.002591904952312 8.0029621770883566
		9
		-1 -1.7333333492279053 0
		1 -1.7333333492279053 0
		0 0 0
		-1 -1.7333333492279053 0
		0 -1.7333333492279053 0
		0 -1.7333333492279053 1
		0 0 0
		0 -1.7333333492279053 -1
		0 -1.7333333492279053 0
		;
createNode joint -n "lip_up_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "D76B4B22-43D2-6133-3517-C29E723B4251";
	setAttr ".t" -type "double3" -4.0432751727159655e-05 3.9148502707140551 2.4009511625875772 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_ctrl_dst" -p "lip_up_ctrl_offset";
	rename -uid "E22B2D14-48BA-9D07-02BB-3DAB731BC895";
	setAttr ".ds" 2;
createNode transform -n "lip_up_ctrl" -p "lip_up_ctrl_dst";
	rename -uid "64FF8F34-4A40-9AE7-E033-59990F42B59C";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtJaw";
createNode nurbsCurve -n "lip_up_ctrlShape" -p "lip_up_ctrl";
	rename -uid "F54FCAF8-4A38-4CFA-3F17-2794A113C327";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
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
createNode joint -n "lip_bottom_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "0E18AE6B-4BDE-B17B-4616-C7BC0F76C6B6";
	setAttr ".t" -type "double3" -4.0432751727159655e-05 -3.5951364137067081 2.4009511625875808 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_ctrl_dst" -p "lip_bottom_ctrl_offset";
	rename -uid "279EB8D4-483A-01C4-9684-AA948DAC5FB0";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_ctrl" -p "lip_bottom_ctrl_dst";
	rename -uid "801B13CA-406C-D9D5-B67E-CA8470B8C7FF";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtJaw" 1;
createNode nurbsCurve -n "lip_bottom_ctrlShape" -p "lip_bottom_ctrl";
	rename -uid "714E7653-4EED-BFAE-F408-A8ACF1EDF3F9";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 17;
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
createNode joint -n "lip_up_01_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "96508B9B-42C6-40FD-91A4-03B53AC0D584";
	setAttr ".t" -type "double3" 2.1570834021350902 3.6352231069324361 2.1359191634473227 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_l_ctrl_dst" -p "lip_up_01_l_ctrl_offset";
	rename -uid "6BA373C3-4067-CE3B-EFE9-6493B94DFD28";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_l_ctrl" -p "lip_up_01_l_ctrl_dst";
	rename -uid "31BE8590-4FB7-1294-4C39-3BBA6F507DDD";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.25;
	setAttr -k on ".wtJaw" 0.1111111111111111;
createNode nurbsCurve -n "lip_up_01_l_ctrlShape" -p "lip_up_01_l_ctrl";
	rename -uid "EE97BC40-4A0B-914C-1CE5-688C26247CF6";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
createNode joint -n "lip_up_02_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "30188C5F-43C0-5D24-DEFE-6BB10411183C";
	setAttr ".t" -type "double3" 4.4340474500711773 2.8762350909537417 1.3277821330268447 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_l_ctrl_dst" -p "lip_up_02_l_ctrl_offset";
	rename -uid "02490217-4DF2-6713-6A61-0D8584BF36F8";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_l_ctrl" -p "lip_up_02_l_ctrl_dst";
	rename -uid "99522CC0-4008-9314-1F7A-938FFBBC7BB5";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.5;
	setAttr -k on ".wtJaw" 0.22222222222222221;
createNode nurbsCurve -n "lip_up_02_l_ctrlShape" -p "lip_up_02_l_ctrl";
	rename -uid "BD5C0638-4003-8B65-126D-948C0E987761";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
createNode joint -n "lip_up_03_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "FC303C75-44EB-4FC8-3207-9CA7B7450CD5";
	setAttr ".t" -type "double3" 6.6311180226410835 1.3982057966794414 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_l_ctrl_dst" -p "lip_up_03_l_ctrl_offset";
	rename -uid "5F827402-409E-A595-14DE-2B9CC8AFA7CD";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_l_ctrl" -p "lip_up_03_l_ctrl_dst";
	rename -uid "7470F8A4-4F79-9E8F-BD8B-89BA45616C68";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.75;
	setAttr -k on ".wtJaw" 0.33333333333333331;
createNode nurbsCurve -n "lip_up_03_l_ctrlShape" -p "lip_up_03_l_ctrl";
	rename -uid "8E60A389-4162-DE29-4A46-678E96909D99";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
createNode joint -n "lip_bottom_01_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "AD44407C-4580-9A64-9FAD-94ADDDDFAEAA";
	setAttr ".t" -type "double3" 2.276923615184359 -3.1557222991927354 2.1359191634473271 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_l_ctrl_dst" -p "lip_bottom_01_l_ctrl_offset";
	rename -uid "1D8EEA4D-4F83-77DB-514D-4AB8FAE2D30C";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_l_ctrl" -p "lip_bottom_01_l_ctrl_dst";
	rename -uid "B48C04DF-430B-0529-B972-B18B1206B940";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.25;
	setAttr -k on ".wtJaw" 0.88888888888888884;
createNode nurbsCurve -n "lip_bottom_01_l_ctrlShape" -p "lip_bottom_01_l_ctrl";
	rename -uid "842E9363-4E1F-9CD9-190F-9FBE3CBABE1F";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
createNode joint -n "lip_bottom_02_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "3AFD3BD7-4E33-949E-6F7A-84B0BF6C3B50";
	setAttr ".t" -type "double3" 4.5938344008035346 -2.67636144699566 1.3277821330268464 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_l_ctrl_dst" -p "lip_bottom_02_l_ctrl_offset";
	rename -uid "11D63F42-4ADB-A261-A37A-3783B4E8ECEB";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_l_ctrl" -p "lip_bottom_02_l_ctrl_dst";
	rename -uid "8E5F7383-47E6-B63E-8670-8DB37922BCBF";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.5;
	setAttr -k on ".wtJaw" 0.77777777777777779;
createNode nurbsCurve -n "lip_bottom_02_l_ctrlShape" -p "lip_bottom_02_l_ctrl";
	rename -uid "0CEA1CE4-4456-BAAE-93B9-FAB0A78BC706";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
createNode joint -n "lip_bottom_03_l_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "4FB3F255-459F-F8B6-D181-5F8A90191603";
	setAttr ".t" -type "double3" 6.6311180226410835 -1.3980658411368054 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_l_ctrl_dst" -p "lip_bottom_03_l_ctrl_offset";
	rename -uid "D44C6D94-42A2-E896-2CB5-6081ECD44255";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_l_ctrl" -p "lip_bottom_03_l_ctrl_dst";
	rename -uid "BD3DCD39-44F0-0898-0E29-1DAEF493F4B5";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.75;
	setAttr -k on ".wtJaw" 0.66666666666666674;
createNode nurbsCurve -n "lip_bottom_03_l_ctrlShape" -p "lip_bottom_03_l_ctrl";
	rename -uid "A637B3E2-464F-E106-2C64-A4AF3D34271A";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 6;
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
createNode joint -n "lip_up_01_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "43EF2DD5-41C6-82C2-9423-4E9106E04992";
	setAttr ".t" -type "double3" -2.1571604327517266 3.6352230137233761 2.1359191634473218 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_r_ctrl_dst" -p "lip_up_01_r_ctrl_offset";
	rename -uid "CD5CC5AC-43BD-7E3A-8021-AEA3C12CFCB8";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_r_ctrl" -p "lip_up_01_r_ctrl_dst";
	rename -uid "49756562-43A5-77DB-1D9D-3BA1DFE4BFCE";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.25;
	setAttr -k on ".wtJaw" 0.1111111111111111;
createNode nurbsCurve -n "lip_up_01_r_ctrlShape" -p "lip_up_01_r_ctrl";
	rename -uid "D644872B-41AC-A0A7-AD00-988D7F4B4411";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0.99999616511318212 -0.99999990679093997 -0.99999999999999911
		-1.0000038348868179 -0.99999990679093997 -0.99999999999999911
		-1.0000038348868179 -0.99999990679093997 1.0000000000000009
		0.99999616511318212 -0.99999990679093997 1.0000000000000009
		0.99999616511318212 -0.99999990679093997 -0.99999999999999911
		0.99999616511318212 1.00000009320906 -0.99999999999999911
		0.99999616511318212 1.00000009320906 1.0000000000000009
		-1.0000038348868179 1.00000009320906 1.0000000000000009
		-1.0000038348868179 1.00000009320906 -0.99999999999999911
		0.99999616511318212 1.00000009320906 -0.99999999999999911
		-1.0000038348868179 1.00000009320906 -0.99999999999999911
		-1.0000038348868179 -0.99999990679093997 -0.99999999999999911
		-1.0000038348868179 -0.99999990679093997 1.0000000000000009
		-1.0000038348868179 1.00000009320906 1.0000000000000009
		0.99999616511318212 1.00000009320906 1.0000000000000009
		0.99999616511318212 -0.99999990679093997 1.0000000000000009
		;
createNode joint -n "lip_up_02_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "06A151C6-48A5-0D6A-54AA-53BC44E179CA";
	setAttr ".t" -type "double3" -4.4341304327517275 2.8762330137233789 1.3277821330268447 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_r_ctrl_dst" -p "lip_up_02_r_ctrl_offset";
	rename -uid "F69AF612-413C-1256-2FEE-D398FBFEBC69";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_r_ctrl" -p "lip_up_02_r_ctrl_dst";
	rename -uid "8B242353-4401-4A96-98F3-58BF329B0E07";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.5;
	setAttr -k on ".wtJaw" 0.22222222222222221;
createNode nurbsCurve -n "lip_up_02_r_ctrlShape" -p "lip_up_02_r_ctrl";
	rename -uid "A02B6342-4E4C-C843-1717-61A20662641A";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		1.0000021171770967 -0.99999792276963717 -1
		-0.99999788282290325 -0.99999792276963717 -1
		-0.99999788282290325 -0.99999792276963717 1
		1.0000021171770967 -0.99999792276963717 1
		1.0000021171770967 -0.99999792276963717 -1
		1.0000021171770967 1.0000020772303628 -1
		1.0000021171770967 1.0000020772303628 1
		-0.99999788282290325 1.0000020772303628 1
		-0.99999788282290325 1.0000020772303628 -1
		1.0000021171770967 1.0000020772303628 -1
		-0.99999788282290325 1.0000020772303628 -1
		-0.99999788282290325 -0.99999792276963717 -1
		-0.99999788282290325 -0.99999792276963717 1
		-0.99999788282290325 1.0000020772303628 1
		1.0000021171770967 1.0000020772303628 1
		1.0000021171770967 -0.99999792276963717 1
		;
createNode joint -n "lip_up_03_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "EF4197EB-4A41-87AB-867B-8C8753D88A4A";
	setAttr ".t" -type "double3" -6.6312004327517275 1.3982030137233821 -8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_r_ctrl_dst" -p "lip_up_03_r_ctrl_offset";
	rename -uid "2D6D810C-4919-F466-FA4D-6BB6F84EFF4B";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_r_ctrl" -p "lip_up_03_r_ctrl_dst";
	rename -uid "37D238E2-4A28-9F4B-CF9A-ABA63C7743E0";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.75;
	setAttr -k on ".wtJaw" 0.33333333333333331;
createNode nurbsCurve -n "lip_up_03_r_ctrlShape" -p "lip_up_03_r_ctrl";
	rename -uid "36C9EE57-4D9E-41B3-B5A8-91AF94549773";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		1.0000015446071906 -0.99999721704394062 -0.99999999999999822
		-0.9999984553928094 -0.99999721704394062 -0.99999999999999822
		-0.9999984553928094 -0.99999721704394062 1.0000000000000018
		1.0000015446071906 -0.99999721704394062 1.0000000000000018
		1.0000015446071906 -0.99999721704394062 -0.99999999999999822
		1.0000015446071906 1.0000027829560594 -0.99999999999999822
		1.0000015446071906 1.0000027829560594 1.0000000000000018
		-0.9999984553928094 1.0000027829560594 1.0000000000000018
		-0.9999984553928094 1.0000027829560594 -0.99999999999999822
		1.0000015446071906 1.0000027829560594 -0.99999999999999822
		-0.9999984553928094 1.0000027829560594 -0.99999999999999822
		-0.9999984553928094 -0.99999721704394062 -0.99999999999999822
		-0.9999984553928094 -0.99999721704394062 1.0000000000000018
		-0.9999984553928094 1.0000027829560594 1.0000000000000018
		1.0000015446071906 1.0000027829560594 1.0000000000000018
		1.0000015446071906 -0.99999721704394062 1.0000000000000018
		;
createNode joint -n "lip_bottom_01_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "3A2D9112-4266-4BDC-2CBE-5EBA8AD8EA7E";
	setAttr ".t" -type "double3" -2.2770404327517282 -3.1557222991927318 2.1359191634473254 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_r_ctrl_dst" -p "lip_bottom_01_r_ctrl_offset";
	rename -uid "1427794E-491C-343F-BEFC-7FB18674CB28";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_r_ctrl" -p "lip_bottom_01_r_ctrl_dst";
	rename -uid "8D11291D-4B1B-6B46-A026-F5B949EEECF9";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.25;
	setAttr -k on ".wtJaw" 0.88888888888888884;
createNode nurbsCurve -n "lip_bottom_01_r_ctrlShape" -p "lip_bottom_01_r_ctrl";
	rename -uid "284FB245-46A0-ADC1-E915-EAAA43B1CEE2";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		1.0000359520639153 -1.0000000000000036 -0.99999999999999822
		-0.99996404793608473 -1.0000000000000036 -0.99999999999999822
		-0.99996404793608473 -1.0000000000000036 1.0000000000000018
		1.0000359520639153 -1.0000000000000036 1.0000000000000018
		1.0000359520639153 -1.0000000000000036 -0.99999999999999822
		1.0000359520639153 0.99999999999999645 -0.99999999999999822
		1.0000359520639153 0.99999999999999645 1.0000000000000018
		-0.99996404793608473 0.99999999999999645 1.0000000000000018
		-0.99996404793608473 0.99999999999999645 -0.99999999999999822
		1.0000359520639153 0.99999999999999645 -0.99999999999999822
		-0.99996404793608473 0.99999999999999645 -0.99999999999999822
		-0.99996404793608473 -1.0000000000000036 -0.99999999999999822
		-0.99996404793608473 -1.0000000000000036 1.0000000000000018
		-0.99996404793608473 0.99999999999999645 1.0000000000000018
		1.0000359520639153 0.99999999999999645 1.0000000000000018
		1.0000359520639153 -1.0000000000000036 1.0000000000000018
		;
createNode joint -n "lip_bottom_02_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "1D4CE4B7-415E-CC98-E767-B58920501D39";
	setAttr ".t" -type "double3" -4.5940404327517275 -2.67636144699566 1.3277821330268464 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_r_ctrl_dst" -p "lip_bottom_02_r_ctrl_offset";
	rename -uid "B1CB7FD4-4925-0026-9C1C-00808961A61E";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_r_ctrl" -p "lip_bottom_02_r_ctrl_dst";
	rename -uid "1D570E3E-491E-2841-24A6-63A8C32939DE";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.5;
	setAttr -k on ".wtJaw" 0.77777777777777779;
createNode nurbsCurve -n "lip_bottom_02_r_ctrlShape" -p "lip_bottom_02_r_ctrl";
	rename -uid "32B027D1-47C4-4229-CE4C-6D9B592DC60F";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		1.0001251664447395 -1 -1
		-0.99987483355526052 -1 -1
		-0.99987483355526052 -1 1
		1.0001251664447395 -1 1
		1.0001251664447395 -1 -1
		1.0001251664447395 1 -1
		1.0001251664447395 1 1
		-0.99987483355526052 1 1
		-0.99987483355526052 1 -1
		1.0001251664447395 1 -1
		-0.99987483355526052 1 -1
		-0.99987483355526052 -1 -1
		-0.99987483355526052 -1 1
		-0.99987483355526052 1 1
		1.0001251664447395 1 1
		1.0001251664447395 -1 1
		;
createNode joint -n "lip_bottom_03_r_ctrl_offset" -p "mouth_master_ctrl";
	rename -uid "EF28EBD7-43E2-F155-96F9-2980253981FF";
	setAttr ".t" -type "double3" -6.6310404327517265 -1.3980658411368054 8.8817841970012523e-16 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_r_ctrl_dst" -p "lip_bottom_03_r_ctrl_offset";
	rename -uid "465F2B3A-4D77-760B-F496-99B615C706AB";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_r_ctrl" -p "lip_bottom_03_r_ctrl_dst";
	rename -uid "FBA3A8F6-42ED-DC33-8C3D-96BC812AB616";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	addAttr -ci true -k true -sn "wtCorner" -ln "wtCorner" -at "double";
	addAttr -ci true -k true -sn "wtJaw" -ln "wtJaw" -at "double";
	setAttr -k on ".wtCorner" 0.75;
	setAttr -k on ".wtJaw" 0.66666666666666674;
createNode nurbsCurve -n "lip_bottom_03_r_ctrlShape" -p "lip_bottom_03_r_ctrl";
	rename -uid "17FBEFB4-4070-5EC1-43D5-BFB36945101E";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
	setAttr ".cc" -type "nurbsCurve" 
		1 15 0 no 3
		16 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
		16
		0.99984154460718955 -1 -1
		-1.0001584553928105 -1 -1
		-1.0001584553928105 -1 1
		0.99984154460718955 -1 1
		0.99984154460718955 -1 -1
		0.99984154460718955 1 -1
		0.99984154460718955 1 1
		-1.0001584553928105 1 1
		-1.0001584553928105 1 -1
		0.99984154460718955 1 -1
		-1.0001584553928105 1 -1
		-1.0001584553928105 -1 -1
		-1.0001584553928105 -1 1
		-1.0001584553928105 1 1
		0.99984154460718955 1 1
		0.99984154460718955 -1 1
		;
createNode transform -n "lip_geo";
	rename -uid "9377ACB4-40E5-1C63-36F5-739D96384EA6";
	setAttr -l on ".tx";
	setAttr -l on ".ty";
	setAttr -l on ".tz";
	setAttr -l on ".rx";
	setAttr -l on ".ry";
	setAttr -l on ".rz";
	setAttr -l on ".sx";
	setAttr -l on ".sy";
	setAttr -l on ".sz";
createNode mesh -n "lip_geoShape" -p "lip_geo";
	rename -uid "5B250E25-41C6-1765-D2F9-599C23808B5C";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.5 1 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr ".vcs" 2;
createNode mesh -n "polySurfaceShape1" -p "lip_geo";
	rename -uid "29953CEA-4764-91A1-F78A-29A43470E560";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 5 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 2 "e[3]" "e[5]";
	setAttr ".gtag[1].gtagnm" -type "string" "front";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "e[0]" "e[4]";
	setAttr ".gtag[2].gtagnm" -type "string" "left";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 1 "e[1]";
	setAttr ".gtag[3].gtagnm" -type "string" "right";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "e[2]";
	setAttr ".gtag[4].gtagnm" -type "string" "rim";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "e[0:5]";
	setAttr ".pv" -type "double2" 0.5 0.5 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 62 ".uvst[0].uvsp[0:61]" -type "float2" 0 0 1 0 0 1 1 1 0.5
		 0 0.5 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1
		 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1
		 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 32 ".pt[0:31]" -type "float3"  1.7881393e-07 0 -2.0861626e-07 
		-1.7881393e-07 0 -2.0861626e-07 1.4230609e-06 0 -8.4936619e-07 -1.4230609e-06 0 -8.4936619e-07 
		0 0 -5.9604645e-08 0 0 1.7881393e-06 -3.8743019e-07 0 -2.8312206e-07 4.1127205e-06 
		0 -5.364418e-07 3.8743019e-07 0 -2.8312206e-07 -4.1127205e-06 0 -5.364418e-07 -1.7881393e-07 
		0 -2.2351742e-08 3.2633543e-06 0 3.9860606e-07 1.7881393e-07 0 -2.2351742e-08 -3.2633543e-06 
		0 3.9860606e-07 -5.9604645e-07 0 -9.3132257e-09 -4.3213367e-07 0 1.0291114e-07 5.9604645e-07 
		0 -9.3132257e-09 4.3213367e-07 0 1.0291114e-07 0 0 3.7252903e-08 -1.013279e-06 0 
		1.0617077e-06 0 0 3.7252903e-08 1.013279e-06 0 1.0617077e-06 4.1723251e-07 0 2.5331974e-07 
		1.758337e-06 0 1.3113022e-06 -4.1723251e-07 0 2.5331974e-07 -1.758337e-06 0 1.3113022e-06 
		-2.9802322e-08 0 -2.9802322e-08 7.4505806e-09 0 -1.6763806e-06 2.9802322e-08 0 -2.9802322e-08 
		-7.4505806e-09 0 -1.6763806e-06 0 0 -2.9802322e-08 0 0 -1.6763806e-06;
	setAttr -s 32 ".vt[0:31]"  -2.41091919 0 0.0061664581 2.41091919 0 0.0061664581
		 -2.41091919 0 -0.99383354 2.41091919 0 -0.99383354 0 0 0.5 0 0 -0.5 -4.55801964 0 -0.44472504
		 -4.55801964 0 -1.44472504 4.55801964 0 -0.44472504 4.55801964 0 -1.44472504 -7.054327965 0 -2.0080947876
		 -6.18414068 0 -2.50081635 7.054327965 0 -2.0080947876 6.18414068 0 -2.50081635 -7.11016989 0 -3.81802368
		 -6.2399826 0 -3.8180275 7.11016989 0 -3.81802368 6.2399826 0 -3.8180275 -7.052613735 0 -5.13457298
		 -6.24169731 0 -4.81891251 7.052613735 0 -5.13457298 6.24169731 0 -4.81891251 -4.62987614 0 -6.86960793
		 -4.22501564 0 -6.099336624 4.62987614 0 -6.86960793 4.22501564 0 -6.099336624 -2.10708189 0 -7.65933037
		 -2.085022449 0 -6.78942108 2.10708189 0 -7.65933037 2.085022449 0 -6.78942108 0 0 -7.65933037
		 0 0 -6.78942108;
	setAttr -s 48 ".ed[0:47]"  0 4 0 0 2 0 1 3 0 2 5 0 4 1 0 5 3 0 4 5 1
		 0 6 0 2 7 0 6 7 0 1 8 0 3 9 0 8 9 0 6 10 0 7 11 0 10 11 0 8 12 0 9 13 0 12 13 0 10 14 0
		 11 15 0 14 15 0 12 16 0 13 17 0 16 17 0 14 18 0 15 19 0 18 19 0 16 20 0 17 21 0 20 21 0
		 18 22 0 19 23 0 22 23 0 20 24 0 21 25 0 24 25 0 22 26 0 23 27 0 26 27 0 24 28 0 25 29 0
		 28 29 0 26 30 0 27 31 0 30 31 0 28 30 0 29 31 0;
	setAttr -s 16 -ch 64 ".fc[0:15]" -type "polyFaces" 
		f 4 0 6 -4 -2
		mu 0 4 0 4 5 2
		f 4 -7 4 2 -6
		mu 0 4 5 4 1 3
		f 4 1 8 -10 -8
		mu 0 4 6 7 8 9
		f 4 -3 10 12 -12
		mu 0 4 10 11 12 13
		f 4 9 14 -16 -14
		mu 0 4 14 15 16 17
		f 4 -13 16 18 -18
		mu 0 4 18 19 20 21
		f 4 15 20 -22 -20
		mu 0 4 22 23 24 25
		f 4 -19 22 24 -24
		mu 0 4 26 27 28 29
		f 4 21 26 -28 -26
		mu 0 4 30 31 32 33
		f 4 -25 28 30 -30
		mu 0 4 34 35 36 37
		f 4 27 32 -34 -32
		mu 0 4 38 39 40 41
		f 4 -31 34 36 -36
		mu 0 4 42 43 44 45
		f 4 33 38 -40 -38
		mu 0 4 46 47 48 49
		f 4 -37 40 42 -42
		mu 0 4 50 51 52 53
		f 4 39 44 -46 -44
		mu 0 4 54 55 56 57
		f 4 -43 46 45 -48
		mu 0 4 58 59 60 61;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode mesh -n "lip_geoShape2Orig" -p "lip_geo";
	rename -uid "E03F5E07-442B-11B3-FF75-299AE1CFA0B8";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 5 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 2 "e[2]" "e[4]";
	setAttr ".gtag[1].gtagnm" -type "string" "front";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "e[0]" "e[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "left";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 2 "e[1]" "e[48]";
	setAttr ".gtag[3].gtagnm" -type "string" "right";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 2 "e[46]" "e[62]";
	setAttr ".gtag[4].gtagnm" -type "string" "rim";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 4 "e[0:4]" "e[46]" "e[48]" "e[62]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 93 ".uvst[0].uvsp[0:92]" -type "float2" 0 0 1 0 0 1 1 1 0.5
		 0 0.5 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1
		 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1
		 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0.45577201 0
		 0 0.45577201 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201
		 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.54422796
		 1 0.45577201 1 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796
		 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 1
		 0.45577201 0.54422796 0 0.5 0.45577201;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 48 ".pt[0:47]" -type "float3"  0 20.017511 6.386292 0 20.017511 
		6.386292 0 21.972136 8.3409157 0 21.972136 8.3409157 0 19.030334 6.2524767 0 21.13928 
		8.3614225 0 21.066372 6.3609457 0 22.880089 8.1746626 0 21.066372 6.3609457 0 22.880089 
		8.1746626 0 26.447046 4.5290823 0 24.150066 8.6419144 0 26.447048 4.5290813 0 24.150066 
		8.6419144 0 28.501297 6.5833311 0 25.35252 9.6062288 0 28.501297 6.5833302 0 25.35252 
		9.6062288 0 29.995565 8.0775995 0 26.076939 10.52823 0 29.995565 8.0775986 0 26.076939 
		10.52823 0 28.644152 13.3675 0 26.671215 12.040205 0 28.644152 13.3675 0 26.671215 
		12.040205 0 28.714735 15.089572 0 26.73588 13.110717 0 28.714735 15.089572 0 26.73588 
		13.110717 0 28.389118 15.415188 0 26.410263 13.436333 0 20.908373 7.2771549 0 21.893013 
		7.1875868 0 25.400148 6.4035959 0 27.066172 7.9610829 0 28.209564 9.1945286 0 27.744942 
		12.762556 0 27.812828 14.187665 0 27.487211 14.513281 0 27.812828 14.187665 0 27.744942 
		12.762556 0 28.209564 9.1945276 0 27.066174 7.9610825 0 25.400148 6.4035954 0 21.893013 
		7.1875868 0 20.908373 7.2771549 0 19.991533 7.2136755;
	setAttr -s 48 ".vt[0:47]"  -2.73636556 -0.32864431 0.49021265 2.73636556 -0.32864431 0.49021265
		 -1.98293734 -0.32864431 -1.46441126 1.98293734 -0.32864431 -1.46441126 0 0.098036483 1.050708532
		 0 0.098036483 -1.058237314 -5.1733017 -0.86574781 -0.021544397 -3.74888587 -0.86574781 -1.83526111
		 5.1733017 -0.86574781 -0.021544397 3.74888587 -0.86574781 -1.83526111 -8.0065822601 -4.47201729 -1.79595053
		 -5.086343765 -1.26711071 -2.7038765 8.0065822601 -4.47201824 -1.79595053 5.086343765 -1.26711071 -2.7038765
		 -8.069963455 -4.47201729 -3.85019946 -5.13227892 -1.38618076 -3.78726077 8.069963455 -4.47201824 -3.85019946
		 5.13227892 -1.38618076 -3.78726077 -8.0046367645 -4.47201729 -5.34446812 -5.13369036 -1.28738856 -4.61046982
		 8.0046367645 -4.47201824 -5.34446812 5.13369036 -1.28738856 -4.61046982 -5.25485611 -1.15136027 -7.31371212
		 -3.4749999 -0.82853985 -5.66359615 5.25485611 -1.15136027 -7.31371212 3.4749999 -0.82853985 -5.66359615
		 -2.39151406 -0.32561573 -8.21003914 -1.71489501 -0.32561573 -6.23118401 2.39151406 -0.32561573 -8.21003914
		 1.71489501 -0.32561573 -6.23118401 0 0 -8.21003914 0 0 -6.23118401 -2.3929739 -0.32864428 -0.40065023
		 -4.52409267 -0.86574781 -0.84818572 -6.67561913 -3.011310577 -2.2097578 -6.73104858 -3.065579414 -3.82151365
		 -6.69613934 -3.020552635 -5.0099320412 -4.44364738 -1.0042277575 -6.56163502 -2.083129883 -0.3256157 -7.30813217
		 0 0 -7.30813217 2.083129883 -0.3256157 -7.30813217 4.44364738 -1.0042277575 -6.56163502
		 6.69613934 -3.020553112 -5.0099320412 6.73104858 -3.065579891 -3.82151365 6.67561913 -3.011311054 -2.2097578
		 4.52409267 -0.86574781 -0.84818572 2.3929739 -0.32864428 -0.40065023 0 0.098036483 0.089510024;
	setAttr -s 80 ".ed[0:79]"  0 4 0 0 32 0 2 5 0 4 1 0 5 3 0 0 6 0 2 7 0
		 1 8 0 3 9 0 6 10 0 7 11 0 8 12 0 9 13 0 10 14 0 11 15 0 12 16 0 13 17 0 14 18 0 15 19 0
		 16 20 0 17 21 0 18 22 0 19 23 0 20 24 0 21 25 0 22 26 0 23 27 0 24 28 0 25 29 0 26 30 0
		 27 31 0 28 30 0 29 31 0 6 33 0 10 34 0 14 35 0 18 36 0 22 37 0 26 38 0 30 39 0 28 40 0
		 24 41 0 20 42 0 16 43 0 12 44 0 8 45 0 1 46 0 4 47 1 32 2 0 33 7 0 34 11 0 35 15 0
		 36 19 0 37 23 0 38 27 0 39 31 0 40 29 0 41 25 0 42 21 0 43 17 0 44 13 0 45 9 0 46 3 0
		 47 5 1 32 33 1 33 34 1 34 35 1 35 36 1 36 37 1 37 38 1 38 39 1 39 40 1 40 41 1 41 42 1
		 42 43 1 43 44 1 44 45 1 45 46 1 46 47 1 47 32 1;
	setAttr -s 32 -ch 128 ".fc[0:31]" -type "polyFaces" 
		f 4 79 -2 0 47
		mu 0 4 92 63 0 4
		f 4 3 46 78 -48
		mu 0 4 4 1 90 92
		f 4 -6 1 64 -34
		mu 0 4 9 6 62 65
		f 4 7 45 77 -47
		mu 0 4 11 12 88 91
		f 4 -10 33 65 -35
		mu 0 4 17 14 64 67
		f 4 11 44 76 -46
		mu 0 4 19 20 86 89
		f 4 -14 34 66 -36
		mu 0 4 25 22 66 69
		f 4 15 43 75 -45
		mu 0 4 27 28 84 87
		f 4 -18 35 67 -37
		mu 0 4 33 30 68 71
		f 4 19 42 74 -44
		mu 0 4 35 36 82 85
		f 4 -22 36 68 -38
		mu 0 4 41 38 70 73
		f 4 23 41 73 -43
		mu 0 4 43 44 80 83
		f 4 -26 37 69 -39
		mu 0 4 49 46 72 75
		f 4 27 40 72 -42
		mu 0 4 51 52 78 81
		f 4 -30 38 70 -40
		mu 0 4 57 54 74 77
		f 4 31 39 71 -41
		mu 0 4 59 60 76 79
		f 4 -65 48 6 -50
		mu 0 4 65 62 7 8
		f 4 -66 49 10 -51
		mu 0 4 67 64 15 16
		f 4 -67 50 14 -52
		mu 0 4 69 66 23 24
		f 4 -68 51 18 -53
		mu 0 4 71 68 31 32
		f 4 -69 52 22 -54
		mu 0 4 73 70 39 40
		f 4 -70 53 26 -55
		mu 0 4 75 72 47 48
		f 4 -71 54 30 -56
		mu 0 4 77 74 55 56
		f 4 -72 55 -33 -57
		mu 0 4 79 76 61 58
		f 4 -73 56 -29 -58
		mu 0 4 81 78 53 50
		f 4 -74 57 -25 -59
		mu 0 4 83 80 45 42
		f 4 -75 58 -21 -60
		mu 0 4 85 82 37 34
		f 4 -76 59 -17 -61
		mu 0 4 87 84 29 26
		f 4 -77 60 -13 -62
		mu 0 4 89 86 21 18
		f 4 -78 61 -9 -63
		mu 0 4 91 88 13 10
		f 4 -79 62 -5 -64
		mu 0 4 92 90 3 5
		f 4 -49 -80 63 -3
		mu 0 4 2 63 92 5;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode mesh -n "lip_geoShape3Orig" -p "lip_geo";
	rename -uid "C7553FD5-4B39-0E9B-04C4-4BBD99850B66";
	setAttr -k off ".v";
	setAttr ".io" yes;
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 5 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "back";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 2 "e[2]" "e[4]";
	setAttr ".gtag[1].gtagnm" -type "string" "front";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 2 "e[0]" "e[3]";
	setAttr ".gtag[2].gtagnm" -type "string" "left";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 2 "e[1]" "e[48]";
	setAttr ".gtag[3].gtagnm" -type "string" "right";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 2 "e[46]" "e[62]";
	setAttr ".gtag[4].gtagnm" -type "string" "rim";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 4 "e[0:4]" "e[46]" "e[48]" "e[62]";
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 93 ".uvst[0].uvsp[0:92]" -type "float2" 0 0 1 0 0 1 1 1 0.5
		 0 0.5 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1
		 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1
		 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0.45577201 0
		 0 0.45577201 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201
		 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.45577201 0 0.45577201 1 0.54422796
		 1 0.45577201 1 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796
		 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 0.54422796 1 0.54422796 0 1
		 0.45577201 0.54422796 0 0.5 0.45577201;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 48 ".vt[0:47]"  -2.73636556 19.68886757 6.87650442 2.73636556 19.68886757 6.87650442
		 -1.98293734 21.64349174 6.87650442 1.98293734 21.64349174 6.87650442 0 19.12837029 7.30318546
		 0 21.64343643 7.30318546 -5.1733017 20.20062447 6.33940125 -3.74888587 22.014341354 6.33940125
		 5.1733017 20.20062447 6.33940125 3.74888587 22.014341354 6.33940125 -8.0065822601 21.97502899 2.73313189
		 -5.086343765 22.88295555 5.93803787 8.0065822601 21.97502899 2.73313093 5.086343765 22.88295555 5.93803787
		 -8.069963455 24.029279709 2.73313165 -5.13227892 23.96633911 5.81896782 8.069963455 24.029277802 2.73313069
		 5.13227892 23.96633911 5.81896782 -8.0046367645 25.52354813 2.73313141 -5.13369036 24.78955078 5.9177599
		 8.0046367645 25.52354813 2.73313046 5.13369036 24.78955078 5.9177599 -5.25485611 27.49279213 6.053788185
		 -3.4749999 25.84267426 6.37660885 5.25485611 27.49279213 6.053788185 3.4749999 25.84267426 6.37660885
		 -2.39151406 28.3891201 6.87953281 -1.71489501 26.41026497 6.87953281 2.39151406 28.3891201 6.87953281
		 1.71489501 26.41026497 6.87953281 0 28.38911819 7.2051487 0 26.41026306 7.2051487
		 -2.3929739 20.57972908 6.8765049 -4.52409267 21.027265549 6.33940125 -6.67561913 22.38883781 4.19383812
		 -6.73104858 24.00059127808 4.13956928 -6.69613934 25.18901062 4.18459654 -4.44364738 26.74071312 6.20092106
		 -2.083129883 27.48721313 6.87953281 0 27.48721123 7.2051487 2.083129883 27.48721313 6.87953281
		 4.44364738 26.74071312 6.20092106 6.69613934 25.18901062 4.18459558 6.73104858 24.00059318542 4.13956881
		 6.67561913 22.38883781 4.19383764 4.52409267 21.027265549 6.33940125 2.3929739 20.57972908 6.8765049
		 0 20.089569092 7.30318546;
	setAttr -s 80 ".ed[0:79]"  0 4 0 0 32 0 2 5 0 4 1 0 5 3 0 0 6 0 2 7 0
		 1 8 0 3 9 0 6 10 0 7 11 0 8 12 0 9 13 0 10 14 0 11 15 0 12 16 0 13 17 0 14 18 0 15 19 0
		 16 20 0 17 21 0 18 22 0 19 23 0 20 24 0 21 25 0 22 26 0 23 27 0 24 28 0 25 29 0 26 30 0
		 27 31 0 28 30 0 29 31 0 6 33 0 10 34 0 14 35 0 18 36 0 22 37 0 26 38 0 30 39 0 28 40 0
		 24 41 0 20 42 0 16 43 0 12 44 0 8 45 0 1 46 0 4 47 1 32 2 0 33 7 0 34 11 0 35 15 0
		 36 19 0 37 23 0 38 27 0 39 31 0 40 29 0 41 25 0 42 21 0 43 17 0 44 13 0 45 9 0 46 3 0
		 47 5 1 32 33 1 33 34 1 34 35 1 35 36 1 36 37 1 37 38 1 38 39 1 39 40 1 40 41 1 41 42 1
		 42 43 1 43 44 1 44 45 1 45 46 1 46 47 1 47 32 1;
	setAttr -s 32 -ch 128 ".fc[0:31]" -type "polyFaces" 
		f 4 79 -2 0 47
		mu 0 4 92 63 0 4
		f 4 3 46 78 -48
		mu 0 4 4 1 90 92
		f 4 -6 1 64 -34
		mu 0 4 9 6 62 65
		f 4 7 45 77 -47
		mu 0 4 11 12 88 91
		f 4 -10 33 65 -35
		mu 0 4 17 14 64 67
		f 4 11 44 76 -46
		mu 0 4 19 20 86 89
		f 4 -14 34 66 -36
		mu 0 4 25 22 66 69
		f 4 15 43 75 -45
		mu 0 4 27 28 84 87
		f 4 -18 35 67 -37
		mu 0 4 33 30 68 71
		f 4 19 42 74 -44
		mu 0 4 35 36 82 85
		f 4 -22 36 68 -38
		mu 0 4 41 38 70 73
		f 4 23 41 73 -43
		mu 0 4 43 44 80 83
		f 4 -26 37 69 -39
		mu 0 4 49 46 72 75
		f 4 27 40 72 -42
		mu 0 4 51 52 78 81
		f 4 -30 38 70 -40
		mu 0 4 57 54 74 77
		f 4 31 39 71 -41
		mu 0 4 59 60 76 79
		f 4 -65 48 6 -50
		mu 0 4 65 62 7 8
		f 4 -66 49 10 -51
		mu 0 4 67 64 15 16
		f 4 -67 50 14 -52
		mu 0 4 69 66 23 24
		f 4 -68 51 18 -53
		mu 0 4 71 68 31 32
		f 4 -69 52 22 -54
		mu 0 4 73 70 39 40
		f 4 -70 53 26 -55
		mu 0 4 75 72 47 48
		f 4 -71 54 30 -56
		mu 0 4 77 74 55 56
		f 4 -72 55 -33 -57
		mu 0 4 79 76 61 58
		f 4 -73 56 -29 -58
		mu 0 4 81 78 53 50
		f 4 -74 57 -25 -59
		mu 0 4 83 80 45 42
		f 4 -75 58 -21 -60
		mu 0 4 85 82 37 34
		f 4 -76 59 -17 -61
		mu 0 4 87 84 29 26
		f 4 -77 60 -13 -62
		mu 0 4 89 86 21 18
		f 4 -78 61 -9 -63
		mu 0 4 91 88 13 10
		f 4 -79 62 -5 -64
		mu 0 4 92 90 3 5
		f 4 -49 -80 63 -3
		mu 0 4 2 63 92 5;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
	setAttr ".vcs" 2;
createNode transform -n "octagon_z";
	rename -uid "8F8430F3-4514-E38C-A28F-049F2256F5EE";
createNode nurbsCurve -n "octagon_zShape" -p "octagon_z";
	rename -uid "D82B1931-4B4F-DF48-9B52-20A8AE3FE3D7";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 8 0 no 3
		9 0 1 2 3 4 5 6 7 8
		9
		0 1 4.4408920985006262e-16
		-0.70710678118654757 0.70710678118654757 3.1401849173675503e-16
		-1 6.123233995736766e-17 2.7192621468937821e-32
		-0.70710678118654757 -0.70710678118654746 -3.1401849173675498e-16
		-1.2246467991473532e-16 -1 -4.4408920985006262e-16
		0.70710678118654746 -0.70710678118654768 -3.1401849173675508e-16
		1 -1.8369701987210297e-16 -8.1577864406813458e-32
		0.70710678118654768 0.70710678118654735 3.1401849173675493e-16
		0 1 4.4408920985006262e-16
		;
createNode transform -n "mouth_settings_grp";
	rename -uid "88A7CE9D-4B43-18F3-CB7A-DD93A6F4519A";
createNode joint -n "lip_up_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "AFC6869D-420A-5B4F-773C-53A33E52C8E3";
	setAttr ".t" -type "double3" 0 27.684354142946443 7.1966298427834943 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_sdk_ctrl_dst" -p "lip_up_sdk_ctrl_offset";
	rename -uid "276538A5-4A74-0A95-9D12-37B01B31DD04";
	setAttr ".ds" 2;
createNode transform -n "lip_up_sdk_ctrl" -p "lip_up_sdk_ctrl_dst";
	rename -uid "937A245F-4476-A6AB-8397-52B10E08A9E6";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_up_01_l_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "89246BF5-46D3-67C1-4440-C2A94B9F11D3";
	setAttr ".t" -type "double3" 2.1571238348868174 27.404726979164824 6.9315978436432397 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_l_sdk_ctrl_dst" -p "lip_up_01_l_sdk_ctrl_offset";
	rename -uid "A88F981E-4B4A-6E2F-26C8-199390BBFB9B";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_l_sdk_ctrl" -p "lip_up_01_l_sdk_ctrl_dst";
	rename -uid "65785DD5-4EAA-B438-7993-0898F5A5C22E";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_up_02_l_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "714FDDCF-42E0-D432-D523-9BA79D8A9DDA";
	setAttr ".t" -type "double3" 4.4340878828229044 26.64573896318613 6.1234608132227617 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_l_sdk_ctrl_dst" -p "lip_up_02_l_sdk_ctrl_offset";
	rename -uid "2128CA6A-4E32-FB95-0D21-549FDAFAEB7F";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_l_sdk_ctrl" -p "lip_up_02_l_sdk_ctrl_dst";
	rename -uid "75C443ED-4BB2-30F5-33EE-2D82FD150E84";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_up_03_l_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "61687816-4AD9-2F1F-A821-B68BE50BC243";
	setAttr ".t" -type "double3" 6.6311584553928107 25.167709668911829 4.7956786801959179 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_l_sdk_ctrl_dst" -p "lip_up_03_l_sdk_ctrl_offset";
	rename -uid "7BC807FD-4E0A-B745-0B9E-0688A3857BB0";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_l_sdk_ctrl" -p "lip_up_03_l_sdk_ctrl_dst";
	rename -uid "C2408707-4368-DFA8-FCB5-F8B6FC57400F";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "709A56CB-4544-2D53-F088-C4BD299CCD53";
	setAttr ".t" -type "double3" 0 20.17436745852568 7.1966298427834978 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_sdk_ctrl_dst" -p "lip_bottom_sdk_ctrl_offset";
	rename -uid "F549B381-4E9D-049F-66EE-28B49C99AC3C";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_sdk_ctrl" -p "lip_bottom_sdk_ctrl_dst";
	rename -uid "07E74568-47BA-F57B-8ACF-3488372BF87C";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_01_l_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "943F59B0-4167-1105-03F9-A5807A0E4834";
	setAttr ".t" -type "double3" 2.2769640479360862 20.613781573039653 6.9315978436432442 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_l_sdk_ctrl_dst" -p "lip_bottom_01_l_sdk_ctrl_offset";
	rename -uid "9653565F-41B0-BB0F-A242-8EA0F3331407";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_l_sdk_ctrl" -p "lip_bottom_01_l_sdk_ctrl_dst";
	rename -uid "00CD32F9-4C5A-40D2-B6BE-CB987FF8A0D1";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_02_l_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "12394F47-4CFD-1C87-30B1-80BA801CE295";
	setAttr ".t" -type "double3" 4.5938748335552617 21.093142425236728 6.1234608132227635 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_l_sdk_ctrl_dst" -p "lip_bottom_02_l_sdk_ctrl_offset";
	rename -uid "5876FC47-448F-4C0A-B3A5-65AF33694A6E";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_l_sdk_ctrl" -p "lip_bottom_02_l_sdk_ctrl_dst";
	rename -uid "FD91D78C-4D26-678D-5F3E-CCA537283127";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_03_l_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "6E736DE5-416A-5AC5-8FF3-55BF161A34F5";
	setAttr ".t" -type "double3" 6.6311584553928107 22.371438031095582 4.7956786801959179 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_l_sdk_ctrl_dst" -p "lip_bottom_03_l_sdk_ctrl_offset";
	rename -uid "C94A904B-4431-C732-27DE-B79F1A455E49";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_l_sdk_ctrl" -p "lip_bottom_03_l_sdk_ctrl_dst";
	rename -uid "6DB7130D-4127-3B3B-2F1B-AE941C87E044";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_up_01_r_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "AD94FDE5-469E-0F98-2554-C0943578E67E";
	setAttr ".t" -type "double3" -2.1571199999999995 27.404726885955764 6.9315978436432388 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_01_r_sdk_ctrl_dst" -p "lip_up_01_r_sdk_ctrl_offset";
	rename -uid "E4E808ED-41E7-4D1E-1AAE-BE9A3D0EF0F6";
	setAttr ".ds" 2;
createNode transform -n "lip_up_01_r_sdk_ctrl" -p "lip_up_01_r_sdk_ctrl_dst";
	rename -uid "11B68923-491A-4BBF-A1D1-01B35B6710B4";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_up_02_r_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "B0ED9616-462A-A920-B66B-259020D9B5A7";
	setAttr ".t" -type "double3" -4.43409 26.645736885955767 6.1234608132227617 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_02_r_sdk_ctrl_dst" -p "lip_up_02_r_sdk_ctrl_offset";
	rename -uid "6F78F24A-42EB-456A-9338-D99CCDC75894";
	setAttr ".ds" 2;
createNode transform -n "lip_up_02_r_sdk_ctrl" -p "lip_up_02_r_sdk_ctrl_dst";
	rename -uid "4536AE52-4A5A-FFF8-A87A-80B6805DEF8F";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_up_03_r_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "509187CE-4166-6DB9-487D-CF9B441FD08C";
	setAttr ".t" -type "double3" -6.63116 25.16770688595577 4.7956786801959161 ;
	setAttr ".ds" 2;
createNode joint -n "lip_up_03_r_sdk_ctrl_dst" -p "lip_up_03_r_sdk_ctrl_offset";
	rename -uid "213191A0-4355-F899-5FB7-68942CA7997D";
	setAttr ".ds" 2;
createNode transform -n "lip_up_03_r_sdk_ctrl" -p "lip_up_03_r_sdk_ctrl_dst";
	rename -uid "287D477F-4FAB-E776-92B8-AB9C73E49D77";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_01_r_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "834EF0CB-4B16-C3EA-6B9B-039658E64745";
	setAttr ".t" -type "double3" -2.277000000000001 20.613781573039656 6.9315978436432424 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_01_r_sdk_ctrl_dst" -p "lip_bottom_01_r_sdk_ctrl_offset";
	rename -uid "48DC5F12-4D41-5479-7AA5-F591CBC77098";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_01_r_sdk_ctrl" -p "lip_bottom_01_r_sdk_ctrl_dst";
	rename -uid "CC8F770D-4F74-9EE7-8EFF-9BBCEF346883";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_02_r_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "FA00D2CF-4064-1868-02AC-268BC8D26EB2";
	setAttr ".t" -type "double3" -4.594 21.093142425236728 6.1234608132227635 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_02_r_sdk_ctrl_dst" -p "lip_bottom_02_r_sdk_ctrl_offset";
	rename -uid "7EE2C4DB-4A6C-1A1D-38AF-699C5464753F";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_02_r_sdk_ctrl" -p "lip_bottom_02_r_sdk_ctrl_dst";
	rename -uid "6E890C6A-43C6-3AD3-0FA9-0584D2EAB099";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "lip_bottom_03_r_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "D38A0E08-42CD-ADFE-807C-1993C979D88D";
	setAttr ".t" -type "double3" -6.6309999999999993 22.371438031095582 4.7956786801959179 ;
	setAttr ".ds" 2;
createNode joint -n "lip_bottom_03_r_sdk_ctrl_dst" -p "lip_bottom_03_r_sdk_ctrl_offset";
	rename -uid "BD90EF24-4975-38D1-B3BA-459C27207D39";
	setAttr ".ds" 2;
createNode transform -n "lip_bottom_03_r_sdk_ctrl" -p "lip_bottom_03_r_sdk_ctrl_dst";
	rename -uid "83A4B8ED-4970-A3E9-49DB-52B5A9DC742D";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
createNode joint -n "jaw_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "E0B23D0C-45AE-0E82-A1CE-D78F1995D49F";
	setAttr ".t" -type "double3" 0 21.338128624816161 0.32196966617824962 ;
	setAttr ".jo" -type "double3" 90 -61.771223818630467 -90 ;
	setAttr ".ds" 2;
createNode joint -n "jaw_sdk_ctrl_dst" -p "jaw_sdk_ctrl_offset";
	rename -uid "3DF7C9E2-4859-ED3E-6BCE-5F82B3308620";
	setAttr ".t" -type "double3" 0 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "jaw_sdk_ctrl" -p "jaw_sdk_ctrl_dst";
	rename -uid "01BFBC3D-4248-1D08-0DD4-B58C2C7701FD";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 -3.5527136788005009e-15 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 -3.5527136788005009e-15 0 ;
createNode joint -n "jaw_tip_sdk_ctrl_offset" -p "mouth_settings_grp";
	rename -uid "3293D9B7-411C-58E9-899B-B6A4B1CBF0A4";
	setAttr ".t" -type "double3" 0 18.068586344394692 6.4122935218653101 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" 90 -61.771223818630467 -90 ;
	setAttr ".ds" 2;
createNode joint -n "jaw_tip_sdk_ctrl_dst" -p "jaw_tip_sdk_ctrl_offset";
	rename -uid "D8FA382B-4F0F-8BD5-62B2-798222F9A303";
	setAttr ".t" -type "double3" -2.2204460492503131e-15 0 0 ;
	setAttr ".ds" 2;
createNode transform -n "jaw_tip_sdk_ctrl" -p "jaw_tip_sdk_ctrl_dst";
	rename -uid "0408C64F-4A2E-24DD-0032-A5A347F981C8";
	addAttr -s false -ci true -h true -sn "mueControlTag" -ln "mueControlTag" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 0 ;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "4E73336D-43A8-AC7D-E69A-72872879D5B1";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "8EDA371F-4BC0-50A7-43E0-BF84B098A673";
	setAttr ".bsdt[0].bscd" -type "Int32Array" 0 ;
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "6748D172-47E1-888B-406D-A29483355A36";
createNode displayLayerManager -n "layerManager";
	rename -uid "2E2BFF5F-43AF-FEF9-DA41-74BEE5E1BC03";
createNode displayLayer -n "defaultLayer";
	rename -uid "227AB1C1-4658-2C08-DBDF-56A28036245B";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "AC13E36B-4C95-7BD9-51A6-1BB20BD546D8";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "1AEA4170-423E-E9DD-D4E5-DB805F60AF93";
	setAttr ".g" yes;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "2D4F408D-4993-2FB0-FFD2-70BB281BF965";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 508\n            -height 340\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n"
		+ "            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n"
		+ "            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 508\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n"
		+ "        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 1\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n"
		+ "            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n"
		+ "            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n"
		+ "            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 508\n            -height 339\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 1\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n"
		+ "            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 1\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n"
		+ "            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n"
		+ "            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1023\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
		+ "            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n"
		+ "            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n"
		+ "            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n"
		+ "                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n"
		+ "                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -keyMinScale 1\n"
		+ "                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -constrainDrag 0\n                -valueLinesToggle 0\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n"
		+ "                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 1\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n"
		+ "                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n"
		+ "                -showSummary 1\n                -showScene 0\n                -hierarchyBelow 0\n                -showTicks 1\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n"
		+ "                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Camera Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Camera Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 1 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n"
		+ "                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n"
		+ "\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n"
		+ "                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n"
		+ "                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n"
		+ "                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n"
		+ "                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n"
		+ "                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n"
		+ "\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 1\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1023\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 1\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 1\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1023\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "21B8FF1A-4BC5-C8A4-B996-07A0784AB921";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode multMatrix -n "root_ctrl_matrixSum";
	rename -uid "374C6B36-4BE6-5565-F770-C7A03BC79416";
	setAttr -s 3 ".i";
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "24E030A9-4E88-18A3-EE22-109B7057ACE8";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "64ED49C8-4556-93EA-E331-7B8069E3FCAA";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "164F1143-47DC-63BC-1083-2C9CD7E1FDE9";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "891A5CCF-4079-7971-29B5-92A0BFAC94C5";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode decomposeMatrix -n "decomposeMatrix1_TEST";
	rename -uid "E7D642DD-4407-F195-31AA-3E8D19782551";
createNode multMatrix -n "lip_lw_ctrl_result_mm";
	rename -uid "C5439465-4983-3B6B-6BD2-4BA0E936586E";
createNode math_LerpMatrix -n "lip_lw_ctrl_lerpMatJaw_lm";
	rename -uid "6F6EE874-4014-D1E3-C737-BDA2FFBFBD46";
	setAttr ".input2" -type "matrix" 0 0 -9.9999999999999998e-13 0 -0.47299333031369994 0.88106600744708974 0 0
		 0.88106600744708974 0.47299333031369994 0 0 6.6074806640905734 2.2263180073019662 0 1;
createNode floatCondition -n "floatCondition8";
	rename -uid "E3F28B47-4A87-5F47-861A-7A9A7049CD2F";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_lw_ctrl_constrainR_mm2";
	rename -uid "D94D72D3-437F-9A33-8FAC-228826FE413B";
	setAttr -s 2 ".i";
	setAttr ".i[3]" -type "matrix" 1.3325775686612509 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr ".i[5]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 23.703690081043622 10.420095438416912 1;
createNode multMatrix -n "multMatrix2";
	rename -uid "CFB29B07-4FF6-B419-0BB5-58AB67A22D57";
createNode composeMatrix -n "composeMatrix2";
	rename -uid "F23079C1-4FAD-6DA7-8E77-34A04A53EF1E";
createNode dagPose -n "bindPose1";
	rename -uid "AD1F7849-4A49-53D4-653B-76B5FCE43FDB";
	setAttr -s 16 ".wm";
	setAttr -s 16 ".xm";
	setAttr ".xm[0]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
		 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[1]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 27.684354142946443 7.1966298427834943 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[2]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.1571238348868174 27.404726979164824
		 6.9315978436432406 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[3]" -type "matrix" "xform" 1 1 1 0 0 0 0 4.4340878828229044 26.64573896318613
		 6.1234608132227617 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[4]" -type "matrix" "xform" 1 1 1 0 0 0 0 6.6311584553928107 25.167709668911829
		 4.7956786801959197 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[5]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 20.17436745852568 7.1966298427834978 0
		 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[6]" -type "matrix" "xform" 1 1 1 0 0 0 0 2.2769640479360862 20.613781573039653
		 6.9315978436432442 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[7]" -type "matrix" "xform" 1 1 1 0 0 0 0 4.5938748335552617 21.093142425236728
		 6.1234608132227635 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[8]" -type "matrix" "xform" 1 1 1 0 0 0 0 6.6311584553928107 22.371438031095582
		 4.795678680195917 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[9]" -type "matrix" "xform" 1 1 1 0 0 0 0 -2.1571199999999995 27.404726885955764
		 6.9315978436432388 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[10]" -type "matrix" "xform" 1 1 1 0 0 0 0 -4.4340900000000003 26.645736885955767
		 6.1234608132227617 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[11]" -type "matrix" "xform" 1 1 1 0 0 0 0 -6.6311600000000004 25.16770688595577
		 4.7956786801959161 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[12]" -type "matrix" "xform" 1 1 1 0 0 0 0 -2.277000000000001 20.613781573039656
		 6.9315978436432424 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[13]" -type "matrix" "xform" 1 1 1 0 0 0 0 -4.5940000000000003 21.093142425236728
		 6.1234608132227635 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[14]" -type "matrix" "xform" 1 1 1 0 0 0 0 -6.6309999999999993 22.371438031095582
		 4.795678680195917 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1 1 1 1 yes;
	setAttr ".xm[15]" -type "matrix" "xform" 1 1 1 0 0 0 0 0 21.338128624816161
		 0.32196966617824962 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.1724340399637716 -0.68575979895424943 -0.1724340399637716 0.68575979895424943 1
		 1 1 yes;
	setAttr -s 16 ".m";
	setAttr -s 16 ".p";
	setAttr ".bp" yes;
createNode skinCluster -n "skinCluster2";
	rename -uid "C222E345-4973-E3FA-513C-438E66023239";
	setAttr -s 48 ".wl";
	setAttr ".wl[0:47].w"
		1 11 1
		1 5 1
		1 11 1
		1 5 1
		1 4 1
		2 4 0.96145051717758179 11 0.038549482822418213
		1 12 1
		1 12 1
		1 6 1
		1 6 1
		1 13 1
		1 13 1
		1 7 1
		1 7 1
		2 10 0.50165915489196777 13 0.49834084510803223
		2 10 0.50157016515731812 13 0.49842983484268188
		2 3 0.50165915489196777 7 0.49834084510803223
		2 3 0.50157016515731812 7 0.49842983484268188
		1 10 1
		1 10 1
		1 3 1
		1 3 1
		1 9 1
		1 9 1
		1 2 1
		1 2 1
		1 8 1
		1 8 1
		1 1 1
		1 1 1
		1 0 1
		1 0 1
		1 11 1
		1 12 1
		1 13 1
		2 10 0.50188365578651428 13 0.49811634421348572
		1 10 1
		1 9 1
		1 8 1
		1 0 1
		1 1 1
		1 2 1
		1 3 1
		2 3 0.50188365578651428 7 0.49811634421348572
		1 7 1
		1 6 1
		1 5 1
		1 4 1;
	setAttr -s 15 ".pm";
	setAttr ".pm[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 -27.684354142946443 -7.1966298427834943 1;
	setAttr ".pm[1]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.1571238348868174 -27.404726979164824 -6.9315978436432406 1;
	setAttr ".pm[2]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4340878828229044 -26.64573896318613 -6.1234608132227617 1;
	setAttr ".pm[3]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311584553928107 -25.167709668911829 -4.7956786801959197 1;
	setAttr ".pm[4]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 -20.17436745852568 -7.1966298427834978 1;
	setAttr ".pm[5]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.2769640479360862 -20.613781573039653 -6.9315978436432442 1;
	setAttr ".pm[6]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.5938748335552617 -21.093142425236728 -6.1234608132227635 1;
	setAttr ".pm[7]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311584553928107 -22.371438031095582 -4.795678680195917 1;
	setAttr ".pm[8]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.1571199999999995 -27.404726885955764 -6.9315978436432388 1;
	setAttr ".pm[9]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.4340900000000003 -26.645736885955767 -6.1234608132227617 1;
	setAttr ".pm[10]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311600000000004 -25.16770688595577 -4.7956786801959161 1;
	setAttr ".pm[11]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.277000000000001 -20.613781573039656 -6.9315978436432424 1;
	setAttr ".pm[12]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.5940000000000003 -21.093142425236728 -6.1234608132227635 1;
	setAttr ".pm[13]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6309999999999993 -22.371438031095582 -4.795678680195917 1;
	setAttr ".pm[14]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 9.8091159926151441 -18.952589298524874 0 1;
	setAttr ".gm" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1;
	setAttr -s 15 ".ma";
	setAttr -s 15 ".dpf[0:14]"  10 10 10 10 10 10 10 10 10 10 10 10 10 
		10 10;
	setAttr -s 15 ".lw";
	setAttr -s 15 ".lw";
	setAttr ".mmi" yes;
	setAttr ".mi" 4;
	setAttr ".ucm" yes;
	setAttr ".wd" 1;
	setAttr -s 15 ".ifcl";
	setAttr -s 15 ".ifcl";
createNode multMatrix -n "mouth_master_ctrl_matrixSum";
	rename -uid "6F677438-4B84-A103-1C8F-7D80201BF7FF";
	setAttr -s 3 ".i";
createNode composeMatrix -n "mouth_master_ctrl_composeScaleMatrix_cm";
	rename -uid "1B452663-42DE-8D51-8FA5-01BE0F18AE0E";
createNode inverseMatrix -n "mouth_master_ctrl_inverseScaleMatrix_im";
	rename -uid "1C846954-44EF-8E2F-8D72-2F83529B57E5";
createNode multMatrix -n "jaw_ctrl_matrixSum";
	rename -uid "885EA9E5-48CA-28DA-9D92-A19DB16299C6";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_l_main_ctrl_matrixSum";
	rename -uid "D69F4D85-4FD0-6E02-9279-87A1785200CE";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_r_main_ctrl_matrixSum";
	rename -uid "4F983AEF-4AE3-1B86-63BA-C89512AE3382";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_main_ctrl_matrixSum";
	rename -uid "92640B7A-439F-2BBC-9CA8-8091A2A6F2CD";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_main_ctrl_matrixSum";
	rename -uid "F344BEE0-42F3-4767-4F71-27BC20315BEE";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_ctrl_matrixSum";
	rename -uid "341B4961-40C7-176D-B45A-209FED946A1C";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_ctrl_matrixSum";
	rename -uid "BF00DBD8-49A6-3182-2CCF-309721E4DD68";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_l_ctrl_matrixSum";
	rename -uid "59B56CAB-4CC5-05F9-B2B0-A488E71C6D14";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_l_ctrl_matrixSum";
	rename -uid "2420FDE5-4124-B5B3-D0C2-8A9A82794F3B";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_l_ctrl_matrixSum";
	rename -uid "E2853A73-481E-4BD9-0C44-3D9F531D76BA";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_l_ctrl_matrixSum";
	rename -uid "ADF86738-4792-653B-8484-56A9019EB759";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_l_ctrl_matrixSum";
	rename -uid "AD090B5E-4981-E4B9-AB86-E19001F81AD0";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_l_ctrl_matrixSum";
	rename -uid "95C6EF23-4621-5072-AC6A-D689CA91C4A4";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_r_ctrl_matrixSum";
	rename -uid "2ACD1DF7-4132-E775-F2B9-ACBC934DC09F";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_r_ctrl_matrixSum";
	rename -uid "D376AE0A-4366-40AE-35EF-A2BA685F6599";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_r_ctrl_matrixSum";
	rename -uid "1733B60F-4C15-1037-E530-668629639C44";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_r_ctrl_matrixSum";
	rename -uid "E1D730A2-41B1-CC4A-FA68-D4A5411AF982";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_r_ctrl_matrixSum";
	rename -uid "18BF27A6-40F1-C4EE-DAB9-3D85D0DF58F9";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_r_ctrl_matrixSum";
	rename -uid "34E6E11A-4E36-EBD3-84AE-C1B1CD777913";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_sdk_ctrl_matrixSum";
	rename -uid "C842D1BC-433C-0202-F440-808CD117CE76";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_l_sdk_ctrl_matrixSum";
	rename -uid "6FA130FF-4CBC-0B7F-E165-719EE4B6B435";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_l_sdk_ctrl_matrixSum";
	rename -uid "D1A9013D-4D22-6DA1-4BC4-DBB2A3286CAB";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_l_sdk_ctrl_matrixSum";
	rename -uid "5984CB8F-41AB-7EEB-C064-439BF6B91BB9";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_sdk_ctrl_matrixSum";
	rename -uid "F5A49DC9-4834-DE3D-9756-BFB043243665";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_l_sdk_ctrl_matrixSum";
	rename -uid "BC352277-4FCD-26B8-1845-8E8419FCA626";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_l_sdk_ctrl_matrixSum";
	rename -uid "1CD26A07-4ABF-BE16-02DF-27A89DEB4D1B";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_l_sdk_ctrl_matrixSum";
	rename -uid "6267B7FF-4475-0736-AEA3-A88BF2F33278";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_01_r_sdk_ctrl_matrixSum";
	rename -uid "845A8695-4D2F-9212-1E47-F6B48EF6E4B5";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_02_r_sdk_ctrl_matrixSum";
	rename -uid "2C4CB1E6-43B1-ACC5-D1D0-16A88487FB8B";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_03_r_sdk_ctrl_matrixSum";
	rename -uid "C99F5E4F-4A9D-16A0-4997-1380454885DF";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_01_r_sdk_ctrl_matrixSum";
	rename -uid "CF115C8D-443C-BF84-3EE9-BAB7D6FE4BF0";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_02_r_sdk_ctrl_matrixSum";
	rename -uid "7088C395-41EE-E07F-D3C2-FC969EBF5617";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_bottom_03_r_sdk_ctrl_matrixSum";
	rename -uid "52DDA6DC-48E9-6C66-06EE-398E53838985";
	setAttr -s 3 ".i";
createNode multMatrix -n "jaw_sdk_ctrl_matrixSum";
	rename -uid "C0F6A444-4222-1F9D-F545-31B460ADBD0B";
	setAttr -s 3 ".i";
createNode multMatrix -n "jaw_tip_sdk_ctrl_matrixSum";
	rename -uid "D4672AB0-4782-1503-80BE-04A4880BDA0A";
	setAttr -s 3 ".i";
createNode multMatrix -n "lip_up_ctrl_jaw_mm";
	rename -uid "16A90706-41A7-9362-2F39-3D82AB4F3AA2";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.0553070516148626 8.8431119913253653 0 1;
createNode math_LerpMatrix -n "lip_up_ctrl_lerpMatJaw_lm";
	rename -uid "62D9DC92-48D5-6F7B-829A-5D8368DC0B18";
createNode floatCondition -n "floatCondition9";
	rename -uid "D26F3B1C-4706-86DF-7DD7-1DB7EF2CD701";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_ctrl_result_mm";
	rename -uid "E4EE845C-4271-C4BD-E3FE-9D806A8996D2";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_result_dm";
	rename -uid "AB4A793E-41A1-2EED-7B15-C79BE15694E2";
createNode multMatrix -n "lip_up_ctrl_jaw_R_mm";
	rename -uid "BB5E1693-43C7-B930-B713-7CB601E22C7E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.0553070516148626 8.8431119913253653 0 1;
createNode pickMatrix -n "lip_up_ctrl_jaw_R_mm1";
	rename -uid "C6AF388C-4BD7-61C1-1268-8F85AB534239";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_ctrl_lerpMatJaw_R_lm";
	rename -uid "5CF9EACB-4972-8424-482A-A0BACABE49CC";
createNode floatCondition -n "floatCondition10";
	rename -uid "248CEFCE-4862-2125-66D1-40833DAB4543";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_ctrl_result_R_mm";
	rename -uid "50D148EE-4BD9-A18B-65F8-7E99193393F6";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_result_R_dm";
	rename -uid "1081EB20-4815-CB4E-240C-AC82E9172050";
createNode multMatrix -n "lip_bottom_ctrl_jaw_mm";
	rename -uid "534FFF3B-4E4B-0863-54EF-439AD1A26C56";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.6074806640905832 2.2263180073019591 0 1;
createNode math_LerpMatrix -n "lip_bottom_ctrl_lerpMatJaw_lm";
	rename -uid "FF5FB5E8-41E7-25A6-4D7B-83956F10A528";
createNode floatCondition -n "floatCondition11";
	rename -uid "8E523432-48BD-4D6B-971A-DA9A8AD4C558";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_ctrl_result_mm";
	rename -uid "656801ED-4BA5-852B-F80E-46A180E1584C";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_result_dm";
	rename -uid "325390E9-4CD3-4418-C09E-26A45BEB8209";
createNode multMatrix -n "lip_bottom_ctrl_jaw_R_mm";
	rename -uid "279CA3D0-4DB2-635C-E1B8-A780C06DCD1D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.607480664090585 2.2263180073019591 0 1;
createNode pickMatrix -n "lip_bottom_ctrl_jaw_R_mm1";
	rename -uid "6348D3B2-4F90-2BD3-2AE3-018623896E63";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_ctrl_lerpMatJaw_R_lm";
	rename -uid "635839A9-45F1-CC5A-24B4-56B17224921D";
createNode floatCondition -n "floatCondition12";
	rename -uid "E84BE2FA-455E-3969-705F-79A21794BCC3";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_ctrl_result_R_mm";
	rename -uid "2CC0E6DD-4410-1669-615C-F091162613EC";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_result_R_dm";
	rename -uid "6B098D52-421A-15C3-4D29-1E81A1B9B244";
createNode multMatrix -n "lip_up_01_l_ctrl_mainTop_mm";
	rename -uid "92F23FE0-4DCB-4B81-E539-E799C0DB1D87";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.1571238348868174 -0.279627163781619 -0.26503199914025455 1;
createNode multMatrix -n "lip_up_01_l_ctrl_mainCorner_mm";
	rename -uid "BCBBA17F-4DEB-05FD-5BE0-5AB0F0E77E1E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.8956768947367806 3.6351531291611181 2.1359191634473218 1;
createNode math_LerpMatrix -n "lip_up_01_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "52168D55-4A77-E8D1-59CE-FFAF58E2B52E";
createNode multMatrix -n "lip_up_01_l_ctrl_jaw_mm";
	rename -uid "CF5B47FA-407D-69C9-FF36-4388867A1133";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581497298799 8.4713836346454983 -2.1571238348868174 1;
createNode math_LerpMatrix -n "lip_up_01_l_ctrl_lerpMatJaw_lm";
	rename -uid "CC43D0D7-48A5-4C0A-7B50-5B9C42F1E75D";
createNode floatCondition -n "floatCondition13";
	rename -uid "B99E5F7E-4AE1-F4EB-FBC2-F881D4BC5C83";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_l_ctrl_result_mm";
	rename -uid "17CFADAF-4EC8-1A1D-4A76-76B378D253E2";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_result_dm";
	rename -uid "A3B25D93-4AA1-38A0-35A4-0DA93AF0BFC1";
createNode multMatrix -n "lip_up_01_l_ctrl_jaw_R_mm";
	rename -uid "97E3720E-40E2-DFB9-31AC-C9B2CBB92975";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581497298808 8.4713836346454983 -2.1571238348868169 1;
createNode pickMatrix -n "lip_up_01_l_ctrl_jaw_R_mm1";
	rename -uid "0882CAA6-4D2E-C035-B7AB-79B43A1DD7C4";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_01_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "87A311B8-4F97-56ED-60BD-2B819F265E86";
createNode floatCondition -n "floatCondition14";
	rename -uid "B73EB4B6-4637-E977-1AA3-F0B98871329F";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_l_ctrl_result_R_mm";
	rename -uid "8F71D65E-4BC6-8476-4818-9887AE11654A";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_result_R_dm";
	rename -uid "6EA76763-4296-674F-4502-DBBBC19B022E";
createNode multMatrix -n "lip_up_02_l_ctrl_mainTop_mm";
	rename -uid "6DB2F827-4E07-07A3-9FB4-06887726ACB4";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.4340878828229044 -1.0386151797603134 -1.0731690295607326 1;
createNode multMatrix -n "lip_up_02_l_ctrl_mainCorner_mm";
	rename -uid "8DCBFCDB-40C9-F61F-A50C-0AB199449ACB";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.6187128468006939 2.8761651131824237 1.3277821330268438 1;
createNode math_LerpMatrix -n "lip_up_02_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "C955CEA2-4AE3-E072-ED1F-3BA8A6BF72FF";
createNode multMatrix -n "lip_up_02_l_ctrl_jaw_mm";
	rename -uid "9F0033FA-46D9-CB94-F500-C99D8C205FB6";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010323522131111 7.4204216683385518 -4.4340878828229044 1;
createNode math_LerpMatrix -n "lip_up_02_l_ctrl_lerpMatJaw_lm";
	rename -uid "BAD57CA2-4191-423D-BABD-E39C17BB1FF9";
createNode floatCondition -n "floatCondition15";
	rename -uid "87CAB9EC-4FE4-4DE5-92C6-36BD7CFD4DE3";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_l_ctrl_result_mm";
	rename -uid "5874F795-4F56-B1DB-11E2-2B9E184A1192";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_result_dm";
	rename -uid "B947AD21-4C3B-54F3-A929-D695AD85AF9F";
createNode multMatrix -n "lip_up_02_l_ctrl_jaw_R_mm";
	rename -uid "D604BB03-4564-BB5A-04E4-6AB048F6BC55";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010323522131111 7.4204216683385518 -4.4340878828229044 1;
createNode pickMatrix -n "lip_up_02_l_ctrl_jaw_R_mm1";
	rename -uid "E80B4221-4C6D-0A08-EF68-5D828F5935B9";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_02_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "C168F105-4B2C-5463-3A38-0F9C498F674F";
createNode floatCondition -n "floatCondition16";
	rename -uid "0B2BE2AA-43F4-7770-CC0D-78BB1C682289";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_l_ctrl_result_R_mm";
	rename -uid "14C4F0F0-4E9E-48DA-4454-53A02E8BCB97";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_result_R_dm";
	rename -uid "4B9C6FAC-445E-0C65-6CB4-0790897BC4EF";
createNode multMatrix -n "lip_up_03_l_ctrl_mainTop_mm";
	rename -uid "2CAF4797-4104-74C4-59D4-FA828D5DF069";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 -2.5166444740346137 -2.4009511625875763 1;
createNode multMatrix -n "lip_up_03_l_ctrl_mainCorner_mm";
	rename -uid "AFF47273-41F2-3FF1-A8C3-4BAFA8AF237B";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.4216422742307877 1.3981358189081234 0 1;
createNode math_LerpMatrix -n "lip_up_03_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "E5E8C09D-40B5-67D2-7011-54BA9CAD9AD9";
createNode multMatrix -n "lip_up_03_l_ctrl_jaw_mm";
	rename -uid "8177664D-4713-B5FE-E85C-B984AE4713F0";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302666477075789 5.490148206111062 -6.6311584553928107 1;
createNode math_LerpMatrix -n "lip_up_03_l_ctrl_lerpMatJaw_lm";
	rename -uid "C4F0DA1C-4E60-DD86-D0F7-0D82F9A6B654";
createNode floatCondition -n "floatCondition17";
	rename -uid "88C2D22D-4D84-B91F-3276-B8B329306661";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_l_ctrl_result_mm";
	rename -uid "11FE8D4F-4CD7-142B-101B-69AEAAE85EF3";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_result_dm";
	rename -uid "3F70BF69-4D66-6D57-3780-0B8537EFB034";
createNode multMatrix -n "lip_up_03_l_ctrl_jaw_R_mm";
	rename -uid "E11DFF8C-4AFE-7A09-8D92-B48C28D12C8D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302666477075798 5.490148206111062 -6.6311584553928098 1;
createNode pickMatrix -n "lip_up_03_l_ctrl_jaw_R_mm1";
	rename -uid "6F24DDF7-43E6-67EA-D2BE-0CA21BF6AD12";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_03_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "86D0C6FA-4EB9-B31A-070B-7481C8359D00";
createNode floatCondition -n "floatCondition18";
	rename -uid "F630AFDF-4735-037F-0124-E98E7F8E8920";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_l_ctrl_result_R_mm";
	rename -uid "0F59BD10-4CE1-C841-3146-879713447E06";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_result_R_dm";
	rename -uid "79E945CA-41E4-0185-ECEA-B8824FEA158E";
createNode multMatrix -n "lip_bottom_01_l_ctrl_mainTop_mm";
	rename -uid "BDF52A02-425F-FCDA-DC4C-D7A032F85BF1";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.2769640479360862 0.43941411451397272 -0.26503199914025366 1;
createNode multMatrix -n "lip_bottom_01_l_ctrl_mainCorner_mm";
	rename -uid "F14D19C4-4C57-B50E-F092-B69FA5902177";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.7758366816875117 -3.1557922769640534 2.1359191634473262 1;
createNode math_LerpMatrix -n "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "3D2589FD-479B-3AC5-B71C-A4A2450C8275";
createNode multMatrix -n "lip_bottom_01_l_ctrl_jaw_mm";
	rename -uid "D8BF133D-4A21-ED09-81C2-E1A2A054805A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515507 2.4881124788796356 -2.2769640479360862 1;
createNode math_LerpMatrix -n "lip_bottom_01_l_ctrl_lerpMatJaw_lm";
	rename -uid "238B05A2-45ED-D0A8-9672-3B9F028C6F6D";
createNode floatCondition -n "floatCondition19";
	rename -uid "32B25584-4FCD-A22B-42FE-D5A3735FACB8";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_l_ctrl_result_mm";
	rename -uid "0F594BFE-4C47-CDF7-BC57-9B9BA282F5F1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_result_dm";
	rename -uid "AAD8CC13-4041-7AC3-C4CC-0C8ED7423296";
createNode multMatrix -n "lip_bottom_01_l_ctrl_jaw_R_mm";
	rename -uid "3E3B23F4-4735-1F06-6F70-7AA660C94381";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515543 2.4881124788796321 -2.2769640479360862 1;
createNode pickMatrix -n "lip_bottom_01_l_ctrl_jaw_R_mm1";
	rename -uid "19C39C7D-4413-3501-E3BB-4EBAF868C19B";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "4F622ED9-4DA2-0E86-D481-AF8DE293A088";
createNode floatCondition -n "floatCondition20";
	rename -uid "55F618D9-4949-E0A7-0497-04A3D7B18AE6";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_l_ctrl_result_R_mm";
	rename -uid "0BFCAB86-4BDB-B3C2-BB17-84B821C2835E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_result_R_dm";
	rename -uid "D8D2FDDD-4A0F-CD61-DE6A-D9B9D6EAC8B7";
createNode multMatrix -n "lip_bottom_02_l_ctrl_mainTop_mm";
	rename -uid "35073358-447F-87F4-ACB2-228DADF016CD";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.5938748335552617 0.91877496671104808 -1.0731690295607343 1;
createNode multMatrix -n "lip_bottom_02_l_ctrl_mainCorner_mm";
	rename -uid "D5A89EF3-450B-F16E-CC27-36B98CB1E3A6";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4589258960683367 -2.676431424766978 1.3277821330268456 1;
createNode math_LerpMatrix -n "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "7971EC37-48EE-44EF-6CB5-D897A94AEBE0";
createNode multMatrix -n "lip_bottom_02_l_ctrl_jaw_mm";
	rename -uid "17E26DE4-4BF6-24DB-C56F-7287D2356378";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861212 2.5282176056829435 -4.5938748335552617 1;
createNode math_LerpMatrix -n "lip_bottom_02_l_ctrl_lerpMatJaw_lm";
	rename -uid "9A5E373A-401E-0A64-7F98-DF96F63323E9";
createNode floatCondition -n "floatCondition21";
	rename -uid "0B017605-48AD-23B5-DCF3-B1958287761C";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_l_ctrl_result_mm";
	rename -uid "12D2A5EB-49D8-B833-A06E-CF9DF0506756";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_result_dm";
	rename -uid "F5EE90A1-4E3F-C4CA-91E8-83BE8B9CBC1D";
createNode multMatrix -n "lip_bottom_02_l_ctrl_jaw_R_mm";
	rename -uid "CE41C9C2-4CE7-773A-8F64-15A0BAD5F61D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861229 2.5282176056829435 -4.5938748335552617 1;
createNode pickMatrix -n "lip_bottom_02_l_ctrl_jaw_R_mm1";
	rename -uid "A50D12DD-4C28-3DA5-003A-5DB5C2AC5FCE";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "44DA672A-47E9-78FB-4F36-0D968FB7C84D";
createNode floatCondition -n "floatCondition22";
	rename -uid "BAD411E3-4FB8-4A22-150E-89975A8399A3";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_l_ctrl_result_R_mm";
	rename -uid "787FD3F3-4BBC-7F74-E30C-A6BEABB625BD";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_result_R_dm";
	rename -uid "E90EA225-423D-7CCB-F46C-ECB02AEB60C2";
createNode multMatrix -n "lip_bottom_03_l_ctrl_mainTop_mm";
	rename -uid "B645EE0D-4ECF-9829-67B1-1BB66318A838";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.6311584553928107 2.1970705725699027 -2.4009511625875799 1;
createNode multMatrix -n "lip_bottom_03_l_ctrl_mainCorner_mm";
	rename -uid "7EC2817B-400A-0DCD-017F-828BFD367721";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.4216422742307877 -1.3981358189081234 0 1;
createNode math_LerpMatrix -n "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm";
	rename -uid "D0B164E5-4A0D-062B-ED4E-E68F06DB7661";
createNode multMatrix -n "lip_bottom_03_l_ctrl_jaw_mm";
	rename -uid "C2109097-4296-F72F-9EA3-6CA2F418D783";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400302 3.0264483184427675 -6.6311584553928107 1;
createNode math_LerpMatrix -n "lip_bottom_03_l_ctrl_lerpMatJaw_lm";
	rename -uid "E6363F19-4BE5-D9CC-110F-709C257E9137";
createNode floatCondition -n "floatCondition23";
	rename -uid "27B8E7E6-4A5C-1E4D-8D6D-779DE5FB5560";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_l_ctrl_result_mm";
	rename -uid "BBD78ECD-439B-69B2-7DB3-22BE986239BD";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_result_dm";
	rename -uid "5B7245A8-4A59-E546-1E62-188985BCE94B";
createNode multMatrix -n "lip_bottom_03_l_ctrl_jaw_R_mm";
	rename -uid "F17A79FF-43EF-6F67-1D3A-8EAE350B264E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400329 3.0264483184427675 -6.6311584553928098 1;
createNode pickMatrix -n "lip_bottom_03_l_ctrl_jaw_R_mm1";
	rename -uid "555B952F-482D-4BF0-FAA1-8E984C81BA47";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm";
	rename -uid "B15C0923-404C-642D-B103-E7BD3363D938";
createNode floatCondition -n "floatCondition24";
	rename -uid "6B26C6E4-46C2-C916-FA92-F08146664000";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_l_ctrl_result_R_mm";
	rename -uid "2221FFAB-429B-7BA7-80D2-8196832365C2";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_result_R_dm";
	rename -uid "01FA6738-4A4A-CF76-629C-4AA2EFCCDCD5";
createNode multMatrix -n "lip_up_01_r_ctrl_mainTop_mm";
	rename -uid "00EC03E4-427C-6024-D6A8-2B80E3008F73";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.1571199999999995 -0.27962725699067903 -0.26503199914025544 1;
createNode multMatrix -n "lip_up_01_r_ctrl_mainCorner_mm";
	rename -uid "C2DCCCC3-4DAF-D765-A31D-3C818140EA65";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.8955998641201433 3.6352929914946941 2.1359191634473227 1;
createNode math_LerpMatrix -n "lip_up_01_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "3BEBB6C4-4A18-EB88-8A63-1FA1324D5207";
createNode multMatrix -n "lip_up_01_r_ctrl_jaw_mm";
	rename -uid "9B085DBF-49B7-1919-68CB-45A6A1EC55A4";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581938171426 8.471383552522159 2.1571199999999995 1;
createNode math_LerpMatrix -n "lip_up_01_r_ctrl_lerpMatJaw_lm";
	rename -uid "0AF83271-496E-C4A5-7FE2-34923C8D9A0B";
createNode floatCondition -n "floatCondition25";
	rename -uid "C64BA903-47F8-114A-B586-CDB41D7EC1F4";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_r_ctrl_result_mm";
	rename -uid "2436DE1F-4ECB-C60B-C0BF-35B58C0E7B95";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_result_dm";
	rename -uid "A5108596-470E-D2BC-B035-9B8EE489D0F3";
createNode multMatrix -n "lip_up_01_r_ctrl_jaw_R_mm";
	rename -uid "1CB2F7F5-4FEF-93D9-D2CD-EABE27F72661";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.9540581938171435 8.4713835525221626 2.1571199999999995 1;
createNode pickMatrix -n "lip_up_01_r_ctrl_jaw_R_mm1";
	rename -uid "6DCE1DD7-4B90-2CFA-2FB2-4189224370FE";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_01_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "B5F5AD58-4CC0-4A2D-85DE-6F91615C2A85";
createNode floatCondition -n "floatCondition26";
	rename -uid "D5446576-4A74-5491-A58D-33BBE23E86CD";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_01_r_ctrl_result_R_mm";
	rename -uid "6318C0ED-45B3-070A-D046-7AB929D09B16";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_result_R_dm";
	rename -uid "03214C89-45F5-32AB-0668-2B98DAA5261E";
createNode multMatrix -n "lip_up_02_r_ctrl_mainTop_mm";
	rename -uid "B483B271-48C6-DDF7-29E3-C78378C6205F";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.4340900000000003 -1.0386172569906762 -1.0731690295607326 1;
createNode multMatrix -n "lip_up_02_r_ctrl_mainCorner_mm";
	rename -uid "F663ED3F-47B7-AF38-82B4-018C5E6968EB";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.618629864120142 2.8763029914946969 1.3277821330268456 1;
createNode math_LerpMatrix -n "lip_up_02_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "9F750C8B-4B94-6307-615A-64A670300737";
createNode multMatrix -n "lip_up_02_r_ctrl_jaw_mm";
	rename -uid "993DE358-4D80-779E-CDBA-5BB9A93D00FC";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010333347292187 7.4204198381614894 4.4340900000000003 1;
createNode math_LerpMatrix -n "lip_up_02_r_ctrl_lerpMatJaw_lm";
	rename -uid "7F27002D-483F-50CA-465F-A2B5897C9161";
createNode floatCondition -n "floatCondition27";
	rename -uid "ADF72797-4E84-8897-4C29-8384A49B13D5";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_r_ctrl_result_mm";
	rename -uid "9DD209ED-4EAD-4C14-CAC2-60BF2556848E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_result_dm";
	rename -uid "F252A958-4654-8505-5AAA-C78B9EDC2D49";
createNode multMatrix -n "lip_up_02_r_ctrl_jaw_R_mm";
	rename -uid "DF9B575B-447B-AA41-6D73-05A0F77D9842";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.6010333347292187 7.4204198381614894 4.4340900000000012 1;
createNode pickMatrix -n "lip_up_02_r_ctrl_jaw_R_mm1";
	rename -uid "5E0B34A3-4D4A-F4B4-F8A3-7E9C4D5783D1";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_02_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "FED59708-4B9F-8108-7C00-F08A8F2BF5FC";
createNode floatCondition -n "floatCondition28";
	rename -uid "EDEE6974-4E31-680B-FFB2-A4BD0323867E";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_02_r_ctrl_result_R_mm";
	rename -uid "A7716FA6-4615-4B62-A85E-D5B9C49BD2D1";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_result_R_dm";
	rename -uid "6332F86E-4EC1-70A0-992E-8BA3A6CA3515";
createNode multMatrix -n "lip_up_03_r_ctrl_mainTop_mm";
	rename -uid "FEC940A1-418E-4EFE-6DE9-D09E4391F926";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6311600000000004 -2.516647256990673 -2.4009511625875781 1;
createNode multMatrix -n "lip_up_03_r_ctrl_mainCorner_mm";
	rename -uid "A47615F9-476B-1C58-C8A1-E2843D63542B";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.4215598641201419 1.3982729914947001 0 1;
createNode math_LerpMatrix -n "lip_up_03_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "E368D550-45F4-8A1A-17E1-7F88C14C3CD8";
createNode multMatrix -n "lip_up_03_r_ctrl_jaw_mm";
	rename -uid "CD5B1BAA-463B-6175-D57E-2B81EB2CEF2F";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302679640272313 5.4901457541430752 6.6311600000000004 1;
createNode math_LerpMatrix -n "lip_up_03_r_ctrl_lerpMatJaw_lm";
	rename -uid "2AB219AC-471A-E0DE-5168-4EA5F94CADB5";
createNode floatCondition -n "floatCondition29";
	rename -uid "A40BB15C-42DF-AE7B-AFB8-1787699C7310";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_r_ctrl_result_mm";
	rename -uid "E137FD35-461F-0AB5-6A41-01A101F5CCE7";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_result_dm";
	rename -uid "6D14C57E-4135-0256-6F4E-F1A0416736CC";
createNode multMatrix -n "lip_up_03_r_ctrl_jaw_R_mm";
	rename -uid "144637BC-4442-7060-C722-A4BB0210D964";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 2.1302679640272313 5.4901457541430752 6.6311600000000013 1;
createNode pickMatrix -n "lip_up_03_r_ctrl_jaw_R_mm1";
	rename -uid "12276513-4493-415C-366D-48AE6583C612";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_up_03_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "54A0268E-469F-0194-DCF8-02842961C0DA";
createNode floatCondition -n "floatCondition30";
	rename -uid "C5DF60F9-4244-AC08-E1B1-9880F3329C87";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_up_03_r_ctrl_result_R_mm";
	rename -uid "295FA6AA-452B-022E-D5BF-4EACA7F3BC13";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_result_R_dm";
	rename -uid "54195248-46F4-7FE4-D3B7-7389012A2449";
createNode multMatrix -n "lip_bottom_01_r_ctrl_mainTop_mm";
	rename -uid "76AA77EB-4E55-3BE5-C325-0292C096FD6A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -2.277000000000001 0.43941411451397627 -0.26503199914025544 1;
createNode multMatrix -n "lip_bottom_01_r_ctrl_mainCorner_mm";
	rename -uid "18CE83B5-494B-F24B-D96C-D0A750C90964";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 6.7757198641201413 -3.1556523214214138 2.1359191634473262 1;
createNode math_LerpMatrix -n "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "13D84330-4725-D375-96D7-2EB2C3E8C365";
createNode multMatrix -n "lip_bottom_01_r_ctrl_jaw_mm";
	rename -uid "5E5646EE-4C65-FB6F-D1BB-F2BC2C443C9A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.1661300333515472 2.4881124788796392 2.277000000000001 1;
createNode math_LerpMatrix -n "lip_bottom_01_r_ctrl_lerpMatJaw_lm";
	rename -uid "7D9CE873-4B50-4312-6606-B8A6EDA0B2D7";
createNode floatCondition -n "floatCondition31";
	rename -uid "42026D09-4E62-9D1C-D2EC-6DB8978B6EBB";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_r_ctrl_result_mm";
	rename -uid "598C4A22-4B8B-B8DF-000D-E288A18DB651";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_result_dm";
	rename -uid "1AC9ADB5-4101-0937-A803-31AFDF5FC12F";
createNode multMatrix -n "lip_bottom_01_r_ctrl_jaw_R_mm";
	rename -uid "162C49B2-49B8-8E34-872E-8CB70D09F209";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 6.166130033351549 2.4881124788796392 2.2770000000000019 1;
createNode pickMatrix -n "lip_bottom_01_r_ctrl_jaw_R_mm1";
	rename -uid "0CE50A70-47EB-C423-A803-C7B844298BEC";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "851BA68E-41ED-03EE-7C72-3CBE84C926B8";
createNode floatCondition -n "floatCondition32";
	rename -uid "F141E936-416D-B9CE-7A82-C8B0D293E5FD";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_01_r_ctrl_result_R_mm";
	rename -uid "9116292E-4E84-C40C-FA16-D8A0763BAD1E";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_result_R_dm";
	rename -uid "B86A184A-431A-802B-124D-D5AE5453F680";
createNode multMatrix -n "lip_bottom_02_r_ctrl_mainTop_mm";
	rename -uid "7671D652-4393-5069-D770-BCB5702FBCB1";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -4.5940000000000003 0.91877496671104808 -1.0731690295607343 1;
createNode multMatrix -n "lip_bottom_02_r_ctrl_mainCorner_mm";
	rename -uid "0F9A3E4A-4DB3-8F37-D5E7-78AFB7315B26";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 4.458719864120142 -2.676291469224342 1.3277821330268473 1;
createNode math_LerpMatrix -n "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "2226CF24-4F5F-9547-6F2C-11A4486BA72F";
createNode multMatrix -n "lip_bottom_02_r_ctrl_jaw_mm";
	rename -uid "BFBA48EE-4879-A9AC-5614-1A90322C1C8D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861212 2.5282176056829435 4.5940000000000003 1;
createNode math_LerpMatrix -n "lip_bottom_02_r_ctrl_lerpMatJaw_lm";
	rename -uid "E3423365-4033-337F-4C31-1FAFD9D8903D";
createNode floatCondition -n "floatCondition33";
	rename -uid "CFE88FF4-4561-F345-5DB0-75B2BDEE721E";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_r_ctrl_result_mm";
	rename -uid "C98F812C-400E-2717-2F9A-D6AA1FFBD28F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_result_dm";
	rename -uid "02A9E006-4D13-7784-1B6C-4D9B6C36E3CD";
createNode multMatrix -n "lip_bottom_02_r_ctrl_jaw_R_mm";
	rename -uid "C732F400-46D4-6471-D57E-389FAB0D9526";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 5.2273734805861229 2.5282176056829435 4.5940000000000012 1;
createNode pickMatrix -n "lip_bottom_02_r_ctrl_jaw_R_mm1";
	rename -uid "8A07AF75-4687-C09D-D43F-7989040225E0";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "2BC614D2-42B6-2DC9-8C3B-8EAE1E0AE254";
createNode floatCondition -n "floatCondition34";
	rename -uid "7C3B0652-4343-A3A6-B55B-DE83D44B31BB";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_02_r_ctrl_result_R_mm";
	rename -uid "14F449B8-4DE7-B07C-19E0-1E95DA82D0D6";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_result_R_dm";
	rename -uid "2E6AFCF1-4F0E-F257-4DD8-968F3C2B7CA0";
createNode multMatrix -n "lip_bottom_03_r_ctrl_mainTop_mm";
	rename -uid "6AA099E9-4677-CCDE-39CC-4487341964CB";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 -6.6309999999999993 2.1970705725699027 -2.4009511625875799 1;
createNode multMatrix -n "lip_bottom_03_r_ctrl_mainCorner_mm";
	rename -uid "7EE95466-4B60-B1DC-E358-5FA0DF7BB41D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 1 0 0 0 0 1 0 0 0 0 1 0 2.421719864120143 -1.3979958633654874 1.7763568394002505e-15 1;
createNode math_LerpMatrix -n "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm";
	rename -uid "8E2D92AB-44FA-8DC6-A958-1991EF2D38A2";
createNode multMatrix -n "lip_bottom_03_r_ctrl_jaw_mm";
	rename -uid "7FDD88E0-4007-BBC9-6D14-CCB92148758D";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400302 3.0264483184427675 6.6309999999999993 1;
createNode math_LerpMatrix -n "lip_bottom_03_r_ctrl_lerpMatJaw_lm";
	rename -uid "54EC7F6E-4201-22EA-7EF7-DBB330D4A5A6";
createNode floatCondition -n "floatCondition35";
	rename -uid "3C289FD9-4D51-1C5C-9B36-0AB83FDA3EF7";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_r_ctrl_result_mm";
	rename -uid "30BD3859-4846-3AD1-3906-FEA61BFF3F93";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_result_dm";
	rename -uid "8812BBA5-46FD-9EBA-7A94-B484821E59FC";
createNode multMatrix -n "lip_bottom_03_r_ctrl_jaw_R_mm";
	rename -uid "FBD8682B-4ADD-F60B-5099-3B84CAA06C87";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 0 -1 0 -0.4729933303137 0.88106600744708985 0 0
		 0.88106600744708996 0.4729933303137 0 0 3.4528844821400329 3.0264483184427675 6.6310000000000002 1;
createNode pickMatrix -n "lip_bottom_03_r_ctrl_jaw_R_mm1";
	rename -uid "177D31D4-4B86-EF63-9FE9-DF9FCE317450";
	setAttr ".sca" no;
createNode math_LerpMatrix -n "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm";
	rename -uid "0B70BE25-4486-D108-535B-2DB78998B59A";
createNode floatCondition -n "floatCondition36";
	rename -uid "CDB2534B-467C-E985-BC98-E39C8C2F0B1B";
	setAttr "._fa" 0.5;
createNode multMatrix -n "lip_bottom_03_r_ctrl_result_R_mm";
	rename -uid "54A1C56F-434F-9392-C0CA-B78A4633C23F";
	setAttr -s 3 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_result_R_dm";
	rename -uid "0E74221D-4710-69E5-B7D4-918E6A4A15AD";
createNode multMatrix -n "lip_up_ctrl_constrainS_mm";
	rename -uid "9B839B33-4358-23D6-83A7-3DA027B972FC";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_ctrl_constrainS_dm";
	rename -uid "F17FB28C-44DB-28FF-D835-45A442530FEC";
createNode multiplyDivide -n "lip_up_ctrl_multiplyScaleJawTweak_md";
	rename -uid "5752C9FB-4344-3A5F-6338-D1B01432450C";
createNode multiplyDivide -n "lip_up_ctrl_multiplyScaleJawTweakMain_md";
	rename -uid "41A6B5CD-4FC5-4F93-F052-B782B5E36EF2";
createNode multiplyDivide -n "lip_up_ctrl_constrainS_md";
	rename -uid "96C8EDCE-4ABA-D658-9338-3A8C16D6FF1C";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_ctrl_constrainS_mm";
	rename -uid "310C05BE-4CEC-E0AE-A958-ECA17271BA91";
	setAttr -s 2 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_ctrl_constrainS_dm";
	rename -uid "50E42E92-4F60-490E-1AA0-DEB79AEF699D";
createNode multiplyDivide -n "lip_bottom_ctrl_multiplyScaleJawTweak_md";
	rename -uid "6E4A623A-40C9-BD72-C38D-948CE963A663";
createNode multiplyDivide -n "lip_bottom_ctrl_multiplyScaleJawTweakMain_md";
	rename -uid "099E88D3-4B24-1290-9F88-6F8B53E5BE74";
createNode multiplyDivide -n "lip_bottom_ctrl_constrainS_md";
	rename -uid "1D5D8BD2-48A5-636A-C99C-1F958BD88AF2";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_ctrl_constrainR_mm";
	rename -uid "317F7536-4787-3AD9-0C9B-A2B93A2B66D2";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_constrainR_dm";
	rename -uid "A8CA6C5D-45A2-E660-6DC6-FCA5543D1759";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_ctrl_constrainR_mm";
	rename -uid "0C2CD9C6-4A5F-3BD0-8889-B6B6D37CA4E5";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_constrainR_dm";
	rename -uid "EEBB728B-4C8D-CE32-D38C-148EB2295A59";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_ctrl_constrainT_mm";
	rename -uid "3C790E01-49F2-410A-D60D-DA99B5832C97";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_ctrl_constrainT_dm";
	rename -uid "085F24D7-49B0-5839-9A3F-A48091336995";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_ctrl_constrainT_mm";
	rename -uid "9E32DF80-44B1-51C1-7E10-EDB2DCEF9EC9";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_ctrl_constrainT_dm";
	rename -uid "BE86FE01-4D47-DA84-8319-99A122DE2072";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_l_ctrl_constrainS_mm";
	rename -uid "8A6080A5-4F7F-E94B-F511-FEB170656E1A";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_01_l_ctrl_constrainS_dm";
	rename -uid "08878626-4155-82E4-8CB3-D499AA964F2C";
createNode multiplyDivide -n "lip_up_01_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "11B2EC51-47B5-8336-122E-938DCC6B79E8";
createNode math_LerpVector -n "lip_up_01_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "53CEED36-4A84-3822-8EC0-7BBA04CDA23E";
createNode multiplyDivide -n "lip_up_01_l_ctrl_constrainS_md";
	rename -uid "BD5DEFD7-4072-F441-FD0D-A19D3828D3A6";
createNode multiplyDivide -n "lip_up_01_l_ctrl_constrainS_md1";
	rename -uid "E7C3B650-4987-60B3-1AC0-D6A7E4EE55F9";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_l_ctrl_constrainS_mm";
	rename -uid "C9D3528E-4C78-C543-141F-0F8176458831";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_02_l_ctrl_constrainS_dm";
	rename -uid "654AAB9A-46BD-2677-6E33-AD9F086CD9C0";
createNode multiplyDivide -n "lip_up_02_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "5C4E4490-43DA-6FA8-F6DD-31855AF73A0E";
createNode math_LerpVector -n "lip_up_02_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "8A14A9A6-469F-0E26-CE48-198C4C19BC65";
createNode multiplyDivide -n "lip_up_02_l_ctrl_constrainS_md";
	rename -uid "2BAC4949-40D0-461D-0670-3BB65CD5E98F";
createNode multiplyDivide -n "lip_up_02_l_ctrl_constrainS_md1";
	rename -uid "08B2AF17-4DF1-54F1-19E1-56BF17C8E9DC";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_l_ctrl_constrainS_mm";
	rename -uid "8A76CA0A-4A4B-B42C-49F4-B9A6F17640DC";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_03_l_ctrl_constrainS_dm";
	rename -uid "E3561874-4373-9F35-82E1-F7B75A6C1314";
createNode multiplyDivide -n "lip_up_03_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "F279485E-4E4A-77D9-089E-8C87F6642816";
createNode math_LerpVector -n "lip_up_03_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "8573FD9C-49C7-6C3B-CA4F-25BAC805AD0E";
createNode multiplyDivide -n "lip_up_03_l_ctrl_constrainS_md";
	rename -uid "9100F9D2-4BD7-6A92-0D59-A885A49F7B09";
createNode multiplyDivide -n "lip_up_03_l_ctrl_constrainS_md1";
	rename -uid "7FF867C9-404E-5236-3F5E-A183F7DEC6B6";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_l_ctrl_constrainS_mm";
	rename -uid "A51A86BD-486C-37FB-D634-BFA4F4355A01";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_constrainS_dm";
	rename -uid "980D4C64-43FC-AE37-6F91-5780CA344653";
createNode multiplyDivide -n "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "BD6DE009-4ECA-2614-B6D9-0C92F8E60FCB";
createNode math_LerpVector -n "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "D37E69D8-42FD-654A-AF24-538E5B1DA9A8";
createNode multiplyDivide -n "lip_bottom_01_l_ctrl_constrainS_md";
	rename -uid "544367AA-4488-E114-118F-12982D08C9E9";
createNode multiplyDivide -n "lip_bottom_01_l_ctrl_constrainS_md1";
	rename -uid "7B575C70-4128-A558-19B8-A5A5FC84E3F8";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_l_ctrl_constrainS_mm";
	rename -uid "71952FEA-4CF9-6A83-0A1F-4DACF0389468";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_constrainS_dm";
	rename -uid "1ED2A626-45D0-0E33-1DD4-C88336138AF1";
createNode multiplyDivide -n "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "855711E1-413A-01F9-C18A-13A8AC26E312";
createNode math_LerpVector -n "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "111EDF49-4AFF-66FC-6A0D-8F8204CF4323";
createNode multiplyDivide -n "lip_bottom_02_l_ctrl_constrainS_md";
	rename -uid "6405D3CC-4A37-7D56-90A6-2E96BCE469AD";
createNode multiplyDivide -n "lip_bottom_02_l_ctrl_constrainS_md1";
	rename -uid "AF5674FC-403F-DD05-4BD8-378C4FBD53B1";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_l_ctrl_constrainS_mm";
	rename -uid "F18042C0-40F7-7220-E0E8-B1A2CF97BA51";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_constrainS_dm";
	rename -uid "CD1604F0-4945-1E69-8518-9CB5974D9B1D";
createNode multiplyDivide -n "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md";
	rename -uid "3D324E83-4700-1329-407E-D6A875232286";
createNode math_LerpVector -n "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv";
	rename -uid "4CEDE647-4184-82D0-C3BD-C890925B3D13";
createNode multiplyDivide -n "lip_bottom_03_l_ctrl_constrainS_md";
	rename -uid "1260F9F6-44D0-BF72-7066-E1B1E0581519";
createNode multiplyDivide -n "lip_bottom_03_l_ctrl_constrainS_md1";
	rename -uid "C61EA0D8-4B56-9D7F-D64D-76A9DC2D1FC4";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_r_ctrl_constrainS_mm";
	rename -uid "9E879A7D-4984-20AD-822C-74809EFF2678";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_01_r_ctrl_constrainS_dm";
	rename -uid "1F6FD9F0-4D2F-9A91-135F-7C9605604AC7";
createNode multiplyDivide -n "lip_up_01_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "7EDB3F45-4B5D-5927-C733-14A40E40809F";
createNode math_LerpVector -n "lip_up_01_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "BFCD7EE7-4FD3-A02F-286F-4B98CDA1C32A";
createNode multiplyDivide -n "lip_up_01_r_ctrl_constrainS_md";
	rename -uid "6F2E84A5-4DEC-5147-D118-6DA9E19332FB";
createNode multiplyDivide -n "lip_up_01_r_ctrl_constrainS_md1";
	rename -uid "1E43B987-4E4B-552C-5CCF-95BCFB6650B7";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_r_ctrl_constrainS_mm";
	rename -uid "D832632B-4254-43DD-C042-839078B0F506";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_02_r_ctrl_constrainS_dm";
	rename -uid "56AC7436-4DA6-E029-F310-87A73E417F23";
createNode multiplyDivide -n "lip_up_02_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "CF33C751-4AB6-9E89-BC17-3E8AC8A31808";
createNode math_LerpVector -n "lip_up_02_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "A9E9B2A2-411C-A03B-5F53-F0A40683D961";
createNode multiplyDivide -n "lip_up_02_r_ctrl_constrainS_md";
	rename -uid "5967D364-466E-6D21-7A20-85AF04E2AED7";
createNode multiplyDivide -n "lip_up_02_r_ctrl_constrainS_md1";
	rename -uid "3DFAC788-4606-C4C4-A417-53923499A86B";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_r_ctrl_constrainS_mm";
	rename -uid "482A18CD-4003-211B-6653-8A84AE93CA18";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_up_03_r_ctrl_constrainS_dm";
	rename -uid "F6E74F0C-4B54-B70E-5581-439904E186F7";
createNode multiplyDivide -n "lip_up_03_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "2DC8A8BB-4DD4-7DC7-0359-538364FF39F2";
createNode math_LerpVector -n "lip_up_03_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "C67CBBBB-4FB1-B05A-F115-A49F57973199";
createNode multiplyDivide -n "lip_up_03_r_ctrl_constrainS_md";
	rename -uid "926D98E5-4A57-E01D-5768-2087A88355FE";
createNode multiplyDivide -n "lip_up_03_r_ctrl_constrainS_md1";
	rename -uid "DA51F035-42F9-451D-3D9B-259ED7362771";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_r_ctrl_constrainS_mm";
	rename -uid "9E9FB969-4773-8486-AA6F-0F93D326B830";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_constrainS_dm";
	rename -uid "67B96C61-46CE-FAEC-5ABC-91B11623DCFC";
createNode multiplyDivide -n "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "9BCB06BF-424D-05B5-0C11-80B67FE4BBCA";
createNode math_LerpVector -n "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "AD830E3B-46F5-C7A7-AF33-8182B579C2E6";
createNode multiplyDivide -n "lip_bottom_01_r_ctrl_constrainS_md";
	rename -uid "42000869-45EA-446B-2AA1-188F44679969";
createNode multiplyDivide -n "lip_bottom_01_r_ctrl_constrainS_md1";
	rename -uid "6C4325B9-4066-6F13-1363-26BFF70AD1B1";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_r_ctrl_constrainS_mm";
	rename -uid "EAC91FFF-421C-F3D2-5431-2E8780B3C88E";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_constrainS_dm";
	rename -uid "D138A66C-4568-F77F-A8FE-8E9A5759348E";
createNode multiplyDivide -n "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "9641673A-4E24-17E2-5EA6-E3AEEEE1B185";
createNode math_LerpVector -n "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "414B1792-4AEE-2D76-2428-4082987A1A94";
createNode multiplyDivide -n "lip_bottom_02_r_ctrl_constrainS_md";
	rename -uid "FA0AC02D-4961-A749-DA5A-F99CD9076029";
createNode multiplyDivide -n "lip_bottom_02_r_ctrl_constrainS_md1";
	rename -uid "8785081C-4DC1-E854-A491-659DE5A63E96";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_r_ctrl_constrainS_mm";
	rename -uid "206C7E3C-4B5B-E34A-9363-A0ADDB25A523";
	setAttr -s 3 ".i";
	setAttr ".i[0]" -type "matrix" 0 -0.47299333031369989 0.88106600744708963 0 0 0.88106600744708974 0.47299333031369989 0
		 -1 0 0 0 0 0 0 1;
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_constrainS_dm";
	rename -uid "D184409C-4B00-E43D-2387-789F4BF561BF";
createNode multiplyDivide -n "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md";
	rename -uid "59F7F032-4C63-8241-9FEB-CFB6DB6AC8FB";
createNode math_LerpVector -n "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv";
	rename -uid "46BF63E0-4E30-9354-56BC-829A793939BE";
createNode multiplyDivide -n "lip_bottom_03_r_ctrl_constrainS_md";
	rename -uid "E28C773F-4000-FB6C-4FCE-9FA2054A5EB6";
createNode multiplyDivide -n "lip_bottom_03_r_ctrl_constrainS_md1";
	rename -uid "7B682116-44B0-2B03-3E90-3ABE15C94110";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_l_ctrl_constrainR_mm";
	rename -uid "0C275C3D-48BD-43F8-C852-34ACDE152EE1";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_constrainR_dm";
	rename -uid "16D9A049-4065-A8ED-4E8A-2082DEF86D97";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_l_ctrl_constrainR_mm";
	rename -uid "A47F7C32-464A-DD9B-C366-FA8E7842C791";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_constrainR_dm";
	rename -uid "0E1CB88A-4D28-5DF2-7535-67B51C4A6D8C";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_l_ctrl_constrainR_mm";
	rename -uid "90CD23F0-4E78-F76B-561A-E88219D914AA";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_constrainR_dm";
	rename -uid "6E2160AF-4D7B-BCB2-5914-A596D2359CCE";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_l_ctrl_constrainR_mm";
	rename -uid "5E3C8349-4DEC-B75C-B63A-4B98CFE89E84";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_constrainR_dm";
	rename -uid "834B4847-483A-F2A1-2A27-9F9FB36840BC";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_l_ctrl_constrainR_mm";
	rename -uid "C24CCB8F-4CC3-1B80-09B7-D0855F2BA7A7";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_constrainR_dm";
	rename -uid "0D0E4771-4FBA-D0FD-9A5D-869E2CD15B35";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_l_ctrl_constrainR_mm";
	rename -uid "E3CD80E3-4BC3-FD8A-2DD9-E5BEB1E01FB2";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_constrainR_dm";
	rename -uid "B2BCA484-4D2A-B472-83D4-F8984078A76A";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_r_ctrl_constrainR_mm";
	rename -uid "B1C967E6-4923-A9E7-0111-69BFEA09EE73";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_constrainR_dm";
	rename -uid "8FE2A1B0-4ED7-8502-E9B6-269AB2183332";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_r_ctrl_constrainR_mm";
	rename -uid "F9FC69E2-4A37-F39C-5899-3CA6B3B9F4FC";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_constrainR_dm";
	rename -uid "64BE11F0-40F2-3B17-BB3C-0DAAD6FD1FDA";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_r_ctrl_constrainR_mm";
	rename -uid "C0A32F81-4221-7563-EF9F-EBBA85B185E9";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_constrainR_dm";
	rename -uid "9CABD107-4E29-06BC-027A-0082A6D4CD3E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_r_ctrl_constrainR_mm";
	rename -uid "EFEC8354-4D49-2533-5692-B8AAE9924551";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_constrainR_dm";
	rename -uid "B9CBC742-4BE1-EB54-FD97-4EBE70379835";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_r_ctrl_constrainR_mm";
	rename -uid "BDE5799F-411E-9AEB-4799-4CA8C578A4E7";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_constrainR_dm";
	rename -uid "D8D0E2A8-4FBC-D60E-AB26-76BDC8BF7E2A";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_r_ctrl_constrainR_mm";
	rename -uid "09C9FE50-43AF-683B-568F-E9985907DC58";
	setAttr -s 4 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_constrainR_dm";
	rename -uid "0ADE064B-49C6-D3B3-DC5F-0BAEF74848E0";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_l_ctrl_constrainT_mm";
	rename -uid "F3C48B7D-47CB-1D87-1CBE-A78F92B855CE";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_01_l_ctrl_constrainT_dm";
	rename -uid "3ACCDB0A-4774-C283-0B19-C493A6EDE16E";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_l_ctrl_constrainT_mm";
	rename -uid "A011E93D-44CE-5AFF-7C4F-6EB688355B14";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_02_l_ctrl_constrainT_dm";
	rename -uid "338538B0-4589-2A77-6814-E6A2185E9F0B";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_l_ctrl_constrainT_mm";
	rename -uid "FEF08701-406C-6DCF-9302-8B8531A7D9EA";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_03_l_ctrl_constrainT_dm";
	rename -uid "D474376F-4D94-C7C1-D311-EC892CFBBD69";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_l_ctrl_constrainT_mm";
	rename -uid "71802BDA-4BF6-2988-5C7B-B7900EC13A2B";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_01_l_ctrl_constrainT_dm";
	rename -uid "25386CC5-4990-3806-3FDB-DBAE805FC01D";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_l_ctrl_constrainT_mm";
	rename -uid "E969A22A-4617-DD2B-5894-D7B47C8D5077";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_02_l_ctrl_constrainT_dm";
	rename -uid "0643F31B-4E94-C100-56FB-058986962DFA";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_l_ctrl_constrainT_mm";
	rename -uid "C4E9BDF2-49A6-26EE-CAD0-D1896488CC35";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_03_l_ctrl_constrainT_dm";
	rename -uid "7BE5C0B9-4635-0C88-DCEF-34848B24B2EE";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_01_r_ctrl_constrainT_mm";
	rename -uid "95F0D721-4040-BCE3-052E-B9B96AF58B13";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_01_r_ctrl_constrainT_dm";
	rename -uid "888B286D-4F26-2F5F-6937-17999711BAC7";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_02_r_ctrl_constrainT_mm";
	rename -uid "AD64BF76-4821-562B-937F-70A5F7CB27BA";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_02_r_ctrl_constrainT_dm";
	rename -uid "57D3D78A-4742-F4F1-3502-C0A74C02FDC5";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_up_03_r_ctrl_constrainT_mm";
	rename -uid "123E1235-446F-006D-9ADA-2DBDF0293FFD";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_up_03_r_ctrl_constrainT_dm";
	rename -uid "FD35B4A3-48C7-8E45-9247-229FF067A607";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_01_r_ctrl_constrainT_mm";
	rename -uid "78E3B771-4417-4F23-FA46-529562A2BCB9";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_01_r_ctrl_constrainT_dm";
	rename -uid "5B7FE271-4C64-11C5-C732-DB8D3B43A7E8";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_02_r_ctrl_constrainT_mm";
	rename -uid "623EC913-4945-3BAF-E2EE-19BE88C2137E";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_02_r_ctrl_constrainT_dm";
	rename -uid "9C23AE24-4B09-8131-2A60-1C9AAC9EAE8D";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode multMatrix -n "lip_bottom_03_r_ctrl_constrainT_mm";
	rename -uid "D4D01C9E-4296-3A92-CE2F-12B483AC0EFF";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "lip_bottom_03_r_ctrl_constrainT_dm";
	rename -uid "EEB9C9DA-417F-24DF-2989-5580EEA41B05";
	addAttr -s false -ci true -h true -sn "MUE_Module_Mouth" -ln "MUE_Module_Mouth" 
		-at "message";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "31B14DF0-4EAD-7D37-D7A5-4199DDFAD68E";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 1777.3808817541835 -5836.8966978871258 ;
	setAttr ".tgi[0].vh" -type "double2" 7030.9521015674482 -3048.8172347406125 ;
	setAttr -s 18 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 4254.28564453125;
	setAttr ".tgi[0].ni[0].y" -1014.2857055664062;
	setAttr ".tgi[0].ni[0].nvs" 18304;
	setAttr ".tgi[0].ni[1].x" 4254.28564453125;
	setAttr ".tgi[0].ni[1].y" -3827.142822265625;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 4254.28564453125;
	setAttr ".tgi[0].ni[2].y" -3082.857177734375;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 4254.28564453125;
	setAttr ".tgi[0].ni[3].y" -1242.857177734375;
	setAttr ".tgi[0].ni[3].nvs" 18304;
	setAttr ".tgi[0].ni[4].x" 4254.28564453125;
	setAttr ".tgi[0].ni[4].y" -2002.857177734375;
	setAttr ".tgi[0].ni[4].nvs" 18304;
	setAttr ".tgi[0].ni[5].x" 4254.28564453125;
	setAttr ".tgi[0].ni[5].y" -4160;
	setAttr ".tgi[0].ni[5].nvs" 18304;
	setAttr ".tgi[0].ni[6].x" 4254.28564453125;
	setAttr ".tgi[0].ni[6].y" -1698.5714111328125;
	setAttr ".tgi[0].ni[6].nvs" 18304;
	setAttr ".tgi[0].ni[7].x" 4254.28564453125;
	setAttr ".tgi[0].ni[7].y" -2514.28564453125;
	setAttr ".tgi[0].ni[7].nvs" 18304;
	setAttr ".tgi[0].ni[8].x" 4254.28564453125;
	setAttr ".tgi[0].ni[8].y" -785.71429443359375;
	setAttr ".tgi[0].ni[8].nvs" 18304;
	setAttr ".tgi[0].ni[9].x" 4254.28564453125;
	setAttr ".tgi[0].ni[9].y" -4492.85693359375;
	setAttr ".tgi[0].ni[9].nvs" 18304;
	setAttr ".tgi[0].ni[10].x" 4254.28564453125;
	setAttr ".tgi[0].ni[10].y" -2231.428466796875;
	setAttr ".tgi[0].ni[10].nvs" 18304;
	setAttr ".tgi[0].ni[11].x" 4254.28564453125;
	setAttr ".tgi[0].ni[11].y" -2412.857177734375;
	setAttr ".tgi[0].ni[11].nvs" 18304;
	setAttr ".tgi[0].ni[12].x" 4254.28564453125;
	setAttr ".tgi[0].ni[12].y" -2854.28564453125;
	setAttr ".tgi[0].ni[12].nvs" 18304;
	setAttr ".tgi[0].ni[13].x" 4254.28564453125;
	setAttr ".tgi[0].ni[13].y" -4825.71435546875;
	setAttr ".tgi[0].ni[13].nvs" 18304;
	setAttr ".tgi[0].ni[14].x" 4254.28564453125;
	setAttr ".tgi[0].ni[14].y" -1470;
	setAttr ".tgi[0].ni[14].nvs" 18304;
	setAttr ".tgi[0].ni[15].x" 3892.857177734375;
	setAttr ".tgi[0].ni[15].y" -1851.4285888671875;
	setAttr ".tgi[0].ni[15].nvs" 18304;
	setAttr ".tgi[0].ni[16].x" 5654.28564453125;
	setAttr ".tgi[0].ni[16].y" -4482.85693359375;
	setAttr ".tgi[0].ni[16].nvs" 18304;
	setAttr ".tgi[0].ni[17].x" 5654.28564453125;
	setAttr ".tgi[0].ni[17].y" -4352.85693359375;
	setAttr ".tgi[0].ni[17].nvs" 18304;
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
select -ne :defaultRenderUtilityList1;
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
connectAttr "lip_up_ctrl_constrainS_md.ox" "lip_up.sx";
connectAttr "lip_up_ctrl_constrainS_md.oy" "lip_up.sy";
connectAttr "lip_up_ctrl_constrainS_md.oz" "lip_up.sz";
connectAttr "lip_up_ctrl_constrainR_dm.orx" "lip_up.rx";
connectAttr "lip_up_ctrl_constrainR_dm.ory" "lip_up.ry";
connectAttr "lip_up_ctrl_constrainR_dm.orz" "lip_up.rz";
connectAttr "lip_up_ctrl_constrainT_dm.otx" "lip_up.tx";
connectAttr "lip_up_ctrl_constrainT_dm.oty" "lip_up.ty";
connectAttr "lip_up_ctrl_constrainT_dm.otz" "lip_up.tz";
connectAttr "lip_up_01_l_ctrl_constrainS_md1.ox" "lip_up_01_l.sx";
connectAttr "lip_up_01_l_ctrl_constrainS_md1.oy" "lip_up_01_l.sy";
connectAttr "lip_up_01_l_ctrl_constrainS_md1.oz" "lip_up_01_l.sz";
connectAttr "lip_up_01_l_ctrl_constrainR_dm.orx" "lip_up_01_l.rx";
connectAttr "lip_up_01_l_ctrl_constrainR_dm.ory" "lip_up_01_l.ry";
connectAttr "lip_up_01_l_ctrl_constrainR_dm.orz" "lip_up_01_l.rz";
connectAttr "lip_up_01_l_ctrl_constrainT_dm.otx" "lip_up_01_l.tx";
connectAttr "lip_up_01_l_ctrl_constrainT_dm.oty" "lip_up_01_l.ty";
connectAttr "lip_up_01_l_ctrl_constrainT_dm.otz" "lip_up_01_l.tz";
connectAttr "lip_up_02_l_ctrl_constrainS_md1.ox" "lip_up_02_l.sx";
connectAttr "lip_up_02_l_ctrl_constrainS_md1.oy" "lip_up_02_l.sy";
connectAttr "lip_up_02_l_ctrl_constrainS_md1.oz" "lip_up_02_l.sz";
connectAttr "lip_up_02_l_ctrl_constrainR_dm.orx" "lip_up_02_l.rx";
connectAttr "lip_up_02_l_ctrl_constrainR_dm.ory" "lip_up_02_l.ry";
connectAttr "lip_up_02_l_ctrl_constrainR_dm.orz" "lip_up_02_l.rz";
connectAttr "lip_up_02_l_ctrl_constrainT_dm.otx" "lip_up_02_l.tx";
connectAttr "lip_up_02_l_ctrl_constrainT_dm.oty" "lip_up_02_l.ty";
connectAttr "lip_up_02_l_ctrl_constrainT_dm.otz" "lip_up_02_l.tz";
connectAttr "lip_up_03_l_ctrl_constrainS_md1.ox" "lip_up_03_l.sx";
connectAttr "lip_up_03_l_ctrl_constrainS_md1.oy" "lip_up_03_l.sy";
connectAttr "lip_up_03_l_ctrl_constrainS_md1.oz" "lip_up_03_l.sz";
connectAttr "lip_up_03_l_ctrl_constrainR_dm.orx" "lip_up_03_l.rx";
connectAttr "lip_up_03_l_ctrl_constrainR_dm.ory" "lip_up_03_l.ry";
connectAttr "lip_up_03_l_ctrl_constrainR_dm.orz" "lip_up_03_l.rz";
connectAttr "lip_up_03_l_ctrl_constrainT_dm.otx" "lip_up_03_l.tx";
connectAttr "lip_up_03_l_ctrl_constrainT_dm.oty" "lip_up_03_l.ty";
connectAttr "lip_up_03_l_ctrl_constrainT_dm.otz" "lip_up_03_l.tz";
connectAttr "root.s" "lip_bottom.is";
connectAttr "lip_bottom_ctrl_constrainS_md.ox" "lip_bottom.sx";
connectAttr "lip_bottom_ctrl_constrainS_md.oy" "lip_bottom.sy";
connectAttr "lip_bottom_ctrl_constrainS_md.oz" "lip_bottom.sz";
connectAttr "lip_bottom_ctrl_constrainR_dm.orx" "lip_bottom.rx";
connectAttr "lip_bottom_ctrl_constrainR_dm.ory" "lip_bottom.ry";
connectAttr "lip_bottom_ctrl_constrainR_dm.orz" "lip_bottom.rz";
connectAttr "lip_bottom_ctrl_constrainT_dm.otx" "lip_bottom.tx";
connectAttr "lip_bottom_ctrl_constrainT_dm.oty" "lip_bottom.ty";
connectAttr "lip_bottom_ctrl_constrainT_dm.otz" "lip_bottom.tz";
connectAttr "root.s" "lip_bottom_01_l.is";
connectAttr "lip_bottom_01_l_ctrl_constrainS_md1.ox" "lip_bottom_01_l.sx";
connectAttr "lip_bottom_01_l_ctrl_constrainS_md1.oy" "lip_bottom_01_l.sy";
connectAttr "lip_bottom_01_l_ctrl_constrainS_md1.oz" "lip_bottom_01_l.sz";
connectAttr "lip_bottom_01_l_ctrl_constrainR_dm.orx" "lip_bottom_01_l.rx";
connectAttr "lip_bottom_01_l_ctrl_constrainR_dm.ory" "lip_bottom_01_l.ry";
connectAttr "lip_bottom_01_l_ctrl_constrainR_dm.orz" "lip_bottom_01_l.rz";
connectAttr "lip_bottom_01_l_ctrl_constrainT_dm.otx" "lip_bottom_01_l.tx";
connectAttr "lip_bottom_01_l_ctrl_constrainT_dm.oty" "lip_bottom_01_l.ty";
connectAttr "lip_bottom_01_l_ctrl_constrainT_dm.otz" "lip_bottom_01_l.tz";
connectAttr "root.s" "lip_bottom_02_l.is";
connectAttr "lip_bottom_02_l_ctrl_constrainS_md1.ox" "lip_bottom_02_l.sx";
connectAttr "lip_bottom_02_l_ctrl_constrainS_md1.oy" "lip_bottom_02_l.sy";
connectAttr "lip_bottom_02_l_ctrl_constrainS_md1.oz" "lip_bottom_02_l.sz";
connectAttr "lip_bottom_02_l_ctrl_constrainR_dm.orx" "lip_bottom_02_l.rx";
connectAttr "lip_bottom_02_l_ctrl_constrainR_dm.ory" "lip_bottom_02_l.ry";
connectAttr "lip_bottom_02_l_ctrl_constrainR_dm.orz" "lip_bottom_02_l.rz";
connectAttr "lip_bottom_02_l_ctrl_constrainT_dm.otx" "lip_bottom_02_l.tx";
connectAttr "lip_bottom_02_l_ctrl_constrainT_dm.oty" "lip_bottom_02_l.ty";
connectAttr "lip_bottom_02_l_ctrl_constrainT_dm.otz" "lip_bottom_02_l.tz";
connectAttr "root.s" "lip_bottom_03_l.is";
connectAttr "lip_bottom_03_l_ctrl_constrainS_md1.ox" "lip_bottom_03_l.sx";
connectAttr "lip_bottom_03_l_ctrl_constrainS_md1.oy" "lip_bottom_03_l.sy";
connectAttr "lip_bottom_03_l_ctrl_constrainS_md1.oz" "lip_bottom_03_l.sz";
connectAttr "lip_bottom_03_l_ctrl_constrainR_dm.orx" "lip_bottom_03_l.rx";
connectAttr "lip_bottom_03_l_ctrl_constrainR_dm.ory" "lip_bottom_03_l.ry";
connectAttr "lip_bottom_03_l_ctrl_constrainR_dm.orz" "lip_bottom_03_l.rz";
connectAttr "lip_bottom_03_l_ctrl_constrainT_dm.otx" "lip_bottom_03_l.tx";
connectAttr "lip_bottom_03_l_ctrl_constrainT_dm.oty" "lip_bottom_03_l.ty";
connectAttr "lip_bottom_03_l_ctrl_constrainT_dm.otz" "lip_bottom_03_l.tz";
connectAttr "root.s" "lip_up_01_r.is";
connectAttr "lip_up_01_r_ctrl_constrainS_md1.ox" "lip_up_01_r.sx";
connectAttr "lip_up_01_r_ctrl_constrainS_md1.oy" "lip_up_01_r.sy";
connectAttr "lip_up_01_r_ctrl_constrainS_md1.oz" "lip_up_01_r.sz";
connectAttr "lip_up_01_r_ctrl_constrainR_dm.orx" "lip_up_01_r.rx";
connectAttr "lip_up_01_r_ctrl_constrainR_dm.ory" "lip_up_01_r.ry";
connectAttr "lip_up_01_r_ctrl_constrainR_dm.orz" "lip_up_01_r.rz";
connectAttr "lip_up_01_r_ctrl_constrainT_dm.otx" "lip_up_01_r.tx";
connectAttr "lip_up_01_r_ctrl_constrainT_dm.oty" "lip_up_01_r.ty";
connectAttr "lip_up_01_r_ctrl_constrainT_dm.otz" "lip_up_01_r.tz";
connectAttr "root.s" "lip_up_02_r.is";
connectAttr "lip_up_02_r_ctrl_constrainS_md1.ox" "lip_up_02_r.sx";
connectAttr "lip_up_02_r_ctrl_constrainS_md1.oy" "lip_up_02_r.sy";
connectAttr "lip_up_02_r_ctrl_constrainS_md1.oz" "lip_up_02_r.sz";
connectAttr "lip_up_02_r_ctrl_constrainR_dm.orx" "lip_up_02_r.rx";
connectAttr "lip_up_02_r_ctrl_constrainR_dm.ory" "lip_up_02_r.ry";
connectAttr "lip_up_02_r_ctrl_constrainR_dm.orz" "lip_up_02_r.rz";
connectAttr "lip_up_02_r_ctrl_constrainT_dm.otx" "lip_up_02_r.tx";
connectAttr "lip_up_02_r_ctrl_constrainT_dm.oty" "lip_up_02_r.ty";
connectAttr "lip_up_02_r_ctrl_constrainT_dm.otz" "lip_up_02_r.tz";
connectAttr "root.s" "lip_up_03_r.is";
connectAttr "lip_up_03_r_ctrl_constrainS_md1.ox" "lip_up_03_r.sx";
connectAttr "lip_up_03_r_ctrl_constrainS_md1.oy" "lip_up_03_r.sy";
connectAttr "lip_up_03_r_ctrl_constrainS_md1.oz" "lip_up_03_r.sz";
connectAttr "lip_up_03_r_ctrl_constrainR_dm.orx" "lip_up_03_r.rx";
connectAttr "lip_up_03_r_ctrl_constrainR_dm.ory" "lip_up_03_r.ry";
connectAttr "lip_up_03_r_ctrl_constrainR_dm.orz" "lip_up_03_r.rz";
connectAttr "lip_up_03_r_ctrl_constrainT_dm.otx" "lip_up_03_r.tx";
connectAttr "lip_up_03_r_ctrl_constrainT_dm.oty" "lip_up_03_r.ty";
connectAttr "lip_up_03_r_ctrl_constrainT_dm.otz" "lip_up_03_r.tz";
connectAttr "root.s" "lip_bottom_01_r.is";
connectAttr "lip_bottom_01_r_ctrl_constrainS_md1.ox" "lip_bottom_01_r.sx";
connectAttr "lip_bottom_01_r_ctrl_constrainS_md1.oy" "lip_bottom_01_r.sy";
connectAttr "lip_bottom_01_r_ctrl_constrainS_md1.oz" "lip_bottom_01_r.sz";
connectAttr "lip_bottom_01_r_ctrl_constrainR_dm.orx" "lip_bottom_01_r.rx";
connectAttr "lip_bottom_01_r_ctrl_constrainR_dm.ory" "lip_bottom_01_r.ry";
connectAttr "lip_bottom_01_r_ctrl_constrainR_dm.orz" "lip_bottom_01_r.rz";
connectAttr "lip_bottom_01_r_ctrl_constrainT_dm.otx" "lip_bottom_01_r.tx";
connectAttr "lip_bottom_01_r_ctrl_constrainT_dm.oty" "lip_bottom_01_r.ty";
connectAttr "lip_bottom_01_r_ctrl_constrainT_dm.otz" "lip_bottom_01_r.tz";
connectAttr "root.s" "lip_bottom_02_r.is";
connectAttr "lip_bottom_02_r_ctrl_constrainS_md1.ox" "lip_bottom_02_r.sx";
connectAttr "lip_bottom_02_r_ctrl_constrainS_md1.oy" "lip_bottom_02_r.sy";
connectAttr "lip_bottom_02_r_ctrl_constrainS_md1.oz" "lip_bottom_02_r.sz";
connectAttr "lip_bottom_02_r_ctrl_constrainR_dm.orx" "lip_bottom_02_r.rx";
connectAttr "lip_bottom_02_r_ctrl_constrainR_dm.ory" "lip_bottom_02_r.ry";
connectAttr "lip_bottom_02_r_ctrl_constrainR_dm.orz" "lip_bottom_02_r.rz";
connectAttr "lip_bottom_02_r_ctrl_constrainT_dm.otx" "lip_bottom_02_r.tx";
connectAttr "lip_bottom_02_r_ctrl_constrainT_dm.oty" "lip_bottom_02_r.ty";
connectAttr "lip_bottom_02_r_ctrl_constrainT_dm.otz" "lip_bottom_02_r.tz";
connectAttr "root.s" "lip_bottom_03_r.is";
connectAttr "lip_bottom_03_r_ctrl_constrainS_md1.ox" "lip_bottom_03_r.sx";
connectAttr "lip_bottom_03_r_ctrl_constrainS_md1.oy" "lip_bottom_03_r.sy";
connectAttr "lip_bottom_03_r_ctrl_constrainS_md1.oz" "lip_bottom_03_r.sz";
connectAttr "lip_bottom_03_r_ctrl_constrainR_dm.orx" "lip_bottom_03_r.rx";
connectAttr "lip_bottom_03_r_ctrl_constrainR_dm.ory" "lip_bottom_03_r.ry";
connectAttr "lip_bottom_03_r_ctrl_constrainR_dm.orz" "lip_bottom_03_r.rz";
connectAttr "lip_bottom_03_r_ctrl_constrainT_dm.otx" "lip_bottom_03_r.tx";
connectAttr "lip_bottom_03_r_ctrl_constrainT_dm.oty" "lip_bottom_03_r.ty";
connectAttr "lip_bottom_03_r_ctrl_constrainT_dm.otz" "lip_bottom_03_r.tz";
connectAttr "root.s" "jaw.is";
connectAttr "jaw.s" "jaw_tip.is";
connectAttr "root_ctrl_offset.s" "root_ctrl_dst.is";
connectAttr "root_ctrl_matrixSum.o" "root_ctrl.matrixSum";
connectAttr "mouth_master_ctrl_offset.s" "mouth_master_ctrl_dst.is";
connectAttr "mouth_master_ctrl_matrixSum.o" "mouth_master_ctrl.matrixSum";
connectAttr "jaw_ctrl_offset.s" "jaw_ctrl_dst.is";
connectAttr "jaw_ctrl_matrixSum.o" "jaw_ctrl.matrixSum";
connectAttr "lip_l_main_ctrl_offset.s" "lip_l_main_ctrl_dst.is";
connectAttr "lip_l_main_ctrl_matrixSum.o" "lip_l_main_ctrl.matrixSum";
connectAttr "lip_r_main_ctrl_offset.s" "lip_r_main_ctrl_dst.is";
connectAttr "lip_r_main_ctrl_matrixSum.o" "lip_r_main_ctrl.matrixSum";
connectAttr "lip_up_main_ctrl_offset.s" "lip_up_main_ctrl_dst.is";
connectAttr "lip_up_main_ctrl_matrixSum.o" "lip_up_main_ctrl.matrixSum";
connectAttr "lip_bottom_main_ctrl_offset.s" "lip_bottom_main_ctrl_dst.is";
connectAttr "lip_bottom_main_ctrl_matrixSum.o" "lip_bottom_main_ctrl.matrixSum";
connectAttr "lip_up_ctrl_offset.s" "lip_up_ctrl_dst.is";
connectAttr "lip_up_ctrl_result_dm.otx" "lip_up_ctrl_dst.tx";
connectAttr "lip_up_ctrl_result_dm.oty" "lip_up_ctrl_dst.ty";
connectAttr "lip_up_ctrl_result_dm.otz" "lip_up_ctrl_dst.tz";
connectAttr "lip_up_ctrl_result_R_dm.orx" "lip_up_ctrl_dst.rx";
connectAttr "lip_up_ctrl_result_R_dm.ory" "lip_up_ctrl_dst.ry";
connectAttr "lip_up_ctrl_result_R_dm.orz" "lip_up_ctrl_dst.rz";
connectAttr "lip_up_ctrl_matrixSum.o" "lip_up_ctrl.matrixSum";
connectAttr "lip_bottom_ctrl_offset.s" "lip_bottom_ctrl_dst.is";
connectAttr "lip_bottom_ctrl_result_dm.otx" "lip_bottom_ctrl_dst.tx";
connectAttr "lip_bottom_ctrl_result_dm.oty" "lip_bottom_ctrl_dst.ty";
connectAttr "lip_bottom_ctrl_result_dm.otz" "lip_bottom_ctrl_dst.tz";
connectAttr "lip_bottom_ctrl_result_R_dm.orx" "lip_bottom_ctrl_dst.rx";
connectAttr "lip_bottom_ctrl_result_R_dm.ory" "lip_bottom_ctrl_dst.ry";
connectAttr "lip_bottom_ctrl_result_R_dm.orz" "lip_bottom_ctrl_dst.rz";
connectAttr "lip_bottom_ctrl_matrixSum.o" "lip_bottom_ctrl.matrixSum";
connectAttr "lip_up_01_l_ctrl_offset.s" "lip_up_01_l_ctrl_dst.is";
connectAttr "lip_up_01_l_ctrl_result_dm.otx" "lip_up_01_l_ctrl_dst.tx";
connectAttr "lip_up_01_l_ctrl_result_dm.oty" "lip_up_01_l_ctrl_dst.ty";
connectAttr "lip_up_01_l_ctrl_result_dm.otz" "lip_up_01_l_ctrl_dst.tz";
connectAttr "lip_up_01_l_ctrl_result_R_dm.orx" "lip_up_01_l_ctrl_dst.rx";
connectAttr "lip_up_01_l_ctrl_result_R_dm.ory" "lip_up_01_l_ctrl_dst.ry";
connectAttr "lip_up_01_l_ctrl_result_R_dm.orz" "lip_up_01_l_ctrl_dst.rz";
connectAttr "lip_up_01_l_ctrl_matrixSum.o" "lip_up_01_l_ctrl.matrixSum";
connectAttr "lip_up_02_l_ctrl_offset.s" "lip_up_02_l_ctrl_dst.is";
connectAttr "lip_up_02_l_ctrl_result_dm.otx" "lip_up_02_l_ctrl_dst.tx";
connectAttr "lip_up_02_l_ctrl_result_dm.oty" "lip_up_02_l_ctrl_dst.ty";
connectAttr "lip_up_02_l_ctrl_result_dm.otz" "lip_up_02_l_ctrl_dst.tz";
connectAttr "lip_up_02_l_ctrl_result_R_dm.orx" "lip_up_02_l_ctrl_dst.rx";
connectAttr "lip_up_02_l_ctrl_result_R_dm.ory" "lip_up_02_l_ctrl_dst.ry";
connectAttr "lip_up_02_l_ctrl_result_R_dm.orz" "lip_up_02_l_ctrl_dst.rz";
connectAttr "lip_up_02_l_ctrl_matrixSum.o" "lip_up_02_l_ctrl.matrixSum";
connectAttr "lip_up_03_l_ctrl_offset.s" "lip_up_03_l_ctrl_dst.is";
connectAttr "lip_up_03_l_ctrl_result_dm.otx" "lip_up_03_l_ctrl_dst.tx";
connectAttr "lip_up_03_l_ctrl_result_dm.oty" "lip_up_03_l_ctrl_dst.ty";
connectAttr "lip_up_03_l_ctrl_result_dm.otz" "lip_up_03_l_ctrl_dst.tz";
connectAttr "lip_up_03_l_ctrl_result_R_dm.orx" "lip_up_03_l_ctrl_dst.rx";
connectAttr "lip_up_03_l_ctrl_result_R_dm.ory" "lip_up_03_l_ctrl_dst.ry";
connectAttr "lip_up_03_l_ctrl_result_R_dm.orz" "lip_up_03_l_ctrl_dst.rz";
connectAttr "lip_up_03_l_ctrl_matrixSum.o" "lip_up_03_l_ctrl.matrixSum";
connectAttr "lip_bottom_01_l_ctrl_offset.s" "lip_bottom_01_l_ctrl_dst.is";
connectAttr "lip_bottom_01_l_ctrl_result_dm.otx" "lip_bottom_01_l_ctrl_dst.tx";
connectAttr "lip_bottom_01_l_ctrl_result_dm.oty" "lip_bottom_01_l_ctrl_dst.ty";
connectAttr "lip_bottom_01_l_ctrl_result_dm.otz" "lip_bottom_01_l_ctrl_dst.tz";
connectAttr "lip_bottom_01_l_ctrl_result_R_dm.orx" "lip_bottom_01_l_ctrl_dst.rx"
		;
connectAttr "lip_bottom_01_l_ctrl_result_R_dm.ory" "lip_bottom_01_l_ctrl_dst.ry"
		;
connectAttr "lip_bottom_01_l_ctrl_result_R_dm.orz" "lip_bottom_01_l_ctrl_dst.rz"
		;
connectAttr "lip_bottom_01_l_ctrl_matrixSum.o" "lip_bottom_01_l_ctrl.matrixSum";
connectAttr "lip_bottom_02_l_ctrl_offset.s" "lip_bottom_02_l_ctrl_dst.is";
connectAttr "lip_bottom_02_l_ctrl_result_dm.otx" "lip_bottom_02_l_ctrl_dst.tx";
connectAttr "lip_bottom_02_l_ctrl_result_dm.oty" "lip_bottom_02_l_ctrl_dst.ty";
connectAttr "lip_bottom_02_l_ctrl_result_dm.otz" "lip_bottom_02_l_ctrl_dst.tz";
connectAttr "lip_bottom_02_l_ctrl_result_R_dm.orx" "lip_bottom_02_l_ctrl_dst.rx"
		;
connectAttr "lip_bottom_02_l_ctrl_result_R_dm.ory" "lip_bottom_02_l_ctrl_dst.ry"
		;
connectAttr "lip_bottom_02_l_ctrl_result_R_dm.orz" "lip_bottom_02_l_ctrl_dst.rz"
		;
connectAttr "lip_bottom_02_l_ctrl_matrixSum.o" "lip_bottom_02_l_ctrl.matrixSum";
connectAttr "lip_bottom_03_l_ctrl_offset.s" "lip_bottom_03_l_ctrl_dst.is";
connectAttr "lip_bottom_03_l_ctrl_result_dm.otx" "lip_bottom_03_l_ctrl_dst.tx";
connectAttr "lip_bottom_03_l_ctrl_result_dm.oty" "lip_bottom_03_l_ctrl_dst.ty";
connectAttr "lip_bottom_03_l_ctrl_result_dm.otz" "lip_bottom_03_l_ctrl_dst.tz";
connectAttr "lip_bottom_03_l_ctrl_result_R_dm.orx" "lip_bottom_03_l_ctrl_dst.rx"
		;
connectAttr "lip_bottom_03_l_ctrl_result_R_dm.ory" "lip_bottom_03_l_ctrl_dst.ry"
		;
connectAttr "lip_bottom_03_l_ctrl_result_R_dm.orz" "lip_bottom_03_l_ctrl_dst.rz"
		;
connectAttr "lip_bottom_03_l_ctrl_matrixSum.o" "lip_bottom_03_l_ctrl.matrixSum";
connectAttr "lip_up_01_r_ctrl_offset.s" "lip_up_01_r_ctrl_dst.is";
connectAttr "lip_up_01_r_ctrl_result_dm.otx" "lip_up_01_r_ctrl_dst.tx";
connectAttr "lip_up_01_r_ctrl_result_dm.oty" "lip_up_01_r_ctrl_dst.ty";
connectAttr "lip_up_01_r_ctrl_result_dm.otz" "lip_up_01_r_ctrl_dst.tz";
connectAttr "lip_up_01_r_ctrl_result_R_dm.orx" "lip_up_01_r_ctrl_dst.rx";
connectAttr "lip_up_01_r_ctrl_result_R_dm.ory" "lip_up_01_r_ctrl_dst.ry";
connectAttr "lip_up_01_r_ctrl_result_R_dm.orz" "lip_up_01_r_ctrl_dst.rz";
connectAttr "lip_up_01_r_ctrl_matrixSum.o" "lip_up_01_r_ctrl.matrixSum";
connectAttr "lip_up_02_r_ctrl_offset.s" "lip_up_02_r_ctrl_dst.is";
connectAttr "lip_up_02_r_ctrl_result_dm.otx" "lip_up_02_r_ctrl_dst.tx";
connectAttr "lip_up_02_r_ctrl_result_dm.oty" "lip_up_02_r_ctrl_dst.ty";
connectAttr "lip_up_02_r_ctrl_result_dm.otz" "lip_up_02_r_ctrl_dst.tz";
connectAttr "lip_up_02_r_ctrl_result_R_dm.orx" "lip_up_02_r_ctrl_dst.rx";
connectAttr "lip_up_02_r_ctrl_result_R_dm.ory" "lip_up_02_r_ctrl_dst.ry";
connectAttr "lip_up_02_r_ctrl_result_R_dm.orz" "lip_up_02_r_ctrl_dst.rz";
connectAttr "lip_up_02_r_ctrl_matrixSum.o" "lip_up_02_r_ctrl.matrixSum";
connectAttr "lip_up_03_r_ctrl_offset.s" "lip_up_03_r_ctrl_dst.is";
connectAttr "lip_up_03_r_ctrl_result_dm.otx" "lip_up_03_r_ctrl_dst.tx";
connectAttr "lip_up_03_r_ctrl_result_dm.oty" "lip_up_03_r_ctrl_dst.ty";
connectAttr "lip_up_03_r_ctrl_result_dm.otz" "lip_up_03_r_ctrl_dst.tz";
connectAttr "lip_up_03_r_ctrl_result_R_dm.orx" "lip_up_03_r_ctrl_dst.rx";
connectAttr "lip_up_03_r_ctrl_result_R_dm.ory" "lip_up_03_r_ctrl_dst.ry";
connectAttr "lip_up_03_r_ctrl_result_R_dm.orz" "lip_up_03_r_ctrl_dst.rz";
connectAttr "lip_up_03_r_ctrl_matrixSum.o" "lip_up_03_r_ctrl.matrixSum";
connectAttr "lip_bottom_01_r_ctrl_offset.s" "lip_bottom_01_r_ctrl_dst.is";
connectAttr "lip_bottom_01_r_ctrl_result_dm.otx" "lip_bottom_01_r_ctrl_dst.tx";
connectAttr "lip_bottom_01_r_ctrl_result_dm.oty" "lip_bottom_01_r_ctrl_dst.ty";
connectAttr "lip_bottom_01_r_ctrl_result_dm.otz" "lip_bottom_01_r_ctrl_dst.tz";
connectAttr "lip_bottom_01_r_ctrl_result_R_dm.orx" "lip_bottom_01_r_ctrl_dst.rx"
		;
connectAttr "lip_bottom_01_r_ctrl_result_R_dm.ory" "lip_bottom_01_r_ctrl_dst.ry"
		;
connectAttr "lip_bottom_01_r_ctrl_result_R_dm.orz" "lip_bottom_01_r_ctrl_dst.rz"
		;
connectAttr "lip_bottom_01_r_ctrl_matrixSum.o" "lip_bottom_01_r_ctrl.matrixSum";
connectAttr "lip_bottom_02_r_ctrl_offset.s" "lip_bottom_02_r_ctrl_dst.is";
connectAttr "lip_bottom_02_r_ctrl_result_dm.otx" "lip_bottom_02_r_ctrl_dst.tx";
connectAttr "lip_bottom_02_r_ctrl_result_dm.oty" "lip_bottom_02_r_ctrl_dst.ty";
connectAttr "lip_bottom_02_r_ctrl_result_dm.otz" "lip_bottom_02_r_ctrl_dst.tz";
connectAttr "lip_bottom_02_r_ctrl_result_R_dm.orx" "lip_bottom_02_r_ctrl_dst.rx"
		;
connectAttr "lip_bottom_02_r_ctrl_result_R_dm.ory" "lip_bottom_02_r_ctrl_dst.ry"
		;
connectAttr "lip_bottom_02_r_ctrl_result_R_dm.orz" "lip_bottom_02_r_ctrl_dst.rz"
		;
connectAttr "lip_bottom_02_r_ctrl_matrixSum.o" "lip_bottom_02_r_ctrl.matrixSum";
connectAttr "lip_bottom_03_r_ctrl_offset.s" "lip_bottom_03_r_ctrl_dst.is";
connectAttr "lip_bottom_03_r_ctrl_result_dm.otx" "lip_bottom_03_r_ctrl_dst.tx";
connectAttr "lip_bottom_03_r_ctrl_result_dm.oty" "lip_bottom_03_r_ctrl_dst.ty";
connectAttr "lip_bottom_03_r_ctrl_result_dm.otz" "lip_bottom_03_r_ctrl_dst.tz";
connectAttr "lip_bottom_03_r_ctrl_result_R_dm.orx" "lip_bottom_03_r_ctrl_dst.rx"
		;
connectAttr "lip_bottom_03_r_ctrl_result_R_dm.ory" "lip_bottom_03_r_ctrl_dst.ry"
		;
connectAttr "lip_bottom_03_r_ctrl_result_R_dm.orz" "lip_bottom_03_r_ctrl_dst.rz"
		;
connectAttr "lip_bottom_03_r_ctrl_matrixSum.o" "lip_bottom_03_r_ctrl.matrixSum";
connectAttr "skinCluster2.og[0]" "lip_geoShape.i";
connectAttr "lip_up_sdk_ctrl_offset.s" "lip_up_sdk_ctrl_dst.is";
connectAttr "lip_up_sdk_ctrl_matrixSum.o" "lip_up_sdk_ctrl.matrixSum";
connectAttr "lip_up_01_l_sdk_ctrl_offset.s" "lip_up_01_l_sdk_ctrl_dst.is";
connectAttr "lip_up_01_l_sdk_ctrl_matrixSum.o" "lip_up_01_l_sdk_ctrl.matrixSum";
connectAttr "lip_up_02_l_sdk_ctrl_offset.s" "lip_up_02_l_sdk_ctrl_dst.is";
connectAttr "lip_up_02_l_sdk_ctrl_matrixSum.o" "lip_up_02_l_sdk_ctrl.matrixSum";
connectAttr "lip_up_03_l_sdk_ctrl_offset.s" "lip_up_03_l_sdk_ctrl_dst.is";
connectAttr "lip_up_03_l_sdk_ctrl_matrixSum.o" "lip_up_03_l_sdk_ctrl.matrixSum";
connectAttr "lip_bottom_sdk_ctrl_offset.s" "lip_bottom_sdk_ctrl_dst.is";
connectAttr "lip_bottom_sdk_ctrl_matrixSum.o" "lip_bottom_sdk_ctrl.matrixSum";
connectAttr "lip_bottom_01_l_sdk_ctrl_offset.s" "lip_bottom_01_l_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_01_l_sdk_ctrl_matrixSum.o" "lip_bottom_01_l_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_offset.s" "lip_bottom_02_l_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_matrixSum.o" "lip_bottom_02_l_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_offset.s" "lip_bottom_03_l_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_matrixSum.o" "lip_bottom_03_l_sdk_ctrl.matrixSum"
		;
connectAttr "lip_up_01_r_sdk_ctrl_offset.s" "lip_up_01_r_sdk_ctrl_dst.is";
connectAttr "lip_up_01_r_sdk_ctrl_matrixSum.o" "lip_up_01_r_sdk_ctrl.matrixSum";
connectAttr "lip_up_02_r_sdk_ctrl_offset.s" "lip_up_02_r_sdk_ctrl_dst.is";
connectAttr "lip_up_02_r_sdk_ctrl_matrixSum.o" "lip_up_02_r_sdk_ctrl.matrixSum";
connectAttr "lip_up_03_r_sdk_ctrl_offset.s" "lip_up_03_r_sdk_ctrl_dst.is";
connectAttr "lip_up_03_r_sdk_ctrl_matrixSum.o" "lip_up_03_r_sdk_ctrl.matrixSum";
connectAttr "lip_bottom_01_r_sdk_ctrl_offset.s" "lip_bottom_01_r_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl_matrixSum.o" "lip_bottom_01_r_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_offset.s" "lip_bottom_02_r_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_matrixSum.o" "lip_bottom_02_r_sdk_ctrl.matrixSum"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_offset.s" "lip_bottom_03_r_sdk_ctrl_dst.is"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_matrixSum.o" "lip_bottom_03_r_sdk_ctrl.matrixSum"
		;
connectAttr "jaw_sdk_ctrl_offset.s" "jaw_sdk_ctrl_dst.is";
connectAttr "jaw_sdk_ctrl_matrixSum.o" "jaw_sdk_ctrl.matrixSum";
connectAttr "jaw_tip_sdk_ctrl_offset.s" "jaw_tip_sdk_ctrl_dst.is";
connectAttr "jaw_tip_sdk_ctrl_matrixSum.o" "jaw_tip_sdk_ctrl.matrixSum";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "root_ctrl.m" "root_ctrl_matrixSum.i[0]";
connectAttr "root_ctrl_dst.m" "root_ctrl_matrixSum.i[1]";
connectAttr "root_ctrl_offset.m" "root_ctrl_matrixSum.i[2]";
connectAttr ":defaultArnoldDisplayDriver.msg" ":defaultArnoldRenderOptions.drivers"
		 -na;
connectAttr ":defaultArnoldFilter.msg" ":defaultArnoldRenderOptions.filt";
connectAttr ":defaultArnoldDriver.msg" ":defaultArnoldRenderOptions.drvr";
connectAttr "lip_lw_ctrl_lerpMatJaw_lm.output" "lip_lw_ctrl_result_mm.i[1]";
connectAttr "floatCondition8.of" "lip_lw_ctrl_lerpMatJaw_lm.alpha";
connectAttr "composeMatrix2.omat" "multMatrix2.i[0]";
connectAttr "jaw.jo" "composeMatrix2.ir";
connectAttr "root.msg" "bindPose1.m[0]";
connectAttr "lip_up.msg" "bindPose1.m[1]";
connectAttr "lip_up_01_l.msg" "bindPose1.m[2]";
connectAttr "lip_up_02_l.msg" "bindPose1.m[3]";
connectAttr "lip_up_03_l.msg" "bindPose1.m[4]";
connectAttr "lip_bottom.msg" "bindPose1.m[5]";
connectAttr "lip_bottom_01_l.msg" "bindPose1.m[6]";
connectAttr "lip_bottom_02_l.msg" "bindPose1.m[7]";
connectAttr "lip_bottom_03_l.msg" "bindPose1.m[8]";
connectAttr "lip_up_01_r.msg" "bindPose1.m[9]";
connectAttr "lip_up_02_r.msg" "bindPose1.m[10]";
connectAttr "lip_up_03_r.msg" "bindPose1.m[11]";
connectAttr "lip_bottom_01_r.msg" "bindPose1.m[12]";
connectAttr "lip_bottom_02_r.msg" "bindPose1.m[13]";
connectAttr "lip_bottom_03_r.msg" "bindPose1.m[14]";
connectAttr "jaw.msg" "bindPose1.m[15]";
connectAttr "bindPose1.w" "bindPose1.p[0]";
connectAttr "bindPose1.m[0]" "bindPose1.p[1]";
connectAttr "bindPose1.m[0]" "bindPose1.p[2]";
connectAttr "bindPose1.m[0]" "bindPose1.p[3]";
connectAttr "bindPose1.m[0]" "bindPose1.p[4]";
connectAttr "bindPose1.m[0]" "bindPose1.p[5]";
connectAttr "bindPose1.m[0]" "bindPose1.p[6]";
connectAttr "bindPose1.m[0]" "bindPose1.p[7]";
connectAttr "bindPose1.m[0]" "bindPose1.p[8]";
connectAttr "bindPose1.m[0]" "bindPose1.p[9]";
connectAttr "bindPose1.m[0]" "bindPose1.p[10]";
connectAttr "bindPose1.m[0]" "bindPose1.p[11]";
connectAttr "bindPose1.m[0]" "bindPose1.p[12]";
connectAttr "bindPose1.m[0]" "bindPose1.p[13]";
connectAttr "bindPose1.m[0]" "bindPose1.p[14]";
connectAttr "bindPose1.m[0]" "bindPose1.p[15]";
connectAttr "root.bps" "bindPose1.wm[0]";
connectAttr "lip_up.bps" "bindPose1.wm[1]";
connectAttr "lip_up_01_l.bps" "bindPose1.wm[2]";
connectAttr "lip_up_02_l.bps" "bindPose1.wm[3]";
connectAttr "lip_up_03_l.bps" "bindPose1.wm[4]";
connectAttr "lip_bottom.bps" "bindPose1.wm[5]";
connectAttr "lip_bottom_01_l.bps" "bindPose1.wm[6]";
connectAttr "lip_bottom_02_l.bps" "bindPose1.wm[7]";
connectAttr "lip_bottom_03_l.bps" "bindPose1.wm[8]";
connectAttr "lip_up_01_r.bps" "bindPose1.wm[9]";
connectAttr "lip_up_02_r.bps" "bindPose1.wm[10]";
connectAttr "lip_up_03_r.bps" "bindPose1.wm[11]";
connectAttr "lip_bottom_01_r.bps" "bindPose1.wm[12]";
connectAttr "lip_bottom_02_r.bps" "bindPose1.wm[13]";
connectAttr "lip_bottom_03_r.bps" "bindPose1.wm[14]";
connectAttr "jaw.bps" "bindPose1.wm[15]";
connectAttr "lip_geoShape3Orig.w" "skinCluster2.ip[0].ig";
connectAttr "lip_geoShape3Orig.o" "skinCluster2.orggeom[0]";
connectAttr "lip_up.wm" "skinCluster2.ma[0]";
connectAttr "lip_up_01_l.wm" "skinCluster2.ma[1]";
connectAttr "lip_up_02_l.wm" "skinCluster2.ma[2]";
connectAttr "lip_up_03_l.wm" "skinCluster2.ma[3]";
connectAttr "lip_bottom.wm" "skinCluster2.ma[4]";
connectAttr "lip_bottom_01_l.wm" "skinCluster2.ma[5]";
connectAttr "lip_bottom_02_l.wm" "skinCluster2.ma[6]";
connectAttr "lip_bottom_03_l.wm" "skinCluster2.ma[7]";
connectAttr "lip_up_01_r.wm" "skinCluster2.ma[8]";
connectAttr "lip_up_02_r.wm" "skinCluster2.ma[9]";
connectAttr "lip_up_03_r.wm" "skinCluster2.ma[10]";
connectAttr "lip_bottom_01_r.wm" "skinCluster2.ma[11]";
connectAttr "lip_bottom_02_r.wm" "skinCluster2.ma[12]";
connectAttr "lip_bottom_03_r.wm" "skinCluster2.ma[13]";
connectAttr "jaw.wm" "skinCluster2.ma[14]";
connectAttr "lip_up.liw" "skinCluster2.lw[0]";
connectAttr "lip_up_01_l.liw" "skinCluster2.lw[1]";
connectAttr "lip_up_02_l.liw" "skinCluster2.lw[2]";
connectAttr "lip_up_03_l.liw" "skinCluster2.lw[3]";
connectAttr "lip_bottom.liw" "skinCluster2.lw[4]";
connectAttr "lip_bottom_01_l.liw" "skinCluster2.lw[5]";
connectAttr "lip_bottom_02_l.liw" "skinCluster2.lw[6]";
connectAttr "lip_bottom_03_l.liw" "skinCluster2.lw[7]";
connectAttr "lip_up_01_r.liw" "skinCluster2.lw[8]";
connectAttr "lip_up_02_r.liw" "skinCluster2.lw[9]";
connectAttr "lip_up_03_r.liw" "skinCluster2.lw[10]";
connectAttr "lip_bottom_01_r.liw" "skinCluster2.lw[11]";
connectAttr "lip_bottom_02_r.liw" "skinCluster2.lw[12]";
connectAttr "lip_bottom_03_r.liw" "skinCluster2.lw[13]";
connectAttr "jaw.liw" "skinCluster2.lw[14]";
connectAttr "lip_up.obcc" "skinCluster2.ifcl[0]";
connectAttr "lip_up_01_l.obcc" "skinCluster2.ifcl[1]";
connectAttr "lip_up_02_l.obcc" "skinCluster2.ifcl[2]";
connectAttr "lip_up_03_l.obcc" "skinCluster2.ifcl[3]";
connectAttr "lip_bottom.obcc" "skinCluster2.ifcl[4]";
connectAttr "lip_bottom_01_l.obcc" "skinCluster2.ifcl[5]";
connectAttr "lip_bottom_02_l.obcc" "skinCluster2.ifcl[6]";
connectAttr "lip_bottom_03_l.obcc" "skinCluster2.ifcl[7]";
connectAttr "lip_up_01_r.obcc" "skinCluster2.ifcl[8]";
connectAttr "lip_up_02_r.obcc" "skinCluster2.ifcl[9]";
connectAttr "lip_up_03_r.obcc" "skinCluster2.ifcl[10]";
connectAttr "lip_bottom_01_r.obcc" "skinCluster2.ifcl[11]";
connectAttr "lip_bottom_02_r.obcc" "skinCluster2.ifcl[12]";
connectAttr "lip_bottom_03_r.obcc" "skinCluster2.ifcl[13]";
connectAttr "jaw.obcc" "skinCluster2.ifcl[14]";
connectAttr "bindPose1.msg" "skinCluster2.bp";
connectAttr "mouth_master_ctrl.m" "mouth_master_ctrl_matrixSum.i[0]";
connectAttr "mouth_master_ctrl_dst.m" "mouth_master_ctrl_matrixSum.i[1]";
connectAttr "mouth_master_ctrl_offset.m" "mouth_master_ctrl_matrixSum.i[2]";
connectAttr "mouth_master_ctrl.s" "mouth_master_ctrl_composeScaleMatrix_cm.is";
connectAttr "mouth_master_ctrl_composeScaleMatrix_cm.omat" "mouth_master_ctrl_inverseScaleMatrix_im.imat"
		;
connectAttr "jaw_ctrl.m" "jaw_ctrl_matrixSum.i[0]";
connectAttr "jaw_ctrl_dst.m" "jaw_ctrl_matrixSum.i[1]";
connectAttr "jaw_ctrl_offset.m" "jaw_ctrl_matrixSum.i[2]";
connectAttr "lip_l_main_ctrl.m" "lip_l_main_ctrl_matrixSum.i[0]";
connectAttr "lip_l_main_ctrl_dst.m" "lip_l_main_ctrl_matrixSum.i[1]";
connectAttr "lip_l_main_ctrl_offset.m" "lip_l_main_ctrl_matrixSum.i[2]";
connectAttr "lip_r_main_ctrl.m" "lip_r_main_ctrl_matrixSum.i[0]";
connectAttr "lip_r_main_ctrl_dst.m" "lip_r_main_ctrl_matrixSum.i[1]";
connectAttr "lip_r_main_ctrl_offset.m" "lip_r_main_ctrl_matrixSum.i[2]";
connectAttr "lip_up_main_ctrl.m" "lip_up_main_ctrl_matrixSum.i[0]";
connectAttr "lip_up_main_ctrl_dst.m" "lip_up_main_ctrl_matrixSum.i[1]";
connectAttr "lip_up_main_ctrl_offset.m" "lip_up_main_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_main_ctrl.m" "lip_bottom_main_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_main_ctrl_dst.m" "lip_bottom_main_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_main_ctrl_offset.m" "lip_bottom_main_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_ctrl.m" "lip_up_ctrl_matrixSum.i[0]";
connectAttr "lip_up_ctrl_dst.m" "lip_up_ctrl_matrixSum.i[1]";
connectAttr "lip_up_ctrl_offset.m" "lip_up_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_ctrl.m" "lip_bottom_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_ctrl_dst.m" "lip_bottom_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_ctrl_offset.m" "lip_bottom_ctrl_matrixSum.i[2]";
connectAttr "lip_up_01_l_ctrl.m" "lip_up_01_l_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_l_ctrl_dst.m" "lip_up_01_l_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.m" "lip_up_01_l_ctrl_matrixSum.i[2]";
connectAttr "lip_up_02_l_ctrl.m" "lip_up_02_l_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_l_ctrl_dst.m" "lip_up_02_l_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.m" "lip_up_02_l_ctrl_matrixSum.i[2]";
connectAttr "lip_up_03_l_ctrl.m" "lip_up_03_l_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_l_ctrl_dst.m" "lip_up_03_l_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.m" "lip_up_03_l_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_01_l_ctrl.m" "lip_bottom_01_l_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_01_l_ctrl_dst.m" "lip_bottom_01_l_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_01_l_ctrl_offset.m" "lip_bottom_01_l_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl.m" "lip_bottom_02_l_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_02_l_ctrl_dst.m" "lip_bottom_02_l_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_02_l_ctrl_offset.m" "lip_bottom_02_l_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl.m" "lip_bottom_03_l_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_03_l_ctrl_dst.m" "lip_bottom_03_l_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_03_l_ctrl_offset.m" "lip_bottom_03_l_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_01_r_ctrl.m" "lip_up_01_r_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_r_ctrl_dst.m" "lip_up_01_r_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.m" "lip_up_01_r_ctrl_matrixSum.i[2]";
connectAttr "lip_up_02_r_ctrl.m" "lip_up_02_r_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_r_ctrl_dst.m" "lip_up_02_r_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.m" "lip_up_02_r_ctrl_matrixSum.i[2]";
connectAttr "lip_up_03_r_ctrl.m" "lip_up_03_r_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_r_ctrl_dst.m" "lip_up_03_r_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.m" "lip_up_03_r_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_01_r_ctrl.m" "lip_bottom_01_r_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_01_r_ctrl_dst.m" "lip_bottom_01_r_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_01_r_ctrl_offset.m" "lip_bottom_01_r_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl.m" "lip_bottom_02_r_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_02_r_ctrl_dst.m" "lip_bottom_02_r_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_02_r_ctrl_offset.m" "lip_bottom_02_r_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl.m" "lip_bottom_03_r_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_03_r_ctrl_dst.m" "lip_bottom_03_r_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_03_r_ctrl_offset.m" "lip_bottom_03_r_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_sdk_ctrl.m" "lip_up_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_sdk_ctrl_dst.m" "lip_up_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_sdk_ctrl_offset.m" "lip_up_sdk_ctrl_matrixSum.i[2]";
connectAttr "lip_up_01_l_sdk_ctrl.m" "lip_up_01_l_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_l_sdk_ctrl_dst.m" "lip_up_01_l_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_l_sdk_ctrl_offset.m" "lip_up_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_02_l_sdk_ctrl.m" "lip_up_02_l_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_l_sdk_ctrl_dst.m" "lip_up_02_l_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_l_sdk_ctrl_offset.m" "lip_up_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_03_l_sdk_ctrl.m" "lip_up_03_l_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_l_sdk_ctrl_dst.m" "lip_up_03_l_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_l_sdk_ctrl_offset.m" "lip_up_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_sdk_ctrl.m" "lip_bottom_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_bottom_sdk_ctrl_dst.m" "lip_bottom_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_bottom_sdk_ctrl_offset.m" "lip_bottom_sdk_ctrl_matrixSum.i[2]";
connectAttr "lip_bottom_01_l_sdk_ctrl.m" "lip_bottom_01_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_01_l_sdk_ctrl_dst.m" "lip_bottom_01_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_01_l_sdk_ctrl_offset.m" "lip_bottom_01_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl.m" "lip_bottom_02_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_dst.m" "lip_bottom_02_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_02_l_sdk_ctrl_offset.m" "lip_bottom_02_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl.m" "lip_bottom_03_l_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_dst.m" "lip_bottom_03_l_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_03_l_sdk_ctrl_offset.m" "lip_bottom_03_l_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_01_r_sdk_ctrl.m" "lip_up_01_r_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_01_r_sdk_ctrl_dst.m" "lip_up_01_r_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_01_r_sdk_ctrl_offset.m" "lip_up_01_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_02_r_sdk_ctrl.m" "lip_up_02_r_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_02_r_sdk_ctrl_dst.m" "lip_up_02_r_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_02_r_sdk_ctrl_offset.m" "lip_up_02_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_up_03_r_sdk_ctrl.m" "lip_up_03_r_sdk_ctrl_matrixSum.i[0]";
connectAttr "lip_up_03_r_sdk_ctrl_dst.m" "lip_up_03_r_sdk_ctrl_matrixSum.i[1]";
connectAttr "lip_up_03_r_sdk_ctrl_offset.m" "lip_up_03_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl.m" "lip_bottom_01_r_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl_dst.m" "lip_bottom_01_r_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_01_r_sdk_ctrl_offset.m" "lip_bottom_01_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl.m" "lip_bottom_02_r_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_dst.m" "lip_bottom_02_r_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_02_r_sdk_ctrl_offset.m" "lip_bottom_02_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl.m" "lip_bottom_03_r_sdk_ctrl_matrixSum.i[0]"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_dst.m" "lip_bottom_03_r_sdk_ctrl_matrixSum.i[1]"
		;
connectAttr "lip_bottom_03_r_sdk_ctrl_offset.m" "lip_bottom_03_r_sdk_ctrl_matrixSum.i[2]"
		;
connectAttr "jaw_sdk_ctrl.m" "jaw_sdk_ctrl_matrixSum.i[0]";
connectAttr "jaw_sdk_ctrl_dst.m" "jaw_sdk_ctrl_matrixSum.i[1]";
connectAttr "jaw_sdk_ctrl_offset.m" "jaw_sdk_ctrl_matrixSum.i[2]";
connectAttr "jaw_tip_sdk_ctrl.m" "jaw_tip_sdk_ctrl_matrixSum.i[0]";
connectAttr "jaw_tip_sdk_ctrl_dst.m" "jaw_tip_sdk_ctrl_matrixSum.i[1]";
connectAttr "jaw_tip_sdk_ctrl_offset.m" "jaw_tip_sdk_ctrl_matrixSum.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_ctrl_jaw_mm.o" "lip_up_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition9.of" "lip_up_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition9._cnd";
connectAttr "lip_up_ctrl.wtJaw" "floatCondition9._fb";
connectAttr "lip_up_sdk_ctrl.m" "lip_up_ctrl_result_mm.i[0]";
connectAttr "lip_up_ctrl_lerpMatJaw_lm.output" "lip_up_ctrl_result_mm.i[1]";
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_ctrl_result_mm.i[2]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_result_mm.i[3]";
connectAttr "lip_up_ctrl_result_mm.o" "lip_up_ctrl_result_dm.imat";
connectAttr "lip_up_ctrl_jaw_R_mm1.tmat" "lip_up_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_ctrl_jaw_R_mm.o" "lip_up_ctrl_lerpMatJaw_R_lm.input2";
connectAttr "floatCondition10.of" "lip_up_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition10._cnd";
connectAttr "lip_up_ctrl.wtJaw" "floatCondition10._fb";
connectAttr "lip_up_sdk_ctrl.m" "lip_up_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_ctrl_lerpMatJaw_R_lm.output" "lip_up_ctrl_result_R_mm.i[1]";
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_ctrl_result_R_mm.i[2]";
connectAttr "lip_up_ctrl_offset.im" "lip_up_ctrl_result_R_mm.i[3]";
connectAttr "lip_up_ctrl_result_R_mm.o" "lip_up_ctrl_result_R_dm.imat";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_ctrl_jaw_mm.o" "lip_bottom_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition11.of" "lip_bottom_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition11._cnd";
connectAttr "lip_bottom_ctrl.wtJaw" "floatCondition11._fb";
connectAttr "lip_bottom_sdk_ctrl.m" "lip_bottom_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_ctrl_lerpMatJaw_lm.output" "lip_bottom_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_ctrl_result_mm.i[2]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_result_mm.i[3]";
connectAttr "lip_bottom_ctrl_result_mm.o" "lip_bottom_ctrl_result_dm.imat";
connectAttr "lip_bottom_ctrl_jaw_R_mm1.tmat" "lip_bottom_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_ctrl_jaw_R_mm.o" "lip_bottom_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition12.of" "lip_bottom_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition12._cnd";
connectAttr "lip_bottom_ctrl.wtJaw" "floatCondition12._fb";
connectAttr "lip_bottom_sdk_ctrl.m" "lip_bottom_ctrl_result_R_mm.i[0]";
connectAttr "lip_bottom_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_ctrl_result_R_mm.i[2]";
connectAttr "lip_bottom_ctrl_offset.im" "lip_bottom_ctrl_result_R_mm.i[3]";
connectAttr "lip_bottom_ctrl_result_R_mm.o" "lip_bottom_ctrl_result_R_dm.imat";
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_01_l_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_mainTop_mm.i[2]";
connectAttr "lip_l_main_ctrl.matrixSum" "lip_up_01_l_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_01_l_ctrl_mainTop_mm.o" "lip_up_01_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_01_l_ctrl_mainCorner_mm.o" "lip_up_01_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_01_l_ctrl.wtCorner" "lip_up_01_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_01_l_ctrl_jaw_mm.o" "lip_up_01_l_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition13.of" "lip_up_01_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition13._cnd";
connectAttr "lip_up_01_l_ctrl.wtJaw" "floatCondition13._fb";
connectAttr "lip_up_01_l_sdk_ctrl.m" "lip_up_01_l_ctrl_result_mm.i[0]";
connectAttr "lip_up_01_l_ctrl_lerpMatJaw_lm.output" "lip_up_01_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_01_l_ctrl_result_mm.o" "lip_up_01_l_ctrl_result_dm.imat";
connectAttr "lip_up_01_l_ctrl_jaw_R_mm1.tmat" "lip_up_01_l_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_offset.im" "lip_up_01_l_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_01_l_ctrl_jaw_R_mm.o" "lip_up_01_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition14.of" "lip_up_01_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition14._cnd";
connectAttr "lip_up_01_l_ctrl.wtJaw" "floatCondition14._fb";
connectAttr "lip_up_01_l_sdk_ctrl.m" "lip_up_01_l_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_01_l_ctrl_lerpMatJaw_R_lm.output" "lip_up_01_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_01_l_ctrl_result_R_mm.o" "lip_up_01_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_02_l_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_mainTop_mm.i[2]";
connectAttr "lip_l_main_ctrl.matrixSum" "lip_up_02_l_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_02_l_ctrl_mainTop_mm.o" "lip_up_02_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_02_l_ctrl_mainCorner_mm.o" "lip_up_02_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_02_l_ctrl.wtCorner" "lip_up_02_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_02_l_ctrl_jaw_mm.o" "lip_up_02_l_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition15.of" "lip_up_02_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition15._cnd";
connectAttr "lip_up_02_l_ctrl.wtJaw" "floatCondition15._fb";
connectAttr "lip_up_02_l_sdk_ctrl.m" "lip_up_02_l_ctrl_result_mm.i[0]";
connectAttr "lip_up_02_l_ctrl_lerpMatJaw_lm.output" "lip_up_02_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_02_l_ctrl_result_mm.o" "lip_up_02_l_ctrl_result_dm.imat";
connectAttr "lip_up_02_l_ctrl_jaw_R_mm1.tmat" "lip_up_02_l_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_offset.im" "lip_up_02_l_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_02_l_ctrl_jaw_R_mm.o" "lip_up_02_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition16.of" "lip_up_02_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition16._cnd";
connectAttr "lip_up_02_l_ctrl.wtJaw" "floatCondition16._fb";
connectAttr "lip_up_02_l_sdk_ctrl.m" "lip_up_02_l_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_02_l_ctrl_lerpMatJaw_R_lm.output" "lip_up_02_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_02_l_ctrl_result_R_mm.o" "lip_up_02_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_03_l_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_mainTop_mm.i[2]";
connectAttr "lip_l_main_ctrl.matrixSum" "lip_up_03_l_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_03_l_ctrl_mainTop_mm.o" "lip_up_03_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_03_l_ctrl_mainCorner_mm.o" "lip_up_03_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_03_l_ctrl.wtCorner" "lip_up_03_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_03_l_ctrl_jaw_mm.o" "lip_up_03_l_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition17.of" "lip_up_03_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition17._cnd";
connectAttr "lip_up_03_l_ctrl.wtJaw" "floatCondition17._fb";
connectAttr "lip_up_03_l_sdk_ctrl.m" "lip_up_03_l_ctrl_result_mm.i[0]";
connectAttr "lip_up_03_l_ctrl_lerpMatJaw_lm.output" "lip_up_03_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_03_l_ctrl_result_mm.o" "lip_up_03_l_ctrl_result_dm.imat";
connectAttr "lip_up_03_l_ctrl_jaw_R_mm1.tmat" "lip_up_03_l_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_offset.im" "lip_up_03_l_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_03_l_ctrl_jaw_R_mm.o" "lip_up_03_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition18.of" "lip_up_03_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition18._cnd";
connectAttr "lip_up_03_l_ctrl.wtJaw" "floatCondition18._fb";
connectAttr "lip_up_03_l_sdk_ctrl.m" "lip_up_03_l_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_03_l_ctrl_lerpMatJaw_R_lm.output" "lip_up_03_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_03_l_ctrl_result_R_mm.o" "lip_up_03_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_01_l_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_l_main_ctrl.matrixSum" "lip_bottom_01_l_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_mainTop_mm.o" "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_01_l_ctrl_mainCorner_mm.o" "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_01_l_ctrl.wtCorner" "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_01_l_ctrl_jaw_mm.o" "lip_bottom_01_l_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition19.of" "lip_bottom_01_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition19._cnd";
connectAttr "lip_bottom_01_l_ctrl.wtJaw" "floatCondition19._fb";
connectAttr "lip_bottom_01_l_sdk_ctrl.m" "lip_bottom_01_l_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_01_l_ctrl_lerpMatJaw_lm.output" "lip_bottom_01_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_result_mm.o" "lip_bottom_01_l_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl_jaw_R_mm1.tmat" "lip_bottom_01_l_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_offset.im" "lip_bottom_01_l_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_01_l_ctrl_jaw_R_mm.o" "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition20.of" "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition20._cnd";
connectAttr "lip_bottom_01_l_ctrl.wtJaw" "floatCondition20._fb";
connectAttr "lip_bottom_01_l_sdk_ctrl.m" "lip_bottom_01_l_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_01_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_result_R_mm.o" "lip_bottom_01_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_02_l_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_l_main_ctrl.matrixSum" "lip_bottom_02_l_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_mainTop_mm.o" "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_02_l_ctrl_mainCorner_mm.o" "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_02_l_ctrl.wtCorner" "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_02_l_ctrl_jaw_mm.o" "lip_bottom_02_l_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition21.of" "lip_bottom_02_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition21._cnd";
connectAttr "lip_bottom_02_l_ctrl.wtJaw" "floatCondition21._fb";
connectAttr "lip_bottom_02_l_sdk_ctrl.m" "lip_bottom_02_l_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_02_l_ctrl_lerpMatJaw_lm.output" "lip_bottom_02_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_result_mm.o" "lip_bottom_02_l_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl_jaw_R_mm1.tmat" "lip_bottom_02_l_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_offset.im" "lip_bottom_02_l_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_02_l_ctrl_jaw_R_mm.o" "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition22.of" "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition22._cnd";
connectAttr "lip_bottom_02_l_ctrl.wtJaw" "floatCondition22._fb";
connectAttr "lip_bottom_02_l_sdk_ctrl.m" "lip_bottom_02_l_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_02_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_result_R_mm.o" "lip_bottom_02_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_03_l_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_l_main_ctrl.matrixSum" "lip_bottom_03_l_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_mainTop_mm.o" "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_03_l_ctrl_mainCorner_mm.o" "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_03_l_ctrl.wtCorner" "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_l_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_03_l_ctrl_jaw_mm.o" "lip_bottom_03_l_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition23.of" "lip_bottom_03_l_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition23._cnd";
connectAttr "lip_bottom_03_l_ctrl.wtJaw" "floatCondition23._fb";
connectAttr "lip_bottom_03_l_sdk_ctrl.m" "lip_bottom_03_l_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_03_l_ctrl_lerpMatJaw_lm.output" "lip_bottom_03_l_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_l_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_result_mm.o" "lip_bottom_03_l_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl_jaw_R_mm1.tmat" "lip_bottom_03_l_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_offset.im" "lip_bottom_03_l_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_l_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_03_l_ctrl_jaw_R_mm.o" "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition24.of" "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition24._cnd";
connectAttr "lip_bottom_03_l_ctrl.wtJaw" "floatCondition24._fb";
connectAttr "lip_bottom_03_l_sdk_ctrl.m" "lip_bottom_03_l_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_03_l_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_l_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_result_R_mm.o" "lip_bottom_03_l_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_01_r_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_mainTop_mm.i[2]";
connectAttr "lip_r_main_ctrl.matrixSum" "lip_up_01_r_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_01_r_ctrl_mainTop_mm.o" "lip_up_01_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_01_r_ctrl_mainCorner_mm.o" "lip_up_01_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_01_r_ctrl.wtCorner" "lip_up_01_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_01_r_ctrl_jaw_mm.o" "lip_up_01_r_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition25.of" "lip_up_01_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition25._cnd";
connectAttr "lip_up_01_r_ctrl.wtJaw" "floatCondition25._fb";
connectAttr "lip_up_01_r_sdk_ctrl.m" "lip_up_01_r_ctrl_result_mm.i[0]";
connectAttr "lip_up_01_r_ctrl_lerpMatJaw_lm.output" "lip_up_01_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_01_r_ctrl_result_mm.o" "lip_up_01_r_ctrl_result_dm.imat";
connectAttr "lip_up_01_r_ctrl_jaw_R_mm1.tmat" "lip_up_01_r_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_offset.im" "lip_up_01_r_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_01_r_ctrl_jaw_R_mm.o" "lip_up_01_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition26.of" "lip_up_01_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition26._cnd";
connectAttr "lip_up_01_r_ctrl.wtJaw" "floatCondition26._fb";
connectAttr "lip_up_01_r_sdk_ctrl.m" "lip_up_01_r_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_01_r_ctrl_lerpMatJaw_R_lm.output" "lip_up_01_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_01_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_01_r_ctrl_result_R_mm.o" "lip_up_01_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_02_r_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_mainTop_mm.i[2]";
connectAttr "lip_r_main_ctrl.matrixSum" "lip_up_02_r_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_02_r_ctrl_mainTop_mm.o" "lip_up_02_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_02_r_ctrl_mainCorner_mm.o" "lip_up_02_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_02_r_ctrl.wtCorner" "lip_up_02_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_02_r_ctrl_jaw_mm.o" "lip_up_02_r_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition27.of" "lip_up_02_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition27._cnd";
connectAttr "lip_up_02_r_ctrl.wtJaw" "floatCondition27._fb";
connectAttr "lip_up_02_r_sdk_ctrl.m" "lip_up_02_r_ctrl_result_mm.i[0]";
connectAttr "lip_up_02_r_ctrl_lerpMatJaw_lm.output" "lip_up_02_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_02_r_ctrl_result_mm.o" "lip_up_02_r_ctrl_result_dm.imat";
connectAttr "lip_up_02_r_ctrl_jaw_R_mm1.tmat" "lip_up_02_r_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_offset.im" "lip_up_02_r_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_02_r_ctrl_jaw_R_mm.o" "lip_up_02_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition28.of" "lip_up_02_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition28._cnd";
connectAttr "lip_up_02_r_ctrl.wtJaw" "floatCondition28._fb";
connectAttr "lip_up_02_r_sdk_ctrl.m" "lip_up_02_r_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_02_r_ctrl_lerpMatJaw_R_lm.output" "lip_up_02_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_02_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_02_r_ctrl_result_R_mm.o" "lip_up_02_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_up_main_ctrl.matrixSum" "lip_up_03_r_ctrl_mainTop_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_mainTop_mm.i[2]";
connectAttr "lip_r_main_ctrl.matrixSum" "lip_up_03_r_ctrl_mainCorner_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_mainCorner_mm.i[2]";
connectAttr "lip_up_03_r_ctrl_mainTop_mm.o" "lip_up_03_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_up_03_r_ctrl_mainCorner_mm.o" "lip_up_03_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_up_03_r_ctrl.wtCorner" "lip_up_03_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_up_03_r_ctrl_jaw_mm.o" "lip_up_03_r_ctrl_lerpMatJaw_lm.input2";
connectAttr "floatCondition29.of" "lip_up_03_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition29._cnd";
connectAttr "lip_up_03_r_ctrl.wtJaw" "floatCondition29._fb";
connectAttr "lip_up_03_r_sdk_ctrl.m" "lip_up_03_r_ctrl_result_mm.i[0]";
connectAttr "lip_up_03_r_ctrl_lerpMatJaw_lm.output" "lip_up_03_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_up_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_up_03_r_ctrl_result_mm.o" "lip_up_03_r_ctrl_result_dm.imat";
connectAttr "lip_up_03_r_ctrl_jaw_R_mm1.tmat" "lip_up_03_r_ctrl_jaw_R_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_offset.im" "lip_up_03_r_ctrl_jaw_R_mm.i[2]";
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_up_03_r_ctrl_jaw_R_mm.o" "lip_up_03_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition30.of" "lip_up_03_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition30._cnd";
connectAttr "lip_up_03_r_ctrl.wtJaw" "floatCondition30._fb";
connectAttr "lip_up_03_r_sdk_ctrl.m" "lip_up_03_r_ctrl_result_R_mm.i[0]";
connectAttr "lip_up_03_r_ctrl_lerpMatJaw_R_lm.output" "lip_up_03_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_up_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_up_03_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_up_03_r_ctrl_result_R_mm.o" "lip_up_03_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_01_r_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_r_main_ctrl.matrixSum" "lip_bottom_01_r_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_mainTop_mm.o" "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_01_r_ctrl_mainCorner_mm.o" "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_01_r_ctrl.wtCorner" "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_01_r_ctrl_jaw_mm.o" "lip_bottom_01_r_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition31.of" "lip_bottom_01_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition31._cnd";
connectAttr "lip_bottom_01_r_ctrl.wtJaw" "floatCondition31._fb";
connectAttr "lip_bottom_01_r_sdk_ctrl.m" "lip_bottom_01_r_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_01_r_ctrl_lerpMatJaw_lm.output" "lip_bottom_01_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_result_mm.o" "lip_bottom_01_r_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl_jaw_R_mm1.tmat" "lip_bottom_01_r_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_offset.im" "lip_bottom_01_r_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_01_r_ctrl_jaw_R_mm.o" "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition32.of" "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition32._cnd";
connectAttr "lip_bottom_01_r_ctrl.wtJaw" "floatCondition32._fb";
connectAttr "lip_bottom_01_r_sdk_ctrl.m" "lip_bottom_01_r_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_01_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_01_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_result_R_mm.o" "lip_bottom_01_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_02_r_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_r_main_ctrl.matrixSum" "lip_bottom_02_r_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_mainTop_mm.o" "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_02_r_ctrl_mainCorner_mm.o" "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_02_r_ctrl.wtCorner" "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_02_r_ctrl_jaw_mm.o" "lip_bottom_02_r_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition33.of" "lip_bottom_02_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition33._cnd";
connectAttr "lip_bottom_02_r_ctrl.wtJaw" "floatCondition33._fb";
connectAttr "lip_bottom_02_r_sdk_ctrl.m" "lip_bottom_02_r_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_02_r_ctrl_lerpMatJaw_lm.output" "lip_bottom_02_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_result_mm.o" "lip_bottom_02_r_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl_jaw_R_mm1.tmat" "lip_bottom_02_r_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_offset.im" "lip_bottom_02_r_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_02_r_ctrl_jaw_R_mm.o" "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition34.of" "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition34._cnd";
connectAttr "lip_bottom_02_r_ctrl.wtJaw" "floatCondition34._fb";
connectAttr "lip_bottom_02_r_sdk_ctrl.m" "lip_bottom_02_r_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_02_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_02_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_result_R_mm.o" "lip_bottom_02_r_ctrl_result_R_dm.imat"
		;
connectAttr "lip_bottom_main_ctrl.matrixSum" "lip_bottom_03_r_ctrl_mainTop_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_mainTop_mm.i[2]"
		;
connectAttr "lip_r_main_ctrl.matrixSum" "lip_bottom_03_r_ctrl_mainCorner_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_mainCorner_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_mainTop_mm.o" "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.input1"
		;
connectAttr "lip_bottom_03_r_ctrl_mainCorner_mm.o" "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.input2"
		;
connectAttr "lip_bottom_03_r_ctrl.wtCorner" "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.alpha"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_r_ctrl_jaw_mm.i[1]";
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_jaw_mm.i[2]";
connectAttr "lip_bottom_03_r_ctrl_jaw_mm.o" "lip_bottom_03_r_ctrl_lerpMatJaw_lm.input2"
		;
connectAttr "floatCondition35.of" "lip_bottom_03_r_ctrl_lerpMatJaw_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition35._cnd";
connectAttr "lip_bottom_03_r_ctrl.wtJaw" "floatCondition35._fb";
connectAttr "lip_bottom_03_r_sdk_ctrl.m" "lip_bottom_03_r_ctrl_result_mm.i[0]";
connectAttr "lip_bottom_03_r_ctrl_lerpMatJaw_lm.output" "lip_bottom_03_r_ctrl_result_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_r_ctrl_result_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_result_mm.o" "lip_bottom_03_r_ctrl_result_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl_jaw_R_mm1.tmat" "lip_bottom_03_r_ctrl_jaw_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_offset.im" "lip_bottom_03_r_ctrl_jaw_R_mm.i[2]"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_r_ctrl_jaw_R_mm1.imat";
connectAttr "lip_bottom_03_r_ctrl_jaw_R_mm.o" "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm.input2"
		;
connectAttr "floatCondition36.of" "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm.alpha";
connectAttr "jaw_ctrl.fixLip" "floatCondition36._cnd";
connectAttr "lip_bottom_03_r_ctrl.wtJaw" "floatCondition36._fb";
connectAttr "lip_bottom_03_r_sdk_ctrl.m" "lip_bottom_03_r_ctrl_result_R_mm.i[0]"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpMatJaw_R_lm.output" "lip_bottom_03_r_ctrl_result_R_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpMatTopCorner_lm.output" "lip_bottom_03_r_ctrl_result_R_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_result_R_mm.o" "lip_bottom_03_r_ctrl_result_R_dm.imat"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_ctrl_constrainS_mm.i[1]";
connectAttr "lip_up_ctrl_constrainS_mm.o" "lip_up_ctrl_constrainS_dm.imat";
connectAttr "lip_up_ctrl_constrainS_dm.os" "lip_up_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_ctrl.s" "lip_up_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_ctrl_multiplyScaleJawTweak_md.o" "lip_up_ctrl_multiplyScaleJawTweakMain_md.i1"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_ctrl_multiplyScaleJawTweakMain_md.i2";
connectAttr "lip_up_ctrl_multiplyScaleJawTweakMain_md.o" "lip_up_ctrl_constrainS_md.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_ctrl_constrainS_md.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_ctrl_constrainS_mm.i[1]";
connectAttr "lip_bottom_ctrl_constrainS_mm.o" "lip_bottom_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_ctrl_constrainS_dm.os" "lip_bottom_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_ctrl.s" "lip_bottom_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_bottom_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_ctrl_multiplyScaleJawTweakMain_md.i1"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_ctrl_multiplyScaleJawTweakMain_md.i2"
		;
connectAttr "lip_bottom_ctrl_multiplyScaleJawTweakMain_md.o" "lip_bottom_ctrl_constrainS_md.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_ctrl_constrainS_md.i2";
connectAttr "lip_up_ctrl.matrixSum" "lip_up_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_ctrl_constrainR_mm.o" "lip_up_ctrl_constrainR_dm.imat";
connectAttr "lip_bottom_ctrl.matrixSum" "lip_bottom_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_ctrl_constrainR_mm.o" "lip_bottom_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_ctrl.matrixSum" "lip_up_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_ctrl_constrainT_mm.o" "lip_up_ctrl_constrainT_dm.imat";
connectAttr "lip_bottom_ctrl.matrixSum" "lip_bottom_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_ctrl_constrainT_mm.i[1]";
connectAttr "lip_bottom_ctrl_constrainT_mm.o" "lip_bottom_ctrl_constrainT_dm.imat"
		;
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_01_l_ctrl_constrainS_mm.o" "lip_up_01_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_01_l_ctrl_constrainS_dm.os" "lip_up_01_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_01_l_ctrl.s" "lip_up_01_l_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_01_l_ctrl.wtCorner" "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_01_l_ctrl_multiplyScaleJawTweak_md.o" "lip_up_01_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_01_l_ctrl_lerpScaleTopCorner_lv.output" "lip_up_01_l_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_01_l_ctrl_constrainS_md.o" "lip_up_01_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_01_l_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_02_l_ctrl_constrainS_mm.o" "lip_up_02_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_02_l_ctrl_constrainS_dm.os" "lip_up_02_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_02_l_ctrl.s" "lip_up_02_l_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_02_l_ctrl.wtCorner" "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_02_l_ctrl_multiplyScaleJawTweak_md.o" "lip_up_02_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_02_l_ctrl_lerpScaleTopCorner_lv.output" "lip_up_02_l_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_02_l_ctrl_constrainS_md.o" "lip_up_02_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_02_l_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_03_l_ctrl_constrainS_mm.o" "lip_up_03_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_03_l_ctrl_constrainS_dm.os" "lip_up_03_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_03_l_ctrl.s" "lip_up_03_l_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_03_l_ctrl.wtCorner" "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_03_l_ctrl_multiplyScaleJawTweak_md.o" "lip_up_03_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_03_l_ctrl_lerpScaleTopCorner_lv.output" "lip_up_03_l_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_03_l_ctrl_constrainS_md.o" "lip_up_03_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_03_l_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_mm.o" "lip_bottom_01_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_dm.os" "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_01_l_ctrl.s" "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_01_l_ctrl.wtCorner" "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_01_l_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_01_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_01_l_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_01_l_ctrl_constrainS_md.i2"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainS_md.o" "lip_bottom_01_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_01_l_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainS_mm.o" "lip_bottom_02_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainS_dm.os" "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_02_l_ctrl.s" "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_02_l_ctrl.wtCorner" "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_02_l_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_02_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_02_l_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_02_l_ctrl_constrainS_md.i2"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainS_md.o" "lip_bottom_02_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_02_l_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainS_mm.o" "lip_bottom_03_l_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainS_dm.os" "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_03_l_ctrl.s" "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_03_l_ctrl.wtCorner" "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_l_main_ctrl.s" "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_03_l_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_03_l_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_03_l_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_03_l_ctrl_constrainS_md.i2"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainS_md.o" "lip_bottom_03_l_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_03_l_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_01_r_ctrl_constrainS_mm.o" "lip_up_01_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_01_r_ctrl_constrainS_dm.os" "lip_up_01_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_01_r_ctrl.s" "lip_up_01_r_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_01_r_ctrl.wtCorner" "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_01_r_ctrl_multiplyScaleJawTweak_md.o" "lip_up_01_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_01_r_ctrl_lerpScaleTopCorner_lv.output" "lip_up_01_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_01_r_ctrl_constrainS_md.o" "lip_up_01_r_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_01_r_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_02_r_ctrl_constrainS_mm.o" "lip_up_02_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_02_r_ctrl_constrainS_dm.os" "lip_up_02_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_02_r_ctrl.s" "lip_up_02_r_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_02_r_ctrl.wtCorner" "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_02_r_ctrl_multiplyScaleJawTweak_md.o" "lip_up_02_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_02_r_ctrl_lerpScaleTopCorner_lv.output" "lip_up_02_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_02_r_ctrl_constrainS_md.o" "lip_up_02_r_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_02_r_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainS_mm.i[2]";
connectAttr "lip_up_03_r_ctrl_constrainS_mm.o" "lip_up_03_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_up_03_r_ctrl_constrainS_dm.os" "lip_up_03_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_up_03_r_ctrl.s" "lip_up_03_r_ctrl_multiplyScaleJawTweak_md.i2";
connectAttr "lip_up_03_r_ctrl.wtCorner" "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_up_main_ctrl.s" "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.input2";
connectAttr "lip_up_03_r_ctrl_multiplyScaleJawTweak_md.o" "lip_up_03_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_up_03_r_ctrl_lerpScaleTopCorner_lv.output" "lip_up_03_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_up_03_r_ctrl_constrainS_md.o" "lip_up_03_r_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_up_03_r_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainS_mm.o" "lip_bottom_01_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainS_dm.os" "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_01_r_ctrl.s" "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_01_r_ctrl.wtCorner" "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_01_r_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_01_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_01_r_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_01_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainS_md.o" "lip_bottom_01_r_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_01_r_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainS_mm.o" "lip_bottom_02_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainS_dm.os" "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_02_r_ctrl.s" "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_02_r_ctrl.wtCorner" "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_02_r_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_02_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_02_r_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_02_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainS_md.o" "lip_bottom_02_r_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_02_r_ctrl_constrainS_md1.i2";
connectAttr "jaw_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainS_mm.i[1]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainS_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainS_mm.o" "lip_bottom_03_r_ctrl_constrainS_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainS_dm.os" "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md.i1"
		;
connectAttr "lip_bottom_03_r_ctrl.s" "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md.i2"
		;
connectAttr "lip_bottom_03_r_ctrl.wtCorner" "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.alpha"
		;
connectAttr "lip_bottom_main_ctrl.s" "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.input1"
		;
connectAttr "lip_r_main_ctrl.s" "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.input2"
		;
connectAttr "lip_bottom_03_r_ctrl_multiplyScaleJawTweak_md.o" "lip_bottom_03_r_ctrl_constrainS_md.i1"
		;
connectAttr "lip_bottom_03_r_ctrl_lerpScaleTopCorner_lv.output" "lip_bottom_03_r_ctrl_constrainS_md.i2"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainS_md.o" "lip_bottom_03_r_ctrl_constrainS_md1.i1"
		;
connectAttr "mouth_master_ctrl.s" "lip_bottom_03_r_ctrl_constrainS_md1.i2";
connectAttr "lip_up_01_l_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_01_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_01_l_ctrl_constrainR_mm.o" "lip_up_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_02_l_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_02_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_02_l_ctrl_constrainR_mm.o" "lip_up_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_03_l_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_03_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_03_l_ctrl_constrainR_mm.o" "lip_up_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_01_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainR_mm.o" "lip_bottom_01_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_02_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainR_mm.o" "lip_bottom_02_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_03_l_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainR_mm.o" "lip_bottom_03_l_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_01_r_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_01_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_01_r_ctrl_constrainR_mm.o" "lip_up_01_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_02_r_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_02_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_02_r_ctrl_constrainR_mm.o" "lip_up_02_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_03_r_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainR_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainR_mm.i[1]";
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_up_03_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_up_03_r_ctrl_constrainR_mm.o" "lip_up_03_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_01_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainR_mm.o" "lip_bottom_01_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_02_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainR_mm.o" "lip_bottom_02_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainR_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainR_mm.i[1]"
		;
connectAttr "mouth_master_ctrl_inverseScaleMatrix_im.omat" "lip_bottom_03_r_ctrl_constrainR_mm.i[2]"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainR_mm.o" "lip_bottom_03_r_ctrl_constrainR_dm.imat"
		;
connectAttr "lip_up_01_l_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_l_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_01_l_ctrl_constrainT_mm.o" "lip_up_01_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_02_l_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_l_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_02_l_ctrl_constrainT_mm.o" "lip_up_02_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_03_l_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_l_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_03_l_ctrl_constrainT_mm.o" "lip_up_03_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_01_l_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_l_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_01_l_ctrl_constrainT_mm.o" "lip_bottom_01_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_02_l_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_l_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_02_l_ctrl_constrainT_mm.o" "lip_bottom_02_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_03_l_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_l_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_03_l_ctrl_constrainT_mm.o" "lip_bottom_03_l_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_01_r_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_01_r_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_01_r_ctrl_constrainT_mm.o" "lip_up_01_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_02_r_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_02_r_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_02_r_ctrl_constrainT_mm.o" "lip_up_02_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_03_r_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainT_mm.i[0]";
connectAttr "mouth_master_ctrl.matrixSum" "lip_up_03_r_ctrl_constrainT_mm.i[1]";
connectAttr "lip_up_03_r_ctrl_constrainT_mm.o" "lip_up_03_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_01_r_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_01_r_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_01_r_ctrl_constrainT_mm.o" "lip_bottom_01_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_02_r_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_02_r_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_02_r_ctrl_constrainT_mm.o" "lip_bottom_02_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_bottom_03_r_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainT_mm.i[0]"
		;
connectAttr "mouth_master_ctrl.matrixSum" "lip_bottom_03_r_ctrl_constrainT_mm.i[1]"
		;
connectAttr "lip_bottom_03_r_ctrl_constrainT_mm.o" "lip_bottom_03_r_ctrl_constrainT_dm.imat"
		;
connectAttr "lip_up_02_r.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "lip_up_01_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn";
connectAttr "lip_up_03_r.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn";
connectAttr "lip_bottom.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn";
connectAttr "lip_bottom_02_r.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[4].dn";
connectAttr "lip_up_03_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[5].dn";
connectAttr "lip_up_01_r.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[6].dn";
connectAttr "jaw.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[7].dn";
connectAttr "lip_bottom_01_r.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[8].dn";
connectAttr "lip_up_02_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[9].dn";
connectAttr "lip_bottom_03_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[10].dn"
		;
connectAttr "lip_bottom_01_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[11].dn"
		;
connectAttr "lip_bottom_03_r.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[12].dn"
		;
connectAttr "lip_up.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[13].dn";
connectAttr "lip_bottom_02_l.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[14].dn"
		;
connectAttr "root.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[15].dn";
connectAttr "octagon_z.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[16].dn";
connectAttr "octagon_zShape.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[17].dn";
connectAttr "multMatrix2.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "lip_geoShape.iog" ":initialShadingGroup.dsm" -na;
// End of mouth.ma
