function R=verifyMotorRun(y)
% Audit the standard four-axis move from pins and mechanical measurements.
% Optional input is the SimulationOutput of an unmodified Motor run.
global CAP
folder=fileparts(fileparts(mfilename('fullpath')));
if nargin==0
    m='SCARA_Robot'; opened=bdIsLoaded(m);
    if opened
        assert(strcmp(get_param(m,'Dirty'),'off'),'Save changes first.')
    end
    load_system(fullfile(folder,[m '.slx']))
    if ~opened,guard=onCleanup(@()close_system(m,0));end %#ok<NASGU>
    y=sim(m);
end
axesNames=["J1";"PZ";"J2";"J3"];
dt=1e-4; pitch=1.8/8;
target=[.085 .0015 -.110 .32];
gain=[20 -2*pi/.004 16 4.5];
expected=round(rad2deg(target.*gain)/pitch);
pins=dataRows(y.pinCommand); sample=y.pinCommand.Time;
count=dataRows(y.sentSteps);
step=pins(:,1:2:8)>1.65;reverse=pins(:,2:2:8)>1.65;
edge=diff([zeros(1,4);double(step)])>0;
fromPins=cumsum(edge.*(1-2*reverse));
assert(max(abs(diff(sample)-dt))<1e-10 && all(ismember(pins(:),[0 3.3])))
assert(~any(step(1:end-1,:)&step(2:end,:),'all'),'Missing low interval')
assert(~any(edge(2:end,:)&diff(reverse),'all'),'Unstable direction at edge')
for j=1:4
    start=find(edge(:,j),1);
    assert(~isempty(start)&&all(reverse(start:end,j)==(expected(j)<0)),'Direction changed during a one-way move')
end
assert(isequal(fromPins,count) && isequal(count(end,:),expected))
assert(all(y.driveFault.Data==0,'all') && all(y.driveState.Data(end,:)==1))
assert(~any(y.switchStable.Data,'all'))
v=dataRows(y.axisData); t=y.axisData.Time;
q=v(:,1:6:24);shaft=rad2deg(v(:,5:6:24).*[-1 -1 -1 1]);
issued=interp1(sample,count*pitch,t,'previous','extrap');
err=issued-shaft;
assert(max(abs(shaft-rad2deg(q.*gain)),[],'all')<.01)
last=t>=t(end)-.025;
peak=max(abs(err(last,:)),[],1);
R=table(axesNames,expected',count(end,:)',(count(end,:)*pitch)',shaft(end,:)',peak',q(end,:)','VariableNames',{'Axis','Target','Sent','SentDeg','RotorDeg','PeakErrorLast25msDeg','JointSI'});
for j=1:4
    A=y.get(char(axesNames(j)+"_iA"));B=y.get(char(axesNames(j)+"_iB"));
    R.PeakA(j)=max(abs(A.Data(:)));R.PeakB(j)=max(abs(B.Data(:)));
end
disp(R)
if any(strcmp(y.who,'shaftError'))
    r=dataRows(y.shaftError);
    assert(size(r,2)==4,'Check the dimension of the monitor')
    assert(max(abs(rad2deg(r(end,:))-err(end,:)))<1e-5)
end
if ~isempty(CAP)
    ref=dataRows(y.reference);tr=y.reference.Time;
    for k=1:4
        f=figure('Color','w','Position',[32 38 1160 660],'ToolBar','none','MenuBar','none');
        tiledlayout(2,2,'Padding','compact');
        for j=1:4
            nexttile
            switch k
                case 1
                    plot(tr,rad2deg(ref(:,j)*gain(j)),'k--','LineWidth',2);hold on
                    stairs(sample,count(:,j)*pitch,'Color',[.9 .3 .04]);
                    plot(t,shaft(:,j),'Color',[0 .42 .7],'LineWidth',1.1)
                    legend('Target','Issued','Rotor','Location','best');ylabel('shaft / deg')
                case 2
                    plot(t,err(:,j));hold on;yline(1.8,'--r');yline(-1.8,'--r');grid on
                    xline(t(end)-.025,':k');ylabel('issued - rotor / deg')
                case 3
                    stairs(sample,pins(:,2*j-1),'LineWidth',1.2);hold on
                    stairs(sample,pins(:,2*j),'--','LineWidth',1.5);ylim([-.3 3.8]);xlim([.32 .325]);
                    ylabel('V');legend('STEP','DIR','Location','southoutside','Orientation','horizontal')
                case 4
                    A=y.get(char(axesNames(j)+"_iA"));B=y.get(char(axesNames(j)+"_iB"));
                    plot(A.Time,A.Data,B.Time,B.Data);legend('A','B');ylabel('current / A');xlim([.3 .345])
            end
            title(axesNames(j));xlabel('s');grid on
        end
        keys={'comparison','errors','timing','currents'};
        set(findall(f,'Type','axes'),'Toolbar',[]);drawnow
        imwrite(getframe(f).cdata,fullfile(CAP,[keys{k} '.png']));close(f)
    end
end
assert(all(peak<1.8),'Residual exceeds one full step')
assert(all(R.PeakA>.2 & R.PeakB>.2 & R.PeakA<1.35 & R.PeakB<1.35))
writetable(R,fullfile(folder,'Results','MotorRun.csv'))
end

function z=dataRows(signal)
z=squeeze(signal.Data);
if size(z,1)~=numel(signal.Time),z=z.';end
assert(size(z,1)==numel(signal.Time) && all(isfinite(z),'all'))
end
