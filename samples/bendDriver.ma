//Maya ASCII 2023 scene
//Name: bendDriver.ma
//Last modified: Thu, Jul 09, 2026 06:29:25 PM
//Codeset: 932
requires maya "2023";
requires -nodeType "math_Add" -nodeType "math_Asin" -nodeType "math_Atan2" -nodeType "math_Divide"
		 -nodeType "math_InverseQuaternion" -nodeType "math_Max" -nodeType "math_Min" -nodeType "math_Multiply"
		 -nodeType "math_MultiplyAngle" -nodeType "math_MultiplyQuaternion" -nodeType "math_Negate"
		 -nodeType "math_SlerpQuaternion" -nodeType "math_Subtract" -nodeType "math_Remap"
		 -nodeType "math_RemapAngle" -nodeType "math_RotateVectorByMatrix" -nodeType "math_RotateVectorByQuaternion"
		 "mayaMathNodes" "1.6.0";
requires -nodeType "mue_bendDriver" -nodeType "mue_sdkRotate" -nodeType "mue_greaterThan"
		 -nodeType "mue_if" -nodeType "mue_sdkVector" "mue_maya_plugins" "1.0";
requires -nodeType "decomposeRotate" -nodeType "composeRotate" "rotationDriver.py" "1.1.20160920";
requires -nodeType "wm_catmullRomSplineInterpolation" "WMNodes" "1.0";
requires -nodeType "inverseMatrix" "matrixNodes" "1.0";
requires "stereoCamera" "10.0";
requires -nodeType "quatToEuler" -nodeType "eulerToQuat" -nodeType "axisAngleToQuat"
		 -nodeType "quatInvert" -nodeType "quatProd" "quatNodes" "1.0";
requires -nodeType "aiOptions" -nodeType "aiAOVDriver" -nodeType "aiAOVFilter" "mtoa" "5.2.1.1";
requires "stereoCamera" "10.0";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2023";
fileInfo "version" "2023";
fileInfo "cutIdentifier" "202511291957-757d6cf478";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "B06B5699-4E23-3FB8-64CB-669528D35035";
createNode transform -s -n "persp";
	rename -uid "C0F75CC3-42B0-5DCD-0AA0-6ABDDA533EA6";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 6.4056624381270684 4.7098384132583062 7.1891163418139863 ;
	setAttr ".r" -type "double3" -24.938352729494426 -328.59999999974588 -9.3156572860835416e-16 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "5E130114-4DF5-61B6-6553-EAB5446A7485";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 9.824453852668718;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" 0.26129310344827594 0.20494418329166231 0.15223018177573344 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "BC7A5F7D-4612-0A63-C604-7498A572FF84";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 2.1068918714240858 1000.1 1.2937055350849653 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "CD86E98A-4160-E524-44C3-C8BE080D0864";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 8.7759722998061473;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "A082004A-4C5B-AD80-C691-72833E376410";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1.0015107698637375 0.22485296054633261 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "0656CF7D-48AB-61C2-F59B-879EC6AE5AAF";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 4.1296799471144245;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "1ED121EB-4E10-8039-4486-488EB1B493EF";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "3F911E81-4E5E-12A6-FB02-6D9C5B7C346F";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 3.7245116132410461;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "bend_driver";
	rename -uid "C739D668-4FD4-976D-B9A9-53B7AA041542";
createNode joint -n "target" -p "bend_driver";
	rename -uid "557C07CD-4EA6-AE60-2EDB-029947B47AD4";
	addAttr -ci true -sn "BendV" -ln "BendV" -at "double";
	addAttr -ci true -sn "BendH" -ln "BendH" -at "double";
	setAttr ".r" -type "double3" 0 21.562921626029446 0 ;
	setAttr -av ".ry";
	setAttr -av ".rx";
	setAttr -av ".rz";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" -9.5494116231512152 -18.743212462221507 37.771523080362464 ;
	setAttr ".radi" 3.5004482758620701;
	setAttr -k on ".BendV";
	setAttr -k on ".BendH";
createNode joint -n "bone_tip_l" -p "target";
	rename -uid "46A91CA8-4CBF-25CB-2092-A1A1468E8A2E";
	addAttr -ci true -sn "worldPos" -ln "worldPos" -at "double3" -nc 3;
	addAttr -ci true -sn "worldPosX" -ln "worldPosX" -at "double" -p "worldPos";
	addAttr -ci true -sn "worldPosY" -ln "worldPosY" -at "double" -p "worldPos";
	addAttr -ci true -sn "worldPosZ" -ln "worldPosZ" -at "double" -p "worldPos";
	addAttr -ci true -sn "BendV" -ln "BendV" -at "double";
	addAttr -ci true -sn "BendH" -ln "BendH" -at "double";
	setAttr ".t" -type "double3" 1.0000000000000002 4.0939474033052647e-16 -4.9960036108132044e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
	setAttr -k on ".worldPos" -type "double3" 0.7812386123180628 0.21416003447843035 
		0.58634606697371594 ;
	setAttr -k on ".worldPos";
	setAttr -k on ".worldPosX";
	setAttr -k on ".worldPosY";
	setAttr -k on ".worldPosZ";
	setAttr -k on ".BendV";
	setAttr -k on ".BendH";
createNode transform -n "bendV_dr" -p "bend_driver";
	rename -uid "C0DA78E4-45D3-482B-3AF0-B4A405C3E060";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1.4407125245880921 3.4506253826456912 ;
	setAttr -l on -k off ".sx";
	setAttr -l on -k off ".sy";
	setAttr -l on -k off ".sz";
createNode locator -n "bendV_drShape" -p "bendV_dr";
	rename -uid "A0C176B2-438A-4009-E414-76BCE8C0217E";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
createNode transform -n "bendH_dr" -p "bend_driver";
	rename -uid "0DDA8F12-41F3-CA71-4EBF-2EB62216A130";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1.430799440785677 0.98411900929610074 ;
	setAttr -l on -k off ".sx";
	setAttr -l on -k off ".sy";
	setAttr -l on -k off ".sz";
createNode locator -n "bendH_drShape" -p "bendH_dr";
	rename -uid "1FFE0EC8-4AA8-E17E-A7F8-13A6045B8E05";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 22;
createNode joint -n "target_half_bend" -p "bend_driver";
	rename -uid "C744F02E-41EB-444E-1A0E-57BED5C7DCF6";
	addAttr -ci true -sn "BendV" -ln "BendV" -at "double";
	addAttr -ci true -sn "BendH" -ln "BendH" -at "double";
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".radi" 0.60344827586206895;
	setAttr -k on ".BendV" 0.21416003447843035;
	setAttr -k on ".BendH" 0.58634606697371594;
createNode transform -n "up_null" -p "target_half_bend";
	rename -uid "6A73E408-4A64-A7DE-2A76-E5B2ECFD4CA9";
	setAttr ".t" -type "double3" 0 1.13315353763435 0 ;
createNode transform -n "pCylinder1" -p "up_null";
	rename -uid "EFB6937D-4B80-2CE5-FE3A-C1AF01586B53";
	setAttr ".t" -type "double3" 5.5511151231257827e-17 0 0 ;
