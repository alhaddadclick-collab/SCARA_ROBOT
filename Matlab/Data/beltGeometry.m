function A=beltGeometry
% Each Z is the centre of the 7 mm tooth band, in the carrier CAD frame.
% STEP planar tooth-face pairs for the small/large pulley [mm].
D=[-36.3 -29.3;-26.9 -19.9;18 25;18.4 25.4;-38 -31];
F=[-36.3 -29.3;-28.2 -21.2;27.8 34.8;18.2 25.2;-39.8 -32.8];
z1=mean(D,2);z2=mean(F,2);dz=z2-z1;p=scaraParameters;
teeth=reshape(p.teeth',2,[])';teeth=teeth(1:5,:);diam=2*teeth/pi; % pitch = 2 mm
C=[46;79;148;90;142.5];dr=diff(diam,1,2)/2;span=sqrt(C.^2-dr.^2);
alpha=atan2d(abs(dz),span);
lengths=2*hypot(span,dz)+sum(teeth,2)+2*dr.*asin(dr./C);
A=table(["J1a";"J1b";"J2a";"J2b";"J3"],teeth(:,1),teeth(:,2),diam(:,1),diam(:,2),C,z1,z2,dz,alpha,lengths,...
 'VariableNames',{'Stage','DriveTeeth','DrivenTeeth','PitchDrive_mm','PitchDriven_mm','Center_mm','ZDrive_mm','ZDriven_mm','DeltaZ_mm','Fleet_deg','Path_mm'});
end
