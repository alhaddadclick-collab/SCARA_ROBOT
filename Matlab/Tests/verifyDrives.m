function R=verifyDrives
% Verify the saved SCARA model without overwriting changes in the editor.
home=fileparts(fileparts(mfilename('fullpath')));addpath(home);m='SCARA_Robot';out=fullfile(home,'Results');
addpath(fullfile(home,'Tests'),fullfile(home,'Utilities'),fullfile(home,'Data'),fullfile(home,'Robotics'))
opened=bdIsLoaded(m);if opened,assert(strcmp(get_param(m,'Dirty'),'off'),'Save pending edits before testing.');end
load_system(fullfile(home,[m '.slx']));clean=onCleanup(@()restore(m,home,opened)); %#ok<NASGU>
set_param(m,'SimMechanicsOpenEditorOnUpdate','off')
scaraDrive('motion');
s=[m '/Mechanical System'];p=scaraParameters;
sw=find_system(s,'LookUnderMasks','all','Name','Relative position');assert(numel(sw)==4)
for j=1:4
 assert(contains(sw{j},'COTS_SW_Micro_Limit_Switch')&&strcmp(get_param(sw{j},'SenseXYZ'),'on')&&strcmp(get_param(sw{j},'MeasurementFrame'),'Base'))
end
rt=sfroot;charts=rt.find('-isa','Stateflow.EMChart');a=string({charts.Path});assert(nnz(startsWith(a,[m '/']))==1)
assert(isempty(get_param(m,'DataDictionary')) && isempty(get_param(m,'PreLoadFcn')))
w=get_param(m,'ModelWorkspace');parts=getVariable(w,'SCARA_parts');assert(numel(parts)==133);
for f=1:numel(parts),assert(isfile(which(parts(f).file)));end
disp('Sensor paths and conversion confirmed')
R.contact=testContact;R.filter=testSwitches;
open_system([m '/Stepper test'])
drivers=find_system([m '/Stepper Drivers'],'LookUnderMasks','all','Name','TMC2208 equivalent');assert(numel(drivers)==4);
for j=1:4
 b=get_param(drivers{j},'Parent');assert(strcmp(get_param(b,'Commented'),'off'));
 motor=find_system(s,'LookUnderMasks','all','Name',[p.axes{j} ' stepper']);assert(isscalar(motor));
 assert(strcmp(get_param(motor{1},'Commented'),'off'))
 assert(strcmp(strrep(get_param([motor{1} '/Shaft interface'],'ReferenceBlock'),newline,' '),'fl_lib/Mechanical/Multibody Interfaces/Rotational Multibody Interface'))
end
R.stepper=testSteppers;
open_system([m '/Motion mode']);
in=Simulink.SimulationInput(m);in=in.setModelParameter('StopTime','5');
y=sim(in);R.motionPeak=max(abs(y.axisData.Data(:,1:6:24)));
assert(max(abs(R.motionPeak-[.85 .065 1.24 .97]))<.0005)
assert(~any(y.switchStable.Data,'all'))
R.motorData=getVariable(get_param(m,'ModelWorkspace'),'motorData');
writelines(string(jsonencode(R,'PrettyPrint',true)),fullfile(out,'Phase2.json'));
names=["Switch frames inside original part paths";"One MATLAB Function for shaft mapping";"J1 geometric approach and release";"PZ geometric approach and release";"J2 geometric approach and release";"J3 geometric approach and release";"Five-sample contact confirmation";"Four active drive interfaces";"Forward and reverse STEP and DIR";"Phase A and B currents";"Transmission under electrical actuation";"Time step refinement to 50 us";"Standalone model and 133 embedded assets";"Motion restored and no false contacts"];
status=repmat("PASS",size(names));T=table((1:numel(names))',names,status,'VariableNames',{'ID','Check','Status'});disp(T)
writetable(T,fullfile(out,'Phase2Checks.csv'));
summaryFig('Phase 2    /    saved model checks',compose("%02d  %s    %s",T.ID,status,names),'verified')
end
function restore(m,home,opened)
close_system(m,0);
if opened,open_system(fullfile(home,[m '.slx']));end
end
