function tree=scaraTree
% Standard DH. COMs are shifted from CAD origins to the DH body frames.
p=scaraParameters;tree=rigidBodyTree('DataFormat','column','MaxNumBodies',7);tree.Gravity=[0 0 -p.g];
mount=rigidBody('Pedestal');setFixedTransform(mount.Joint,trvec2tform([0 0 .045]));
propertiesOf(mount,p,1,[0 0 0]);addCollision(mount,'cylinder',[.075 .08],trvec2tform([0 0 -.005]));addBody(tree,mount,tree.BaseName);
% J1 is a sibling of the static pedestal, so d1 is applied exactly once.
prev=tree.BaseName;names={'Column','LiftArm','Forearm','Wrist'};types={'revolute','prismatic','revolute','revolute'};
off=[0 0 0;-p.lengths(1) 0 0;-p.lengths(2) 0 .058;0 0 .062];
for i=1:4
 dh=p.dh(i,:);
 if i==2
  % setFixedTransform ignores d for prismatic joints.
  h=rigidBody('LiftDatum');h.Mass=0;h.Inertia=zeros(1,6);
  setFixedTransform(h.Joint,trvec2tform([0 0 dh(3)]));addBody(tree,h,prev);prev=h.Name;dh(3)=0;
 end
 b=rigidBody(names{i});j=rigidBodyJoint(p.axes{i},types{i});j.JointAxis=[0 0 1];
 setFixedTransform(j,dh,'dh');j.PositionLimits=p.bounds(i,:);b.Joint=j;propertiesOf(b,p,i+1,off(i,:));
 switch i
  case 1,addCollision(b,'cylinder',[.047 .49],trvec2tform([0 0 .25]));
  case 2,addCollision(b,'box',[.228 .075 .065],trvec2tform([-.114 0 .036]));
  case 3,addCollision(b,'box',[.1365 .065 .05],trvec2tform([-.06825 0 .028]));
  case 4,addCollision(b,'box',[.10 .095 .115],trvec2tform([0 0 .0575]));
 end
 addBody(tree,b,prev);prev=b.Name;
end
tcp=rigidBody('TCP');tcp.Mass=0;tcp.Inertia=zeros(1,6);addBody(tree,tcp,prev);
end
function propertiesOf(b,p,i,shift)
b.Mass=p.mass(i);b.CenterOfMass=p.com(i,:)+shift;u=p.inertia(i,:);v=b.CenterOfMass;
J=diag(u(1:3))+[0 u(6) u(5);u(6) 0 u(4);u(5) u(4) 0];
J=J+b.Mass*(dot(v,v)*eye(3)-v'*v);b.Inertia=J([1 5 9 6 3 2]);
end
