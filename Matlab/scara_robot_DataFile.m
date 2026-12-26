% Simscape(TM) Multibody(TM) version: 24.1

% This is a model data file derived from a Simscape Multibody Import XML file using the smimport function.
% The data in this file sets the block parameter values in an imported Simscape Multibody model.
% For more information on this file, see the smimport function help page in the Simscape Multibody documentation.
% You can modify numerical values, but avoid any other changes to this file.
% Do not add code to this file. Do not edit the physical units shown in comments.

%%%VariableName:smiData


%============= RigidTransform =============%

%Initialize the RigidTransform structure array by filling in null values.
smiData.RigidTransform(134).translation = [0.0 0.0 0.0];
smiData.RigidTransform(134).angle = 0.0;
smiData.RigidTransform(134).axis = [0.0 0.0 0.0];
smiData.RigidTransform(134).ID = "";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(1).translation = [0 0 55.000000000000007];  % mm
smiData.RigidTransform(1).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(1).axis = [1 0 0];
smiData.RigidTransform(1).ID = "B[B00_Fixed_Base-1:-:B10_Rotating_Column-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(2).translation = [0 0 55];  % mm
smiData.RigidTransform(2).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(2).axis = [1 0 0];
smiData.RigidTransform(2).ID = "F[B00_Fixed_Base-1:-:B10_Rotating_Column-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [0 0 0];  % mm
smiData.RigidTransform(3).angle = 0;  % rad
smiData.RigidTransform(3).axis = [0 0 0];
smiData.RigidTransform(3).ID = "B[B10_Rotating_Column-1:-:B20_Lift_Arm-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [0 0 -226.20627015466823];  % mm
smiData.RigidTransform(4).angle = 0;  % rad
smiData.RigidTransform(4).axis = [0 0 0];
smiData.RigidTransform(4).ID = "F[B10_Rotating_Column-1:-:B20_Lift_Arm-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [228 0 89.70000000000455];  % mm
smiData.RigidTransform(5).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(5).axis = [1 0 0];
smiData.RigidTransform(5).ID = "B[B20_Lift_Arm-1:-:B30_Forearm-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [0 0 89.700000000004536];  % mm
smiData.RigidTransform(6).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(6).axis = [1 0 0];
smiData.RigidTransform(6).ID = "F[B20_Lift_Arm-1:-:B30_Forearm-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [136.50000000000003 0 37.070000000000157];  % mm
smiData.RigidTransform(7).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(7).axis = [1 0 0];
smiData.RigidTransform(7).ID = "B[B30_Forearm-1:-:B40_Wrist_Gripper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [0 0 152.57000000000019];  % mm
smiData.RigidTransform(8).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(8).axis = [1 0 0];
smiData.RigidTransform(8).ID = "F[B30_Forearm-1:-:B40_Wrist_Gripper-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [-32.295412408102109 -111.7567754425035 -29.300000000000022];  % mm
smiData.RigidTransform(9).angle = 1.6336562890385484;  % rad
smiData.RigidTransform(9).axis = [-0.93903605770720378 -0.24311651766767409 0.24311651766767409];
smiData.RigidTransform(9).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_PUL_GT2_Drive_20T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [0.15607441369918959 -131.8689770069071 53.026147736674673];  % mm
smiData.RigidTransform(10).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(10).axis = [-0.3859571331217832 0.92251671605039987 0];
smiData.RigidTransform(10).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_MOT_NEMA17_20mm_Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(11).translation = [0 -79.000000000000014 -7.0000000000000204];  % mm
smiData.RigidTransform(11).angle = 2.2052699176188346;  % rad
smiData.RigidTransform(11).axis = [0.5056549997889731 0.61004631840066614 0.61004631840066603];
smiData.RigidTransform(11).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_BRG_608_8x22x7-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(12).translation = [0 -79.000000000000014 -36.299999999999763];  % mm
smiData.RigidTransform(12).angle = 1.882962815100077;  % rad
smiData.RigidTransform(12).axis = [0.72806597756815117 -0.48472669222342823 -0.48472669222342823];
smiData.RigidTransform(12).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:SR_10_004_GT2_J1_Compound_80T_22T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(13).translation = [0 -78.999999999999986 -17.499999999999972];  % mm
smiData.RigidTransform(13).angle = 2.1331384412650003;  % rad
smiData.RigidTransform(13).axis = [0.55180389771757099 0.58970859687802446 0.58970859687802435];
smiData.RigidTransform(13).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_BRG_608_8x22x7-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(14).translation = [0 -79.000000000000014 -17.649999999999959];  % mm
smiData.RigidTransform(14).angle = 1.8305414392475732;  % rad
smiData.RigidTransform(14).axis = [0.45205101352559152 -0.76896018254586562 0.45205101352559152];
smiData.RigidTransform(14).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_FST_Bolt_M8x45-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(15).translation = [0 -78.999999999999957 -18.69999999999995];  % mm
smiData.RigidTransform(15).angle = 1.746607966741953;  % rad
smiData.RigidTransform(15).axis = [0.83801069387635752 0.38583550701618019 0.38583550701618019];
smiData.RigidTransform(15).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_FST_Washer_M8-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(16).translation = [0 -79.000000000000014 0];  % mm
smiData.RigidTransform(16).angle = 1.62488711506269;  % rad
smiData.RigidTransform(16).axis = [0.94732108896219314 -0.22647599697041265 -0.22647599697041265];
smiData.RigidTransform(16).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1:COTS_FST_Lock_Nut_M8-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(17).translation = [0 0 0];  % mm
smiData.RigidTransform(17).angle = 0;  % rad
smiData.RigidTransform(17).axis = [0 0 0];
smiData.RigidTransform(17).ID = "AssemblyGround[B00_Fixed_Base-1:B02_Base_Transmission-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(18).translation = [0 0 -9.9999999999999947];  % mm
smiData.RigidTransform(18).angle = 2.0897598018531838;  % rad
smiData.RigidTransform(18).axis = [0.58044461562267291 0.57579686009679121 0.57579686009679121];
smiData.RigidTransform(18).ID = "AssemblyGround[B00_Fixed_Base-1:B01_Pedestal-1:COTS_BRG_6807_35x47x7-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(19).translation = [0 -42.499999999999986 -9.9999999999999947];  % mm
smiData.RigidTransform(19).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(19).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(19).ID = "AssemblyGround[B00_Fixed_Base-1:B01_Pedestal-1:SR_10_001_Base-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(20).translation = [2.554726796076745 -51.24105905732992 5.9999999999999707];  % mm
smiData.RigidTransform(20).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(20).axis = [0.51503807491005449 0.85716730070211222 0];
smiData.RigidTransform(20).ID = "AssemblyGround[B00_Fixed_Base-1:B01_Pedestal-1:COTS_SW_Micro_Limit_Switch-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(21).translation = [0 0 -23.000000000000011];  % mm
smiData.RigidTransform(21).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(21).axis = [0.57735026918962573 0.57735026918962573 0.57735026918962584];
smiData.RigidTransform(21).ID = "AssemblyGround[B00_Fixed_Base-1:B01_Pedestal-1:COTS_BRG_51108_40x60x13-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(22).translation = [0 0 0];  % mm
smiData.RigidTransform(22).angle = 0;  % rad
smiData.RigidTransform(22).axis = [0 0 0];
smiData.RigidTransform(22).ID = "AssemblyGround[B00_Fixed_Base-1:B01_Pedestal-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(23).translation = [-70.000000000000014 -188 -2.0000000000000502];  % mm
smiData.RigidTransform(23).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(23).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(23).ID = "AssemblyGround[B00_Fixed_Base-1:B03_Controller_Case-1:SR_60_002_Arduino_UNO_Case_P2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(24).translation = [-69.999999999999929 -187.4999999999998 -42.499999999999901];  % mm
smiData.RigidTransform(24).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(24).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(24).ID = "AssemblyGround[B00_Fixed_Base-1:B03_Controller_Case-1:SR_60_001_Arduino_UNO_Case_P1-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(25).translation = [0 0 0];  % mm
smiData.RigidTransform(25).angle = 0;  % rad
smiData.RigidTransform(25).axis = [0 0 0];
smiData.RigidTransform(25).ID = "AssemblyGround[B00_Fixed_Base-1:B03_Controller_Case-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(26).translation = [228.00000000000009 0 0];  % mm
smiData.RigidTransform(26).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(26).axis = [1 0 0];
smiData.RigidTransform(26).ID = "AssemblyGround[B20_Lift_Arm-1:B22_Upper_Arm-1:SR_30_001_Arm_1-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(27).translation = [228.00000000000009 0 3.0000000000000027];  % mm
smiData.RigidTransform(27).angle = 2.2635089431151538;  % rad
smiData.RigidTransform(27).axis = [0.46961055215605435 -0.62428596384336787 -0.62428596384336799];
smiData.RigidTransform(27).ID = "AssemblyGround[B20_Lift_Arm-1:B22_Upper_Arm-1:COTS_BRG_6806_30x42x7-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(28).translation = [228.0000000000002 0 10.000000000000009];  % mm
smiData.RigidTransform(28).angle = 1.6598106059459961;  % rad
smiData.RigidTransform(28).axis = [0.91472476344173537 -0.28572592387326451 -0.28572592387326451];
smiData.RigidTransform(28).ID = "AssemblyGround[B20_Lift_Arm-1:B22_Upper_Arm-1:COTS_BRG_51107_35x52x12-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(29).translation = [228.0000000000002 0 44.999999999999872];  % mm
smiData.RigidTransform(29).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(29).axis = [-1 -0 -0];
smiData.RigidTransform(29).ID = "AssemblyGround[B20_Lift_Arm-1:B22_Upper_Arm-1:SR_30_002_Arm_1_Cover-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(30).translation = [175.14694307483001 -9.5547267960781816 0];  % mm
smiData.RigidTransform(30).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(30).axis = [0.97029572627599658 0.24192189559966781 0];
smiData.RigidTransform(30).ID = "AssemblyGround[B20_Lift_Arm-1:B22_Upper_Arm-1:COTS_SW_Micro_Limit_Switch-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(31).translation = [0 0 0];  % mm
smiData.RigidTransform(31).angle = 0;  % rad
smiData.RigidTransform(31).axis = [0 0 0];
smiData.RigidTransform(31).ID = "AssemblyGround[B20_Lift_Arm-1:B22_Upper_Arm-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(32).translation = [138.00000000000009 0 15.999999999999904];  % mm
smiData.RigidTransform(32).angle = 1.6505222730135907;  % rad
smiData.RigidTransform(32).axis = [-0.92329125654166855 0.27160012481008433 -0.27160012481008433];
smiData.RigidTransform(32).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_BRG_608_8x22x7-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(33).translation = [138.00000000000159 0 34.799999999999272];  % mm
smiData.RigidTransform(33).angle = 2.3939978038920855;  % rad
smiData.RigidTransform(33).axis = [-0.39223832799770009 0.65044180909961835 -0.65044180909961835];
smiData.RigidTransform(33).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:SR_30_004_GT2_J2_Compound_80T_23T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(34).translation = [-10.000000000000931 0 24.999999999999801];  % mm
smiData.RigidTransform(34).angle = 1.9364639359886675;  % rad
smiData.RigidTransform(34).axis = [-0.68790802215003077 -0.51321659806636843 0.51321659806636843];
smiData.RigidTransform(34).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_PUL_GT2_Drive_20T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(35).translation = [-47.229085012052195 -8.461375649274558 106.02614773667457];  % mm
smiData.RigidTransform(35).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(35).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(35).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_MOT_NEMA17_20mm_Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(36).translation = [138 0 6.9999999999998952];  % mm
smiData.RigidTransform(36).angle = 2.8931740549914906;  % rad
smiData.RigidTransform(36).axis = [-0.12485203095789732 0.70157393422421566 -0.70157393422421577];
smiData.RigidTransform(36).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_BRG_608_8x22x7-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(37).translation = [138.00000000000009 0 16.000000000000014];  % mm
smiData.RigidTransform(37).angle = 1.6911992118735431;  % rad
smiData.RigidTransform(37).axis = [0.88630437022725872 -0.32746340506693455 -0.32746340506693455];
smiData.RigidTransform(37).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_FST_Washer_M8-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(38).translation = [138 0 16.149999999999999];  % mm
smiData.RigidTransform(38).angle = 1.6779737029967814;  % rad
smiData.RigidTransform(38).axis = [0.31086175586304809 0.89818146133366916 -0.31086175586304809];
smiData.RigidTransform(38).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_FST_Bolt_M8x45-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(39).translation = [138 0 0];  % mm
smiData.RigidTransform(39).angle = 2.7352803968007877;  % rad
smiData.RigidTransform(39).axis = [-0.20599796797350461 -0.69194105138761164 0.69194105138761164];
smiData.RigidTransform(39).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1:COTS_FST_Lock_Nut_M8-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(40).translation = [0 0 0];  % mm
smiData.RigidTransform(40).angle = 0;  % rad
smiData.RigidTransform(40).axis = [0 0 0];
smiData.RigidTransform(40).ID = "AssemblyGround[B20_Lift_Arm-1:B23_Elbow_Transmission-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(41).translation = [33.587572106361364 -33.587572106360504 9.9999999999997318];  % mm
smiData.RigidTransform(41).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(41).axis = [1 0 0];
smiData.RigidTransform(41).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1:COTS_LIN_LM10UU_10x19x29-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(42).translation = [0 0 44.999999999999709];  % mm
smiData.RigidTransform(42).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(42).axis = [-0.57735026918962584 0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(42).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1:SR_20_003_Z_Mount_Platform-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(43).translation = [-33.587572106361542 33.587572106360923 9.9999999999997868];  % mm
smiData.RigidTransform(43).angle = 1.5726153033205488;  % rad
smiData.RigidTransform(43).axis = [0.99818267580829201 0.042610712949903033 0.042610712949903033];
smiData.RigidTransform(43).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1:COTS_LIN_LM10UU_10x19x29-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(44).translation = [33.587572106360845 33.587572106360099 9.9999999999997868];  % mm
smiData.RigidTransform(44).angle = 2.3215550851756483;  % rad
smiData.RigidTransform(44).axis = [0.43465353740648194 0.63681877422859945 0.63681877422859956];
smiData.RigidTransform(44).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1:COTS_LIN_LM10UU_10x19x29-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(45).translation = [-33.58757210636076 -33.587572106361208 9.9999999999997318];  % mm
smiData.RigidTransform(45).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(45).axis = [1 0 0];
smiData.RigidTransform(45).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1:COTS_LIN_LM10UU_10x19x29-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(46).translation = [32.99999999999995 0 35.999999999999702];  % mm
smiData.RigidTransform(46).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(46).axis = [1 0 0];
smiData.RigidTransform(46).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1:COTS_LIN_Lead_Screw_Nut_D8-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(47).translation = [0 0 0];  % mm
smiData.RigidTransform(47).angle = 0;  % rad
smiData.RigidTransform(47).axis = [0 0 0];
smiData.RigidTransform(47).ID = "AssemblyGround[B20_Lift_Arm-1:B21_Lift_Carriage-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(48).translation = [33.58757210636027 33.5875721063585 501.00000000000011];  % mm
smiData.RigidTransform(48).angle = 2.5935642459694752;  % rad
smiData.RigidTransform(48).axis = [0.28108463771482306 0.67859834454584644 0.67859834454584633];
smiData.RigidTransform(48).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-5]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(49).translation = [-33.587572106361279 -33.587572106361584 31];  % mm
smiData.RigidTransform(49).angle = 1.7177715174584014;  % rad
smiData.RigidTransform(49).axis = [0.86285620946101727 -0.3574067443365927 -0.3574067443365927];
smiData.RigidTransform(49).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(50).translation = [-33.587572106362046 -33.587572106363304 500.99999999999966];  % mm
smiData.RigidTransform(50).angle = 1.7177715174584016;  % rad
smiData.RigidTransform(50).axis = [0.86285620946101671 -0.35740674433659347 -0.35740674433659353];
smiData.RigidTransform(50).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-7]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(51).translation = [-33.58757210636081 33.587572106360071 14.999999999999972];  % mm
smiData.RigidTransform(51).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(51).axis = [1 0 0];
smiData.RigidTransform(51).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:COTS_LIN_Rod_D10_L500-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(52).translation = [33.587572106359438 33.587572106362693 31.000000000000043];  % mm
smiData.RigidTransform(52).angle = 2.5935642459694694;  % rad
smiData.RigidTransform(52).axis = [0.28108463771482611 0.67859834454584578 0.67859834454584578];
smiData.RigidTransform(52).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(53).translation = [33.5875721063612 -33.587572106362082 15.00000000000011];  % mm
smiData.RigidTransform(53).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(53).axis = [1 0 0];
smiData.RigidTransform(53).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:COTS_LIN_Rod_D10_L500-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(54).translation = [0 0 492.00000000000006];  % mm
smiData.RigidTransform(54).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(54).axis = [1 0 0];
smiData.RigidTransform(54).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_004_Z_Top_Cover-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(55).translation = [33.58757210636324 -33.587572106357399 30.999999999999957];  % mm
smiData.RigidTransform(55).angle = 1.7177715174584038;  % rad
smiData.RigidTransform(55).axis = [0.86285620946101482 0.35740674433659564 0.35740674433659564];
smiData.RigidTransform(55).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(56).translation = [33.587572106361314 33.587572106359829 15];  % mm
smiData.RigidTransform(56).angle = 2.2274248606633322;  % rad
smiData.RigidTransform(56).axis = [0.49182208064235022 -0.61567484965386954 -0.61567484965386943];
smiData.RigidTransform(56).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:COTS_LIN_Rod_D10_L500-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(57).translation = [-33.58757210636292 33.587572106360469 30.999999999999986];  % mm
smiData.RigidTransform(57).angle = 2.5935642459694761;  % rad
smiData.RigidTransform(57).axis = [0.28108463771482251 -0.67859834454584655 -0.67859834454584655];
smiData.RigidTransform(57).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(58).translation = [-33.587572106361279 -33.587572106361584 15];  % mm
smiData.RigidTransform(58).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(58).axis = [1 0 0];
smiData.RigidTransform(58).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:COTS_LIN_Rod_D10_L500-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(59).translation = [-33.587572106362046 33.587572106358557 501.00000000000011];  % mm
smiData.RigidTransform(59).angle = 2.5935642459694783;  % rad
smiData.RigidTransform(59).axis = [0.28108463771482151 -0.67859834454584678 -0.67859834454584667];
smiData.RigidTransform(59).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-6]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(60).translation = [33.587572106358543 -33.587572106365734 500.99999999999989];  % mm
smiData.RigidTransform(60).angle = 1.7177715174584023;  % rad
smiData.RigidTransform(60).axis = [0.86285620946101615 0.35740674433659403 0.35740674433659403];
smiData.RigidTransform(60).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_005_Rod_Clamp_D10-8]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(61).translation = [-28.25000000000691 -6.0000000000023812 502];  % mm
smiData.RigidTransform(61).angle = 1.570796326794897;  % rad
smiData.RigidTransform(61).axis = [-1 -0 -0];
smiData.RigidTransform(61).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:COTS_SW_Micro_Limit_Switch-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(62).translation = [0 0 514.99999999999989];  % mm
smiData.RigidTransform(62).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(62).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(62).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_002_Z_Top_Plate-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(63).translation = [0 0 52.500000000000007];  % mm
smiData.RigidTransform(63).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(63).axis = [-1 -0 -0];
smiData.RigidTransform(63).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_10_003_Base_Cover-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(64).translation = [0 0 21.000000000000004];  % mm
smiData.RigidTransform(64).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(64).axis = [0.57735026918962562 0.57735026918962573 0.57735026918962573];
smiData.RigidTransform(64).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1:SR_20_001_Z_Bottom_Plate-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(65).translation = [0 0 0];  % mm
smiData.RigidTransform(65).angle = 0;  % rad
smiData.RigidTransform(65).axis = [0 0 0];
smiData.RigidTransform(65).ID = "AssemblyGround[B10_Rotating_Column-1:B12_Guide_Column-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(66).translation = [-4.2290850120532175 -8.4613756492768211 584.0261477366746];  % mm
smiData.RigidTransform(66).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(66).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(66).ID = "AssemblyGround[B10_Rotating_Column-1:B13_Lift_Drive-1:COTS_MOT_NEMA17_20mm_Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(67).translation = [32.999999999999979 0 24.000000000000007];  % mm
smiData.RigidTransform(67).angle = 1.5967701100077525;  % rad
smiData.RigidTransform(67).axis = [0.97435778780165883 0.15910201342261132 0.15910201342261132];
smiData.RigidTransform(67).ID = "AssemblyGround[B10_Rotating_Column-1:B13_Lift_Drive-1:COTS_BRG_608_8x22x7-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(68).translation = [32.999999999999005 0 21.000000000000142];  % mm
smiData.RigidTransform(68).angle = 2.4309752471353629;  % rad
smiData.RigidTransform(68).axis = [0.37105629794823436 -0.65662669141337493 -0.65662669141337504];
smiData.RigidTransform(68).ID = "AssemblyGround[B10_Rotating_Column-1:B13_Lift_Drive-1:COTS_LIN_Lead_Screw_D8_L480_Lead4-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(69).translation = [0 0 0];  % mm
smiData.RigidTransform(69).angle = 0;  % rad
smiData.RigidTransform(69).axis = [0 0 0];
smiData.RigidTransform(69).ID = "AssemblyGround[B10_Rotating_Column-1:B13_Lift_Drive-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(70).translation = [12.499999999999991 0 18.800000000000026];  % mm
smiData.RigidTransform(70).angle = 0;  % rad
smiData.RigidTransform(70).axis = [0 0 0];
smiData.RigidTransform(70).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Bolt_M4x60-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(71).translation = [0 0 0];  % mm
smiData.RigidTransform(71).angle = 1.5716391796375715;  % rad
smiData.RigidTransform(71).axis = [0.99915750215829968 -0.029019699178209454 -0.029019699178209454];
smiData.RigidTransform(71).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_BRG_51108_40x60x13-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(72).translation = [0 -12.49999999999998 -29.399999999999999];  % mm
smiData.RigidTransform(72).angle = 2.7352803968007797;  % rad
smiData.RigidTransform(72).axis = [-0.20599796797350872 -0.69194105138761108 0.69194105138761108];
smiData.RigidTransform(72).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Lock_Nut_M4-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(73).translation = [0 0 12.999999999999998];  % mm
smiData.RigidTransform(73).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(73).axis = [0.57735026918962584 -0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(73).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:SR_10_002_J1_Coupler-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(74).translation = [0 0 -21.199999999999999];  % mm
smiData.RigidTransform(74).angle = 2.0943951023931957;  % rad
smiData.RigidTransform(74).axis = [-0.57735026918962562 0.57735026918962573 -0.57735026918962573];
smiData.RigidTransform(74).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:SR_10_005_GT2_J1_Driven_Pulley_110T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(75).translation = [0 12.500000000000009 18.799999999999997];  % mm
smiData.RigidTransform(75).angle = 1.8678419766757823;  % rad
smiData.RigidTransform(75).axis = [0 0 1];
smiData.RigidTransform(75).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Bolt_M4x60-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(76).translation = [0 -12.499999999999991 18.799999999999997];  % mm
smiData.RigidTransform(76).angle = 0;  % rad
smiData.RigidTransform(76).axis = [0 0 0];
smiData.RigidTransform(76).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Bolt_M4x60-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(77).translation = [-12.5 0 18.799999999999997];  % mm
smiData.RigidTransform(77).angle = 0;  % rad
smiData.RigidTransform(77).axis = [0 0 0];
smiData.RigidTransform(77).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Bolt_M4x60-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(78).translation = [12.499999999999991 0 -29.399999999999999];  % mm
smiData.RigidTransform(78).angle = 2.7352803968007797;  % rad
smiData.RigidTransform(78).axis = [-0.20599796797350872 -0.69194105138761108 0.69194105138761108];
smiData.RigidTransform(78).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Lock_Nut_M4-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(79).translation = [-12.500000000000009 0 -29.399999999999999];  % mm
smiData.RigidTransform(79).angle = 2.7352803968007797;  % rad
smiData.RigidTransform(79).axis = [-0.20599796797350872 -0.69194105138761108 0.69194105138761108];
smiData.RigidTransform(79).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Lock_Nut_M4-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(80).translation = [0 12.50000000000002 -29.399999999999999];  % mm
smiData.RigidTransform(80).angle = 2.7352803968007797;  % rad
smiData.RigidTransform(80).axis = [-0.20599796797350872 -0.69194105138761108 0.69194105138761108];
smiData.RigidTransform(80).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1:COTS_FST_Lock_Nut_M4-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(81).translation = [0 0 0];  % mm
smiData.RigidTransform(81).angle = 0;  % rad
smiData.RigidTransform(81).axis = [0 0 0];
smiData.RigidTransform(81).ID = "AssemblyGround[B10_Rotating_Column-1:B11_Shoulder_Hub-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(82).translation = [-9.5262794416308143 -5.499999999997212 26.400000000000201];  % mm
smiData.RigidTransform(82).angle = 1.6597155021496475;  % rad
smiData.RigidTransform(82).axis = [0.91481210682961533 -0.28558607213759596 -0.28558607213759596];
smiData.RigidTransform(82).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Lock_Nut_M4-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(83).translation = [5.4999999999976179 -9.5262794416274321 -16.799999999999816];  % mm
smiData.RigidTransform(83).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(83).axis = [0.95456689307192766 -0.29799672255078108 0];
smiData.RigidTransform(83).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Bolt_M4x50-3]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(84).translation = [-5.4999999999873204 9.5262794416386516 -16.799999999999816];  % mm
smiData.RigidTransform(84).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(84).axis = [0.95456689307192766 -0.29799672255078108 0];
smiData.RigidTransform(84).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Bolt_M4x50-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(85).translation = [9.5262794416278993 5.5000000000010596 26.400000000000201];  % mm
smiData.RigidTransform(85).angle = 1.6597155021496475;  % rad
smiData.RigidTransform(85).axis = [0.91481210682961533 -0.28558607213759596 -0.28558607213759596];
smiData.RigidTransform(85).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Lock_Nut_M4-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(86).translation = [0 0 -18.999999999999741];  % mm
smiData.RigidTransform(86).angle = 2.4188584057763083;  % rad
smiData.RigidTransform(86).axis = [0.37796447300926683 0.65465367070796565 0.65465367070796565];
smiData.RigidTransform(86).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:SR_30_003_J2_Coupler-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(87).translation = [-5.50000000000031 9.5262794416312211 26.400000000000201];  % mm
smiData.RigidTransform(87).angle = 1.6597155021496475;  % rad
smiData.RigidTransform(87).axis = [0.91481210682961533 -0.28558607213759596 -0.28558607213759596];
smiData.RigidTransform(87).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Lock_Nut_M4-4]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(88).translation = [0 0 -11.999999999999789];  % mm
smiData.RigidTransform(88).angle = 1.6598106059455482;  % rad
smiData.RigidTransform(88).axis = [0.91472476344214693 -0.28572592387260581 -0.28572592387260581];
smiData.RigidTransform(88).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_BRG_51107_35x52x12-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(89).translation = [0 0 18.200000000000216];  % mm
smiData.RigidTransform(89).angle = 2.4188584057754201;  % rad
smiData.RigidTransform(89).axis = [0.37796447300977432 0.65465367070781921 0.65465367070781921];
smiData.RigidTransform(89).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:SR_30_005_GT2_J2_Driven_Pulley_92T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(90).translation = [5.4999999999977014 -9.5262794416274019 26.400000000000201];  % mm
smiData.RigidTransform(90).angle = 1.6597155021496475;  % rad
smiData.RigidTransform(90).axis = [0.91481210682961533 -0.28558607213759596 -0.28558607213759596];
smiData.RigidTransform(90).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Lock_Nut_M4-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(91).translation = [9.5262794416277892 5.5000000000010294 -16.799999999999816];  % mm
smiData.RigidTransform(91).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(91).axis = [0.95456689307192766 -0.29799672255078108 0];
smiData.RigidTransform(91).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Bolt_M4x50-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(92).translation = [-9.5262794416308143 -5.4999999999972147 -16.799999999999816];  % mm
smiData.RigidTransform(92).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(92).axis = [0.95456689307192766 -0.29799672255078108 0];
smiData.RigidTransform(92).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1:COTS_FST_Bolt_M4x50-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(93).translation = [0 0 0];  % mm
smiData.RigidTransform(93).angle = 0;  % rad
smiData.RigidTransform(93).axis = [0 0 0];
smiData.RigidTransform(93).ID = "AssemblyGround[B30_Forearm-1:B31_Elbow_Hub-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(94).translation = [-6.0000000000030864 0 -38.000000000000007];  % mm
smiData.RigidTransform(94).angle = 2.8356594214469832;  % rad
smiData.RigidTransform(94).axis = [0.15417096715594683 -0.69865274381705533 -0.69865274381705533];
smiData.RigidTransform(94).ID = "AssemblyGround[B30_Forearm-1:B33_Wrist_Drive-1:COTS_PUL_GT2_Drive_20T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(95).translation = [-6.0000000000031974 0 -81.999999999998607];  % mm
smiData.RigidTransform(95).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(95).axis = [1 0 0];
smiData.RigidTransform(95).ID = "AssemblyGround[B30_Forearm-1:B33_Wrist_Drive-1:COTS_MOT_NEMA17_L24_20mm_Shaft-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(96).translation = [0 0 0];  % mm
smiData.RigidTransform(96).angle = 0;  % rad
smiData.RigidTransform(96).axis = [0 0 0];
smiData.RigidTransform(96).ID = "AssemblyGround[B30_Forearm-1:B33_Wrist_Drive-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(97).translation = [143.99999999999687 0 -57.999999999999915];  % mm
smiData.RigidTransform(97).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(97).axis = [1 0 0];
smiData.RigidTransform(97).ID = "AssemblyGround[B30_Forearm-1:B32_Forearm_Shell-1:SR_40_002_Arm_2_Cover-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(98).translation = [136.49999999999659 0 -49.999999999999879];  % mm
smiData.RigidTransform(98).angle = 1.574920076073457;  % rad
smiData.RigidTransform(98).axis = [0.99588473006037426 -0.06408433674688141 -0.06408433674688141];
smiData.RigidTransform(98).ID = "AssemblyGround[B30_Forearm-1:B32_Forearm_Shell-1:COTS_BRG_51107_35x52x12-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(99).translation = [143.99999999999687 0 -18.999999999999851];  % mm
smiData.RigidTransform(99).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(99).axis = [-1 -0 -0];
smiData.RigidTransform(99).ID = "AssemblyGround[B30_Forearm-1:B32_Forearm_Shell-1:SR_40_001_Arm_2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(100).translation = [136.49999999999682 0 -49.999999999999879];  % mm
smiData.RigidTransform(100).angle = 2.3306478875329355;  % rad
smiData.RigidTransform(100).axis = [-0.42925883665599185 -0.63864577472678252 0.63864577472678252];
smiData.RigidTransform(100).ID = "AssemblyGround[B30_Forearm-1:B32_Forearm_Shell-1:COTS_BRG_6806_30x42x7-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(101).translation = [92.758940942667707 -9.5547267960820275 -57.999999999999801];  % mm
smiData.RigidTransform(101).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(101).axis = [0.97029572627598848 0.24192189559970009 0];
smiData.RigidTransform(101).ID = "AssemblyGround[B30_Forearm-1:B32_Forearm_Shell-1:COTS_SW_Micro_Limit_Switch-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(102).translation = [0 0 0];  % mm
smiData.RigidTransform(102).angle = 0;  % rad
smiData.RigidTransform(102).axis = [0 0 0];
smiData.RigidTransform(102).ID = "AssemblyGround[B30_Forearm-1:B32_Forearm_Shell-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(103).translation = [0 0 39.499999999999119];  % mm
smiData.RigidTransform(103).angle = 2.9199072486013953;  % rad
smiData.RigidTransform(103).axis = [0.1112988861962745 -0.70271351130153625 -0.70271351130153625];
smiData.RigidTransform(103).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:B41_Wrist_Hub-1:SR_40_003_J3_Coupler-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(104).translation = [0 0 75.700000000029888];  % mm
smiData.RigidTransform(104).angle = 2.2843286751905483;  % rad
smiData.RigidTransform(104).axis = [0.45696631166832025 0.62896016964520551 0.62896016964520551];
smiData.RigidTransform(104).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:B41_Wrist_Hub-1:SR_40_004_GT2_J3_Driven_Pulley_90T-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(105).translation = [0 0 57.50000000000027];  % mm
smiData.RigidTransform(105).angle = 1.6484859864038572;  % rad
smiData.RigidTransform(105).axis = [-0.92517910846893281 0.26836879219893528 -0.26836879219893528];
smiData.RigidTransform(105).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:B41_Wrist_Hub-1:COTS_BRG_51107_35x52x12-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(106).translation = [0 0 35.000000000000284];  % mm
smiData.RigidTransform(106).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(106).axis = [0 0.70710678118654746 0.70710678118654757];
smiData.RigidTransform(106).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:B41_Wrist_Hub-1:SR_50_001_Gripper_To_J3_Connector-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(107).translation = [0 0 0];  % mm
smiData.RigidTransform(107).angle = 0;  % rad
smiData.RigidTransform(107).axis = [0 0 0];
smiData.RigidTransform(107).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:B41_Wrist_Hub-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(108).translation = [-45.199999999994468 0 -10.250000000000286];  % mm
smiData.RigidTransform(108).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(108).axis = [0.57735026918962584 0.57735026918962584 -0.57735026918962584];
smiData.RigidTransform(108).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:COTS_SRV_MG996R-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(109).translation = [11.500000000005617 0 0];  % mm
smiData.RigidTransform(109).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(109).axis = [-0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(109).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:SR_50_003_Gripper_Cover-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(110).translation = [0 -62.499999999661597 -22.999999999999631];  % mm
smiData.RigidTransform(110).angle = 0.96588001130046341;  % rad
smiData.RigidTransform(110).axis = [0 1 0];
smiData.RigidTransform(110).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:COTS_LIN_Rod_D6_L125-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(111).translation = [-13.999999999994516 0 -1.2499999999997236];  % mm
smiData.RigidTransform(111).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(111).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(111).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:SR_50_002_Servo_Holder-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(112).translation = [0 62.500000000338467 23.000000000000298];  % mm
smiData.RigidTransform(112).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(112).axis = [0.95882608050549933 0 0.28399392131251983];
smiData.RigidTransform(112).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1:COTS_LIN_Rod_D6_L125-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(113).translation = [0 0 0];  % mm
smiData.RigidTransform(113).angle = 0;  % rad
smiData.RigidTransform(113).axis = [0 0 0];
smiData.RigidTransform(113).ID = "AssemblyGround[B40_Wrist_Gripper-1:B42_Gripper_Frame-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(114).translation = [0 -61.14618291155918 -61.999999999999531];  % mm
smiData.RigidTransform(114).angle = 1.5707963267948968;  % rad
smiData.RigidTransform(114).axis = [0 1 0];
smiData.RigidTransform(114).ID = "AssemblyGround[B40_Wrist_Gripper-1:B43_Jaw_MinusY-1:SR_50_009_Gripper_End-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(115).translation = [-12.99999999999496 -37.64618291155891 25.000000000000412];  % mm
smiData.RigidTransform(115).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(115).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(115).ID = "AssemblyGround[B40_Wrist_Gripper-1:B43_Jaw_MinusY-1:SR_50_005_Gripper_Hand_Left-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(116).translation = [-8.9999999999950671 -53.146182911559059 -61.999999999999538];  % mm
smiData.RigidTransform(116).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(116).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(116).ID = "AssemblyGround[B40_Wrist_Gripper-1:B43_Jaw_MinusY-1:SR_50_010_Wide_Gripper_End-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(117).translation = [0 -58.646182911559109 0];  % mm
smiData.RigidTransform(117).angle = 0;  % rad
smiData.RigidTransform(117).axis = [0 0 0];
smiData.RigidTransform(117).ID = "AssemblyGround[B40_Wrist_Gripper-1:B43_Jaw_MinusY-1:SR_50_004_Gripper_Slider-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(118).translation = [9.0000000000051159 -37.646182911559208 25.000000000000412];  % mm
smiData.RigidTransform(118).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(118).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(118).ID = "AssemblyGround[B40_Wrist_Gripper-1:B43_Jaw_MinusY-1:SR_50_005_Gripper_Hand_Left-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(119).translation = [0 0 0];  % mm
smiData.RigidTransform(119).angle = 0;  % rad
smiData.RigidTransform(119).axis = [0 0 0];
smiData.RigidTransform(119).ID = "AssemblyGround[B40_Wrist_Gripper-1:B43_Jaw_MinusY-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(120).translation = [-8.9999999999935696 53.14618291223583 -61.999999999999694];  % mm
smiData.RigidTransform(120).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(120).axis = [0.57735026918962584 0.57735026918962584 0.57735026918962584];
smiData.RigidTransform(120).ID = "AssemblyGround[B40_Wrist_Gripper-1:B44_Jaw_PlusY-1:SR_50_011_Wide_Gripper_End_Left-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(121).translation = [9.0000000000061693 37.646182912235645 25.000000000000298];  % mm
smiData.RigidTransform(121).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(121).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(121).ID = "AssemblyGround[B40_Wrist_Gripper-1:B44_Jaw_PlusY-1:SR_50_006_Gripper_Hand_Right-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(122).translation = [0 58.646182912235744 0];  % mm
smiData.RigidTransform(122).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(122).axis = [0 0 1];
smiData.RigidTransform(122).ID = "AssemblyGround[B40_Wrist_Gripper-1:B44_Jaw_PlusY-1:SR_50_004_Gripper_Slider-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(123).translation = [-12.999999999993793 37.646182912235943 25.000000000000298];  % mm
smiData.RigidTransform(123).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(123).axis = [0.70710678118654746 0.70710678118654757 0];
smiData.RigidTransform(123).ID = "AssemblyGround[B40_Wrist_Gripper-1:B44_Jaw_PlusY-1:SR_50_006_Gripper_Hand_Right-2]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(124).translation = [0 61.146182912235695 -61.999999999999694];  % mm
smiData.RigidTransform(124).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(124).axis = [0.70710678118654746 0 0.70710678118654757];
smiData.RigidTransform(124).ID = "AssemblyGround[B40_Wrist_Gripper-1:B44_Jaw_PlusY-1:SR_50_009_Gripper_End-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(125).translation = [0 0 0];  % mm
smiData.RigidTransform(125).angle = 0;  % rad
smiData.RigidTransform(125).axis = [0 0 0];
smiData.RigidTransform(125).ID = "AssemblyGround[B40_Wrist_Gripper-1:B44_Jaw_PlusY-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(126).translation = [2.0000000000054974 0 0];  % mm
smiData.RigidTransform(126).angle = 1.6426581961083662;  % rad
smiData.RigidTransform(126).axis = [-0.25882453562379137 0.25882453562379137 0.93060180502632683];
smiData.RigidTransform(126).ID = "AssemblyGround[B40_Wrist_Gripper-1:B45_Servo_Crank-1:COTS_SRV_MG996R_Horn-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(127).translation = [0 0 0];  % mm
smiData.RigidTransform(127).angle = 0;  % rad
smiData.RigidTransform(127).axis = [0 0 0];
smiData.RigidTransform(127).ID = "AssemblyGround[B40_Wrist_Gripper-1:B45_Servo_Crank-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(128).translation = [-5.4999999999950084 -37.646182911558988 0];  % mm
smiData.RigidTransform(128).angle = 1.5877455855858043;  % rad
smiData.RigidTransform(128).axis = [0.12909680366357001 0.12909680366356996 -0.98319277385856496];
smiData.RigidTransform(128).ID = "AssemblyGround[B40_Wrist_Gripper-1:B46_Link_MinusY-1:SR_50_008_Gripper_Link_2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(129).translation = [2.0000000000053864 -11.56139906465061 6.9702260838561125];  % mm
smiData.RigidTransform(129).angle = 2.9572205308706727;  % rad
smiData.RigidTransform(129).axis = [-0.70407860006463863 -0.70407860006463852 -0.092448092798269377];
smiData.RigidTransform(129).ID = "AssemblyGround[B40_Wrist_Gripper-1:B46_Link_MinusY-1:SR_50_007_Gripper_Link_1-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(130).translation = [0 0 0];  % mm
smiData.RigidTransform(130).angle = 0;  % rad
smiData.RigidTransform(130).axis = [0 0 0];
smiData.RigidTransform(130).ID = "AssemblyGround[B40_Wrist_Gripper-1:B46_Link_MinusY-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(131).translation = [2.0000000000056639 11.56139906532753 -6.9702260838563905];  % mm
smiData.RigidTransform(131).angle = 1.5877455855858091;  % rad
smiData.RigidTransform(131).axis = [0.12909680366358905 0.12909680366358905 -0.98319277385856008];
smiData.RigidTransform(131).ID = "AssemblyGround[B40_Wrist_Gripper-1:B47_Link_PlusY-1:SR_50_007_Gripper_Link_1-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(132).translation = [-5.4999999999940101 37.646182912235822 0];  % mm
smiData.RigidTransform(132).angle = 2.9572205308706394;  % rad
smiData.RigidTransform(132).axis = [-0.70407860006463741 -0.70407860006463752 -0.092448092798286127];
smiData.RigidTransform(132).ID = "AssemblyGround[B40_Wrist_Gripper-1:B47_Link_PlusY-1:SR_50_008_Gripper_Link_2-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(133).translation = [0 0 0];  % mm
smiData.RigidTransform(133).angle = 0;  % rad
smiData.RigidTransform(133).axis = [0 0 0];
smiData.RigidTransform(133).ID = "AssemblyGround[B40_Wrist_Gripper-1:B47_Link_PlusY-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(134).translation = [0 0 45];  % mm
smiData.RigidTransform(134).angle = 0;  % rad
smiData.RigidTransform(134).axis = [0 0 0];
smiData.RigidTransform(134).ID = "RootGround[B00_Fixed_Base-1]";


%============= Solid =============%
%Center of Mass (CoM) %Moments of Inertia (MoI) %Product of Inertia (PoI)

%Initialize the Solid structure array by filling in null values.
smiData.Solid(54).mass = 0.0;
smiData.Solid(54).CoM = [0.0 0.0 0.0];
smiData.Solid(54).MoI = [0.0 0.0 0.0];
smiData.Solid(54).PoI = [0.0 0.0 0.0];
smiData.Solid(54).color = [0.0 0.0 0.0];
smiData.Solid(54).opacity = 0.0;
smiData.Solid(54).ID = "";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(1).mass = 0.013928551046180696;  % kg
smiData.Solid(1).CoM = [0 -0.13971594259957099 -0.018906489205295123];  % mm
smiData.Solid(1).MoI = [0.46795789047861303 0.3668187444865918 0.46743618931348019];  % kg*mm^2
smiData.Solid(1).PoI = [0.00019479679632421976 0 0];  % kg*mm^2
smiData.Solid(1).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = "COTS_PUL_GT2_Drive_20T*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 0.49840859332609366;  % kg
smiData.Solid(2).CoM = [8.4613756492745136 37.229085012052103 41.439290418027113];  % mm
smiData.Solid(2).MoI = [136.14939347779443 136.14946716268861 130.22010301840476];  % kg*mm^2
smiData.Solid(2).PoI = [0 0 -4.6288566994410598e-06];  % kg*mm^2
smiData.Solid(2).color = [0.15756862745098038 0.20258823529411765 0.26368627450980386];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = "COTS_MOT_NEMA17_20mm_Shaft*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.017501050836930248;  % kg
smiData.Solid(3).CoM = [0 3.5 0];  % mm
smiData.Solid(3).MoI = [0.67011249561282482 1.2014836423068351 0.67011249561282482];  % kg*mm^2
smiData.Solid(3).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(3).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = "COTS_BRG_608_8x22x7*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 0.017305393913732411;  % kg
smiData.Solid(4).CoM = [0 3.9339404967300222 0];  % mm
smiData.Solid(4).MoI = [2.9184447644935649 5.43415771782505 2.9184447644935583];  % kg*mm^2
smiData.Solid(4).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(4).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = "SR_10_004_GT2_J1_Compound_80T_22T*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 0.021519844780312124;  % kg
smiData.Solid(5).CoM = [-3.7963675121564884 0 0];  % mm
smiData.Solid(5).MoI = [0.2564826328004749 5.4124271052545163 5.4124270874559688];  % kg*mm^2
smiData.Solid(5).PoI = [-6.7362763643529091e-09 0 8.6138814561458007e-10];  % kg*mm^2
smiData.Solid(5).color = [0.38909803921568625 0.4341176470588235 0.48878431372549014];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = "COTS_FST_Bolt_M8x45*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 0.00095793443193259995;  % kg
smiData.Solid(6).CoM = [0 0.59999999999999998 0];  % mm
smiData.Solid(6).MoI = [0.015681386650736658 0.031132869037809506 0.015681386650736664];  % kg*mm^2
smiData.Solid(6).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(6).color = [0.38909803921568625 0.4341176470588235 0.48878431372549014];
smiData.Solid(6).opacity = 1;
smiData.Solid(6).ID = "COTS_FST_Washer_M8*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(7).mass = 0.0050941776495331019;  % kg
smiData.Solid(7).CoM = [-5.4756272840574522e-13 3.777788138294349 -9.5920458722523792e-13];  % mm
smiData.Solid(7).MoI = [0.10357005872082348 0.15800750172430242 0.10357004903179161];  % kg*mm^2
smiData.Solid(7).PoI = [0 -8.3909476492112646e-09 0];  % kg*mm^2
smiData.Solid(7).color = [0.38909803921568625 0.4341176470588235 0.48878431372549014];
smiData.Solid(7).opacity = 1;
smiData.Solid(7).ID = "COTS_FST_Lock_Nut_M8*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(8).mass = 0.040286948525989671;  % kg
smiData.Solid(8).CoM = [0 3.5 0];  % mm
smiData.Solid(8).MoI = [8.80342003596148 17.298306116545607 8.80342003596148];  % kg*mm^2
smiData.Solid(8).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(8).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(8).opacity = 1;
smiData.Solid(8).ID = "COTS_BRG_6807_35x47x7*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(9).mass = 0.33116823072309137;  % kg
smiData.Solid(9).CoM = [-5.8999762722733253 -5.0247167120684857 -0.25023945813250381];  % mm
smiData.Solid(9).MoI = [766.00620630016851 2189.1184175326098 1527.3706526990954];  % kg*mm^2
smiData.Solid(9).PoI = [-3.8406560664770142 -3.7985924538052482 -8.7596832082839136];  % kg*mm^2
smiData.Solid(9).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(9).opacity = 1;
smiData.Solid(9).ID = "SR_10_001_Base*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(10).mass = 0.0095888984756533676;  % kg
smiData.Solid(10).CoM = [0.46822127519235945 0.95640099651415078 3.0000000000000004];  % mm
smiData.Solid(10).MoI = [0.20179737325532743 0.37930622669635417 0.52712892703027492];  % kg*mm^2
smiData.Solid(10).PoI = [0 0 -0.056900513063782673];  % kg*mm^2
smiData.Solid(10).color = [0.78784313725490196 0.2411764705882353 0.17043137254901958];
smiData.Solid(10).opacity = 1;
smiData.Solid(10).ID = "COTS_SW_Micro_Limit_Switch*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(11).mass = 0.13489041260162477;  % kg
smiData.Solid(11).CoM = [0 6.5000000000000009 2.4205113489174577e-08];  % mm
smiData.Solid(11).MoI = [45.905245537319814 87.620285384050248 45.905320677474052];  % kg*mm^2
smiData.Solid(11).PoI = [0 0 -4.7839988793430604e-08];  % kg*mm^2
smiData.Solid(11).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(11).opacity = 1;
smiData.Solid(11).ID = "COTS_BRG_51108_40x60x13*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(12).mass = 0.033688157103748138;  % kg
smiData.Solid(12).CoM = [0.81716176513825023 -6.8593090903391625 46.579833273501734];  % mm
smiData.Solid(12).MoI = [43.042432604484205 52.550924663263046 17.336075920278788];  % kg*mm^2
smiData.Solid(12).PoI = [0.9797343365218788 0.22741192227880327 0.61549033922914886];  % kg*mm^2
smiData.Solid(12).color = [0.69780392156862736 0.73639215686274506 0.75568627450980386];
smiData.Solid(12).opacity = 1;
smiData.Solid(12).ID = "SR_60_002_Arduino_UNO_Case_P2*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(13).mass = 0.064684675131969252;  % kg
smiData.Solid(13).CoM = [2.7954772508290788 10.611020188019213 45.020663609877765];  % mm
smiData.Solid(13).MoI = [57.418126576246543 98.64532148208788 65.942126263379322];  % kg*mm^2
smiData.Solid(13).PoI = [0.076621978680760761 0.1059027922209331 -2.2594805783257299];  % kg*mm^2
smiData.Solid(13).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(13).opacity = 1;
smiData.Solid(13).ID = "SR_60_001_Arduino_UNO_Case_P1*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(14).mass = 0.15257448149284761;  % kg
smiData.Solid(14).CoM = [-72.204714788863299 12.02779053784332 -0.1029464320932947];  % mm
smiData.Solid(14).MoI = [130.89779374390417 670.80365969454442 580.54073155721744];  % kg*mm^2
smiData.Solid(14).PoI = [0.15082169207657053 -0.89100373839666258 -0.56925461196000304];  % kg*mm^2
smiData.Solid(14).color = [0.051450980392156856 0.31835294117647056 0.44376470588235289];
smiData.Solid(14).opacity = 1;
smiData.Solid(14).ID = "SR_30_001_Arm_1*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(15).mass = 0.035373906022820228;  % kg
smiData.Solid(15).CoM = [0 3.5000000000000009 0];  % mm
smiData.Solid(15).MoI = [6.0274629993496696 11.784018135441171 6.0274629993496678];  % kg*mm^2
smiData.Solid(15).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(15).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(15).opacity = 1;
smiData.Solid(15).ID = "COTS_BRG_6806_30x42x7*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(16).mass = 0.087683120890712007;  % kg
smiData.Solid(16).CoM = [0 6 -2.6641710521358392e-07];  % mm
smiData.Solid(16).MoI = [22.739844213101328 43.023547393228398 22.739877940711153];  % kg*mm^2
smiData.Solid(16).PoI = [0 0 -4.4115784654233497e-09];  % kg*mm^2
smiData.Solid(16).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(16).opacity = 1;
smiData.Solid(16).ID = "COTS_BRG_51107_35x52x12*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(17).mass = 0.043414211448768877;  % kg
smiData.Solid(17).CoM = [-67.012136842966839 1.7579044985580963 0];  % mm
smiData.Solid(17).MoI = [22.128935335275049 164.56192707028799 142.63676150701335];  % kg*mm^2
smiData.Solid(17).PoI = [0 0 -0.11483145844039522];  % kg*mm^2
smiData.Solid(17).color = [0.69780392156862736 0.73639215686274506 0.75568627450980386];
smiData.Solid(17).opacity = 1;
smiData.Solid(17).ID = "SR_30_002_Arm_1_Cover*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(18).mass = 0.017422723046706539;  % kg
smiData.Solid(18).CoM = [0 3.9943202654317349 0];  % mm
smiData.Solid(18).MoI = [2.931636528498105 5.4399487958368429 2.9316365284980974];  % kg*mm^2
smiData.Solid(18).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(18).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(18).opacity = 1;
smiData.Solid(18).ID = "SR_30_004_GT2_J2_Compound_80T_23T*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(19).mass = 0.044778260253597088;  % kg
smiData.Solid(19).CoM = [0 14.501158980638223 0];  % mm
smiData.Solid(19).MoI = [4.2976623446119087 2.5840188432112856 4.2976623446119078];  % kg*mm^2
smiData.Solid(19).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(19).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(19).opacity = 1;
smiData.Solid(19).ID = "COTS_LIN_LM10UU_10x19x29*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(20).mass = 0.14731536699728609;  % kg
smiData.Solid(20).CoM = [0 16.520599438298795 4.4193356675092881];  % mm
smiData.Solid(20).MoI = [220.23029977461968 367.04355795079721 202.87102786374027];  % kg*mm^2
smiData.Solid(20).PoI = [-5.4891834121880292 0 0];  % kg*mm^2
smiData.Solid(20).color = [0.051450980392156856 0.31835294117647056 0.44376470588235289];
smiData.Solid(20).opacity = 1;
smiData.Solid(20).ID = "SR_20_003_Z_Mount_Platform*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(21).mass = 0.010912590688416027;  % kg
smiData.Solid(21).CoM = [0 0.3354216773993331 0];  % mm
smiData.Solid(21).MoI = [0.42740855517246645 0.61620742377522875 0.42740855517246645];  % kg*mm^2
smiData.Solid(21).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(21).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(21).opacity = 1;
smiData.Solid(21).ID = "COTS_LIN_Lead_Screw_Nut_D8*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(22).mass = 0.0069912184643550227;  % kg
smiData.Solid(22).CoM = [0 6.9999999999999991 -0.95136403936202074];  % mm
smiData.Solid(22).MoI = [0.45363110569076126 1.0495129817236277 0.82906381985935529];  % kg*mm^2
smiData.Solid(22).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(22).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(22).opacity = 1;
smiData.Solid(22).ID = "SR_20_005_Rod_Clamp_D10*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(23).mass = 0.30237829290801771;  % kg
smiData.Solid(23).CoM = [0 250 0];  % mm
smiData.Solid(23).MoI = [6301.4376332477104 3.7797286613502226 6301.4376332477104];  % kg*mm^2
smiData.Solid(23).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(23).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(23).opacity = 1;
smiData.Solid(23).ID = "COTS_LIN_Rod_D10_L500*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(24).mass = 0.048769284134358958;  % kg
smiData.Solid(24).CoM = [0.38959714017989033 5.9092653705066809 -0.031746501236239538];  % mm
smiData.Solid(24).MoI = [67.439797377429542 119.06539731113806 56.175529475908903];  % kg*mm^2
smiData.Solid(24).PoI = [-0.0072161671188833449 -0.040858460340366498 -0.077417028571103413];  % kg*mm^2
smiData.Solid(24).color = [0.69780392156862736 0.73639215686274506 0.75568627450980386];
smiData.Solid(24).opacity = 1;
smiData.Solid(24).ID = "SR_20_004_Z_Top_Cover*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(25).mass = 0.10744530357727919;  % kg
smiData.Solid(25).CoM = [0.15489942438149198 3.5520146288124015 -2.5245752355417133];  % mm
smiData.Solid(25).MoI = [96.226349023991446 192.71896779410483 98.901672092642201];  % kg*mm^2
smiData.Solid(25).PoI = [-1.1628032781379645 0.42399298880826086 0.1857576768249421];  % kg*mm^2
smiData.Solid(25).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(25).opacity = 1;
smiData.Solid(25).ID = "SR_20_002_Z_Top_Plate*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(26).mass = 0.044730137573480613;  % kg
smiData.Solid(26).CoM = [-0.12672210264799516 4.9063474830990019 0];  % mm
smiData.Solid(26).MoI = [54.640106858200319 105.82601012792074 54.452334755868385];  % kg*mm^2
smiData.Solid(26).PoI = [0 0 -0.020725263780363743];  % kg*mm^2
smiData.Solid(26).color = [0.69780392156862736 0.73639215686274506 0.75568627450980386];
smiData.Solid(26).opacity = 1;
smiData.Solid(26).ID = "SR_10_003_Base_Cover*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(27).mass = 0.060317652728869992;  % kg
smiData.Solid(27).CoM = [0 4.9776558483013265 -1.1016295332253727];  % mm
smiData.Solid(27).MoI = [58.49314549261814 118.24343811880698 60.759120601240049];  % kg*mm^2
smiData.Solid(27).PoI = [0.045960361487609659 0 0];  % kg*mm^2
smiData.Solid(27).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(27).opacity = 1;
smiData.Solid(27).ID = "SR_20_001_Z_Bottom_Plate*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(28).mass = 0.18578122316268592;  % kg
smiData.Solid(28).CoM = [0 240.00000000000003 0];  % mm
smiData.Solid(28).MoI = [3567.7426096162203 1.4862497853014867 3567.7426096162203];  % kg*mm^2
smiData.Solid(28).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(28).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(28).opacity = 1;
smiData.Solid(28).ID = "COTS_LIN_Lead_Screw_D8_L480_Lead4*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(29).mass = 0.0054440753836885944;  % kg
smiData.Solid(29).CoM = [3.5223031064088239e-10 3.5223435784847016e-10 -27.264126220527125];  % mm
smiData.Solid(29).MoI = [1.689991183681018 1.6899911836820372 0.011853626906799194];  % kg*mm^2
smiData.Solid(29).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(29).color = [0.38909803921568625 0.4341176470588235 0.48878431372549014];
smiData.Solid(29).opacity = 1;
smiData.Solid(29).ID = "COTS_FST_Bolt_M4x60*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(30).mass = 0.00098099168001351735;  % kg
smiData.Solid(30).CoM = [-3.3315303817702001e-12 2.3397968828285038 -1.9239608852606306e-12];  % mm
smiData.Solid(30).MoI = [0.0060822697265540621 0.0085172461186729283 0.0060822701736831242];  % kg*mm^2
smiData.Solid(30).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(30).color = [0.38909803921568625 0.4341176470588235 0.48878431372549014];
smiData.Solid(30).opacity = 1;
smiData.Solid(30).ID = "COTS_FST_Lock_Nut_M4*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(31).mass = 0.080997853069855741;  % kg
smiData.Solid(31).CoM = [-0.037588801499445289 1.1156410749205774 -0.1402833169915636];  % mm
smiData.Solid(31).MoI = [65.472129715694294 124.94590878443708 65.092042423428012];  % kg*mm^2
smiData.Solid(31).PoI = [-0.083693183129895349 -0.10972175025275535 -0.022425520831644591];  % kg*mm^2
smiData.Solid(31).color = [0.067529411764705879 0.56274509803921569 0.52737254901960773];
smiData.Solid(31).opacity = 1;
smiData.Solid(31).ID = "SR_10_002_J1_Coupler*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(32).mass = 0.033750159747911283;  % kg
smiData.Solid(32).CoM = [0 1.1179573721085738 0];  % mm
smiData.Solid(32).MoI = [9.9780331649773863 17.566528232912766 9.9780331649773775];  % kg*mm^2
smiData.Solid(32).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(32).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(32).opacity = 1;
smiData.Solid(32).ID = "SR_10_005_GT2_J1_Driven_Pulley_110T*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(33).mass = 0.0045518630701926509;  % kg
smiData.Solid(33).CoM = [3.0597657750113083e-10 3.0598051186626278e-10 -22.267209880957388];  % mm
smiData.Solid(33).MoI = [0.98815330291073888 0.98815330291147918 0.01006920228474858];  % kg*mm^2
smiData.Solid(33).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(33).color = [0.38909803921568625 0.4341176470588235 0.48878431372549014];
smiData.Solid(33).opacity = 1;
smiData.Solid(33).ID = "COTS_FST_Bolt_M4x50*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(34).mass = 0.069627606111843002;  % kg
smiData.Solid(34).CoM = [-0.4047021127819237 7.3735343341575126 0.70096462126864123];  % mm
smiData.Solid(34).MoI = [30.072527014618057 54.705864102059074 28.895237881945327];  % kg*mm^2
smiData.Solid(34).PoI = [-0.091583700030791054 1.0195622964938811 0.052875873866150072];  % kg*mm^2
smiData.Solid(34).color = [0.067529411764705879 0.56274509803921569 0.52737254901960773];
smiData.Solid(34).opacity = 1;
smiData.Solid(34).ID = "SR_30_003_J2_Coupler*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(35).mass = 0.027450329821781593;  % kg
smiData.Solid(35).CoM = [0 1.4884350840553027 0];  % mm
smiData.Solid(35).MoI = [5.7728700841327631 9.7610587639014561 5.7728700841327605];  % kg*mm^2
smiData.Solid(35).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(35).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(35).opacity = 1;
smiData.Solid(35).ID = "SR_30_005_GT2_J2_Driven_Pulley_92T*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(36).mass = 0.17606687543695781;  % kg
smiData.Solid(36).CoM = [4.9185602545246228e-07 13.103828482164323 0.0017407607073238493];  % mm
smiData.Solid(36).MoI = [31.366550145791145 46.894992146123229 31.367163661611837];  % kg*mm^2
smiData.Solid(36).PoI = [-0.0072766797355636979 -1.7465994080539278e-08 9.7498245199551354e-07];  % kg*mm^2
smiData.Solid(36).color = [0.15756862745098038 0.20258823529411765 0.26368627450980386];
smiData.Solid(36).opacity = 1;
smiData.Solid(36).ID = "COTS_MOT_NEMA17_L24_20mm_Shaft*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(37).mass = 0.071386897838144503;  % kg
smiData.Solid(37).CoM = [-75.035993495602312 4.0031577998765711 0.00011091448726136947];  % mm
smiData.Solid(37).MoI = [37.692462994506485 282.7509169085896 245.8197879867042];  % kg*mm^2
smiData.Solid(37).PoI = [2.5002958182847023e-08 0.0035296533624517468 0.059215975493941898];  % kg*mm^2
smiData.Solid(37).color = [0.69780392156862736 0.73639215686274506 0.75568627450980386];
smiData.Solid(37).opacity = 1;
smiData.Solid(37).ID = "SR_40_002_Arm_2_Cover*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(38).mass = 0.1343932153593442;  % kg
smiData.Solid(38).CoM = [-68.940203042199158 9.3761424903801487 0.0037119880458339081];  % mm
smiData.Solid(38).MoI = [103.4847989312111 654.4302747902201 572.72348429260342];  % kg*mm^2
smiData.Solid(38).PoI = [0.0022141037753933878 -0.0064554274454354851 2.1268149825849769];  % kg*mm^2
smiData.Solid(38).color = [0.051450980392156856 0.31835294117647056 0.44376470588235289];
smiData.Solid(38).opacity = 1;
smiData.Solid(38).ID = "SR_40_001_Arm_2*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(39).mass = 0.051954903189504992;  % kg
smiData.Solid(39).CoM = [-0.76169882009232603 6.4469524475671767 -5.3365997768050852e-13];  % mm
smiData.Solid(39).MoI = [18.632001364491181 34.015277806012094 18.467163366670125];  % kg*mm^2
smiData.Solid(39).PoI = [0 0 0.046357883771630276];  % kg*mm^2
smiData.Solid(39).color = [0.067529411764705879 0.56274509803921569 0.52737254901960773];
smiData.Solid(39).opacity = 1;
smiData.Solid(39).ID = "SR_40_003_J3_Coupler*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(40).mass = 0.02705877170898811;  % kg
smiData.Solid(40).CoM = [0 1.2257590187689664 0];  % mm
smiData.Solid(40).MoI = [5.5444588790510698 9.2844026207283985 5.5444588790510627];  % kg*mm^2
smiData.Solid(40).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(40).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(40).opacity = 1;
smiData.Solid(40).ID = "SR_40_004_GT2_J3_Driven_Pulley_90T*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(41).mass = 0.0080437880943467887;  % kg
smiData.Solid(41).CoM = [-0.025483013377272479 2.0943657562686324 0];  % mm
smiData.Solid(41).MoI = [4.7444304773169828 5.2789261857370073 0.55939453921447668];  % kg*mm^2
smiData.Solid(41).PoI = [0 0 0.00024690623004957848];  % kg*mm^2
smiData.Solid(41).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(41).opacity = 1;
smiData.Solid(41).ID = "SR_50_001_Gripper_To_J3_Connector*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(42).mass = 0.033824508492852713;  % kg
smiData.Solid(42).CoM = [-0.27979153529141559 19.798463783255198 -1.6498483595086753e-06];  % mm
smiData.Solid(42).MoI = [5.4429435151588672 6.0363175524212034 9.1862918861463676];  % kg*mm^2
smiData.Solid(42).PoI = [8.4133959224855064e-07 2.4616648032809062e-07 0.08950742169220037];  % kg*mm^2
smiData.Solid(42).color = [0.15756862745098038 0.20258823529411765 0.26368627450980386];
smiData.Solid(42).opacity = 1;
smiData.Solid(42).ID = "COTS_SRV_MG996R*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(43).mass = 0.011603111162418399;  % kg
smiData.Solid(43).CoM = [0 4.3199718807024601 -0.95404507035653185];  % mm
smiData.Solid(43).MoI = [7.115717904456667 7.9615409040740222 1.0622372842517342];  % kg*mm^2
smiData.Solid(43).PoI = [0.028949923084043573 0 0];  % kg*mm^2
smiData.Solid(43).color = [0.69780392156862736 0.73639215686274506 0.75568627450980386];
smiData.Solid(43).opacity = 1;
smiData.Solid(43).ID = "SR_50_003_Gripper_Cover*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(44).mass = 0.027214046361721592;  % kg
smiData.Solid(44).CoM = [0 62.5 0];  % mm
smiData.Solid(44).MoI = [35.496187804472207 0.12246320862774722 35.496187804472207];  % kg*mm^2
smiData.Solid(44).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(44).color = [0.55631372549019609 0.61419607843137247 0.66243137254901963];
smiData.Solid(44).opacity = 1;
smiData.Solid(44).ID = "COTS_LIN_Rod_D6_L125*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(45).mass = 0.018191620314838102;  % kg
smiData.Solid(45).CoM = [0.092836219136701287 6.6551984257064269 -7.1653661687130334];  % mm
smiData.Solid(45).MoI = [11.250692228311275 12.669124243833634 2.1069459708363132];  % kg*mm^2
smiData.Solid(45).PoI = [-0.050374686843242804 -0.028806276425825849 0.0056495567532679793];  % kg*mm^2
smiData.Solid(45).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(45).opacity = 1;
smiData.Solid(45).ID = "SR_50_002_Servo_Holder*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(46).mass = 0.0091981892167028127;  % kg
smiData.Solid(46).CoM = [0 16.679106156501035 0];  % mm
smiData.Solid(46).MoI = [1.0535507947144589 0.65697429929423967 1.1199298589545819];  % kg*mm^2
smiData.Solid(46).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(46).color = [0.78784313725490196 0.46949019607843129 0.12219607843137253];
smiData.Solid(46).opacity = 1;
smiData.Solid(46).ID = "SR_50_009_Gripper_End*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(47).mass = 0.011245957252487108;  % kg
smiData.Solid(47).CoM = [-12.381708489296942 2.0000000000000004 40.814168964683041];  % mm
smiData.Solid(47).MoI = [9.0516940135346999 9.5415221628539371 0.51981736865920491];  % kg*mm^2
smiData.Solid(47).PoI = [0 -0.094586640553812398 0];  % kg*mm^2
smiData.Solid(47).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(47).opacity = 1;
smiData.Solid(47).ID = "SR_50_005_Gripper_Hand_Left*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(48).mass = 0.017596295104054811;  % kg
smiData.Solid(48).CoM = [-3.7502906344456504 -1.2797548292614518 26.276677845186004];  % mm
smiData.Solid(48).MoI = [11.515727846912153 11.848141872310949 1.3705132625226468];  % kg*mm^2
smiData.Solid(48).PoI = [0.71934403505603195 1.5322891463471713 -0.11430022257761968];  % kg*mm^2
smiData.Solid(48).color = [0.78784313725490196 0.46949019607843129 0.12219607843137253];
smiData.Solid(48).opacity = 1;
smiData.Solid(48).ID = "SR_50_010_Wide_Gripper_End*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(49).mass = 0.01279600881638748;  % kg
smiData.Solid(49).CoM = [0 8.3975571531513467 0];  % mm
smiData.Solid(49).MoI = [3.9185707196192339 3.938511713844659 0.68718624420034635];  % kg*mm^2
smiData.Solid(49).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(49).color = [0.067529411764705879 0.56274509803921569 0.52737254901960773];
smiData.Solid(49).opacity = 1;
smiData.Solid(49).ID = "SR_50_004_Gripper_Slider*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(50).mass = 0.017596281849237772;  % kg
smiData.Solid(50).CoM = [3.7502683118491715 -1.2797422836073027 26.276639159784978];  % mm
smiData.Solid(50).MoI = [11.515691178539475 11.848106114317449 1.3705112701120128];  % kg*mm^2
smiData.Solid(50).PoI = [0.71933397870894444 -1.5322716720700589 0.11429933418314109];  % kg*mm^2
smiData.Solid(50).color = [0.78784313725490196 0.46949019607843129 0.12219607843137253];
smiData.Solid(50).opacity = 1;
smiData.Solid(50).ID = "SR_50_011_Wide_Gripper_End_Left*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(51).mass = 0.0079900712414847936;  % kg
smiData.Solid(51).CoM = [12.381708489296949 2.0000000000000004 40.814168964683041];  % mm
smiData.Solid(51).MoI = [6.4310826015516751 6.7790976011889725 0.36932185628125774];  % kg*mm^2
smiData.Solid(51).PoI = [0 0.067202282522504861 0];  % kg*mm^2
smiData.Solid(51).color = [0.11254901960784314 0.19615686274509803 0.27654901960784312];
smiData.Solid(51).opacity = 1;
smiData.Solid(51).ID = "SR_50_006_Gripper_Hand_Right*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(52).mass = 0.00054247504052616321;  % kg
smiData.Solid(52).CoM = [0 1.2500000000000002 0];  % mm
smiData.Solid(52).MoI = [0.0039084698240218953 0.033656730110866145 0.030313338454058997];  % kg*mm^2
smiData.Solid(52).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(52).color = [0.7974901960784313 0.53058823529411769 0.14470588235294116];
smiData.Solid(52).opacity = 1;
smiData.Solid(52).ID = "COTS_SRV_MG996R_Horn*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(53).mass = 0.0010920385548008;  % kg
smiData.Solid(53).CoM = [-13.521513992442598 2.448060627664272 0];  % mm
smiData.Solid(53).MoI = [0.0065347293817622949 0.093260620383596435 0.0902114030194828];  % kg*mm^2
smiData.Solid(53).PoI = [0 0 0.0062110116682559009];  % kg*mm^2
smiData.Solid(53).color = [0.067529411764705879 0.56274509803921569 0.52737254901960773];
smiData.Solid(53).opacity = 1;
smiData.Solid(53).ID = "SR_50_008_Gripper_Link_2*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(54).mass = 0.0010701810021706479;  % kg
smiData.Solid(54).CoM = [-13.499999999999998 1.75 0];  % mm
smiData.Solid(54).MoI = [0.0057900251852915849 0.093133521424751953 0.089528449118892114];  % kg*mm^2
smiData.Solid(54).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(54).color = [0.067529411764705879 0.56274509803921569 0.52737254901960773];
smiData.Solid(54).opacity = 1;
smiData.Solid(54).ID = "SR_50_007_Gripper_Link_1*:*Default";


%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)

%Initialize the PrismaticJoint structure array by filling in null values.
smiData.PrismaticJoint(1).Pz.Pos = 0.0;
smiData.PrismaticJoint(1).ID = "";

smiData.PrismaticJoint(1).Pz.Pos = 0;  % m
smiData.PrismaticJoint(1).ID = "[B10_Rotating_Column-1:-:B20_Lift_Arm-1]";


%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(3).Rz.Pos = 0.0;
smiData.RevoluteJoint(3).ID = "";

smiData.RevoluteJoint(1).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(1).ID = "[B00_Fixed_Base-1:-:B10_Rotating_Column-1]";

smiData.RevoluteJoint(2).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(2).ID = "[B20_Lift_Arm-1:-:B30_Forearm-1]";

smiData.RevoluteJoint(3).Rz.Pos = 0;  % deg
smiData.RevoluteJoint(3).ID = "[B30_Forearm-1:-:B40_Wrist_Gripper-1]";