createNode mesh -n "pCylinderShape1" -p "pCylinder1";
	rename -uid "EE5D704A-4A6B-E850-664C-8EA8A49D3B8C";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 10 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[20:39]";
	setAttr ".gtag[1].gtagnm" -type "string" "bottomRing";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "e[0:19]";
	setAttr ".gtag[2].gtagnm" -type "string" "cylBottomCap";
	setAttr ".gtag[2].gtagcmp" -type "componentList" 2 "vtx[0:19]" "vtx[40]";
	setAttr ".gtag[3].gtagnm" -type "string" "cylBottomRing";
	setAttr ".gtag[3].gtagcmp" -type "componentList" 1 "vtx[0:19]";
	setAttr ".gtag[4].gtagnm" -type "string" "cylSides";
	setAttr ".gtag[4].gtagcmp" -type "componentList" 1 "vtx[0:39]";
	setAttr ".gtag[5].gtagnm" -type "string" "cylTopCap";
	setAttr ".gtag[5].gtagcmp" -type "componentList" 2 "vtx[20:39]" "vtx[41]";
	setAttr ".gtag[6].gtagnm" -type "string" "cylTopRing";
	setAttr ".gtag[6].gtagcmp" -type "componentList" 1 "vtx[20:39]";
	setAttr ".gtag[7].gtagnm" -type "string" "sides";
	setAttr ".gtag[7].gtagcmp" -type "componentList" 2 "f[0:19]" "f[60:83]";
	setAttr ".gtag[8].gtagnm" -type "string" "top";
	setAttr ".gtag[8].gtagcmp" -type "componentList" 1 "f[40:59]";
	setAttr ".gtag[9].gtagnm" -type "string" "topRing";
	setAttr ".gtag[9].gtagcmp" -type "componentList" 1 "e[20:39]";
	setAttr ".pv" -type "double2" 0.51874986290931702 0.5 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 108 ".uvst[0].uvsp[0:107]" -type "float2" 0.64860266 0.10796607
		 0.62640899 0.064408496 0.59184152 0.029841021 0.54828393 0.0076473355 0.5 -7.4505806e-08
		 0.45171607 0.0076473504 0.40815851 0.029841051 0.37359107 0.064408526 0.3513974 0.1079661
		 0.34374997 0.15625 0.3513974 0.2045339 0.37359107 0.24809146 0.40815854 0.28265893
		 0.4517161 0.3048526 0.5 0.3125 0.54828387 0.3048526 0.59184146 0.28265893 0.62640893
		 0.24809146 0.6486026 0.2045339 0.65625 0.15625 0.375 0.3125 0.38749999 0.3125 0.39999998
		 0.3125 0.41249996 0.3125 0.42499995 0.3125 0.43749994 0.3125 0.44999993 0.3125 0.46249992
		 0.3125 0.4749999 0.3125 0.48749989 0.3125 0.49999988 0.3125 0.51249987 0.3125 0.52499986
		 0.3125 0.53749985 0.3125 0.54999983 0.3125 0.56249982 0.3125 0.57499981 0.3125 0.5874998
		 0.3125 0.59999979 0.3125 0.61249977 0.3125 0.62499976 0.3125 0.375 0.6875 0.38749999
		 0.6875 0.39999998 0.6875 0.41249996 0.6875 0.42499995 0.6875 0.43749994 0.6875 0.44999993
		 0.6875 0.46249992 0.6875 0.4749999 0.6875 0.48749989 0.6875 0.49999988 0.6875 0.51249987
		 0.6875 0.52499986 0.6875 0.53749985 0.6875 0.54999983 0.6875 0.56249982 0.6875 0.57499981
		 0.6875 0.5874998 0.6875 0.59999979 0.6875 0.61249977 0.6875 0.62499976 0.6875 0.64860266
		 0.79546607 0.62640899 0.75190848 0.59184152 0.71734101 0.54828393 0.69514734 0.5
		 0.68749994 0.45171607 0.69514734 0.40815851 0.71734107 0.37359107 0.75190854 0.3513974
		 0.79546607 0.34374997 0.84375 0.3513974 0.89203393 0.37359107 0.93559146 0.40815854
		 0.97015893 0.4517161 0.9923526 0.5 1 0.54828387 0.9923526 0.59184146 0.97015893 0.62640893
		 0.93559146 0.6486026 0.89203393 0.65625 0.84375 0.5 0.15625 0.5 0.84375 0.41249996
		 0.3125 0.42499995 0.3125 0.42499995 0.6875 0.41249996 0.6875 0.43749994 0.3125 0.43749994
		 0.6875 0.4749999 0.3125 0.48749989 0.3125 0.48749989 0.6875 0.4749999 0.6875 0.49999988
		 0.3125 0.49999988 0.6875 0.53749985 0.3125 0.54999983 0.3125 0.54999983 0.6875 0.53749985
		 0.6875 0.56249982 0.3125 0.56249982 0.6875 0.59999979 0.3125 0.61249977 0.3125 0.61249977
		 0.6875 0.59999979 0.6875 0.62499976 0.3125 0.62499976 0.6875;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 66 ".vt[0:65]"  0.26319063 -0.27673483 -0.085515812 0.22388333 -0.27673483 -0.16266075
		 0.16266075 -0.27673483 -0.22388327 0.085515797 -0.27673483 -0.26319057 0 -0.27673483 -0.27673495
		 -0.085515797 -0.27673483 -0.26319057 -0.16266072 -0.27673483 -0.22388327 -0.22388321 -0.27673483 -0.16266069
		 -0.26319051 -0.27673483 -0.085515782 -0.27673489 -0.27673483 0 -0.26319051 -0.27673483 0.085515782
		 -0.22388321 -0.27673483 0.16266066 -0.16266066 -0.27673483 0.22388321 -0.085515782 -0.27673483 0.26319051
		 -8.2473406e-09 -0.27673483 0.27673483 0.085515752 -0.27673483 0.26319045 0.16266063 -0.27673483 0.22388321
		 0.22388315 -0.27673483 0.16266066 0.26319045 -0.27673483 0.085515767 0.27673483 -0.27673483 0
		 0.26319063 0.27673483 -0.085515812 0.22388333 0.27673483 -0.16266075 0.16266075 0.27673483 -0.22388327
		 0.085515797 0.27673483 -0.26319057 0 0.27673483 -0.27673495 -0.085515797 0.27673483 -0.26319057
		 -0.16266072 0.27673483 -0.22388327 -0.22388321 0.27673483 -0.16266069 -0.26319051 0.27673483 -0.085515782
		 -0.27673489 0.27673483 0 -0.26319051 0.27673483 0.085515782 -0.22388321 0.27673483 0.16266066
		 -0.16266066 0.27673483 0.22388321 -0.085515782 0.27673483 0.26319051 -8.2473406e-09 0.27673483 0.27673483
		 0.085515752 0.27673483 0.26319045 0.16266063 0.27673483 0.22388321 0.22388315 0.27673483 0.16266066
		 0.26319045 0.27673483 0.085515767 0.27673483 0.27673483 0 0 -0.27673483 0 0 0.27673483 0
		 0.1839627 -0.27673483 -0.88475972 -5.5511151e-17 -0.27673483 -0.8983041 -5.5511151e-17 0.27673483 -0.8983041
		 0.1839627 0.27673483 -0.88475972 -0.1839627 -0.27673483 -0.88475972 -0.1839627 0.27673483 -0.88475972
		 -0.88475966 -0.27673483 -0.18396275 -0.89830399 -0.27673483 0 -0.89830399 0.27673483 0
		 -0.88475966 0.27673483 -0.18396275 -0.88475966 -0.27673483 0.18396275 -0.88475966 0.27673483 0.18396275
		 -0.18396236 -0.27673483 0.88475966 1.8626451e-07 -0.27673483 0.89830399 1.8626451e-07 0.27673483 0.89830399
		 -0.18396236 0.27673483 0.88475966 0.18396272 -0.27673483 0.8847596 0.18396272 0.27673483 0.8847596
		 0.88475955 -0.27673483 0.18396276 0.8983041 -0.27673483 6.6682696e-07 0.8983041 0.27673483 6.6682696e-07
		 0.88475955 0.27673483 0.18396276 0.88476002 -0.27673483 -0.18396147 0.88476002 0.27673483 -0.18396147;
	setAttr -s 148 ".ed[0:147]"  0 1 0 1 2 0 2 3 0 3 4 1 4 5 1 5 6 0 6 7 0
		 7 8 0 8 9 1 9 10 1 10 11 0 11 12 0 12 13 0 13 14 1 14 15 1 15 16 0 16 17 0 17 18 0
		 18 19 1 19 0 1 20 21 0 21 22 0 22 23 0 23 24 1 24 25 1 25 26 0 26 27 0 27 28 0 28 29 1
		 29 30 1 30 31 0 31 32 0 32 33 0 33 34 1 34 35 1 35 36 0 36 37 0 37 38 0 38 39 1 39 20 1
		 0 20 0 1 21 1 2 22 1 3 23 0 5 25 0 6 26 1 7 27 1 8 28 0 10 30 0 11 31 1 12 32 1 13 33 0
		 15 35 0 16 36 1 17 37 1 18 38 0 40 0 1 40 1 1 40 2 1 40 3 1 40 4 1 40 5 1 40 6 1
		 40 7 1 40 8 1 40 9 1 40 10 1 40 11 1 40 12 1 40 13 1 40 14 1 40 15 1 40 16 1 40 17 1
		 40 18 1 40 19 1 20 41 1 21 41 1 22 41 1 23 41 1 24 41 1 25 41 1 26 41 1 27 41 1 28 41 1
		 29 41 1 30 41 1 31 41 1 32 41 1 33 41 1 34 41 1 35 41 1 36 41 1 37 41 1 38 41 1 39 41 1
		 3 42 0 4 43 1 42 43 0 24 44 1 43 44 1 23 45 0 45 44 0 42 45 0 5 46 0 43 46 0 25 47 0
		 46 47 0 44 47 0 8 48 0 9 49 1 48 49 0 29 50 1 49 50 1 28 51 0 51 50 0 48 51 0 10 52 0
		 49 52 0 30 53 0 52 53 0 50 53 0 13 54 0 14 55 1 54 55 0 34 56 1 55 56 1 33 57 0 57 56 0
		 54 57 0 15 58 0 55 58 0 35 59 0 58 59 0 56 59 0 18 60 0 19 61 1 60 61 0 39 62 1 61 62 1
		 38 63 0 63 62 0 60 63 0 0 64 0 61 64 0 20 65 0 64 65 0 62 65 0;
	setAttr -s 84 -ch 296 ".fc[0:83]" -type "polyFaces" 
		f 4 0 41 -21 -41
		mu 0 4 20 21 42 41
		f 4 1 42 -22 -42
		mu 0 4 21 22 43 42
		f 4 2 43 -23 -43
		mu 0 4 22 23 44 43
		f 4 98 100 -103 -104
		mu 0 4 84 85 86 87
		f 4 105 107 -109 -101
		mu 0 4 85 88 89 86
		f 4 5 45 -26 -45
		mu 0 4 25 26 47 46
		f 4 6 46 -27 -46
		mu 0 4 26 27 48 47
		f 4 7 47 -28 -47
		mu 0 4 27 28 49 48
		f 4 111 113 -116 -117
		mu 0 4 90 91 92 93
		f 4 118 120 -122 -114
		mu 0 4 91 94 95 92
		f 4 10 49 -31 -49
		mu 0 4 30 31 52 51
		f 4 11 50 -32 -50
		mu 0 4 31 32 53 52
		f 4 12 51 -33 -51
		mu 0 4 32 33 54 53
		f 4 124 126 -129 -130
		mu 0 4 96 97 98 99
		f 4 131 133 -135 -127
		mu 0 4 97 100 101 98
		f 4 15 53 -36 -53
		mu 0 4 35 36 57 56
		f 4 16 54 -37 -54
		mu 0 4 36 37 58 57
		f 4 17 55 -38 -55
		mu 0 4 37 38 59 58
		f 4 137 139 -142 -143
		mu 0 4 102 103 104 105
		f 4 144 146 -148 -140
		mu 0 4 103 106 107 104
		f 3 -1 -57 57
		mu 0 3 1 0 82
		f 3 -2 -58 58
		mu 0 3 2 1 82
		f 3 -3 -59 59
		mu 0 3 3 2 82
		f 3 -4 -60 60
		mu 0 3 4 3 82
		f 3 -5 -61 61
		mu 0 3 5 4 82
		f 3 -6 -62 62
		mu 0 3 6 5 82
		f 3 -7 -63 63
		mu 0 3 7 6 82
		f 3 -8 -64 64
		mu 0 3 8 7 82
		f 3 -9 -65 65
		mu 0 3 9 8 82
		f 3 -10 -66 66
		mu 0 3 10 9 82
		f 3 -11 -67 67
		mu 0 3 11 10 82
		f 3 -12 -68 68
		mu 0 3 12 11 82
		f 3 -13 -69 69
		mu 0 3 13 12 82
		f 3 -14 -70 70
		mu 0 3 14 13 82
		f 3 -15 -71 71
		mu 0 3 15 14 82
		f 3 -16 -72 72
		mu 0 3 16 15 82
		f 3 -17 -73 73
		mu 0 3 17 16 82
		f 3 -18 -74 74
		mu 0 3 18 17 82
		f 3 -19 -75 75
		mu 0 3 19 18 82
		f 3 -20 -76 56
		mu 0 3 0 19 82
		f 3 20 77 -77
		mu 0 3 80 79 83
		f 3 21 78 -78
		mu 0 3 79 78 83
		f 3 22 79 -79
		mu 0 3 78 77 83
		f 3 23 80 -80
		mu 0 3 77 76 83
		f 3 24 81 -81
		mu 0 3 76 75 83
		f 3 25 82 -82
		mu 0 3 75 74 83
		f 3 26 83 -83
		mu 0 3 74 73 83
		f 3 27 84 -84
		mu 0 3 73 72 83
		f 3 28 85 -85
		mu 0 3 72 71 83
		f 3 29 86 -86
		mu 0 3 71 70 83
		f 3 30 87 -87
		mu 0 3 70 69 83
		f 3 31 88 -88
		mu 0 3 69 68 83
		f 3 32 89 -89
		mu 0 3 68 67 83
		f 3 33 90 -90
		mu 0 3 67 66 83
		f 3 34 91 -91
		mu 0 3 66 65 83
		f 3 35 92 -92
		mu 0 3 65 64 83
		f 3 36 93 -93
		mu 0 3 64 63 83
		f 3 37 94 -94
		mu 0 3 63 62 83
		f 3 38 95 -95
		mu 0 3 62 81 83
		f 3 39 76 -96
		mu 0 3 81 80 83
		f 4 3 97 -99 -97
		mu 0 4 23 24 85 84
		f 4 -24 101 102 -100
		mu 0 4 45 44 87 86
		f 4 -44 96 103 -102
		mu 0 4 44 23 84 87
		f 4 4 104 -106 -98
		mu 0 4 24 25 88 85
		f 4 44 106 -108 -105
		mu 0 4 25 46 89 88
		f 4 -25 99 108 -107
		mu 0 4 46 45 86 89
		f 4 8 110 -112 -110
		mu 0 4 28 29 91 90
		f 4 -29 114 115 -113
		mu 0 4 50 49 93 92
		f 4 -48 109 116 -115
		mu 0 4 49 28 90 93
		f 4 9 117 -119 -111
		mu 0 4 29 30 94 91
		f 4 48 119 -121 -118
		mu 0 4 30 51 95 94
		f 4 -30 112 121 -120
		mu 0 4 51 50 92 95
		f 4 13 123 -125 -123
		mu 0 4 33 34 97 96
		f 4 -34 127 128 -126
		mu 0 4 55 54 99 98
		f 4 -52 122 129 -128
		mu 0 4 54 33 96 99
		f 4 14 130 -132 -124
		mu 0 4 34 35 100 97
		f 4 52 132 -134 -131
		mu 0 4 35 56 101 100
		f 4 -35 125 134 -133
		mu 0 4 56 55 98 101
		f 4 18 136 -138 -136
		mu 0 4 38 39 103 102
		f 4 -39 140 141 -139
		mu 0 4 60 59 105 104
		f 4 -56 135 142 -141
		mu 0 4 59 38 102 105
		f 4 19 143 -145 -137
		mu 0 4 39 40 106 103
		f 4 40 145 -147 -144
		mu 0 4 40 61 107 106
		f 4 -40 138 147 -146
		mu 0 4 61 60 104 107;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "low_null" -p "target_half_bend";
	rename -uid "5AD11BF8-4593-D27A-70DA-739B3CA9BCC9";
	setAttr ".t" -type "double3" 0 0 1.0277255346024923 ;
