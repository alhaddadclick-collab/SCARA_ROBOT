function r=testIK
m='SCARA_Robot';load_system(m)
t=(0:.01:.3)';Q=[.3 .02 -.9 .4]+(t/.3)*[.2 .02 .18 -.15];
T=zeros(4,4,numel(t));for k=1:numel(t),[~,~,T(:,:,k)]=fkSCARA(Q(k,:));end
in=Simulink.SimulationInput(m);in=in.setVariable('ToolTargets',timeseries(T,t),'Workspace',m);in=in.setModelParameter('StopTime','.72');in=in.setBlockParameter([m '/Test selection'],'Value','6');y=sim(in);disp(y.ikInfo)
q=squeeze(y.ikQ.Data);if size(q,1)==4,q=q';end
q=q(1:numel(t),:);disp(q(end,:));assert(max(abs(q-Q),[],'all')<5e-5)
r.joint=max(abs(q-Q),[],'all');r.continuity=max(abs(diff(q)),[],'all');r.residual=max(y.ikInfo.PoseErrorNorm.Data,[],'all');r.iterations=max(y.ikInfo.Iterations.Data,[],'all');
assert(r.continuity<.02 && r.residual<1e-6)
% End-to-end playback of the solved poses, with a settling segment.
z=runPlant(m,[0;t+.35;.77],[zeros(1,4);q;q(end,:)]);
direct=y.axisData.Data(end,1:6:24);disp(direct)
r.direct=max(abs(direct-Q(end,:)));
r.endPosition=norm(z.xyz(end,:)-T(1:3,4,end)');r.endHeading=abs(z.yaw(end)-sum(Q(end,[1 3 4])));
disp(r);assert(r.direct<1e-5);assert(r.endPosition<1e-5 && r.endHeading<deg2rad(.01))
% Reject a best-effort result outside reach, even when a q is returned.
bad=T(:,:,1);bad(1,4)=.62;
in=Simulink.SimulationInput(m);in=in.setVariable('ToolTargets',timeseries(cat(3,bad,bad),[0;.01]),'Workspace',m);in=in.setModelParameter('StopTime','.01');yBad=sim(in);
r.unreachable=min(yBad.ikInfo.PoseErrorNorm.Data,[],'all');assert(r.unreachable>.1)
summaryFig('IK   /   closed chain replay',["Peak residual: "+r.residual;"Max iterations: "+r.iterations;"Kinematic replay position residual [m]: "+r.endPosition;"Direct mode 6 joint error: "+r.direct;"Yaw residual [rad]: "+r.endHeading;"Unreachable target residual: "+r.unreachable;"Best-effort output rejected by test harness"],'29_IK_replay')
summaryFig('Inverse Kinematics   /   official block',["Input: 4 x 4 transform, weights, previous q";"Tracking samples: "+numel(t);"Max joint residual: "+max(abs(q-Q),[],'all');"Max increment: "+max(abs(diff(q)),[],'all');"Final q: "+mat2str(q(end,:),6)],'21_IKtest')
end
