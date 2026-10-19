//Maya ASCII 2023 scene
//Name: fkChain.ma
//Last modified: Sat, Jun 20, 2026 11:37:22 PM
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
fileInfo "UUID" "098BBC29-4F9D-406A-2D25-C49D671D2789";
createNode transform -s -n "persp";
	rename -uid "F4AFA3AB-4517-3C8E-C99E-3283AD974C1E";
	setAttr ".v" no;
	setAttr ".t" -type "double3" -72.336540510158528 24.49681398060924 115.98744823969434 ;
	setAttr ".r" -type "double3" -9.3383527295735718 -40.20000000000276 -5.2051767785916457e-16 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "9E06EC1A-4D22-0D4B-1D8C-3CB20395BA02";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 165.66501001711845;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 31.900041628622873 -4.7499719093955228 1.3573200480993375 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "42294BED-47A4-234E-1F21-D3A113B7F6E9";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 26.820412998489957 1000.9114218485986 -30.004550153043454 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "D487C28C-45FC-0F7B-3C3F-DF9E6A2289E2";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 998.41161013271358;
	setAttr ".ow" 662.23939227182802;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".tp" -type "double3" 26.820412998489957 2.4998117158850732 -30.004550153043454 ;
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "6CAC672E-46AF-3C12-9E68-86962BEFA244";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 26.820412998489957 2.4998117158850732 1000.4521291198062 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "633470EA-4207-B394-49B7-C48F9A713A87";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1030.4566792728497;
	setAttr ".ow" 662.23939227182802;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".tp" -type "double3" 26.820412998489957 2.4998117158850732 -30.004550153043454 ;
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "37F41E96-4615-B82D-5FEC-DFA54BE8AF6C";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.5655935063738 2.4998117158850732 -30.004550153043454 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "834DDA56-4D1E-F035-B410-3A971DBDFB67";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 973.7451805078839;
	setAttr ".ow" 600.27941850210846;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".tp" -type "double3" 26.820412998489957 2.4998117158850732 -30.004550153043454 ;
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "root_ctrl";
	rename -uid "4E3862D6-4E8B-E36E-30B2-16B9277B159A";
createNode nurbsCurve -n "root_ctrlShape" -p "root_ctrl";
	rename -uid "9C499FB9-4B20-44A4-D3BB-518B8443BAF1";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		3 8 2 no 3
		13 -2 -1 0 1 2 3 4 5 6 7 8 9 10
		11
		13.230684460819617 8.1014576877356853e-16 -13.230684460819619
		1.1457191336987575e-15 1.1457191336987575e-15 -18.711013403970057
		-13.230684460819617 8.1014576877356834e-16 -13.230684460819615
		-18.711013403970064 5.9394282209781365e-32 -9.6998223897917299e-16
		-13.230684460819617 -8.1014576877356844e-16 13.230684460819617
		-1.874295009723704e-15 -1.1457191336987583e-15 18.711013403970068
		13.230684460819617 -8.1014576877356834e-16 13.230684460819615
		18.711013403970064 -1.5624131373447714e-31 2.5516142914554374e-15
		13.230684460819617 8.1014576877356853e-16 -13.230684460819619
		1.1457191336987575e-15 1.1457191336987575e-15 -18.711013403970057
		-13.230684460819617 8.1014576877356834e-16 -13.230684460819615
		;
createNode joint -n "chain:target_parent_ctrl_offset" -p "root_ctrl";
	rename -uid "A72D3759-4D00-2F75-F444-A786CF479083";
	setAttr ".t" -type "double3" 13.865388007503949 26.678691305304202 -5.8192453954286663 ;
	setAttr ".jo" -type "double3" -14.928150669204843 -41.132153236948405 -11.84542999247804 ;
	setAttr ".ds" 2;
createNode joint -n "chain:target_parent_ctrl_dst" -p "chain:target_parent_ctrl_offset";
	rename -uid "CCDDB70F-4318-02B3-121E-EB99332D1A07";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 0 -1.5543122344752192e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:target_parent_ctrl" -p "chain:target_parent_ctrl_dst";
	rename -uid "8AE2E861-4ACF-01DA-3A20-3695303C3B3B";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 0 6.6613381477509392e-16 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 0 6.6613381477509392e-16 ;
createNode fosterParent -n "chainRNfosterParent1";
	rename -uid "9795CC05-4390-0519-A61A-3EB9B4452B6C";
createNode joint -n "chain:joint1_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "E99DE2A6-4AB6-6AAA-B81A-059FE0276850";
	setAttr ".t" -type "double3" 5.2223029505444103 7.3506323154239297 -3.3047221328844598 ;
	setAttr ".jo" -type "double3" 7.5626861815486564 2.5453798572938506 -44.11280970832415 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint1_ctrl_dst" -p "chain:joint1_ctrl_offset";
	rename -uid "34BFA613-43D1-D79E-1E1D-21ACB0F3D4F3";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 -3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint1_ctrl" -p "chain:joint1_ctrl_dst";
	rename -uid "0E1EC14C-4C0B-4CB9-E9D3-86B0A5865394";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 3.5527136788005009e-15 -1.7763568394002505e-15 ;
	setAttr ".sp" -type "double3" 0 3.5527136788005009e-15 -1.7763568394002505e-15 ;
createNode nurbsCurve -n "chain:joint1_ctrlShape" -p "chain:joint1_ctrl";
	rename -uid "F106FDEA-4162-80F7-48AE-7BB7C7EDA924";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint2_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "4FCA9CAC-4CC4-C78F-FD20-FEB6A892C5B2";
	setAttr ".t" -type "double3" 9.1826205042250439 0 3.5527136788005009e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999989 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 1.880332016677364 17.811925058055813 -16.861093300935941 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint2_ctrl_dst" -p "chain:joint2_ctrl_offset";
	rename -uid "A1E5A2DE-4BAB-0589-0CEF-ACA2269B907D";
	setAttr ".t" -type "double3" -5.3290705182007514e-15 -1.0658141036401503e-14 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint2_ctrl" -p "chain:joint2_ctrl_dst";
	rename -uid "1066AB03-444D-1156-63D9-AAA593C429E6";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 1.7763568394002505e-15 1.0658141036401503e-14 0 ;
	setAttr ".sp" -type "double3" 1.7763568394002505e-15 1.0658141036401503e-14 0 ;