createNode transform -n "pCone1" -p "low_null";
	rename -uid "5BB87E62-44FB-91DE-FA74-669A50BFBA1E";
createNode mesh -n "pConeShape1" -p "pCone1";
	rename -uid "8F6C9071-44CE-7E46-74A7-6E9986972BB9";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr -s 2 ".gtag";
	setAttr ".gtag[0].gtagnm" -type "string" "bottom";
	setAttr ".gtag[0].gtagcmp" -type "componentList" 1 "f[0]";
	setAttr ".gtag[1].gtagnm" -type "string" "sides";
	setAttr ".gtag[1].gtagcmp" -type "componentList" 1 "f[1:20]";
	setAttr ".pv" -type "double2" 0.41362711787223816 0.24999994039535522 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr -s 42 ".uvst[0].uvsp[0:41]" -type "float2" 0.7377643 0.1727457
		 0.70225441 0.1030536 0.64694643 0.04774563 0.5772543 0.012235746 0.5 -1.1920929e-07
		 0.4227457 0.012235761 0.35305363 0.047745675 0.2977457 0.10305364 0.26223582 0.17274573
		 0.24999994 0.25 0.26223582 0.32725427 0.2977457 0.39694634 0.35305366 0.4522543 0.42274573
		 0.48776418 0.5 0.5 0.57725424 0.48776415 0.64694631 0.45225427 0.70225424 0.39694631
		 0.73776412 0.32725424 0.75 0.25 0.25 0.5 0.27500001 0.5 0.30000001 0.5 0.32500002
		 0.5 0.35000002 0.5 0.37500003 0.5 0.40000004 0.5 0.42500004 0.5 0.45000005 0.5 0.47500005
		 0.5 0.50000006 0.5 0.52500004 0.5 0.55000001 0.5 0.57499999 0.5 0.59999996 0.5 0.62499994
		 0.5 0.64999992 0.5 0.67499989 0.5 0.69999987 0.5 0.72499985 0.5 0.74999982 0.5 0.5
		 1;
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr -s 21 ".pt[0:20]" -type "float3"  -0.68786651 0.72326517 0.22350137 
		-0.58513421 0.72326517 0.42512485 -0.42512485 0.72326517 0.58513421 -0.22350135 0.72326517 
		0.68786645 0 0.72326517 0.72326553 0.22350135 0.72326517 0.68786639 0.42512476 0.72326517 
		0.58513403 0.58513403 0.72326517 0.42512473 0.68786627 0.72326517 0.22350128 0.72326535 
		0.72326517 0 0.68786627 0.72326517 -0.22350128 0.58513397 0.72326517 -0.4251247 0.4251247 
		0.72326517 -0.58513391 0.22350128 0.72326517 -0.68786615 2.1554982e-08 0.72326517 
		-0.72326529 -0.22350122 0.72326517 -0.68786615 -0.42512462 0.72326517 -0.58513385 
		-0.58513385 0.72326517 -0.42512465 -0.68786609 0.72326517 -0.22350124 -0.72326517 
		0.72326517 0 0 -0.72326517 0;
	setAttr -s 21 ".vt[0:20]"  0.95105714 -1 -0.30901718 0.80901754 -1 -0.5877856
		 0.5877856 -1 -0.80901748 0.30901715 -1 -0.95105702 0 -1 -1.000000476837 -0.30901715 -1 -0.95105696
		 -0.58778548 -1 -0.8090173 -0.80901724 -1 -0.58778542 -0.95105678 -1 -0.30901706 -1.000000238419 -1 0
		 -0.95105678 -1 0.30901706 -0.80901718 -1 0.58778536 -0.58778536 -1 0.80901712 -0.30901706 -1 0.95105666
		 -2.9802322e-08 -1 1.000000119209 0.30901697 -1 0.9510566 0.58778524 -1 0.80901706
		 0.809017 -1 0.5877853 0.95105654 -1 0.309017 1 -1 0 0 1 0;
	setAttr -s 40 ".ed[0:39]"  0 1 0 1 2 0 2 3 0 3 4 0 4 5 0 5 6 0 6 7 0
		 7 8 0 8 9 0 9 10 0 10 11 0 11 12 0 12 13 0 13 14 0 14 15 0 15 16 0 16 17 0 17 18 0
		 18 19 0 19 0 0 0 20 1 1 20 1 2 20 1 3 20 1 4 20 1 5 20 1 6 20 1 7 20 1 8 20 1 9 20 1
		 10 20 1 11 20 1 12 20 1 13 20 1 14 20 1 15 20 1 16 20 1 17 20 1 18 20 1 19 20 1;
	setAttr -s 21 -ch 80 ".fc[0:20]" -type "polyFaces" 
		f 20 -20 -19 -18 -17 -16 -15 -14 -13 -12 -11 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
		mu 0 20 0 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1
		f 3 0 21 -21
		mu 0 3 20 21 41
		f 3 1 22 -22
		mu 0 3 21 22 41
		f 3 2 23 -23
		mu 0 3 22 23 41
		f 3 3 24 -24
		mu 0 3 23 24 41
		f 3 4 25 -25
		mu 0 3 24 25 41
		f 3 5 26 -26
		mu 0 3 25 26 41
		f 3 6 27 -27
		mu 0 3 26 27 41
		f 3 7 28 -28
		mu 0 3 27 28 41
		f 3 8 29 -29
		mu 0 3 28 29 41
		f 3 9 30 -30
		mu 0 3 29 30 41
		f 3 10 31 -31
		mu 0 3 30 31 41
		f 3 11 32 -32
		mu 0 3 31 32 41
		f 3 12 33 -33
		mu 0 3 32 33 41
		f 3 13 34 -34
		mu 0 3 33 34 41
		f 3 14 35 -35
		mu 0 3 34 35 41
		f 3 15 36 -36
		mu 0 3 35 36 41
		f 3 16 37 -37
		mu 0 3 36 37 41
		f 3 17 38 -38
		mu 0 3 37 38 41
		f 3 18 39 -39
		mu 0 3 38 39 41
		f 3 19 20 -40
		mu 0 3 39 40 41;
	setAttr ".cd" -type "dataPolyComponent" Index_Data Edge 0 ;
	setAttr ".cvd" -type "dataPolyComponent" Index_Data Vertex 0 ;
	setAttr ".pd[0]" -type "dataPolyComponent" Index_Data UV 0 ;
	setAttr ".hfd" -type "dataPolyComponent" Index_Data Face 0 ;
