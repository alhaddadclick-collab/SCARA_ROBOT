function R=verifyMechanics
% Test the saved model in memory. Start with a clean copy to avoid losing edits.
home=fileparts(fileparts(mfilename('fullpath')));addpath(home);out=fullfile(home,'Results');m='SCARA_Robot';
addpath(fullfile(home,'Tests'),fullfile(home,'Utilities'),fullfile(home,'Data'),fullfile(home,'Robotics'))
opened=bdIsLoaded(m);if opened,assert(strcmp(get_param(m,'Dirty'),'off'),'Save or discard edits before testing.');end
load_system(fullfile(home,[m '.slx']));clean=onCleanup(@()finish(m,opened,home)); %#ok<NASGU>
addpath(fullfile(home,'CAD'))
set_param(m,'SimMechanicsOpenEditorOnUpdate','off');open_system([m '/Motion mode']);set_param(m,'SimulationCommand','update')
s=[m '/Mechanical System'];p=scaraParameters;w=get_param(m,'ModelWorkspace');
assert(strcmp(w.DataSource,'Model File'))
assert(norm(str2num(get_param([s '/MechanismConfiguration'],'GravityVector'))-[0 0 -p.g])<1e-10) %#ok<ST2NM>
map=readtable(fullfile(out,'ImportedPaths.csv'),'TextType','string');assert(height(map)==130)
for i=1:height(map)
 b=char(s+"/"+map.ImportedPath(i));
 assert(getSimulinkBlockHandle(b)>0 && contains(get_param(b,'MaskDisplay'),map.Icon(i)+".png") && ~isempty(which(char(map.Icon(i)+".png"))))
end
solids=find_system(s,'LookUnderMasks','all','Name','Solid');N=numel(solids);assert(N==106)
for k=1:N,assert(~isempty(which(get_param(solids{k},'ExtGeomFileName'))),'Missing geometry');end
for name={'Revolute','Prismatic','Revolute1','Revolute2'}
 b=[s '/' name{1}];for field={'SensePosition','SenseVelocity','SenseAcceleration'},assert(strcmp(get_param(b,field{1}),'on'));end
end
for field={'motor','shaftSign','teeth','lead','toward','trip','Ts','hyst','dh','mass'}
 assert(isequal(slResolve(['SC_' field{1}],s),p.(field{1})))
end
b=find_system(s,'LookUnderMasks','all','Type','block');refs=replace(string(get_param(b,'ReferenceBlock')),newline,' ');
assert(nnz(endsWith(refs,'/Pulley'))==10 && nnz(endsWith(refs,'/Belt-Cable Properties'))==5 && ~any(contains(refs,'Gear Constraint')))
A=beltGeometry;for j=1:5
 q=find_system(s,'LookUnderMasks','all','Name',char(A.Stage(j)+" belt"));assert(isscalar(q))
 parent=get_param(q{1},'Parent');
 if j==1,assert(contains(parent,'/B02_'));elseif j==3,assert(contains(parent,'/B23_'));else,assert(strcmp(parent,s));end
 for k=1:2
 names=["Drive","Driven"];b=char(parent+"/"+A.Stage(j)+" "+names(k)+" "+A{j,k+1}+"T");
 assert(abs(slResolve(get_param(b,'PitchRadius'),b)-A{j,k+3}/2000)<1e-10)
 end
end
massAudit;treeTest;
R=struct('release',version('-release'),'importMassKg',sum(p.mass),'solidInstances',N,'paths',height(map));
writetable(A,fullfile(out,'BeltGeometry.csv'));
R.belts=table2struct(A);R.geometry=workspaceTest;R.motion=testMotion;R.switches=testSwitches;
scaraDrive('torque');R.dynamics=testDynamics;scaraDrive('motion');R.ik=testIK;
names=["Relative import and STEP resolution";"4 independent coordinates";"Gravity";"Mass COM and inertia";"J1 isolated";"PZ isolated";"J2 isolated";"J3 isolated";"J1 20:1";"J2 16:1";"J3 4.5:1";"Screw 4 mm per turn";"Local signs and countershafts";"FK analytic tree and sensor";"IK replay";"TCP orientation";"Unreachable and tilted targets";"Singular posture";"IK branches and continuity";"Switch bounce and release";"Proxy obstacle detection";"Load and solver convergence";"130 original assembly paths and icons";"5 GT2 belts and 10 pulley radii";"Original joints and q, v, a outputs";"Direct mode 6 from CAD zero"];
status=repmat("PASS",size(names));T=table((1:numel(names))',names,status,'VariableNames',{'ID','Check','Status'});disp(T)
writetable(T,fullfile(out,'Checks.csv'));writelines(string(jsonencode(R,'PrettyPrint',true)),fullfile(out,'Results.json'));
summaryFig('Regression   /   01 - 11',compose("%02d   %s   %s",(1:11)',status(1:11),names(1:11)),'30_testsA')
summaryFig('Regression   /   12 - 26',compose("%02d   %s   %s",(12:26)',status(12:26),names(12:26)),'31_testsB')
end
function finish(m,opened,home)
close_system(m,0)
if opened,open_system(fullfile(home,[m '.slx']));end
end