createNode nurbsCurve -n "chain:joint2_ctrlShape" -p "chain:joint2_ctrl";
	rename -uid "69AEBA26-401E-D281-403E-598258121FFE";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint3_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "902EBA11-4720-22FD-1F13-628E0CB290D9";
	setAttr ".t" -type "double3" 6.7576362558454406 0 -3.5527136788005009e-15 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".jo" -type "double3" -0.16073438662919715 16.792475875271865 -18.682377114919802 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint3_ctrl_dst" -p "chain:joint3_ctrl_offset";
	rename -uid "3A978004-40B4-85EE-0781-528474EF3C9D";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 3.5527136788005009e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint3_ctrl" -p "chain:joint3_ctrl_dst";
	rename -uid "A5C7BD6E-4C65-7328-9C30-37935E685F3F";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 -7.1054273576010019e-15 -3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 -7.1054273576010019e-15 -3.5527136788005009e-15 ;
createNode nurbsCurve -n "chain:joint3_ctrlShape" -p "chain:joint3_ctrl";
	rename -uid "5FE16D3E-4672-69B0-81EE-82A5FDBCDABC";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint4_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "6D3BB9BF-48C9-6E84-AC08-9D92E4567C57";
	setAttr ".t" -type "double3" 9.3983791805266979 1.4210854715202004e-14 -7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 16.461673062174327 21.215884619589051 -15.958639013499759 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint4_ctrl_dst" -p "chain:joint4_ctrl_offset";
	rename -uid "3D1490B9-4176-0CF2-1B71-C79BFDBF6BDD";
	setAttr ".t" -type "double3" -1.0824674490095276e-15 -1.7763568394002505e-15 3.5527136788005009e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint4_ctrl" -p "chain:joint4_ctrl_dst";
	rename -uid "90129314-49C5-7706-8DC7-08AAD4656A97";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 2.4147350785597155e-15 -3.5527136788005009e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" 2.4147350785597155e-15 -3.5527136788005009e-15 3.5527136788005009e-15 ;
createNode nurbsCurve -n "chain:joint4_ctrlShape" -p "chain:joint4_ctrl";
	rename -uid "FA302A1B-4932-4836-62D7-B28999D2AB6B";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint5_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "56696D78-4F22-85DF-D29C-3794B30A5352";
	setAttr ".t" -type "double3" 8.7937480457172263 3.5527136788005009e-15 -7.1054273576010019e-15 ;
	setAttr ".s" -type "double3" 1 0.99999999999999978 0.99999999999999989 ;
	setAttr ".jo" -type "double3" 15.5268449015744 10.343159849157828 -23.040302561732805 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint5_ctrl_dst" -p "chain:joint5_ctrl_offset";
	rename -uid "77E2B0BB-4C68-E319-FBDE-68B40CE2CE29";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 1.7763568394002505e-15 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint5_ctrl" -p "chain:joint5_ctrl_dst";
	rename -uid "D8DEDB38-4EB6-6495-42D4-0D844709D086";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".r" -type "double3" 17.793505466633658 -46.087038232865837 -25.474984909214612 ;
	setAttr ".rp" -type "double3" -1.7763568394002505e-15 -1.7763568394002505e-15 3.5527136788005009e-15 ;
	setAttr ".sp" -type "double3" -1.7763568394002505e-15 -1.7763568394002505e-15 3.5527136788005009e-15 ;
createNode nurbsCurve -n "chain:joint5_ctrlShape" -p "chain:joint5_ctrl";
	rename -uid "9790B5D7-4123-E4BC-4C32-65809A20EF20";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint6_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "5DD3B389-4D15-337B-2C9C-749A9B48C6E2";
	setAttr ".t" -type "double3" 7.8555111525591421 1.7763568394002505e-15 3.5527136788005009e-15 ;
	setAttr ".s" -type "double3" 1 1 1.0000000000000002 ;
	setAttr ".jo" -type "double3" 21.423244460435495 -2.2803720246206796 -21.028388248580995 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint6_ctrl_dst" -p "chain:joint6_ctrl_offset";
	rename -uid "47155AF1-46C8-6504-7FA8-4399923E56FB";
	setAttr ".t" -type "double3" 0 -8.8817841970012523e-16 0 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint6_ctrl" -p "chain:joint6_ctrl_dst";
	rename -uid "E9FED87F-4732-7566-DE89-63958148FAF6";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" 0 -2.2204460492503131e-16 0 ;
	setAttr ".sp" -type "double3" 0 -2.2204460492503131e-16 0 ;
createNode nurbsCurve -n "chain:joint6_ctrlShape" -p "chain:joint6_ctrl";
	rename -uid "0DF946FE-405D-F34A-2664-D4BD70534090";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint7_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "E2A4DD0D-4C73-9338-88F6-408796AD5436";
	setAttr ".t" -type "double3" 9.847674025113113 -8.8817841970012523e-16 1.4210854715202004e-14 ;
	setAttr ".s" -type "double3" 0.99999999999999978 0.99999999999999978 1 ;
	setAttr ".jo" -type "double3" 17.988674627506199 -8.9927689575105649 -26.884124521886779 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint7_ctrl_dst" -p "chain:joint7_ctrl_offset";
	rename -uid "79BA3C28-4CD3-DA9A-57CA-7D8EB5195C1D";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 -3.1086244689504383e-15 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint7_ctrl" -p "chain:joint7_ctrl_dst";
	rename -uid "707C36B4-4AB7-7739-7A8E-57B099913786";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 0 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 8.8817841970012523e-16 0 ;
