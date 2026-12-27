function buildAxis(sys,original,i,d,dyn)
p=scaraParameters;
% The imported B/F axes of the revolutes point down. Recreate the drive
% in a parallel +Z frame on the same parent as the output bearing.
B=put(sys,'B','built-in/PMIOPort',[25 135 30 30],'Side','Left');
F=put(sys,'F','built-in/PMIOPort',[1040 135 30 30],'Side','Right','Orientation','left');
j=put(sys,'Output joint',original,[380 105 85 110]);
wire(B,'r1',j,'l1');wire(j,'r1',F,'l1');
set_param(j,'SensePosition','on','SenseVelocity','on','SenseAcceleration','on');
if ~dyn
 set_param(j,'PositionTargetSpecify','off','MotionActuationMode','InputMotion','TorqueActuationMode','ComputedTorque','SenseTorqueForce','on')
else
 set_param(j,'PositionTargetPriority','High','VelocityTargetSpecify','on')
end
cmd=put(sys,'Command','built-in/Inport',[30 32 35 18]);
signGain=p.sense(i);unit={'rad','m','rad','rad'};inUnit=unit{i};
if dyn,signGain=p.shaftSign(i);inUnit='N*m';end
g=put(sys,'Direction','simulink/Math Operations/Gain',[125 20 60 40],'Gain',num2str(signGain));wire(cmd,'o1',g,'i1');
c=put(sys,'SI command','nesl_utility/Simulink-PS Converter',[260 25 40 30],'Unit',inUnit);wire(g,'o1',c,'i1');
if ~dyn,set_param(c,'FilteringAndDerivatives','filter','SimscapeFilterOrder','2','InputFilterTimeConstant','0.004');wire(c,'r1',j,'l2');end
u=unit{i};eff='N*m';if i==2,eff='N';end
units={u,[u '/s'],[u '/s^2'],eff};names={'Position','Speed','Acceleration','Demand'};
mux=put(sys,'Axis vector','simulink/Signal Routing/Mux',[930 212 5 290],'Inputs','6');
out=put(sys,'Measurements','built-in/Outport',[1020 347 35 20]);wire(mux,'o1',out,'i1');
for k=1:4
 if dyn && k==4,break,end
 sense(j,['r' num2str(k+1)],names{k},units{k},p.sense(i),mux,k,550,37+53*k)
end
if ~dyn && i==1
 snap(sys,'09_sensors')
 rows=["R2024a  /  "+string(get_param(j,'ReferenceBlock')); "MotionActuationMode = "+string(get_param(j,'MotionActuationMode'))];
 for field={'SensePosition','SenseVelocity','SenseAcceleration','SenseTorqueForce'},rows(end+1)=string(field{1})+" = "+string(get_param(j,field{1}));end
 summaryFig('J1   /   Output joint   /   Sensing',rows,'10_settings')
end
ids={[9 12],68,[34 33],94};idx=ids{i};t0=d.RigidTransform(2*i-1).translation;
a=pi*(i~=2);xyz=zeros(numel(idx)+1,3);shaft=cell(1,3);
for k=1:numel(idx)
 t=d.RigidTransform(idx(k));xyz(k,:)=(t.translation-t0)/1000;
 y=350+200*(k-1);
 base=rframe(sys,['Axis ' num2str(k)],[100 y],xyz(k,:).*[1 -1 0],[1 0 0],a);wire(B,'r1',base,'l1')
 name='Motor shaft';if k==2,name='Compound pulley';end
 h=put(sys,name,'sm_lib/Joints/Revolute Joint',[245 y-15 72 72],'SensePosition','on','PositionTargetSpecify','on','PositionTargetPriority','Low');
 shaft{k}=h;wire(base,'r1',h,'l1')
 if k==1
  if dyn
   set_param(h,'TorqueActuationMode','InputTorque');wire(c,'r1',h,'l2')
   tau=put(sys,'Ideal effort','simulink/Math Operations/Gain',[735 248 85 34],'Gain',sprintf('SC_motor(%d)',i));wire(cmd,'o1',tau,'i1');wire(tau,'o1',mux,'i4');
  end
  sense(h,'r2','Local motor','rad',p.shaftSign(i),mux,5,555,y+25)
 else
  sense(h,'r2','Intermediate','rad',1,mux,6,555,y+25)
 end
 align=rframe(sys,['CAD frame ' num2str(k)],[365 y-65],[0 0 xyz(k,3)],t.axis,t.angle);wire(h,'r1',align,'l1')
 part=split(extractBetween(t.ID,'[',']'),':');src=bdroot(sys);
 for ii=1:numel(part),src=[src '/' strrep(char(part(ii)),'-','_') '_RIGID'];end
 s=put(sys,['Rotor ' num2str(k)],[src '/Solid'],[480 y-72 55 55]);
 wire(align,'r1',s,'r1');delete_block([src '/Solid']);
end
if numel(idx)==1,z=put(sys,'No idler','simulink/Sources/Constant',[755 538 45 25],'Value','0');wire(z,'o1',mux,'i6');end
driven=rframe(sys,'Driven axis',[850 25],xyz(end,:)+[.033*(i==2) 0 0],[1 0 0],a);wire(j,'r1',driven,'l1')
shaft{numel(idx)+1}=driven;
if i==2
 ls=put(sys,'Nut on screw','sm_lib/Joints/Lead Screw Joint',[712 665 78 65],'Lead','SC_lead*1000','LeadUnits','mm/rev','Direction','RightHand');
 wire(shaft{1},'r1',ls,'l1');wire(ls,'r1',driven,'r1')
else
 for k=1:numel(idx)
  addBelt(sys,i,k,shaft{k},shaft{k+1});
 end
end
end
function sense(h,port,label,unit,gain,mux,idx,x,y)
s=get_param(h,'Parent');
c=put(s,[label ' SI'],'nesl_utility/PS-Simulink Converter',[x y 38 28],'Unit',unit,'ShowName','off');wire(h,port,c,'l1')
g=put(s,label,'simulink/Math Operations/Gain',[x+140 y-3 57 34],'Gain',num2str(gain));wire(c,'o1',g,'i1');wire(g,'o1',mux,['i' num2str(idx)]);
end