createNode transform -n "bendV_mue" -p "bend_driver";
	rename -uid "51C27264-4B26-35FA-F5EA-5FAFCB9F66A7";
	setAttr ".t" -type "double3" 0 1.4407125245880921 -1.0356520276933088 ;
	setAttr -l on -k off ".sx";
	setAttr -l on -k off ".sy";
	setAttr -l on -k off ".sz";
	setAttr ".dla" yes;
createNode locator -n "bendV_mueShape" -p "bendV_mue";
	rename -uid "7540B047-4541-D5BE-7CEB-8B8614CB602D";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 13;
createNode transform -n "bendH_mue" -p "bend_driver";
	rename -uid "FCC710DB-4AC2-268D-4965-2D8BAF9FAF64";
	setAttr ".t" -type "double3" 0 1.4769762707098137 -3.6238618201677526 ;
	setAttr -l on -k off ".sx";
	setAttr -l on -k off ".sy";
	setAttr -l on -k off ".sz";
	setAttr ".dla" yes;
createNode locator -n "bendH_mueShape" -p "bendH_mue";
	rename -uid "4470495D-4562-324E-6E24-7386F272D164";
	setAttr -k off ".v";
	setAttr ".ove" yes;
	setAttr ".ovc" 22;
createNode transform -n "ZERO";
	rename -uid "DD13DEDF-45D9-B296-C9BF-A594ED0FE8D1";
createNode joint -n "bone_tip_l1";
	rename -uid "CB1A8109-4C26-B323-4F66-9D89522AEBA7";
	addAttr -ci true -sn "worldPos" -ln "worldPos" -at "double3" -nc 3;
	addAttr -ci true -sn "worldPosX" -ln "worldPosX" -at "double" -p "worldPos";
	addAttr -ci true -sn "worldPosY" -ln "worldPosY" -at "double" -p "worldPos";
	addAttr -ci true -sn "worldPosZ" -ln "worldPosZ" -at "double" -p "worldPos";
	addAttr -ci true -sn "BendV" -ln "BendV" -at "double";
	addAttr -ci true -sn "BendH" -ln "BendH" -at "double";
	setAttr ".t" -type "double3" 1.525174629961296 0.85099448179469195 -3.8857805861880479e-16 ;
	setAttr ".mnrl" -type "double3" -360 -360 -360 ;
	setAttr ".mxrl" -type "double3" 360 360 360 ;
	setAttr ".jo" -type "double3" 0 0 58.319999999999986 ;
	setAttr ".radi" 0.60344827586206895;
	setAttr -k on ".worldPos" -type "double3" 0.7812386123180628 0.21416003447843035 
		0.58634606697371594 ;
	setAttr -k on ".worldPos";
	setAttr -k on ".worldPosX";
	setAttr -k on ".worldPosY";
	setAttr -k on ".worldPosZ";
	setAttr -k on ".BendV" 0.21416003447843035;
	setAttr -k on ".BendH" 0.58634606697371594;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "C93D01FD-4801-1FBD-C0F5-F295DD743135";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "ADABB605-4C15-A7F3-7A3E-629D7494CF08";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "94973F08-4037-CC6F-D8B0-4381896EA023";
createNode displayLayerManager -n "layerManager";
	rename -uid "11B9CEC5-4B3B-A180-F7C1-7CA4D671FC12";
createNode displayLayer -n "defaultLayer";
	rename -uid "E58BAE74-425C-8EAA-C8A7-6A9417105507";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "7E6F43D3-468E-FB47-34B7-44AEB4719C4D";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "61AEF92A-44C4-88CD-2DBA-57AF68D9DB80";
	setAttr ".g" yes;
createNode aiOptions -s -n "defaultArnoldRenderOptions";
	rename -uid "DE247EF8-4882-661C-3A7D-CFBEEDE5008C";
	setAttr ".version" -type "string" "5.2.1.1";
createNode aiAOVFilter -s -n "defaultArnoldFilter";
	rename -uid "BF95CFF6-4046-BE65-47E3-BBAF009E2E82";
	setAttr ".ai_translator" -type "string" "gaussian";
createNode aiAOVDriver -s -n "defaultArnoldDriver";
	rename -uid "63C89A33-4EDF-0820-FA9E-DCB25127CDF8";
	setAttr ".ai_translator" -type "string" "exr";
createNode aiAOVDriver -s -n "defaultArnoldDisplayDriver";
	rename -uid "71498F0E-4BC8-5399-DD20-199F13EE72BF";
	setAttr ".output_mode" 0;
	setAttr ".ai_translator" -type "string" "maya";
createNode math_SlerpQuaternion -n "math_SlerpQuaternion1";
	rename -uid "356AD3AE-4618-1E32-7292-2FAEC29B397D";
createNode quatToEuler -n "quatToEuler1";
	rename -uid "BB14A287-45AE-A17C-C1A8-8C91C31B2CE1";