createNode nurbsCurve -n "chain:joint7_ctrlShape" -p "chain:joint7_ctrl";
	rename -uid "609A1869-474B-6703-3BFE-11BAB2ACCD6F";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode joint -n "chain:joint8_ctrl_offset" -p "chainRNfosterParent1";
	rename -uid "AFDA57D9-4524-7352-6A49-C68DED05C46B";
	setAttr ".t" -type "double3" 7.4002903683349857 5.773159728050814e-15 0 ;
	setAttr ".s" -type "double3" 0.99999999999999989 1 1 ;
	setAttr ".ds" 2;
createNode joint -n "chain:joint8_ctrl_dst" -p "chain:joint8_ctrl_offset";
	rename -uid "21E0A016-4619-5E51-7AE4-86BAD467DB31";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -6.6613381477509392e-16 -7.1054273576010019e-15 ;
	setAttr ".ds" 2;
createNode transform -n "chain:joint8_ctrl" -p "chain:joint8_ctrl_dst";
	rename -uid "69D73889-4198-590E-FC4A-92B55DFCAF3A";
	addAttr -s false -ci true -h true -sn "Control" -ln "Control" -at "message";
	addAttr -ci true -sn "matrixSum" -ln "matrixSum" -dt "matrix";
	setAttr ".rp" -type "double3" -3.5527136788005009e-15 -8.8817841970012523e-16 7.1054273576010019e-15 ;
	setAttr ".sp" -type "double3" -3.5527136788005009e-15 -8.8817841970012523e-16 7.1054273576010019e-15 ;
createNode nurbsCurve -n "chain:joint8_ctrlShape" -p "chain:joint8_ctrl";
	rename -uid "FFB1A14A-423C-507A-AEF4-4A954D892963";
	setAttr -k off ".v";
	setAttr ".cc" -type "nurbsCurve" 
		1 6 0 no 3
		7 0 0.16666666666666666 0.33333333333333331 0.5 0.66666666666666663 0.83333333333333337
		 1
		7
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		-3.4255525927344315e-14 -21.180214934403608 -8.177888736663558
		-3.4255525927344315e-14 2.2204460492503131e-14 -17.621734273318868
		-3.4255525927344315e-14 21.180214934403665 -8.1778887366635544
		-3.4255525927344296e-14 21.180214934403637 10.70980233664709
		-3.4255525927344278e-14 2.3092638912203256e-14 20.153647873302472
		-3.4255525927344278e-14 -21.180214934403622 10.709802336647106
		;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "1FAB7EF4-4B11-698A-4741-63878CCEF403";
	setAttr -s 8 ".lnk";
	setAttr -s 8 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "C23B07F2-43BF-F09F-B695-2899EEDAD3BA";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "86CD2417-44AD-06EA-1F9D-1BA48EEBB1E4";
createNode displayLayerManager -n "layerManager";
	rename -uid "7C508617-4E67-18B8-4FFD-B3AE05AE69CE";
createNode displayLayer -n "defaultLayer";
	rename -uid "729C80D8-416B-5099-1636-C2B570FA9494";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "04B0108E-46D4-5EAD-103B-499B63DB23F7";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "3147E518-492D-7CFA-9E82-13829DFD615C";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "7B775785-4398-780D-4D27-F7ABC209CAE1";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "B5F60C5C-4EC1-772B-1E20-75B447F9F365";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "88F80901-4338-2688-BD8F-8F9D80EEFF5E";
	setAttr ".ai_translator" -type "string" "exr";
createNode reference -n "chainRN";
	rename -uid "7992957D-4250-1C22-1300-61BC3A1351B3";
	setAttr -s 98 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"chainRN"
		"chainRN" 0
		"chainRN" 111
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
		2 "|chain:root" "scale" " -type \"double3\" 1 1 1"
		2 "|chain:root|chain:target_parent" "scale" " -type \"double3\" 1 1 1"
		2 "|chain:root|chain:target_parent" "inverseScale" " -type \"double3\" 1 1 1"
		
		2 "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8" 
		"segmentScaleCompensate" " 1"
		2 "|chain:root|chain:target_parent|chain:joint1|chain:pCube1" "scale" " -type \"double3\" 1 1 1"
		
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
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateX" 
		"chainRN.placeHolderList[10]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateY" 
		"chainRN.placeHolderList[11]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.translateZ" 
		"chainRN.placeHolderList[12]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateX" 
		"chainRN.placeHolderList[13]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateY" 
		"chainRN.placeHolderList[14]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1.rotateZ" 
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
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateX" 
		"chainRN.placeHolderList[22]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateY" 
		"chainRN.placeHolderList[23]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.translateZ" 
		"chainRN.placeHolderList[24]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateX" 
		"chainRN.placeHolderList[25]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateY" 
		"chainRN.placeHolderList[26]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2.rotateZ" 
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
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateX" 
		"chainRN.placeHolderList[34]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateY" 
		"chainRN.placeHolderList[35]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.translateZ" 
		"chainRN.placeHolderList[36]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateX" 
		"chainRN.placeHolderList[37]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateY" 
		"chainRN.placeHolderList[38]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3.rotateZ" 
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
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateX" 
		"chainRN.placeHolderList[46]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateY" 
		"chainRN.placeHolderList[47]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.translateZ" 
		"chainRN.placeHolderList[48]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateX" 
		"chainRN.placeHolderList[49]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateY" 
		"chainRN.placeHolderList[50]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4.rotateZ" 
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
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateX" 
		"chainRN.placeHolderList[58]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateY" 
		"chainRN.placeHolderList[59]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.translateZ" 
		"chainRN.placeHolderList[60]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateX" 
		"chainRN.placeHolderList[61]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateY" 
		"chainRN.placeHolderList[62]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5.rotateZ" 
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
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateX" 
		"chainRN.placeHolderList[70]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateY" 
		"chainRN.placeHolderList[71]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.translateZ" 
		"chainRN.placeHolderList[72]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateX" 
		"chainRN.placeHolderList[73]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateY" 
		"chainRN.placeHolderList[74]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6.rotateZ" 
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
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.message" 
		"chainRN.placeHolderList[82]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateX" 
		"chainRN.placeHolderList[83]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateY" 
		"chainRN.placeHolderList[84]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.translateZ" 
		"chainRN.placeHolderList[85]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateX" 
		"chainRN.placeHolderList[86]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateY" 
		"chainRN.placeHolderList[87]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7.rotateZ" 
		"chainRN.placeHolderList[88]" ""
		5 3 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.message" 
		"chainRN.placeHolderList[89]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateX" 
		"chainRN.placeHolderList[90]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateY" 
		"chainRN.placeHolderList[91]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.translateZ" 
		"chainRN.placeHolderList[92]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateX" 
		"chainRN.placeHolderList[93]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateY" 
		"chainRN.placeHolderList[94]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.rotateZ" 
		"chainRN.placeHolderList[95]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.scaleX" 
		"chainRN.placeHolderList[96]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.scaleY" 
		"chainRN.placeHolderList[97]" ""
		5 4 "chainRN" "|chain:root|chain:target_parent|chain:joint1|chain:joint2|chain:joint3|chain:joint4|chain:joint5|chain:joint6|chain:joint7|chain:joint8.scaleZ" 
		"chainRN.placeHolderList[98]" "";
	setAttr ".ptag" -type "string" "";
