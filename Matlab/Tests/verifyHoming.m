function verifyHoming
global CAP
folder=fileparts(fileparts(mfilename('fullpath')));addpath(folder,fullfile(folder,'Data'));
m='SCARA_Robot';assert(~bdIsLoaded(m),'Close the saved model before this optional test.');load_system(m);guard=onCleanup(@()close_system(m,0));set_param(m,'SimMechanicsOpenEditorOnUpdate','off')
open_system([m '/Homing']);s=[m '/Mechanical System'];p=scaraParameters;w=get_param(m,'ModelWorkspace');
names={'Revolute','Prismatic','Revolute1','Revolute2'};
start=p.trip-p.toward.*[.004 .00012 .005 .012];
start(2)=.17512;
pz=find_system(s,'LookUnderMasks','all','Name','PZ motor shaft');
set_param(pz{1},'PositionTargetPriority','Low','PositionTargetValue','79.2')
for j=1:4
 val=start(j)*p.sense(j);if j~=2,val=rad2deg(val);end
 set_param([s '/' names{j}],'PositionTargetValue',num2str(val,16),'PositionTargetSpecify','on','PositionTargetPriority','High')
end
assignin(w,'HomeGap',[32 52 30 15]);set_param(m,'StopTime','1.36');
disp('HOME TEST')
y=sim(m);disp(y.tout(end))
disp([start;y.axisData.Data(1,1:6:24);y.axisData.Data(end,1:6:24)]);disp(y.driveState.Data(end,:));disp(y.driveFault.Data(end,:));disp(y.homeOffset.Data(end,:));disp(max(y.switchStable.Data))
if ~isempty(CAP)
f=figure('Color','w','Position',[35 55 1100 680]);tiledlayout(2,2);
for j=1:4
 nexttile;stairs(y.sentSteps.Time,y.sentSteps.Data(:,j));ylabel('count');yyaxis right;stairs(y.driveState.Time,y.driveState.Data(:,j));hold on;stairs(y.switchStable.Time,7*y.switchStable.Data(:,j));grid on;legend('Sent','Phase','Switch x7');title(p.axes{j});xlabel('s')
end
drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'physicalHome2.png'));close(f)
end
assert(max(abs(y.axisData.Data(1,1:6:24)-start))<1e-5)
assert(all(y.driveState.Data(end,:)==6)&&all(max(y.switchStable.Data)==1)&&all(y.switchStable.Data(end,:)==0))
offset=y.homeOffset.Data(end,:);final=(offset+y.sentSteps.Data(end,:))*deg2rad(.225)./(p.motor.*p.shaftSign);disp(final-y.axisData.Data(end,1:6:24))
assert(all(y.driveFault.Data==0,'all'))
R=table(string(p.axes'),start',y.axisData.Data(end,1:6:24)',final',offset','VariableNames',{'Axis','StartSI','FinalSI','CalibratedSI','OffsetSteps'});
writetable(R,fullfile(folder,'Results','Homing.csv'))
end
