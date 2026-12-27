function r=testMotion
p=scaraParameters;m='SCARA_Kinematic';
Q=[zeros(1,4);diag([.2 .004 .4 -.35]);.34 .048 -.88 .23;-.14 .012 .54 -.7;-.48 .052 .19 .47;.19 -.01 -.41 .34;zeros(1,4)];
t=[0;(1:size(Q,1)-1)'*.2-.1];t=sort([t;(1:size(Q,1)-1)'*.2]);u=[Q(1,:);repelem(Q(2:end,:),2,1)];
a=runPlant(m,t,u);[xyz,yaw]=fkSCARA(a.q);
dx=vecnorm(xyz-a.xyz,2,2);dw=abs(atan2(sin(yaw-a.yaw),cos(yaw-a.yaw)));r.xyz=max(dx);r.yaw=max(dw);
r.ratio=max(abs(a.shaft-a.q.*p.motor),[],1);r.mid=max(abs(a.counter-a.q(:,[1 3]).*[5 4]),[],1);
[~,idx]=min(abs(a.t-(0:.2:t(end))),[],1);r.tracking=max(abs(a.q(idx,:)-Q),[],'all');r.samples=numel(a.t);
tree=scaraTree;r.tree=0;
for j=idx
 H=getTransform(tree,a.q(j,:)','TCP');r.tree=max(r.tree,norm(H(1:3,4)'-a.xyz(j,:)));
 assert(norm(H(1:3,1:3)-quat2rotm(a.quat(j,:)),'fro')<1e-5)
end
assert(r.tree<1e-5)
disp(r);disp(a.xyz(idx,:));disp([a.yaw(idx) yaw(idx)]);
summaryFig('Kinematic model   /   independent Transform Sensor',["Time samples: "+r.samples;"Position [m]   : "+r.xyz;"Yaw [rad]      : "+r.yaw;"Shaft residual [rad]: "+mat2str(r.ratio,4);"Idler residual [rad]: "+mat2str(r.mid,4);"Settled command error [SI]: "+r.tracking;"Measured q and shaft angles at isolated commands:";string(num2str([a.q(idx(2:5),:) a.shaft(idx(2:5),:)],6))],'23_motion')
assert(r.xyz<1e-5 && r.yaw<deg2rad(.01),'Tool mismatch')
assert(max(r.ratio)<1e-4 && max(r.mid)<1e-4 && r.tracking<1e-5,'Transmission or motion error')
assert(max(abs(a.quat(:,2:3)),[],'all')<1e-7 && max(abs(vecnorm(a.quat,2,2)-1))<1e-7)
global CAP
if ~isempty(CAP)
 f=figure('Color','w','Position',[40 40 1100 730]);tiledlayout(2,2)
 nexttile;plot(a.t,a.q(:,[1 3 4]));grid on;legend('J1','J2','J3');title('Output / rad')
 nexttile;plot(a.t,a.shaft(:,[1 3 4]));grid on;legend('J1','J2','J3');title('Motor shaft / rad')
 nexttile;plot(a.t,[a.q(:,2)*1000 a.shaft(:,2)*4/(2*pi)],'LineWidth',1.3);title('Lead screw / mm');legend('PZ','4 mm x turns');grid on;xlabel('s')
 nexttile;plot(a.t,a.xyz*1000);legend('X','Y','Z');title('TCP / mm');grid on;xlabel('s')
 drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'24_motion.png'));close(f)
end
end