lockNode -l 1 ;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "5559BC69-4BA7-161E-F065-DCA7997C67D0";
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
		+ "\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 0\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 3\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n"
		+ "                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n"
		+ "                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 0\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit 3\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"smoothShaded\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n                -bufferMode \"double\" \n                -twoSidedLighting 0\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n"
		+ "                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n"
		+ "                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n"
		+ "                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n"
		+ "\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1126\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 1126\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "1A52D563-4096-6629-E1D5-9E8FE45AF9CB";
	setAttr ".b" -type "string" "playbackOptions -min 1.25 -max 13 -ast 1.25 -aet 250 ";
	setAttr ".st" 6;
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "C5F3F3A4-492F-2E3D-5CB0-EC8D977B4F94";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode multMatrix -n "chain:target_parent_ctrl_matrixSum";
	rename -uid "F5681EAF-41C6-8831-46FE-6FBD89D55DF6";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint1_ctrl_matrixSum";
	rename -uid "EB1C3AF2-49E5-59A0-D79E-CA830C4C2319";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint2_ctrl_matrixSum";
	rename -uid "9C1311E1-419C-36DE-D1F2-8D8534EBB220";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint3_ctrl_matrixSum";
	rename -uid "22D9C845-4745-A047-740C-6AB0BDE336E9";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint4_ctrl_matrixSum";
	rename -uid "7B20FF3C-4783-8797-91A5-A5BFE010E2CB";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint5_ctrl_matrixSum";
	rename -uid "8D7DF4A8-4244-37DC-FBE5-8FB2BB43E54E";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint6_ctrl_matrixSum";
	rename -uid "2C88DFD7-45CD-EC5F-2A39-9C94309828FE";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint7_ctrl_matrixSum";
	rename -uid "14766426-44B5-F59F-95A2-C192FD094F6F";
	setAttr -s 3 ".i";
createNode multMatrix -n "chain:joint8_ctrl_matrixSum";
	rename -uid "27847015-42A1-DCF5-C219-EA8D1A806BB7";
	setAttr -s 3 ".i";
createNode composeMatrix -n "chain:target_parent_composeScaleMatrix_cm";
	rename -uid "4994D101-4B32-CFF5-A2E8-7BAF5E80B127";
createNode multiplyDivide -n "multiplyDivide1";
	rename -uid "0697F7EE-4909-C71A-EA93-DDBE5A70A6BC";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint1_ctrl_constrainR_mm";
	rename -uid "4B28B3E0-4B8B-5F9F-2D06-0C82E2B00BA2";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.71726231521214734 0.69421499440691636 -0.060002605919373508 0
		 -0.69538655836036001 0.70765690344669852 -0.12513689086741617 0 -0.044410647689985774 0.1314809816849388 0.99032340466481994 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint1_ctrl_constrainR_dm";
	rename -uid "03763FF0-464A-29B1-4934-168D66278E49";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix1";
	rename -uid "7785E7E8-4D7C-9BF8-0AE7-ED81008B799D";
createNode composeMatrix -n "chain:joint1_composeScaleMatrix_cm";
	rename -uid "14D66335-4305-5A6D-CD5E-4DBD76804A0B";
createNode multiplyDivide -n "multiplyDivide2";
	rename -uid "CCEA88C6-43E4-E0BC-02C1-6AA330F94656";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint2_ctrl_constrainR_mm";
	rename -uid "F4F04D66-4709-A2E1-C79F-9DB6E961BFE9";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.91113716892427332 0.29950174227226678 0.28306848249237621 0
		 -0.27614895720743082 0.95358419362431579 -0.12007888699980503 0 -0.30589346648450755 0.031239270890020539 0.95155309632009055 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint2_ctrl_constrainR_dm";
	rename -uid "04DDC5E2-42FE-72C1-6AE7-BAA224219FEA";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix2";
	rename -uid "24667721-4349-CD12-4BED-85918B5C6838";
