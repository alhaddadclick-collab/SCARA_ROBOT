function R=verifyLoad
% Artificial brake on the lift. No saved parameter or hardware is changed.
global CAP
root=fileparts(fileparts(mfilename('fullpath')));m='SCARA_Robot';
assert(~bdIsLoaded(m),'Close the saved model before this optional test.')
load_system(fullfile(root,[m '.slx']));guard=onCleanup(@()close_system(m,0)); %#ok<NASGU>
j=find_system([m '/Mechanical System'],'LookUnderMasks','all','Name','PZ motor shaft');
assert(strcmp(get_param(j{1},'DampingCoefficientUnits'),'N*m/(deg/s)'))
in=Simulink.SimulationInput(m);
in=in.setBlockParameter(j{1},'DampingCoefficient','0.010');
in=in.setModelParameter('StopTime','.22','SimMechanicsOpenEditorOnUpdate','off');
y=sim(in);t=y.axisData.Time;
shaft=-rad2deg(y.axisData.Data(:,11));
sent=interp1(y.sentSteps.Time,.225*y.sentSteps.Data(:,2),t,'previous','extrap');
errorDeg=sent-shaft;
R=table(t(end),sent(end),shaft(end),min(abs(errorDeg(t>=t(end)-.02))),y.driveFault.Data(end,2),'VariableNames',{'End_s','Issued_deg','Rotor_deg','MinErrorLast20ms_deg','ControllerCode'});
disp(R)
if ~isempty(CAP)
    f=figure('Color','w','Position',[45 45 1100 530]);tiledlayout(1,2);
    nexttile;stairs(t,sent);hold on;plot(t,shaft);legend('Issued','Rotor');grid on;
    xlabel('s');ylabel('shaft / deg');title('PZ   /   simulated viscous brake')
    nexttile;plot(t,errorDeg);hold on;yline(-1.8,'--r');grid on;
    xlabel('s');ylabel('issued - rotor / deg');title('Open-loop position error')
    set(findall(f,'Type','axes'),'Toolbar',[]);drawnow
    imwrite(getframe(f).cdata,fullfile(CAP,'load.png'));close(f)
end
assert(R.MinErrorLast20ms_deg>1.8 && R.ControllerCode==0)
writetable(R,fullfile(root,'Results','LoadTest.csv'))
end
