function p=scaraParameters
% SI throughout. CAD zero, not a calibrated home.
p.axes={'J1','PZ','J2','J3'};p.sense=[-1 1 -1 -1];
p.lead=.004;p.g=9.80665;
p.teeth=[20 80 22 110;20 80 23 92;20 90 1 1];
r=prod(p.teeth(:,[2 4])./p.teeth(:,[1 3]),2);
p.motor=[-r(1) 2*pi/p.lead -r(2) r(3)];
p.shaftSign=[-1 -1 -1 1]; % local +Z of each motor relative to upward drive coordinates
p.lengths=[.228 .1365];p.dh=[0 0 .045 0;.228 0 .2262062701546682 0;.1365 0 -.058 0;0 0 -.1195 0];
p.z0=sum(p.dh(:,3));p.tcp=[0 0 -.062];
p.cad=fullfile(fileparts(fileparts(fileparts(mfilename('fullpath')))),'Solidworks','Engineering');
a=readtable(fullfile(p.cad,'Assemblies_Local_Mass.csv'));
[ok,ix]=ismember({'B00_Fixed_Base','B10_Rotating_Column','B20_Lift_Arm','B30_Forearm','B40_Wrist_Gripper'},a.Assembly);assert(all(ok))
p.mass=a.kg(ix);p.com=a{ix,3:5}/1000;p.inertia=a{ix,[6 7 8 11 10 9]};
p.inertia(:,4:6)=-p.inertia(:,4:6); % CAD products vs tensor off-diagonal entries
s=readtable(fullfile(p.cad,'Switch_Map.csv'));p.trip=s.first_geometric_touch'.*[pi/180 .001 pi/180 pi/180];
p.toward=[-1 1 -1 -1];p.hyst=[.002 .0002 .002 .002];p.Ts=.001;
% test envelope only, deliberately bounded inside the provisional contacts
p.bounds=[-1.3 1.3;-.04 .14;-2.45 2.45;-2.6 2.6];
p.hold=sum(p.mass(3:5))*p.g;
end
