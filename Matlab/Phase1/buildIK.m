function buildIK
m='SCARA_IK';load_system('simulink');load_system('robotmaniplib');new_system(m,'Model');
w=get_param(m,'ModelWorkspace');w.DataSource='MATLAB Code';w.MATLABCode='armTree=scaraTree;';reload(w)
set_param(m,'Solver','FixedStepDiscrete','FixedStep','0.01','StopTime','0.3','ReturnWorkspaceOutputs','on')
b=put(m,'Inverse Kinematics','robotmaniplib/Inverse Kinematics',[370 100 200 185],'RigidBodyTree','armTree','EndEffector','TCP','ShowInfo','on','SolutionTolerance','1e-9','MaxIterations','300');
target=put(m,'Target_T','built-in/Inport',[45 120 54 23],'PortDimensions','[4 4]','SampleTime','.01');wire(target,'o1',b,'i1')
weights=put(m,'Yaw and XYZ','simulink/Sources/Constant',[90 173 146 40],'Value','[0 0 1 1 1 1]');wire(weights,'o1',b,'i2')
delay=put(m,'Previous solution','simulink/Discrete/Unit Delay',[225 330 65 50],'Orientation','left','InitialCondition','[.3;.02;-.9;.4]','SampleTime','.01');
wire(b,'o1',delay,'i1');wire(delay,'o1',b,'i3');
logSignal(b,'o1','ikQ',[695 100]);logSignal(b,'o2','ikInfo',[695 245]);
out=put(m,'q_ref','built-in/Outport',[825 153 38 20]);wire(b,'o1',out,'i1')
snap(m,'20_IK');set_param(m,'SimulationCommand','update');save_system(m);
testIK
end