createNode eulerToQuat -n "eulerToQuat2";
	rename -uid "C7BC5F35-484A-1510-9613-2094FA6AB257";
createNode eulerToQuat -n "eulerToQuat3";
	rename -uid "A69EA9ED-4848-6E4D-E172-AE816B09F1A6";
	setAttr ".irt" -type "double3" 0 -45 0 ;
createNode quatProd -n "quatProd1";
	rename -uid "990D755E-4653-0903-EB2C-AD84F842C3A3";
	setAttr ".i1y" -0.38268343236508978;
	setAttr ".i1w" 0.92387953251128674;
createNode quatProd -n "quatProd2";
	rename -uid "668A1B03-4611-1D47-5C13-B8BC3CEFD874";
createNode quatInvert -n "quatInvert1";
	rename -uid "CC3847A4-4612-E98B-6AD6-EB8FD3B36419";
createNode script -n "uiConfigurationScriptNode";
	rename -uid "B82D1647-4491-1B43-1759-54BFF6473028";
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
		+ "            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -shadows 0\n            -captureSequenceNumber -1\n            -width 854\n            -height 724\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -docTag \"isolOutln_fromSeln\" \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n"
		+ "            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n"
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
		+ "                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n"
		+ "                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -connectionMinSegment 0.03\n                -connectionOffset 0.03\n                -connectionRoundness 0.8\n                -connectionTension -100\n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 0\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n"
		+ "                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"Stereo\" (localizedPanelLabel(\"Stereo\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Stereo\")) -mbv $menusOkayInPanels  $panelName;\n{ string $editorName = ($panelName+\"Editor\");\n            stereoCameraView -e \n                -editorChanged \"updateModelPanelBar\" \n                -camera \"|persp\" \n                -useInteractiveMode 0\n                -displayLights \"default\" \n                -displayAppearance \"wireframe\" \n                -activeOnly 0\n                -ignorePanZoom 0\n                -wireframeOnShaded 0\n                -headsUpDisplay 1\n                -holdOuts 1\n                -selectionHiliteDisplay 1\n                -useDefaultMaterial 0\n"
		+ "                -bufferMode \"double\" \n                -twoSidedLighting 1\n                -backfaceCulling 0\n                -xray 0\n                -jointXray 0\n                -activeComponentsXray 0\n                -displayTextures 0\n                -smoothWireframe 0\n                -lineWidth 1\n                -textureAnisotropic 0\n                -textureHilight 1\n                -textureSampling 2\n                -textureDisplay \"modulate\" \n                -textureMaxSize 32768\n                -fogging 0\n                -fogSource \"fragment\" \n                -fogMode \"linear\" \n                -fogStart 0\n                -fogEnd 100\n                -fogDensity 0.1\n                -fogColor 0.5 0.5 0.5 1 \n                -depthOfFieldPreview 1\n                -maxConstantTransparency 1\n                -rendererOverrideName \"stereoOverrideVP2\" \n                -objectFilterShowInHUD 1\n                -isFiltered 0\n                -colorResolution 4 4 \n                -bumpResolution 4 4 \n                -textureCompression 0\n"
		+ "                -transparencyAlgorithm \"frontAndBackCull\" \n                -transpInShadows 0\n                -cullingOverride \"none\" \n                -lowQualityLighting 0\n                -maximumNumHardwareLights 0\n                -occlusionCulling 0\n                -shadingModel 0\n                -useBaseRenderer 0\n                -useReducedRenderer 0\n                -smallObjectCulling 0\n                -smallObjectThreshold -1 \n                -interactiveDisableShadows 0\n                -interactiveBackFaceCull 0\n                -sortTransparent 1\n                -controllers 1\n                -nurbsCurves 1\n                -nurbsSurfaces 1\n                -polymeshes 1\n                -subdivSurfaces 1\n                -planes 1\n                -lights 1\n                -cameras 1\n                -controlVertices 1\n                -hulls 1\n                -grid 1\n                -imagePlane 1\n                -joints 1\n                -ikHandles 1\n                -deformers 1\n                -dynamics 1\n"
		+ "                -particleInstancers 1\n                -fluids 1\n                -hairSystems 1\n                -follicles 1\n                -nCloths 1\n                -nParticles 1\n                -nRigids 1\n                -dynamicConstraints 1\n                -locators 1\n                -manipulators 1\n                -pluginShapes 1\n                -dimensions 1\n                -handles 1\n                -pivots 1\n                -textures 1\n                -strokes 1\n                -motionTrails 1\n                -clipGhosts 1\n                -bluePencil 1\n                -greasePencils 0\n                -shadows 0\n                -captureSequenceNumber -1\n                -width 0\n                -height 0\n                -sceneRenderFilter 0\n                -displayMode \"centerEye\" \n                -viewColor 0 0 0 1 \n                -useCustomBackground 1\n                $editorName;\n            stereoCameraView -e -viewSelected 0 $editorName; };\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n"
		+ "\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"vacantCell.xP:/\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 854\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 854\\n    -height 724\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 1 -size 100 -divisions 1 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "5FA7DFA4-4613-2C28-7FC1-E4A0D32C8E58";
	setAttr ".b" -type "string" "playbackOptions -min 0 -max 40 -ast 0 -aet 40 ";
	setAttr ".st" 6;
createNode math_RemapAngle -n "math_RemapAngle1";
	rename -uid "4A3C40FA-4C3F-9352-AB6B-3481CEA2CB8E";
createNode math_Remap -n "math_Remap1";
	rename -uid "F87CBA0D-46DD-AE3B-EAFF-3AA7039FBEF0";
createNode decomposeRotate -n "decomposeRotate1";
	rename -uid "DED25EC9-4630-36E8-4089-CA94548CD950";
createNode math_Multiply -n "math_Multiply1";
	rename -uid "9BC13E9C-4966-1709-545C-C79F0FCB5673";
	setAttr ".input2" 3.14;
createNode math_Divide -n "math_Divide1";
	rename -uid "E72BCD62-4688-1EA4-BA23-439A4DEBB69C";
	setAttr ".input2" 180;
createNode unitConversion -n "unitConversion6";
	rename -uid "02946CDA-481E-7E14-11A3-6087B45BDDE1";
	setAttr ".cf" 57.295779513082323;
createNode multMatrix -n "multMatrix1";
	rename -uid "A922976E-426A-16B1-6132-3DA14FB28410";
	setAttr -s 2 ".i";
createNode inverseMatrix -n "target_joint_orient_inverse_matrix";
	rename -uid "1FBDCC23-4FE8-C894-CCC9-99977A437D4D";
createNode remapValue -n "remapValue1";
	rename -uid "5F6E110D-4D29-4BF3-ED71-6D843519BD4B";
	setAttr -s 2 ".vl[0:1]"  0 0 1 1 1 1;
	setAttr -s 2 ".cl";
	setAttr ".cl[0].clp" 0;
	setAttr ".cl[0].clc" -type "float3" 0 0 0 ;
	setAttr ".cl[0].cli" 1;
	setAttr ".cl[1].clp" 1;
	setAttr ".cl[1].clc" -type "float3" 1 1 1 ;
	setAttr ".cl[1].cli" 1;
createNode wm_catmullRomSplineInterpolation -n "wm_catmullRomSplineInterpolation1";
	rename -uid "5A8C06EE-4241-0938-659A-2A89326E3030";
createNode wm_catmullRomSplineInterpolation -n "sdk1";
	rename -uid "69136312-439D-9C97-4208-3496894CF646";
	setAttr -s 4 ".p1t[0:3]" -type "double3" -45 0 0 -90 1 0 -130 2 
		0 -150 2.999 0;
	setAttr -k on ".t" 0;
createNode lambert -n "lambert2";
	rename -uid "AC473DE9-4DCA-84E1-B5B0-05AFDD7A967B";
	setAttr ".c" -type "float3" 0 1 0.1498 ;
createNode shadingEngine -n "lambert2SG";
	rename -uid "4C789FEC-496D-90F9-2197-859B5778F52F";
	setAttr ".ihi" 0;
	setAttr ".ro" yes;
createNode materialInfo -n "materialInfo1";
	rename -uid "12E0B649-4640-6AC5-5EC3-B987A1426AE7";
createNode math_Multiply -n "math_Multiply9";
	rename -uid "B6A8FCAE-47A0-0F78-76A8-B795AA1BFDD2";
	setAttr ".input1" -1;
	setAttr ".input2" 0.25;
createNode math_RotateVectorByMatrix -n "math_RotateVectorByMatrix1";
	rename -uid "5B7EA521-4131-04E6-3C67-11BE644C0371";
	addAttr -ci true -sn "bendV" -ln "bendV" -at "doubleAngle";
	addAttr -ci true -sn "bendH" -ln "bendH" -at "doubleAngle";
	setAttr ".input1" -type "double3" 1 0 0 ;