createNode composeMatrix -n "chain:joint2_composeScaleMatrix_cm";
	rename -uid "F32E0A2E-4135-E01E-C37F-2FB6267147BA";
createNode multiplyDivide -n "multiplyDivide3";
	rename -uid "ADFA71B1-4EC2-2F21-9BD9-EA9874EE362B";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint3_ctrl_constrainR_mm";
	rename -uid "B04E5010-4DD3-255A-53B6-ACBC262BC987";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90691317680357608 0.31955259969759819 0.27458081827861169 0
		 -0.30666230209077977 0.94756473286442933 -0.089884979323276729 0 -0.28890607853838707 -0.0026857136982925025 0.95735367797147042 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint3_ctrl_constrainR_dm";
	rename -uid "23EC3559-4AAE-D71F-E9AE-3D8E64FB9956";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix3";
	rename -uid "3A234770-4E48-A985-CA2A-1581BAAAE833";
createNode composeMatrix -n "chain:joint3_composeScaleMatrix_cm";
	rename -uid "B817303D-4A07-C293-2465-7CBAB990FEC7";
createNode multiplyDivide -n "multiplyDivide4";
	rename -uid "FF25DA88-4F8B-77FD-72F8-FBA72710B4A7";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint4_ctrl_constrainR_mm";
	rename -uid "ADF6A26B-4B38-20B9-F1C0-85A08723965B";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.89629601024570915 0.36226934005782319 0.25576236484614551 0
		 -0.25630866688615656 0.89385473891707357 -0.36787168006593229 0 -0.36188303261781263 0.26416780835211479 0.89401120783454113 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint4_ctrl_constrainR_dm";
	rename -uid "187AE4B5-483B-54F0-BDE3-AB9ADCFFC1AB";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix4";
	rename -uid "BD35E564-44E6-F652-2950-03B3947B55C6";
createNode composeMatrix -n "chain:joint4_composeScaleMatrix_cm";
	rename -uid "CCF996A7-4AC7-8723-EA4D-1A8D2D8CEA24";
createNode multiplyDivide -n "multiplyDivide5";
	rename -uid "6A9B5A27-402B-6976-0852-1FBA8FD534A9";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint5_ctrl_constrainR_mm";
	rename -uid "0186E83A-43AD-21EC-B9BF-00A83E28350B";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.90527611148124687 0.42132322983090387 0.054423322080226773 0
		 -0.38501865280165998 0.86783571860084041 -0.3140410841201477 0 -0.17954330668723784 0.26333989732932278 0.94784824708304127 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint5_ctrl_constrainR_dm";
	rename -uid "EC977CAF-4AF0-6A0E-0842-5E9031646CE3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix5";
	rename -uid "9B50B7D1-40C7-F573-0F79-07B985399BDE";
createNode composeMatrix -n "chain:joint5_composeScaleMatrix_cm";
	rename -uid "59E56B84-4056-C060-7BD7-8B8F64B5956D";
createNode multiplyDivide -n "multiplyDivide6";
	rename -uid "3C27F19F-46B8-EF33-4307-649D028B3D93";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint6_ctrl_constrainR_mm";
	rename -uid "F4F9EC60-4C07-94AC-654D-B8AC3B727F01";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.93266357584955195 0.32047263371828238 -0.16563799479948668 0
		 -0.35854630175353464 0.8741268071287146 -0.32763832888998534 0 0.039789493366847541 0.36496522587313246 0.93017051131552375 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint6_ctrl_constrainR_dm";
	rename -uid "200E7BEA-4E3E-F707-809A-449B86DADB2F";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix6";
	rename -uid "DEFF6B80-4175-98B6-32C5-00AA7095AC85";
createNode composeMatrix -n "chain:joint6_composeScaleMatrix_cm";
	rename -uid "6FC0B9BF-4086-5C93-8BFA-2199766DCAF0";
createNode multiplyDivide -n "multiplyDivide7";
	rename -uid "693A43D1-4B44-067A-1D21-D9AB3AE360F4";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint7_ctrl_constrainR_mm";
	rename -uid "0AA98F54-49A6-02C6-B09F-77B25117A1BF";
	setAttr -s 3 ".i";
	setAttr ".i[2]" -type "matrix" 0.88095940739608247 0.38702777487591417 -0.27224992928363045 0
		 -0.44662933755348 0.87015196053599231 -0.20822535967530165 0 0.15630981209406739 0.30503289502931952 0.93942651420595391 0
		 0 0 0 1;
createNode decomposeMatrix -n "chain:joint7_ctrl_constrainR_dm";
	rename -uid "C1D47792-4CC1-3E68-12EB-36A0FD95C2F3";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix7";
	rename -uid "4622BB06-4C9F-4FF1-C764-E982DB90FB28";
createNode composeMatrix -n "chain:joint7_composeScaleMatrix_cm";
	rename -uid "E8BCE924-46E6-8992-792B-918D1AF1257A";
createNode multiplyDivide -n "multiplyDivide8";
	rename -uid "90BCFCE7-4A3C-D85C-20EC-B68251A4B0A1";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode multMatrix -n "chain:joint8_ctrl_constrainR_mm";
	rename -uid "02A08DBE-49CA-0A85-96E8-04A3632F0D2C";
	setAttr -s 2 ".i";
createNode decomposeMatrix -n "chain:joint8_ctrl_constrainR_dm";
	rename -uid "2B9366EF-48CB-E6F0-4568-A3954789AE56";
	addAttr -s false -ci true -h true -sn "MUE_Gimmick_fkChain" -ln "MUE_Gimmick_fkChain" 
		-at "message";
