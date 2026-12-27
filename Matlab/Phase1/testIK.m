function r=testIK
m='SCARA_IK';load_system(m)
t=(0:.01:.3)';Q=[.3 .02 -.9 .4]+(t/.3)*[.2 .02 .18 -.15];
T=zeros(4,4,numel(t));for k=1:numel(t),[~,~,T(:,:,k)]=fkSCARA(Q(k,:));end
in=Simulink.SimulationInput(m);in=in.setExternalInput(timeseries(T,t));y=sim(in);disp(y.ikInfo)
q=squeeze(y.ikQ.Data);if size(q,1)==4,q=q';end
disp(q(end,:));assert(max(abs(q-Q),[],'all')<5e-5)
r.joint=max(abs(q-Q),[],'all');r.continuity=max(abs(diff(q)),[],'all');r.residual=max(y.ikInfo.PoseErrorNorm.Data,[],'all');r.iterations=max(y.ikInfo.Iterations.Data,[],'all');
assert(r.continuity<.02 && r.residual<1e-6)
% End-to-end playback of the solved poses, with a settling segment.
z=runPlant('SCARA_Kinematic',[t;.42],[q;q(end,:)]);
r.endPosition=norm(z.xyz(end,:)-T(1:3,4,end)');r.endHeading=abs(z.yaw(end)-sum(Q(end,[1 3 4])));
disp(r);assert(r.endPosition<1e-5 && r.endHeading<deg2rad(.01))
% Reject a best-effort result outside reach, even when a q is returned.
bad=T(:,:,1);bad(1,4)=.62;
in=Simulink.SimulationInput(m);in=in.setExternalInput(timeseries(cat(3,bad,bad),[0;.01]));in=in.setModelParameter('StopTime','.01');yBad=sim(in);
r.unreachable=min(yBad.ikInfo.PoseErrorNorm.Data,[],'all');assert(r.unreachable>.1)
summaryFig('IK   /   model-to-model check',["Peak residual: "+r.residual;"Max iterations: "+r.iterations;"Kinematic replay position residual [m]: "+r.endPosition;"Yaw residual [rad]: "+r.endHeading;"Unreachable target residual: "+r.unreachable;"Best-effort output rejected by test harness"],'29_IK_replay')
summaryFig('Inverse Kinematics   /   official block',["Input: 4 x 4 transform, weights, previous q";"Tracking samples: "+numel(t);"Max joint residual: "+max(abs(q-Q),[],'all');"Max increment: "+max(abs(diff(q)),[],'all');"Final q: "+mat2str(q(end,:),6)],'21_IKtest')
end