createNode composeMatrix -n "target_joint_orient_matrix";
	rename -uid "33740432-4C31-3166-B191-529D7F8EC308";
createNode decomposeRotate -n "target_decomposeRotate";
	rename -uid "8963B834-4CE2-F39F-08D8-B2BF0954F59F";
createNode pairBlend -n "pairBlend1";
	rename -uid "4DA54690-4B08-41C8-EC7E-86808BE2BE2A";
	setAttr ".w" 0.5;
	setAttr ".ri" 1;
createNode composeRotate -n "composeRotate1";
	rename -uid "0302531B-4AFD-8F97-D4B2-D393FA656C41";
createNode axisAngleToQuat -n "Q_bendV";
	rename -uid "9B2495DE-4604-E139-9946-409FFE4FA048";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "bendV_rad_to_deg";
	rename -uid "42392EE6-4CD4-4DD7-F5FE-00B0250C1638";
	setAttr ".cf" 57.295779513082323;
createNode axisAngleToQuat -n "Q_bendH";
	rename -uid "429B15B4-4486-B22D-9471-13AB7975E121";
	setAttr ".ia" -type "double3" 1 0 0 ;
createNode unitConversion -n "bendH_rad_to_deg";
	rename -uid "44F9C626-43D9-9D41-AEF9-3C90E98A836A";
	setAttr ".cf" 57.295779513082323;
createNode unitConversion -n "unitConversion20";
	rename -uid "32BC16C1-41D1-304A-DF46-79893F434AA8";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply12";
	rename -uid "980D3B30-485A-0CC2-C6FA-7184FA1FFEDF";
	setAttr ".input2" 90;
createNode unitConversion -n "unitConversion21";
	rename -uid "8D6FC8EF-4F34-E290-1EAA-C2861F9487EF";
	setAttr ".cf" 0.017453292519943295;
createNode unitConversion -n "unitConversion22";
	rename -uid "F9AF9B11-4151-11ED-D776-98B7649F9836";
	setAttr ".cf" 0.017453292519943295;
createNode math_Multiply -n "math_Multiply13";
	rename -uid "479F384F-4CE8-19BB-7F0C-99B166E7BD11";
	setAttr ".input2" 90;
createNode unitConversion -n "unitConversion23";
	rename -uid "E48816A1-47D5-56E4-0EA7-BB9B5069ACF0";
	setAttr ".cf" 0.017453292519943295;
createNode eulerToQuat -n "axisOrient";
	rename -uid "9E81EF6B-4A22-6785-0AC8-5C9346B0831E";
createNode math_MultiplyQuaternion -n "math_MultiplyQuaternion1";
	rename -uid "7EE11EDE-4E3A-56AB-0A56-249A7C540D64";
createNode math_MultiplyQuaternion -n "math_MultiplyQuaternion2";
	rename -uid "F8D0436C-4F68-56E6-291B-E59C021A4BF4";
createNode quatToEuler -n "quatToEuler2";
	rename -uid "401B0C05-46A0-9FEE-9E9D-B695AA5D6A2A";
createNode decomposeRotate -n "decomposeRotate2";
	rename -uid "F237EEF9-4232-E301-E245-C6BF643CC7FA";
	setAttr ".r" -type "double3" 0 0 -90 ;
createNode math_InverseQuaternion -n "math_InverseQuaternion1";
	rename -uid "24DBCE51-45E2-7004-12CA-68A2ED949B56";
createNode axisAngleToQuat -n "axisAngleToQuat1";
	rename -uid "CC94D52B-4144-9FE0-C8CB-ABB1403E41BB";
createNode eulerToQuat -n "eulerToQuat5";
	rename -uid "625722F5-431B-6A3C-B013-928A264C9534";
createNode composeMatrix -n "composeMatrix1";
	rename -uid "FF5905C1-4511-2297-A4AA-0F989F3EAE17";
	setAttr ".uer" no;
createNode math_RotateVectorByQuaternion -n "outY_is_bendV";
	rename -uid "63B5960C-4F96-9CA5-6720-D2B7770492C2";
createNode math_RotateVectorByQuaternion -n "math_RotateVectorByQuaternion2";
	rename -uid "FCB82BDB-4CFC-07F1-28F7-9EA26E805438";
	setAttr ".input1" -type "double3" 1 0 0 ;
createNode mue_bendDriver -n "mue_bendDriver1";
	rename -uid "D046EA7C-4F55-8837-6B41-EAA895517233";
	setAttr ".ao" -type "double3" 0 0 90 ;
createNode mue_sdkRotate -n "mue_sdkRotate1";
	rename -uid "6012C40C-476D-F6BC-EEE5-B3A96250F07C";
	setAttr -s 3 ".ks";
	setAttr ".ks[1].kt" 45;
	setAttr ".ks[1].kr" -type "double3" -56.1 0 0 ;
	setAttr ".ks[2].kt" 90;
	setAttr ".ks[2].kr" -type "double3" 0 0 50.5 ;
createNode mue_greaterThan -n "x_greaterThan_0";
	rename -uid "E17B9A1D-4071-2BBC-95F2-B1B148CC9DED";
createNode math_Asin -n "math_Asin2";
	rename -uid "C36E3141-4468-F3D7-C135-FBBEE9F63B5F";
createNode math_Max -n "z";
	rename -uid "33CED82E-47B0-9E54-B4A1-7989BE9C8F0D";
	setAttr ".input1" -1;
createNode math_Min -n "math_Min2";
	rename -uid "CAF98F5D-458D-ECF8-F8D5-29BB16F24309";
	setAttr ".input1" 1;
createNode math_Add -n "math_Add1";
	rename -uid "C45CA263-4040-697E-86BB-5AB99D2CCF70";
	setAttr ".input2" 180;
createNode math_Subtract -n "math_Subtract5";
	rename -uid "252FBA04-4030-1D9B-AE71-D8B733BD75E3";
	setAttr ".input1" -180;
createNode unitConversion -n "unitConversion61";
	rename -uid "D3DA78A9-4D5F-C11E-B6A4-FDA0FBFD7D73";
	setAttr ".cf" 57.295779513082323;
createNode unitConversion -n "unitConversion62";
	rename -uid "78E70E0D-49BF-C86F-0970-3F8CB165CCCF";
	setAttr ".cf" 57.295779513082323;
createNode math_Negate -n "math_Negate1";
	rename -uid "18CA7005-4BF4-29D8-6097-5B917875A469";
createNode math_Atan2 -n "math_Atan21";
	rename -uid "8CFFB014-4C51-F9A5-A5FC-97A9AA4F59AC";
createNode mue_if -n "mue_if1";
	rename -uid "7D1CF2CA-4E94-8FAC-1279-0EA77F8CADB1";
createNode mue_greaterThan -n "y_greaterThan_0";
	rename -uid "1FADBC45-48CC-A564-C5AF-4CB05E9AB0FC";
createNode math_Max -n "y";
	rename -uid "0EA1B49E-4339-0ED0-001A-3FA9F24E7F72";
	setAttr ".input1" -1;
createNode math_Min -n "math_Min1";
	rename -uid "6B374C8B-4407-2311-587D-20A069F6434E";
	setAttr ".input1" 1;
createNode mue_if -n "mue_if2";
	rename -uid "A526A3DE-4028-6971-7AD3-C3B4541C77EE";
createNode unitConversion -n "unitConversion51";
	rename -uid "08C48E67-48F3-F694-8189-A8B2BDDB9436";
	setAttr ".cf" 57.295779513082323;
createNode math_Asin -n "math_Asin1";
	rename -uid "538726C4-4BF5-680A-57CC-489A7E907BB8";
createNode math_Subtract -n "math_Subtract2";
	rename -uid "F1AFB7EC-420D-9905-B64C-BCA3DA37BB3F";
	setAttr ".input1" 180;
createNode unitConversion -n "unitConversion41";
	rename -uid "CA699A76-40F9-39FC-97B6-8B85C407157D";
	setAttr ".cf" 57.295779513082323;
createNode mue_if -n "mue_if3";
	rename -uid "78CF5409-4183-1392-7D32-6EB24FB5FF32";
createNode unitConversion -n "unitConversion53";
	rename -uid "57DBAACB-4991-4982-5AC9-2AA6A49EEFE9";
	setAttr ".cf" 57.295779513082323;
createNode math_Subtract -n "math_Subtract1";
	rename -uid "63170FE8-4B5F-05CD-3881-BB8F63DCC04E";
	setAttr ".input1" -180;
createNode unitConversion -n "unitConversion37";
	rename -uid "BAD54750-4BCA-B944-78FB-EFB2A18B4453";
	setAttr ".cf" 57.295779513082323;
createNode decomposeRotate -n "decomposeRotate3";
	rename -uid "D6098178-49F7-EBC8-8939-2BB665C73E80";