createNode decomposeMatrix -n "decomposeMatrix8";
	rename -uid "435F1C38-4E50-9BDC-E6B9-5D8C47BCC58F";
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "AFE2A155-4C25-472A-481F-CCACFEAF5004";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 14931.586979050338 -3612.7267339827399 ;
	setAttr ".tgi[0].vh" -type "double2" 15922.063130168544 -3321.1949604393276 ;
	setAttr -s 12 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 14475.7138671875;
	setAttr ".tgi[0].ni[0].y" -3380;
	setAttr ".tgi[0].ni[0].nvs" 18304;
	setAttr ".tgi[0].ni[1].x" 15420;
	setAttr ".tgi[0].ni[1].y" -3415.71435546875;
	setAttr ".tgi[0].ni[1].nvs" 18304;
	setAttr ".tgi[0].ni[2].x" 15420;
	setAttr ".tgi[0].ni[2].y" -3517.142822265625;
	setAttr ".tgi[0].ni[2].nvs" 18304;
	setAttr ".tgi[0].ni[3].x" 14168.5712890625;
	setAttr ".tgi[0].ni[3].y" -3441.428466796875;
	setAttr ".tgi[0].ni[3].nvs" 18304;
	setAttr ".tgi[0].ni[4].x" 14168.5712890625;
	setAttr ".tgi[0].ni[4].y" -3318.571533203125;
	setAttr ".tgi[0].ni[4].nvs" 18304;
	setAttr ".tgi[0].ni[5].x" 14782.857421875;
	setAttr ".tgi[0].ni[5].y" -3502.857177734375;
	setAttr ".tgi[0].ni[5].nvs" 18304;
	setAttr ".tgi[0].ni[6].x" 15112.857421875;
	setAttr ".tgi[0].ni[6].y" -3257.142822265625;
	setAttr ".tgi[0].ni[6].nvs" 18304;
	setAttr ".tgi[0].ni[7].x" 15420;
	setAttr ".tgi[0].ni[7].y" -3292.857177734375;
	setAttr ".tgi[0].ni[7].nvs" 18304;
	setAttr ".tgi[0].ni[8].x" 15727.142578125;
	setAttr ".tgi[0].ni[8].y" -3368.318115234375;
	setAttr ".tgi[0].ni[8].nvs" 18305;
	setAttr ".tgi[0].ni[9].x" 14782.857421875;
	setAttr ".tgi[0].ni[9].y" -3257.142822265625;
	setAttr ".tgi[0].ni[9].nvs" 18304;
	setAttr ".tgi[0].ni[10].x" 15112.857421875;
	setAttr ".tgi[0].ni[10].y" -3437.142822265625;
	setAttr ".tgi[0].ni[10].nvs" 18304;
	setAttr ".tgi[0].ni[11].x" 14782.857421875;
	setAttr ".tgi[0].ni[11].y" -3380;
	setAttr ".tgi[0].ni[11].nvs" 18304;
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
connectAttr "chainRN.phl[2]" "chain:target_parent_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[3]" "multiplyDivide1.i1";
connectAttr "chainRN.phl[4]" "chain:joint2_ctrl_offset.is";
connectAttr "chainRN.phl[5]" "chain:joint1_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[6]" "multiplyDivide2.i1";
connectAttr "multiplyDivide1.ox" "chainRN.phl[7]";
connectAttr "multiplyDivide1.oy" "chainRN.phl[8]";
connectAttr "multiplyDivide1.oz" "chainRN.phl[9]";
connectAttr "decomposeMatrix1.otx" "chainRN.phl[10]";
connectAttr "decomposeMatrix1.oty" "chainRN.phl[11]";
connectAttr "decomposeMatrix1.otz" "chainRN.phl[12]";
connectAttr "chain:joint1_ctrl_constrainR_dm.orx" "chainRN.phl[13]";
connectAttr "chain:joint1_ctrl_constrainR_dm.ory" "chainRN.phl[14]";
connectAttr "chain:joint1_ctrl_constrainR_dm.orz" "chainRN.phl[15]";
connectAttr "chainRN.phl[16]" "chain:joint3_ctrl_offset.is";
connectAttr "chainRN.phl[17]" "chain:joint2_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[18]" "multiplyDivide3.i1";
connectAttr "multiplyDivide2.ox" "chainRN.phl[19]";
connectAttr "multiplyDivide2.oy" "chainRN.phl[20]";
connectAttr "multiplyDivide2.oz" "chainRN.phl[21]";
connectAttr "decomposeMatrix2.otx" "chainRN.phl[22]";
connectAttr "decomposeMatrix2.oty" "chainRN.phl[23]";
connectAttr "decomposeMatrix2.otz" "chainRN.phl[24]";
connectAttr "chain:joint2_ctrl_constrainR_dm.orx" "chainRN.phl[25]";
connectAttr "chain:joint2_ctrl_constrainR_dm.ory" "chainRN.phl[26]";
connectAttr "chain:joint2_ctrl_constrainR_dm.orz" "chainRN.phl[27]";
connectAttr "chainRN.phl[28]" "chain:joint4_ctrl_offset.is";
connectAttr "chainRN.phl[29]" "chain:joint3_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[30]" "multiplyDivide4.i1";
connectAttr "multiplyDivide3.ox" "chainRN.phl[31]";
connectAttr "multiplyDivide3.oy" "chainRN.phl[32]";
connectAttr "multiplyDivide3.oz" "chainRN.phl[33]";
connectAttr "decomposeMatrix3.otx" "chainRN.phl[34]";
connectAttr "decomposeMatrix3.oty" "chainRN.phl[35]";
connectAttr "decomposeMatrix3.otz" "chainRN.phl[36]";
connectAttr "chain:joint3_ctrl_constrainR_dm.orx" "chainRN.phl[37]";
connectAttr "chain:joint3_ctrl_constrainR_dm.ory" "chainRN.phl[38]";
connectAttr "chain:joint3_ctrl_constrainR_dm.orz" "chainRN.phl[39]";
connectAttr "chainRN.phl[40]" "chain:joint5_ctrl_offset.is";
connectAttr "chainRN.phl[41]" "chain:joint4_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[42]" "multiplyDivide5.i1";
connectAttr "multiplyDivide4.ox" "chainRN.phl[43]";
connectAttr "multiplyDivide4.oy" "chainRN.phl[44]";
connectAttr "multiplyDivide4.oz" "chainRN.phl[45]";
connectAttr "decomposeMatrix4.otx" "chainRN.phl[46]";
connectAttr "decomposeMatrix4.oty" "chainRN.phl[47]";
connectAttr "decomposeMatrix4.otz" "chainRN.phl[48]";
connectAttr "chain:joint4_ctrl_constrainR_dm.orx" "chainRN.phl[49]";
connectAttr "chain:joint4_ctrl_constrainR_dm.ory" "chainRN.phl[50]";
connectAttr "chain:joint4_ctrl_constrainR_dm.orz" "chainRN.phl[51]";
connectAttr "chainRN.phl[52]" "chain:joint6_ctrl_offset.is";
connectAttr "chainRN.phl[53]" "chain:joint5_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[54]" "multiplyDivide6.i1";
connectAttr "multiplyDivide5.ox" "chainRN.phl[55]";
connectAttr "multiplyDivide5.oy" "chainRN.phl[56]";
connectAttr "multiplyDivide5.oz" "chainRN.phl[57]";
connectAttr "decomposeMatrix5.otx" "chainRN.phl[58]";
connectAttr "decomposeMatrix5.oty" "chainRN.phl[59]";
connectAttr "decomposeMatrix5.otz" "chainRN.phl[60]";
connectAttr "chain:joint5_ctrl_constrainR_dm.orx" "chainRN.phl[61]";
connectAttr "chain:joint5_ctrl_constrainR_dm.ory" "chainRN.phl[62]";
connectAttr "chain:joint5_ctrl_constrainR_dm.orz" "chainRN.phl[63]";
connectAttr "chainRN.phl[64]" "chain:joint7_ctrl_offset.is";
connectAttr "chainRN.phl[65]" "chain:joint6_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[66]" "multiplyDivide7.i1";
connectAttr "multiplyDivide6.ox" "chainRN.phl[67]";
connectAttr "multiplyDivide6.oy" "chainRN.phl[68]";
connectAttr "multiplyDivide6.oz" "chainRN.phl[69]";
connectAttr "decomposeMatrix6.otx" "chainRN.phl[70]";
connectAttr "decomposeMatrix6.oty" "chainRN.phl[71]";
connectAttr "decomposeMatrix6.otz" "chainRN.phl[72]";
connectAttr "chain:joint6_ctrl_constrainR_dm.orx" "chainRN.phl[73]";
connectAttr "chain:joint6_ctrl_constrainR_dm.ory" "chainRN.phl[74]";
connectAttr "chain:joint6_ctrl_constrainR_dm.orz" "chainRN.phl[75]";
connectAttr "chainRN.phl[76]" "chain:joint7_composeScaleMatrix_cm.is";
connectAttr "chainRN.phl[77]" "chain:joint8_ctrl_offset.is";
connectAttr "chainRN.phl[78]" "multiplyDivide8.i1";
connectAttr "multiplyDivide7.ox" "chainRN.phl[79]";
connectAttr "multiplyDivide7.oy" "chainRN.phl[80]";
connectAttr "multiplyDivide7.oz" "chainRN.phl[81]";
connectAttr "chainRN.phl[82]" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[10].dn";
connectAttr "decomposeMatrix7.otx" "chainRN.phl[83]";
connectAttr "decomposeMatrix7.oty" "chainRN.phl[84]";
connectAttr "decomposeMatrix7.otz" "chainRN.phl[85]";
connectAttr "chain:joint7_ctrl_constrainR_dm.orx" "chainRN.phl[86]";
connectAttr "chain:joint7_ctrl_constrainR_dm.ory" "chainRN.phl[87]";
connectAttr "chain:joint7_ctrl_constrainR_dm.orz" "chainRN.phl[88]";
connectAttr "chainRN.phl[89]" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[8].dn";
connectAttr "decomposeMatrix8.otx" "chainRN.phl[90]";
connectAttr "decomposeMatrix8.oty" "chainRN.phl[91]";
connectAttr "decomposeMatrix8.otz" "chainRN.phl[92]";
connectAttr "chain:joint8_ctrl_constrainR_dm.orx" "chainRN.phl[93]";
connectAttr "chain:joint8_ctrl_constrainR_dm.ory" "chainRN.phl[94]";
connectAttr "chain:joint8_ctrl_constrainR_dm.orz" "chainRN.phl[95]";
connectAttr "multiplyDivide8.ox" "chainRN.phl[96]";
connectAttr "multiplyDivide8.oy" "chainRN.phl[97]";
connectAttr "multiplyDivide8.oz" "chainRN.phl[98]";
connectAttr "chain:target_parent_ctrl_offset.s" "chain:target_parent_ctrl_dst.is"
		;
