function r=testSteppers
% The four electrical plants are enabled by scaraDrive('stepper').
global CAP
m='SCARA_Robot';w=get_param(m,'ModelWorkspace');p=scaraParameters;d=w.getVariable('motorData');
for k=1:2
 in=Simulink.SimulationInput(m);
 for j=1:4
  pin=['pulses' p.axes{j}];u=w.getVariable(pin);
  if k==2,u(:,3)=3.3-u(:,3);in=in.setVariable(pin,u,'Workspace',m);end
  signs=1-2*(u(:,3)>1.65);count=sum(signs(2:end).*double(diff(u(:,2)>1.65)>0));
  goal(k,j)=count*deg2rad(d(j,5))/d(j,8);
 end
 y=sim(in);t=y.axisData.Time;v=y.axisData.Data;
 assert(all(isfinite(v),'all'))
 q=v(:,1:6:24);shaft=v(:,5:6:24).*p.shaftSign;
 r.measured(k,:)=mean(shaft(t>t(end)-.012,:),1);
 r.travel(k,:)=mean(q(t>t(end)-.012,:),1);
 r.ratio(k,:)=max(abs(v(:,5:6:24)-q.*p.motor));
 for j=1:4
  ia=y.get([p.axes{j} '_iA']);ib=y.get([p.axes{j} '_iB']);
  r.peakA(k,j)=max(abs(ia.Data(:)));r.peakB(k,j)=max(abs(ib.Data(:)));
  r.peak(k,j)=max(r.peakA(k,j),r.peakB(k,j));
 end
 disp(rad2deg(r.measured))
 r.final(k,:)=shaft(end,:);
 r.lastWindowPeakError(k,:)=max(abs(shaft(t>t(end)-.012,:)-goal(k,:)));
 if k==1,t1=t;ref=shaft;end
 if ~isempty(CAP)
  f=figure('Color','w','Position',[22 22 1060 690]);tiledlayout(2,2)
  for j=1:4
   nexttile;plot(t,rad2deg(shaft(:,j)),'LineWidth',1.2);hold on;yline(rad2deg(goal(k,j)),'--');grid on
   title([p.axes{j} '   /   shaft (world-up drive convention)']);ylabel('deg');xlabel('s')
  end
  set(findall(f,'type','axes'),'Toolbar',[]);drawnow;imwrite(getframe(f).cdata,fullfile(CAP,sprintf('motor%d.png',k)));close(f)
  if k==1
   f=figure('Color','w','Position',[22 22 1060 690]);tiledlayout(2,2);
   for j=1:4
    ia=y.get([p.axes{j} '_iA']);ib=y.get([p.axes{j} '_iB']);
    nexttile;plot(ia.Time,ia.Data,ib.Time,ib.Data);grid on;legend('A','B');title(p.axes{j});xlabel('s');ylabel('A')
   end
   set(findall(f,'type','axes'),'Toolbar',[]);drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'windings.png'));close(f)
  end
 end
end
% Independently refine the time step. Compare the same output times.
in=Simulink.SimulationInput(m);in=in.setModelParameter('MaxStep','5e-5');
y=sim(in);[tt,ix]=unique(y.axisData.Time);
check=interp1(tt,y.axisData.Data(ix,5:6:24).*p.shaftSign,t1);
r.maxChangeDeg=max(abs(rad2deg(check-ref)));
disp('Time-step refinement / deg');disp(r.maxChangeDeg)
summaryFig('STEP  /  numerical sensitivity',["100 us versus 50 us   /   maximum difference at common times [deg]";"J1   PZ   J2   J3";string(num2str(r.maxChangeDeg,6));"Last 12 ms   /   peak errors versus command [deg]";string(num2str(rad2deg(r.lastWindowPeakError),5))],'refinement')
assert(all(r.maxChangeDeg<.225),'Refinement drift exceeds one microstep')
assert(all(r.peakA>.2 & r.peakB>.2,'all'))
assert(all(r.lastWindowPeakError<deg2rad(1.8),'all'))
r.expected=goal;r.residual=r.measured-goal;
assert(all(r.peak>.2 & r.peak<1.35,'all')&&max(r.ratio,[],'all')<1e-4)
assert(all(r.measured.*goal>0,'all'),'Unexpected direction')
assert(max(abs(r.residual),[],'all')<deg2rad(1.8),'Residual exceeds one full step')
summaryFig('Four drives   /   two directions',["Peak winding current [A]";string(num2str(r.peak,5));"Expected shaft [deg]";string(num2str(rad2deg(goal),5));"Measured shaft [deg]";string(num2str(rad2deg(r.measured),5));"Final axis states [rad, m, rad, rad]";string(num2str(r.travel,6))],'motor_results')
end
