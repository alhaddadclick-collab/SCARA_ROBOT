function b=rframe(s,n,xy,t,ax,ang)
b=put(s,n,'sm_lib/Frames and Transforms/Rigid Transform',[xy 50 45],'TranslationMethod','Cartesian','TranslationCartesianOffset',mat2str(t,16));
if nargin>4 && ang~=0
 set_param(b,'RotationMethod','ArbitraryAxis','RotationArbitraryAxis',mat2str(ax,16),'RotationAngle',num2str(ang,17),'RotationAngleUnits','rad');
end
end
