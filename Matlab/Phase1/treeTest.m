function treeTest
p=scaraParameters;tree=scaraTree;showdetails(tree)
seed=rng;reset=onCleanup(@()rng(seed)); %#ok<NASGU>
rng(412);Q=[zeros(1,4);diag([.25 .02 .35 -.45]);p.bounds(:,1)'+rand(100,4).*diff(p.bounds,1,2)'];
errs=zeros(size(Q,1),2);
for i=1:size(Q,1)
 q=Q(i,:);[~,~,T]=fkSCARA(q);R=getTransform(tree,q','TCP');
 errs(i,:)=[norm(R(1:3,4)-T(1:3,4)),norm(R(1:3,1:3)-T(1:3,1:3),'fro')];
 assert(all(eig(massMatrix(tree,q'))>0))
end
disp(max(errs));assert(all(max(errs)<1e-9))
assert(norm(gravityTorque(tree,zeros(4,1))-[0;p.hold;0;0])<1e-7)
summaryFig('Standard DH   /   rigidBodyTree',["             a         alpha            d          theta";string(num2str(p.dh,10));"Column -> LiftDatum -> LiftArm -> Forearm -> Wrist -> TCP";"Configurations: "+size(Q,1);"Max position error [m]: "+max(errs(:,1));"Max rotation matrix error: "+max(errs(:,2));"Static lift effort [N]: "+p.hold],'13_tree')
global CAP
if ~isempty(CAP)
 f=figure('Color','w','Position',[40 40 900 650]);ax=show(tree,[.4;.03;-1.1;1.3],'Collisions','on','Visuals','off','Frames','on');view(ax,34,24);axis(ax,'equal');title(ax,'SCARA   /   DH frames and simplified collision volumes');drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'14_collision.png'));close(f);
end
end
