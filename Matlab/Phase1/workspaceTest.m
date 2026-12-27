function r=workspaceTest
p=scaraParameters;tree=scaraTree;seed=[.3 .02 -.9 .4];[~,~,T]=fkSCARA(seed);
[q,reason,B]=screenPose(T,seed);assert(size(B,1)==2 && norm(q'-seed)<1e-9 && reason=="candidate")
for k=1:2,assert(norm(getTransform(tree,B(k,:)','TCP')-T)<1e-9);end
[~,~,U]=fkSCARA(zeros(1,4));[~,status]=screenPose(U,seed);assert(status=="singular")
J=geometricJacobian(tree,zeros(4,1),'TCP');assert(rank(J([3:6],:))==3)
J=geometricJacobian(tree,seed','TCP');assert(rank(J([3:6],:))==4)
V=T;V(1,4)=.6;[~,status]=screenPose(V,seed);assert(status=="outside annulus")
V=T;V(3,4)=.6;[~,status]=screenPose(V,seed);assert(status=="outside test bounds")
[~,status]=screenPose(T*axang2tform([1 0 0 .12]),seed);assert(status=="unsupported tilt")
box=collisionBox(.025,.025,.025);box.Pose=trvec2tform([.3645 0 p.z0+.03]);
hit=checkCollision(tree,zeros(4,1),{box},'IgnoreSelfCollision','on');
box.Pose=trvec2tform([.75 0 .2]);free=checkCollision(tree,zeros(4,1),{box},'IgnoreSelfCollision','on');
disp([hit free]);assert(any(hit)&&~any(free))
a=readtable(fullfile(p.cad,'Interference_After.csv'));r.pairs=height(a);r.regions=sum(a.Regions);
r.inner=abs(diff(p.lengths));r.outer=sum(p.lengths);
summaryFig('Pose screening   /   geometry',["Two solutions for the same level TCP:";string(num2str(B,7));"Jacobian rank: 4 at seed, 3 at full extension";"Rejected: excessive radius, height, tilt, singular posture";"Collision box at wrist: "+any(hit)+"     outside reach: "+any(free);"Static CAD: "+height(a)+" pairs / "+sum(a.Regions)+" regions to review"],'27_screen')
global CAP
if ~isempty(CAP)
 [A,E]=ndgrid(linspace(-1.3,1.3,151),linspace(-2.45,2.45,181));x=fkSCARA([A(:) zeros(numel(A),1) E(:) zeros(numel(A),1)]);
 f=figure('Color','w','Position',[45 45 950 710]);scatter(x(:,1)*1e3,x(:,2)*1e3,4,abs(sin(E(:))),'filled');hold on
 w=linspace(0,2*pi);for rad=[r.inner r.outer],plot(1000*rad*cos(w),1000*rad*sin(w),'k--');end
 axis equal;grid on;colorbar;xlabel('X / mm');ylabel('Y / mm');title('Test envelope vs ideal annulus   |   colour = abs(sin(J2))')
 drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'28_workspace.png'));close(f);
end
end