createNode math_Add -n "math_Add2";
	rename -uid "9824285D-4A37-40B5-4EDB-9DB704FE1227";
	setAttr ".input2" 1;
createNode math_Atan2 -n "math_Atan22";
	rename -uid "59BFD8E4-468A-8813-87CB-D692832A689B";
createNode math_Negate -n "math_Negate2";
	rename -uid "C310BFB6-41E8-B0F0-8F9E-BAB41B79710D";
createNode math_Multiply -n "math_Multiply14";
	rename -uid "ED5BFBF6-446C-BAA7-015D-ABA4D2ACB030";
	setAttr ".input2" 2;
createNode math_MultiplyAngle -n "bendV1";
	rename -uid "1D1ED131-4DE3-3D69-D97E-19ADA3D41E28";
	setAttr ".input2" 2;
createNode math_MultiplyAngle -n "bendH1";
	rename -uid "A75F897B-4161-24E6-A4D6-D1AAFF81768A";
	setAttr ".input2" 2;
createNode mue_bendDriver -n "mue_bendDriver3";
	rename -uid "FB3E7EAA-497D-9192-6EAA-4ABFE9289E23";
createNode decomposeRotate -n "decomposeRotate4";
	rename -uid "C47A2033-442E-587C-B5B6-8A9D56B1F813";
createNode unitConversion -n "unitConversion65";
	rename -uid "8750D278-4081-B3E2-7192-BA9A9A0820D4";
	setAttr ".cf" 0.017453292519943295;
createNode unitConversion -n "unitConversion66";
	rename -uid "F6F75962-493E-3B72-5B90-B48067135E0A";
	setAttr ".cf" 0.017453292519943295;
createNode mue_bendDriver -n "mue_bendDriver2";
	rename -uid "F88E7E10-49DA-91A9-CDC9-5AA43C18D4F5";
	setAttr ".ao" -type "double3" 0 90 0 ;
createNode mue_sdkRotate -n "mue_sdkRotate2";
	rename -uid "02806BE0-4366-0EF8-D034-2FBE380ACA0F";
	setAttr -s 3 ".ks";
	setAttr ".ks[1].kt" 45;
	setAttr ".ks[2].kt" 90;
createNode mue_sdkVector -n "mue_sdkVector1";
	rename -uid "7D68056F-45E1-5AD1-037C-B39E0B29E97F";
	setAttr -s 3 ".ks";
	setAttr ".ks[1].kt" 45;
	setAttr ".ks[1].kv" -type "double3" 4.5 0 0 ;
	setAttr ".ks[2].kt" 90;
	setAttr ".ks[2].kv" -type "double3" 4.5 1.2000000000000002 0 ;
createNode animCurveTA -n "target_rotateX";
	rename -uid "26F1F916-4B65-6E84-DEF7-ECAC193B1664";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode animCurveTA -n "target_rotateY";
	rename -uid "759D4B9D-4147-CFCB-2793-47BF482FB715";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 45 20 90;
createNode animCurveTA -n "target_rotateZ";
	rename -uid "A61FADFC-41DF-9C25-0157-A39420958780";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode animCurveTU -n "target_visibility";
	rename -uid "BD1E3D15-4B94-66C3-047D-9B95EE9572BB";
	setAttr ".tan" 9;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 1 10 1 20 1;
	setAttr -s 3 ".kot[0:2]"  5 5 5;
createNode animCurveTL -n "target_translateX";
	rename -uid "138275D4-4B46-42E6-F02B-268BB51D2F1C";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode animCurveTL -n "target_translateY";
	rename -uid "57B29D86-42EE-62F9-A817-09BB0C820B3B";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode animCurveTL -n "target_translateZ";
	rename -uid "CE75B352-4745-6877-A70C-A2BD95A8E753";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode animCurveTU -n "target_scaleX";
	rename -uid "0EEDB22E-45B4-4D16-AC96-609853F2C42E";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 1 10 1 20 1;
createNode animCurveTU -n "target_scaleY";
	rename -uid "EB5010F7-45F2-2CE6-B111-0EB42420E17C";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 1 10 1 20 1;
createNode animCurveTU -n "target_scaleZ";
	rename -uid "DEB5A4F1-4538-C22E-6758-FB95BC3B84EA";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 1 10 1 20 1;
createNode animCurveTU -n "target_BendV";
	rename -uid "0FDC812D-413F-E6FC-1BF7-45947A043981";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode animCurveTU -n "target_BendH";
	rename -uid "69C8E85A-4CFD-5F8F-30C5-58BBF1114F8F";
	setAttr ".tan" 18;
	setAttr ".wgt" no;
	setAttr -s 3 ".ktv[0:2]"  0 0 10 0 20 0;
createNode nodeGraphEditorInfo -n "MayaNodeEditorSavedTabsInfo";
	rename -uid "CC356881-4D4E-7968-B965-859B7CFE4EDB";
	setAttr ".tgi[0].tn" -type "string" "Untitled_1";
	setAttr ".tgi[0].vl" -type "double2" 21610.379919657782 -10910.625400219044 ;
	setAttr ".tgi[0].vh" -type "double2" 22992.522721879217 -9823.0928177159403 ;
	setAttr -s 6 ".tgi[0].ni";
	setAttr ".tgi[0].ni[0].x" 22392.052734375;
	setAttr ".tgi[0].ni[0].y" -9699.2255859375;
	setAttr ".tgi[0].ni[0].nvs" 18306;
	setAttr ".tgi[0].ni[1].x" 22838.24609375;
	setAttr ".tgi[0].ni[1].y" -9943.130859375;
	setAttr ".tgi[0].ni[1].nvs" 18305;
	setAttr ".tgi[0].ni[2].x" 21942.701171875;
	setAttr ".tgi[0].ni[2].y" -10208.37109375;
	setAttr ".tgi[0].ni[2].nvs" 18306;
	setAttr ".tgi[0].ni[3].x" 21624.28515625;
	setAttr ".tgi[0].ni[3].y" -9945.7138671875;
	setAttr ".tgi[0].ni[3].nvs" 1921;
	setAttr ".tgi[0].ni[4].x" 22015.806640625;
	setAttr ".tgi[0].ni[4].y" -9952.931640625;
	setAttr ".tgi[0].ni[4].nvs" 18306;
	setAttr ".tgi[0].ni[5].x" 22388.703125;
	setAttr ".tgi[0].ni[5].y" -10060.2841796875;
	setAttr ".tgi[0].ni[5].nvs" 18305;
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
	setAttr -s 3 ".st";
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
	setAttr -s 6 ".s";
select -ne :postProcessList1;
	setAttr -k on ".cch";
	setAttr -cb on ".ihi";
	setAttr -k on ".nds";
	setAttr -cb on ".bnm";
	setAttr -s 2 ".p";
select -ne :defaultRenderUtilityList1;
	setAttr -k on ".cch";
	setAttr -k on ".nds";
	setAttr -s 17 ".u";
select -ne :defaultRenderingList1;
	setAttr -av -k on ".cch";
	setAttr -k on ".ihi";
	setAttr -av -k on ".nds";
	setAttr -cb on ".bnm";
select -ne :lambert1;
	setAttr ".c" -type "float3" 0.1811 0 1 ;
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
	setAttr -s 2 ".dsm";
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
connectAttr "target_rotateY.o" "target.ry";
connectAttr "target_rotateX.o" "target.rx";
connectAttr "target_rotateZ.o" "target.rz";
connectAttr "target_BendV.o" "target.BendV";
connectAttr "target_BendH.o" "target.BendH";
connectAttr "target_scaleX.o" "target.sx";
connectAttr "target_scaleY.o" "target.sy";
connectAttr "target_scaleZ.o" "target.sz";
connectAttr "target_visibility.o" "target.v";
connectAttr "target_translateX.o" "target.tx";
connectAttr "target_translateY.o" "target.ty";
connectAttr "target_translateZ.o" "target.tz";
connectAttr "bone_tip_l.worldPosY" "bone_tip_l.BendV";
connectAttr "bone_tip_l.worldPosZ" "bone_tip_l.BendH";
connectAttr "target.s" "bone_tip_l.is";
connectAttr "decomposeRotate4.obv" "bendV_dr.rz";
connectAttr "decomposeRotate4.obh" "bendH_dr.ry";
connectAttr "composeRotate1.orx" "target_half_bend.rx";
connectAttr "composeRotate1.ory" "target_half_bend.ry";
connectAttr "composeRotate1.orz" "target_half_bend.rz";
connectAttr "target.jo" "target_half_bend.jo";
connectAttr "mue_sdkRotate1.or" "pCylinder1.r";
connectAttr "mue_sdkRotate2.or" "pCone1.r";
connectAttr "mue_sdkVector1.ov" "pCone1.t";
connectAttr "unitConversion65.o" "bendV_mue.rz";
connectAttr "unitConversion66.o" "bendH_mue.ry";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" "lambert2SG.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" "lambert2SG.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr ":defaultArnoldDisplayDriver.msg" ":defaultArnoldRenderOptions.drivers"
		 -na;
