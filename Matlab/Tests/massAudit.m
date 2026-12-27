function massAudit
p=scaraParameters;scara_robot_DataFile;d=smiData;
% Independently sum each occurrence, shift inertias to the group centre.
M=zeros(5,1);C=zeros(5,3);I=zeros(3,3,5); n=0;
for t=d.RigidTransform
 if ~startsWith(t.ID,"AssemblyGround"),continue,end
 if count(t.ID,':')==1,assert(norm(t.translation)+abs(t.angle)<1e-8);continue,end
 a=split(extractBetween(t.ID,'[',']'),':');i=1+str2double(extractBetween(a(1),2,2));
 k=regexprep(a(end),'-\d+$','');
 if startsWith(k,"B4"),assert(norm(t.translation)+abs(t.angle)<1e-8);continue,end
 ix=find(startsWith([d.Solid.ID],k+"*"));assert(isscalar(ix),'Occurrence unresolved %s',k)
 s=d.Solid(ix);R=eye(3);if t.angle~=0,R=axang2rotm([t.axis t.angle]);end
 x=(t.translation+s.CoM*R')/1000;m=s.mass;M(i)=M(i)+m;C(i,:)=C(i,:)+m*x;
 u=s.PoI;J=diag(s.MoI)+[0 u(3) u(2);u(3) 0 u(1);u(2) u(1) 0];
 I(:,:,i)=I(:,:,i)+R*J*R'*1e-6+m*(dot(x,x)*eye(3)-x'*x);n=n+1;
end
C=C./M;A=zeros(5,6);
for i=1:5
 x=C(i,:);J=I(:,:,i)-M(i)*(dot(x,x)*eye(3)-x'*x);assert(min(eig(J))>0)
 A(i,:)=J([1 5 9 6 3 2]);
end
assert(max(abs(A-p.inertia),[],'all')<1e-10,'Inertia mismatch')
summaryFig('Mass audit   /   exported solids vs CAD',["Instances: "+n+"         Unique: "+numel(d.Solid);"Group    Imported kg    CAD kg        COM residual (mm)";compose("B%d0      %10.7f    %10.7f    %.8f",(0:4)',M,p.mass,vecnorm(C-p.com,2,2)*1000);"Total: "+sum(M)+" kg";"PZ static force: "+p.hold+" N"],'07_mass')
assert(max(abs(M-p.mass))<1e-6 && max(abs(C-p.com),[],'all')<1e-6,'CAD mass properties inconsistent')
assert(numel(d.RevoluteJoint)==3&&numel(d.PrismaticJoint)==1)
end
