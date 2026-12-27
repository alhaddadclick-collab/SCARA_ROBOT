function r=testContact
global CAP
m='SCARA_Robot';p=scaraParameters;goal=p.trip+[deg2rad(-3) .001 deg2rad(-3) deg2rad(-3)];
t=(0:.001:2)';ref=(.5-.5*cos(pi*t))*goal;
in=Simulink.SimulationInput(m);in=in.setVariable('TestData',[t ref],'Workspace',m);in=in.setBlockParameter([m '/Test selection'],'Value','7');in=in.setModelParameter('StopTime','2','MaxStep','.001');
y=sim(in);data=y.axisData;q=data.Data(:,1:6:24);t=y.switchRaw.Time;raw=y.switchRaw.Data;stable=y.switchStable.Data;z=y.penetrationMM;
disp([min(z.Data);max(z.Data)]);disp([sum(raw);sum(stable)])
if ~isempty(CAP)
 f=figure('Color','w','Position',[40 40 1100 660]);tiledlayout(2,2);
 for j=1:4,nexttile;plot(z.Time,max(-2,min(2,z.Data(:,j))));ylabel('Depth (mm), clipped');yyaxis right;stairs(t,[raw(:,j) stable(:,j)]);grid on;title(p.axes{j});ylim([-.1 1.2]);xlabel('s');legend('Depth','Raw','Stable','Location','south');end
 drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'approach.png'));close(f);
end
for j=1:4
 a=find(raw(:,j),1);b=find(stable(:,j),1);assert(~isempty(a)&&~isempty(b)&&~raw(end,j)&&~stable(end,j),'Missing contact or release on %s',p.axes{j});
 assert(b-a==4);ix=find(z.Data(:,j)>=0,1);assert(ix>1);
 [~,ixq]=unique(data.Time);r.touch(j)=interp1(data.Time(ixq),q(ixq,j),interp1(z.Data(ix-1:ix,j),z.Time(ix-1:ix),0));
end
r.residual=(r.touch-p.trip).*[180/pi 1000 180/pi 180/pi];disp(r)
summaryFig('Frame test  /  first touch and release',["J1 [deg]   PZ [mm]   J2 [deg]   J3 [deg]";"CAD   "+mat2str(p.trip.*[180/pi 1000 180/pi 180/pi],8);"Test  "+mat2str(r.touch.*[180/pi 1000 180/pi 180/pi],8);"Error "+mat2str(r.residual,5);"All releases confirmed. Fifth sample accepted."],'contactResult')
assert(all(abs(r.residual)<[.05 .01 .05 .05]))
end