connectAttr ":defaultArnoldFilter.msg" ":defaultArnoldRenderOptions.filt";
connectAttr ":defaultArnoldDriver.msg" ":defaultArnoldRenderOptions.drvr";
connectAttr "quatProd1.oq" "math_SlerpQuaternion1.input2";
connectAttr "quatProd2.oq" "quatToEuler1.iq";
connectAttr "quatInvert1.oq" "quatProd1.iq2";
connectAttr "math_SlerpQuaternion1.output" "quatProd2.iq1";
connectAttr "eulerToQuat3.oq" "quatProd2.iq2";
connectAttr "eulerToQuat3.oq" "quatInvert1.iq";
connectAttr "target.r" "decomposeRotate1.r";
connectAttr "unitConversion6.o" "math_Multiply1.input1";
connectAttr "math_Multiply1.output" "math_Divide1.input1";
connectAttr "decomposeRotate1.obv" "unitConversion6.i";
connectAttr "composeMatrix1.omat" "multMatrix1.i[0]";
connectAttr "target_joint_orient_inverse_matrix.omat" "multMatrix1.i[1]";
connectAttr "target_joint_orient_matrix.omat" "target_joint_orient_inverse_matrix.imat"
		;
connectAttr "lambert2.oc" "lambert2SG.ss";
connectAttr "lambert2SG.msg" "materialInfo1.sg";
connectAttr "lambert2.msg" "materialInfo1.m";
connectAttr "multMatrix1.o" "math_RotateVectorByMatrix1.input2";
connectAttr "unitConversion21.o" "math_RotateVectorByMatrix1.bendV";
connectAttr "unitConversion20.o" "math_RotateVectorByMatrix1.bendH";
connectAttr "target.jo" "target_joint_orient_matrix.ir";
connectAttr "target.r" "target_decomposeRotate.r";
connectAttr "target_decomposeRotate.obh" "pairBlend1.irx1";
connectAttr "target_decomposeRotate.obv" "pairBlend1.iry1";
connectAttr "pairBlend1.orx" "composeRotate1.bh";
connectAttr "pairBlend1.ory" "composeRotate1.bv";
connectAttr "target_decomposeRotate.orl" "composeRotate1.rl";
connectAttr "unitConversion22.o" "Q_bendV.iang";
connectAttr "math_RotateVectorByMatrix1.bendV" "bendV_rad_to_deg.i";
connectAttr "unitConversion23.o" "Q_bendH.iang";
connectAttr "math_RotateVectorByMatrix1.bendH" "bendH_rad_to_deg.i";
connectAttr "math_RotateVectorByMatrix1.outputZ" "unitConversion20.i";
connectAttr "math_RotateVectorByMatrix1.outputY" "math_Multiply12.input1";
connectAttr "math_Multiply12.output" "unitConversion21.i";
connectAttr "math_Multiply12.output" "unitConversion22.i";
connectAttr "math_RotateVectorByMatrix1.outputZ" "math_Multiply13.input1";
connectAttr "math_Multiply13.output" "unitConversion23.i";
connectAttr "Q_bendH.oq" "math_MultiplyQuaternion1.input1";
connectAttr "Q_bendV.oq" "math_MultiplyQuaternion1.input2";
connectAttr "math_InverseQuaternion1.output" "math_MultiplyQuaternion2.input1";
connectAttr "eulerToQuat5.oq" "math_MultiplyQuaternion2.input2";
connectAttr "math_MultiplyQuaternion2.output" "quatToEuler2.iq";
connectAttr "axisOrient.oq" "math_InverseQuaternion1.input";
connectAttr "target.r" "eulerToQuat5.irt";
connectAttr "math_MultiplyQuaternion2.output" "composeMatrix1.iq";
connectAttr "math_RotateVectorByQuaternion2.output" "outY_is_bendV.input1";
connectAttr "axisOrient.oq" "outY_is_bendV.input2";
connectAttr "math_MultiplyQuaternion2.output" "math_RotateVectorByQuaternion2.input2"
		;
connectAttr "target.r" "mue_bendDriver1.r";
connectAttr "mue_bendDriver1.obv" "mue_sdkRotate1.it";
connectAttr "ZERO.r" "mue_sdkRotate1.ks[0].kr";
connectAttr "outY_is_bendV.outputX" "x_greaterThan_0.ina";
connectAttr "z.output" "math_Asin2.input";
connectAttr "math_Min2.output" "z.input2";
connectAttr "outY_is_bendV.outputZ" "math_Min2.input2";
connectAttr "unitConversion62.o" "math_Add1.input1";
connectAttr "unitConversion61.o" "math_Subtract5.input2";
connectAttr "math_Asin2.output" "unitConversion61.i";
connectAttr "math_Asin2.output" "unitConversion62.i";
connectAttr "outY_is_bendV.outputY" "math_Atan21.input1";
connectAttr "math_Add2.output" "math_Atan21.input2";
connectAttr "y_greaterThan_0.out" "mue_if1.cond";
connectAttr "mue_if2.out" "mue_if1.ia";
connectAttr "mue_if3.out" "mue_if1.ib";
connectAttr "y.output" "y_greaterThan_0.ina";
connectAttr "math_Min1.output" "y.input2";
connectAttr "outY_is_bendV.outputY" "math_Min1.input2";
connectAttr "x_greaterThan_0.out" "mue_if2.cond";
connectAttr "unitConversion51.o" "mue_if2.ia";
connectAttr "math_Subtract2.output" "mue_if2.ib";
connectAttr "math_Asin1.output" "unitConversion51.i";
connectAttr "y.output" "math_Asin1.input";
connectAttr "unitConversion41.o" "math_Subtract2.input2";
connectAttr "math_Asin1.output" "unitConversion41.i";
connectAttr "x_greaterThan_0.out" "mue_if3.cond";
connectAttr "unitConversion53.o" "mue_if3.ia";
connectAttr "math_Subtract1.output" "mue_if3.ib";
connectAttr "math_Asin1.output" "unitConversion53.i";
connectAttr "unitConversion37.o" "math_Subtract1.input2";
connectAttr "math_Asin1.output" "unitConversion37.i";
connectAttr "target.r" "decomposeRotate3.r";
connectAttr "outY_is_bendV.outputX" "math_Add2.input1";
connectAttr "math_Negate2.output" "math_Atan22.input1";
connectAttr "math_Add2.output" "math_Atan22.input2";
connectAttr "outY_is_bendV.outputZ" "math_Negate2.input";
connectAttr "outY_is_bendV.outputY" "math_Multiply14.input1";
connectAttr "math_Atan21.output" "bendV1.input1";
connectAttr "math_Atan22.output" "bendH1.input1";
connectAttr "target.r" "mue_bendDriver3.r";
connectAttr "target.r" "decomposeRotate4.r";
connectAttr "mue_bendDriver3.obv" "unitConversion65.i";
connectAttr "mue_bendDriver3.obh" "unitConversion66.i";
connectAttr "target.r" "mue_bendDriver2.r";
connectAttr "mue_bendDriver2.obh" "mue_sdkRotate2.it";
connectAttr "ZERO.r" "mue_sdkRotate2.ks[0].kr";
connectAttr "mue_bendDriver2.obh" "mue_sdkVector1.it";
connectAttr "ZERO.t" "mue_sdkVector1.ks[0].kv";
connectAttr "mue_sdkVector1.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[0].dn";
connectAttr "pCone1.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[1].dn";
connectAttr "ZERO.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[2].dn";
connectAttr "target.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[3].dn";
connectAttr "mue_bendDriver2.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[4].dn";
connectAttr "mue_sdkRotate2.msg" "MayaNodeEditorSavedTabsInfo.tgi[0].ni[5].dn";
connectAttr "lambert2SG.pa" ":renderPartition.st" -na;
connectAttr "lambert2.msg" ":defaultShaderList1.s" -na;
connectAttr "quatToEuler1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "eulerToQuat2.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "eulerToQuat3.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "quatProd1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "quatProd2.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "quatInvert1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "multMatrix1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "target_joint_orient_inverse_matrix.msg" ":defaultRenderUtilityList1.u"
		 -na;
connectAttr "remapValue1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "Q_bendV.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "bendV_rad_to_deg.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "Q_bendH.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "bendH_rad_to_deg.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "axisOrient.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "quatToEuler2.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "axisAngleToQuat1.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "eulerToQuat5.msg" ":defaultRenderUtilityList1.u" -na;
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "pConeShape1.iog" ":initialShadingGroup.dsm" -na;
connectAttr "pCylinderShape1.iog" ":initialShadingGroup.dsm" -na;
// End of bendDriver.ma
