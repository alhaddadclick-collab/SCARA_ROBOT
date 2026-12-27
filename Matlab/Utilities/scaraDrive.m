function scaraDrive(kind)
% SCARADRIVE('motion' | 'torque' | 'stepper') changes only the open model.
% Save the project in motion mode. The electrical mode uses the STEP/DIR
% schedules pulsesJ1, pulsesPZ, pulsesJ2, pulsesJ3 from the model workspace.
m='SCARA_Robot';load_system(m);
assert(strcmp(get_param(m,'SimulationStatus'),'stopped'),'Stop the simulation first.')
step=strcmpi(kind,'stepper');torque=strcmpi(kind,'torque');
assert(step||torque||strcmpi(kind,'motion'),'Use stepper, torque or motion.')
p=scaraParameters;w=get_param(m,'ModelWorkspace');assignin(w,'torqueInput',torque);
for i=1:4
 ax=p.axes{i};list=find_system([m '/Mechanical System'],'LookUnderMasks','all','Name',[ax ' motor shaft']);assert(isscalar(list))
 j=list{1};s=get_param(j,'Parent');cv=[s '/' ax ' drive'];e=[s '/' ax ' stepper'];
 ef=[s '/' ax '_effort SI'];
 active=strcmp(get_param(e,'Commented'),'off');
 if active && ~step
  h=get_param(e,'PortHandles');for port=[h.LConn,h.RConn],delete_line(get_param(port,'Line'));end
  h=get_param(ef,'PortHandles');delete_line(get_param(h.LConn(1),'Line'));
  set_param(e,'Commented','on');set_param(j,'SenseVelocity','off');wire(j,'r3',ef,'l1');
  set_param(cv,'Commented','off');wire(cv,'r1',j,'l2');
 end
 if torque||step
  set_param(j,'MotionActuationMode','ComputedMotion','TorqueActuationMode','InputTorque','PositionTargetSpecify','on','PositionTargetPriority','High','VelocityTargetSpecify','on');
  set_param(cv,'Unit','N*m','FilteringAndDerivatives','provide');
 else
  set_param(j,'MotionActuationMode','InputMotion','TorqueActuationMode','ComputedTorque','PositionTargetSpecify','off','VelocityTargetSpecify','off');
  set_param(cv,'Unit','rad','FilteringAndDerivatives','filter','SimscapeFilterOrder','2','InputFilterTimeConstant','.004');
 end
 if step && ~active
  h=get_param(cv,'PortHandles');delete_line(get_param(h.RConn(1),'Line'));
  h=get_param(ef,'PortHandles');delete_line(get_param(h.LConn(1),'Line'));
  set_param(cv,'Commented','on');set_param(e,'Commented','off');set_param(j,'SenseVelocity','on');
  wire(j,'r4',ef,'l1');wire(e,'r1',j,'l2');wire(j,'r3',e,'l1');
 end
end
sol=find_system([m '/Mechanical System'],'LookUnderMasks','all','SearchDepth',1,'ReferenceBlock',sprintf('nesl_utility/Solver\nConfiguration'));
assert(numel(sol)==1)
if step
 set_param(sol{1},'FilteringTimeConstant','1e-6')
 set_param(m,'InitFcn','','Solver','ode15s','StopTime','0.32','MaxStep','0.0001','RelTol','1e-4','AbsTol','1e-7')
 set_param([m '/Test selection'],'Value','0','AttributesFormatString','STEP / DIR  |  test inputs bypassed','BackgroundColor','[.8 .94 .8]')
else
 set_param(sol{1},'FilteringTimeConstant','.001')
 set_param(m,'Solver','ode15s','StopTime','5','MaxStep','.005','RelTol','1e-6','AbsTol','1e-8')
 if torque
  set_param([m '/Test selection'],'Value','7','AttributesFormatString','TORQUE  /  keep mode 7','BackgroundColor','[1 .73 .68]')
  set_param(m,'InitFcn','assert(strcmp(get_param(''SCARA_Robot/Test selection'',''Value''),''7''),''Torque input requires mode 7.'')')
  hold=[0 p.hold/p.motor(2) 0 0];assignin(w,'TestData',[0 hold;5 hold]);
 else
  set_param(m,'InitFcn','')
  set_param([m '/Test selection'],'Value','5','AttributesFormatString','','BackgroundColor','[1 .88 .61]')
  assignin(w,'TestData',[0 zeros(1,4);5 zeros(1,4)]);
 end
end
end
