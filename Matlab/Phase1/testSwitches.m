function r=testSwitches
p=scaraParameters;load_system('SCARA_Kinematic');load_system('simulink');
m='SwitchBench';new_system(m);clean=onCleanup(@()close_system(m,0)); %#ok<NASGU>
set_param(m,'DataDictionary','SCARA_Data.sldd','Solver','FixedStepDiscrete','FixedStep','0.001','StopTime','.034','ReturnWorkspaceOutputs','on')
u=put(m,'Sensors','built-in/Inport',[25 115 45 20],'PortDimensions','24','SampleTime','0.001');
s=put(m,'Limit switches','SCARA_Kinematic/Limit switches',[155 70 125 110]);wire(u,'o1',s,'i1')
logSignal(s,'o1','raw',[420 80]);logSignal(s,'o2','stable',[420 170])
snap(m,'25_switchBench')
t=(0:34)'*.001;
pulse=-2*ones(35,1);pulse(4:6)=.5;pulse(12:19)=.5;pulse(20:24)=-.5;
data=zeros(numel(t),24);data(:,1:6:24)=p.trip+pulse*(p.hyst.*p.toward);
in=Simulink.SimulationInput(m);in=in.setExternalInput(timeseries(data,t));a=sim(in);raw=a.raw.Data;stable=a.stable.Data;
disp([t raw(:,1) stable(:,1)])
assert(isequal(logical(raw),repmat(ismember((1:35)',[4:6 12:24]),1,4)))
assert(isequal(logical(stable),repmat(ismember((1:35)',16:28),1,4)))
r.confirmSamples=5;r.count=4;
global CAP
if ~isempty(CAP)
 f=figure('Color','w','Position',[40 40 1040 500]);
 stairs(t*1000,[pulse raw(:,1) stable(:,1)],'LineWidth',2);grid on;legend('Signed gap / hysteresis','Raw','Stable','Location','south');xlabel('time / ms');title('Four channels checked   |   bounce, hold and release');drawnow;imwrite(getframe(f).cdata,fullfile(CAP,'26_switchResult.png'));close(f)
end
end
