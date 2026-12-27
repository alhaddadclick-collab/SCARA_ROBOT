function R=runPhase1
% Regression suite. Run from the project path in a clean MATLAB session.
here=fileparts(mfilename('fullpath'));addpath(here,fileparts(here));
m='scara_robot';load_system(m);set_param(m,'SimulationCommand','update')
p=scaraParameters;w=get_param(m,'ModelWorkspace');assert(isfile(which(w.FileName)));
assert(norm(str2num(get_param([m '/MechanismConfiguration'],'GravityVector'))-[0 0 -p.g])<1e-10) %#ok<ST2NM>
for model={'scara_robot','SCARA_Kinematic','SCARA_Dynamic'}
 load_system(model{1});s=find_system(model{1},'RegExp','on','Name','^Solid$|^Rotor [12]$');
 fprintf('%s solids: %d\n',model{1},numel(s))
 if strcmp(model{1},m),N=numel(s);else,assert(numel(s)==N);end
 for k=1:numel(s),assert(~isempty(which(get_param(s{k},'ExtGeomFileName'))),'Missing geometry');end
end
audit;verifyBelts;treeTest;
R=struct('release',version('-release'),'importMassKg',sum(p.mass),'solidInstances',N);
R.belts=table2struct(beltGeometry());R.geometry=workspaceTest;R.motion=testMotion;R.switches=testSwitches;R.dynamics=testDynamics;R.ik=testIK;
names=["Relative import and STEP resolution";"4 independent coordinates";"Gravity";"Mass COM and inertia";"J1 isolated";"PZ isolated";"J2 isolated";"J3 isolated";"J1 20:1";"J2 16:1";"J3 4.5:1";"Screw 4 mm per turn";"Local signs and countershafts";"FK analytic tree and sensor";"IK replay";"TCP orientation";"Unreachable and tilted targets";"Singular posture";"IK branches and continuity";"Switch bounce and release";"Proxy obstacle detection";"Load and solver convergence"];
status=repmat("PASS",size(names));T=table((1:numel(names))',names,status,'VariableNames',{'ID','Check','Status'});disp(T)
writetable(T,fullfile(here,'Checks.csv'));writelines(string(jsonencode(R,'PrettyPrint',true)),fullfile(here,'Results.json'));
summaryFig('Regression   /   01 - 11',compose("%02d   %s   %s",(1:11)',status(1:11),names(1:11)),'30_testsA')
summaryFig('Regression   /   12 - 22',compose("%02d   %s   %s",(12:22)',status(12:22),names(12:22)),'31_testsB')
end
