function y=runPlant(m,t,u,step)
if nargin<4,step=.002;end
m='SCARA_Robot';load_system(m);in=Simulink.SimulationInput(m);
in=in.setVariable('TestData',[t u],'Workspace',m);
in=in.setBlockParameter([m '/Test selection'],'Value','7');in=in.setModelParameter('StopTime',num2str(t(end),15),'MaxStep',num2str(step));
a=sim(in);y.t=a.axisData.Time;data=squeeze(a.axisData.Data);
y.q=data(:,1:6:24);y.v=data(:,2:6:24);y.a=data(:,3:6:24);y.effort=data(:,4:6:24);y.shaft=data(:,5:6:24);y.counter=data(:,[6 18]);
y.xyz=rows(a.toolXYZ);y.quat=rows(a.toolQuat);
% Active yaw from [w x y z]. Invariant under the equivalent pair q and -q.
q=y.quat;y.yaw=unwrap(atan2(2*(q(:,1).*q(:,4)+q(:,2).*q(:,3)),1-2*(q(:,3).^2+q(:,4).^2)));
y.switchTime=a.switchStable.Time;y.switches=rows(a.switchStable);y.raw=rows(a.switchRaw);
assert(all(isfinite([data y.xyz y.quat]),'all'))
end
function x=rows(s)
x=squeeze(s.Data);if size(x,1)~=numel(s.Time),x=x';end
end
