function buildPlant(dyn)
p=scaraParameters;load_system('simulink');load_system('sm_lib');load_system('nesl_utility')
m='SCARA_Kinematic';if dyn,m='SCARA_Dynamic';end
load_system('scara_robot');save_system('scara_robot',fullfile(pwd,[m '.slx']),'OverwriteIfChangedOnDisk',true);load_system(m);
set_param(m,'DataDictionary','SCARA_Data.sldd','Solver','ode15s','MaxStep','0.002','RelTol','1e-6','AbsTol','1e-8','StopTime','0.25','ReturnWorkspaceOutputs','on')
w=get_param(m,'ModelWorkspace');d=w.getVariable('smiData');
bodies=find_system(m,'SearchDepth',1,'RegExp','on','Name','^B[0-4]0_');bodies=sort(bodies);assert(numel(bodies)==5)
for k=1:5,x=360+340*(k-1);set_param(bodies{k},'Position',[x 115 x+94 185]);end
cmdName='Joint_reference';if dyn,cmdName='Motor_torque_Nm';end
cmd=put(m,cmdName,'built-in/Inport',[120 394 40 20],'PortDimensions','4');
splitter=put(m,'Commands','simulink/Signal Routing/Demux',[235 350 5 120],'Outputs','4');wire(cmd,'o1',splitter,'i1')
jm={'Revolute','Prismatic','Revolute1','Revolute2'};
mux=put(m,'Measured axes','simulink/Signal Routing/Mux',[1700 350 5 120],'Inputs','4');
for i=1:4
 x=515+340*(i-1);
 b=put(m,p.axes{i},'built-in/Subsystem',[x 90 120 120]);
 orig=[m '/' jm{i}];buildAxis(b,orig,i,d,dyn);
 lh=get_param(orig,'LineHandles');delete_line(lh.LConn(1));delete_line(lh.RConn(1));delete_block(orig)
 wire(bodies{i},'r1',b,'l1');wire(b,'r1',bodies{i+1},'l1')
 wire(splitter,['o' num2str(i)],b,'i1');wire(b,'o1',mux,['i' num2str(i)])
 if ~dyn,snap(b,['11_' p.axes{i}]);elseif i==1,snap(b,'19_torque');end
end
logSignal(mux,'o1','axisData',[1790 395]);
addOutput(m);snap(m,[m '_view'])
set_param(m,'SimulationCommand','update')
save_system(m);
t=(0:.001:.25)';u=(1-cos(pi*min(t/.16,1)))*[.05 .002 -.04 .06];
if dyn,u=repmat([0 p.hold/p.motor(2) 0 0],numel(t),1);end
in=Simulink.SimulationInput(m);in=in.setExternalInput(timeseries(u,t));y=sim(in);
disp(y.axisData.Data(end,:))
end
