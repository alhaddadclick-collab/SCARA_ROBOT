function scaraDrive(kind)
% Change actuation while stopped. Existing geometry and port wiring are reused.
m='SCARA_Robot';load_system(m);
assert(strcmp(get_param(m,'SimulationStatus'),'stopped'),'Stop playback before switching drive type.')
isT=strcmpi(kind,'torque');assert(isT||strcmpi(kind,'motion'),'Use torque or motion.')
p=scaraParameters;w=get_param(m,'ModelWorkspace');
for i=1:4
 axis=p.axes{i};
 joint=find_system([m '/Mechanical System'],'LookUnderMasks','all','Name',[axis ' motor shaft']);assert(isscalar(joint))
 converter=[get_param(joint{1},'Parent') '/' axis ' drive'];
 if isT
  set_param(joint{1},'MotionActuationMode','ComputedMotion','TorqueActuationMode','InputTorque','PositionTargetSpecify','on','PositionTargetPriority','High','VelocityTargetSpecify','on');
  set_param(converter,'Unit','N*m','FilteringAndDerivatives','provide');
 else
  set_param(joint{1},'MotionActuationMode','InputMotion','TorqueActuationMode','ComputedTorque','PositionTargetSpecify','off','VelocityTargetSpecify','off');
  set_param(converter,'Unit','rad','FilteringAndDerivatives','filter','SimscapeFilterOrder','2','InputFilterTimeConstant','.004');
 end
end
if isT
 set_param([m '/Test selection'],'AttributesFormatString','TORQUE  /  keep mode 7','BackgroundColor','[1 .73 .68]')
 set_param(m,'InitFcn','assert(strcmp(get_param(''SCARA_Robot/Test selection'',''Value''),''7''),''Torque input requires mode 7. Use scaraDrive(''''motion'''') to restore motion playback.'')')
 set_param([m '/Local shaft convention'],'Gain','SC_shaftSign');
 set_param([m '/Test selection'],'Value','7');
 hold=[0 p.hold/p.motor(2) 0 0];assignin(w,'TestData',[0 hold;5 hold]);
else
 set_param(m,'InitFcn','')
 set_param([m '/Test selection'],'AttributesFormatString','','BackgroundColor','[1 .88 .61]')
 set_param([m '/Local shaft convention'],'Gain','SC_motor.*SC_shaftSign');
 set_param([m '/Test selection'],'Value','5');
 assignin(w,'TestData',[0 zeros(1,4);5 zeros(1,4)]);
end
end
