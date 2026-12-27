function [xyz,yaw,T]=fkSCARA(q)
% Vectorised reference model (rows of SI joint coordinates).
p=scaraParameters;u=q(:,1);v=u+q(:,3);yaw=v+q(:,4);
xyz=[p.lengths(1)*cos(u)+p.lengths(2)*cos(v),p.lengths(1)*sin(u)+p.lengths(2)*sin(v),p.z0+q(:,2)];
if nargout>2
 T=trvec2tform(xyz)*axang2tform([0 0 1 yaw]);
end
end