connectAttr "chain:target_parent_ctrl_matrixSum.o" "chain:target_parent_ctrl.matrixSum"
		;
connectAttr "chain:joint1_ctrl_offset.s" "chain:joint1_ctrl_dst.is";
connectAttr "chain:joint1_ctrl_matrixSum.o" "chain:joint1_ctrl.matrixSum";
connectAttr "chain:joint2_ctrl_offset.s" "chain:joint2_ctrl_dst.is";
connectAttr "chain:joint2_ctrl_matrixSum.o" "chain:joint2_ctrl.matrixSum";
connectAttr "chain:joint3_ctrl_offset.s" "chain:joint3_ctrl_dst.is";
connectAttr "chain:joint3_ctrl_matrixSum.o" "chain:joint3_ctrl.matrixSum";
connectAttr "chain:joint4_ctrl_offset.s" "chain:joint4_ctrl_dst.is";
connectAttr "chain:joint4_ctrl_matrixSum.o" "chain:joint4_ctrl.matrixSum";
connectAttr "chain:joint5_ctrl_offset.s" "chain:joint5_ctrl_dst.is";
connectAttr "chain:joint5_ctrl_matrixSum.o" "chain:joint5_ctrl.matrixSum";
connectAttr "chain:joint6_ctrl_offset.s" "chain:joint6_ctrl_dst.is";
connectAttr "chain:joint6_ctrl_matrixSum.o" "chain:joint6_ctrl.matrixSum";
connectAttr "chain:joint7_ctrl_offset.s" "chain:joint7_ctrl_dst.is";
connectAttr "chain:joint7_ctrl_matrixSum.o" "chain:joint7_ctrl.matrixSum";
connectAttr "chain:joint8_ctrl_offset.s" "chain:joint8_ctrl_dst.is";
connectAttr "chain:joint8_ctrl_matrixSum.o" "chain:joint8_ctrl.matrixSum";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr ":defaultArnoldFilter.msg" ":defaultArnoldRenderOptions.filt";
connectAttr ":defaultArnoldDriver.msg" ":defaultArnoldRenderOptions.drvr";
connectAttr "chainRNfosterParent1.msg" "chainRN.fp";
connectAttr "chain:target_parent_ctrl.m" "chain:target_parent_ctrl_matrixSum.i[0]"
		;
