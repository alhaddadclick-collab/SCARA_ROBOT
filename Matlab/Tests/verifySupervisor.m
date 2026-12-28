function T=verifySupervisor
% Run the saved J1 channel in memory with deterministic fault injection.
global CAP
root=fileparts(fileparts(mfilename('fullpath')));addpath(fullfile(root,'Utilities'));
robot='SCARA_Robot';opened=bdIsLoaded(robot);
load_system(fullfile(root,[robot '.slx']));load_system('simulink');
m='CheckStepChannel';new_system(m);guard=onCleanup(@()finish(m,robot,opened)); %#ok<NASGU>
source=get_param(robot,'ModelWorkspace');ws=get_param(m,'ModelWorkspace');
for name={'Tick','MaxRate','MaxAccel','HomeDirection','HomeRange','HomeAngle','SeekRate','ClearRate','HomeGap','HomeTimeout','motorData'}
    assignin(ws,name{1},getVariable(source,name{1}));
end
assignin(ws,'HomeTimeout',.10);assignin(ws,'HomeGap',[6 6 6 6])
set_param(m,'Solver','FixedStepDiscrete','FixedStep','Tick','StopTime','.32','ReturnWorkspaceOutputs','on')
a=put(m,'Channel',[robot '/Stepper Controller/J1 channel'],[390 86 209 270]);
vars={'Shaft','Contact','Mode'};
for j=1:3
    u=put(m,vars{j},'built-in/Inport',[62 35+86*j 46 21],'SampleTime','Tick');
    wire(u,'o1',a,['i' num2str(j)])
end
vars={'pins','sent','phase','offset','fault'};
for j=1:5,logSignal(a,['o' num2str(j)],vars{j},[815 50+55*j]);end
snap(m,'injected')
if ~isempty(CAP)
    sfprint([robot '/Stepper Controller/J1 channel/Supervisor'],'png',fullfile(CAP,'supervisor.png'),1)
end
t=(0:3200)'*.0001;
cases=["Contact in motion";"Rate";"Acceleration";"Stop and re-enable";"No contact";"Stuck closed";"No second edge";"Stuck after relatch";"Contact after park";"Two valid contacts"];
codes=[1;2;3;10;5;6;7;8;9;0];
for k=1:numel(cases)
    ref=t*0;hit=t*0;mode=1+(k>4)+t*0;
    switch k
        case 1,hit(t>=.025 & t<.03)=1;
        case 2,ref(t>=.025)=.01;
        case 3,ref(t>=.025)=.0001;
        case 4,mode(t>=.025 & t<.030)=0;
        case 6,hit(:)=1;
        case 7,hit(t>=.03 & t<.05)=1;
        case 8,hit((t>=.03 & t<.05)|t>=.10)=1;
        case {9,10}
            hit((t>=.03 & t<.05)|(t>=.10 & t<.12))=1;
            if k==9,hit(t>=.21)=1;end
    end
    in=Simulink.SimulationInput(m);in=in.setExternalInput([t ref hit mode]);y=sim(in);
    result(k,1)=y.fault.Data(end);state(k,1)=y.phase.Data(end);
    i=find(y.fault.Data>0,1);
    if ~isempty(i),assert(~any(y.pins.Data(i:end,1)),'A step escaped the stop latch');end
end
T=table(cases,codes,result,state);disp(T)
summaryFig('J1   /   injected inputs',["Signal or fault              Expected     Seen     End state";compose("%-30s   %2d       %2d        %2d",cases,codes,result,state)],'injectionResults')
assert(isequal(codes,result)&&all(state(1:9)==9)&&state(end)==6)
writetable(T,fullfile(root,'Results','Supervisor.csv'))
end
function finish(m,robot,opened)
close_system(m,0)
if ~opened,close_system(robot,0);end
end