connectAttr "chain:target_parent_ctrl_dst.m" "chain:target_parent_ctrl_matrixSum.i[1]"
		;
connectAttr "chain:target_parent_ctrl_offset.m" "chain:target_parent_ctrl_matrixSum.i[2]"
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
connectAttr "chain:joint1_ctrl.s" "multiplyDivide1.i2";
connectAttr "chain:joint1_ctrl.matrixSum" "chain:joint1_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:target_parent_composeScaleMatrix_cm.omat" "chain:joint1_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint1_ctrl_constrainR_mm.o" "chain:joint1_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint1_ctrl.matrixSum" "decomposeMatrix1.imat";
connectAttr "chain:joint2_ctrl.s" "multiplyDivide2.i2";
connectAttr "chain:joint2_ctrl.matrixSum" "chain:joint2_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint1_composeScaleMatrix_cm.omat" "chain:joint2_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint2_ctrl_constrainR_mm.o" "chain:joint2_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint2_ctrl.matrixSum" "decomposeMatrix2.imat";
connectAttr "chain:joint3_ctrl.s" "multiplyDivide3.i2";
connectAttr "chain:joint3_ctrl.matrixSum" "chain:joint3_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint2_composeScaleMatrix_cm.omat" "chain:joint3_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint3_ctrl_constrainR_mm.o" "chain:joint3_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint3_ctrl.matrixSum" "decomposeMatrix3.imat";
connectAttr "chain:joint4_ctrl.s" "multiplyDivide4.i2";
connectAttr "chain:joint4_ctrl.matrixSum" "chain:joint4_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint3_composeScaleMatrix_cm.omat" "chain:joint4_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint4_ctrl_constrainR_mm.o" "chain:joint4_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint4_ctrl.matrixSum" "decomposeMatrix4.imat";
connectAttr "chain:joint5_ctrl.s" "multiplyDivide5.i2";
connectAttr "chain:joint5_ctrl.matrixSum" "chain:joint5_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint4_composeScaleMatrix_cm.omat" "chain:joint5_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint5_ctrl_constrainR_mm.o" "chain:joint5_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint5_ctrl.matrixSum" "decomposeMatrix5.imat";
connectAttr "chain:joint6_ctrl.s" "multiplyDivide6.i2";
connectAttr "chain:joint6_ctrl.matrixSum" "chain:joint6_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint5_composeScaleMatrix_cm.omat" "chain:joint6_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint6_ctrl_constrainR_mm.o" "chain:joint6_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint6_ctrl.matrixSum" "decomposeMatrix6.imat";
connectAttr "chain:joint7_ctrl.s" "multiplyDivide7.i2";
connectAttr "chain:joint7_ctrl.matrixSum" "chain:joint7_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint6_composeScaleMatrix_cm.omat" "chain:joint7_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint7_ctrl_constrainR_mm.o" "chain:joint7_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint7_ctrl.matrixSum" "decomposeMatrix7.imat";
connectAttr "chain:joint8_ctrl.s" "multiplyDivide8.i2";
connectAttr "chain:joint8_ctrl.matrixSum" "chain:joint8_ctrl_constrainR_mm.i[0]"
		;
connectAttr "chain:joint7_composeScaleMatrix_cm.omat" "chain:joint8_ctrl_constrainR_mm.i[1]"
		;
connectAttr "chain:joint8_ctrl_constrainR_mm.o" "chain:joint8_ctrl_constrainR_dm.imat"
		;
connectAttr "chain:joint8_ctrl.matrixSum" "decomposeMatrix8.imat";
connectAttr "chain:joint8_ctrl_matrixSum.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn"
		;
connectAttr "multiplyDivide8.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn";
connectAttr "decomposeMatrix8.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn"
		;
connectAttr "chain:joint8_ctrl_offset.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn"
		;
connectAttr "chain:joint8_ctrl_dst.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[4].dn"
		;
connectAttr "multiplyDivide7.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[5].dn";
connectAttr "chain:joint8_ctrl_constrainR_mm.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[6].dn"
		;
connectAttr "chain:joint8_ctrl_constrainR_dm.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[7].dn"
		;
connectAttr "chain:joint7_composeScaleMatrix_cm.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[9].dn"
		;
connectAttr "chain:joint8_ctrl.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[11].dn"
		;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of fkChain.ma
