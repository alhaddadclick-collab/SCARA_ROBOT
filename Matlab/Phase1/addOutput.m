function addOutput(m)
p=scaraParameters;
s=put(m,'TCP','built-in/Subsystem',[1850 110 100 120]);
B=put(s,'World','built-in/PMIOPort',[20 75 30 30],'Side','Left');
F=put(s,'Wrist flange','built-in/PMIOPort',[20 220 30 30],'Side','Left');
tcp=rframe(s,'Tool center',[170 210],[0 0 .21457],[1 0 0],pi);wire(F,'r1',tcp,'l1')
sen=put(s,'Tool pose','sm_lib/Frames and Transforms/Transform Sensor',[335 70 85 140],'SenseQ','on','SenseXYZ','on');
wire(B,'r1',sen,'l1');wire(tcp,'r1',sen,'r1')
for i=1:2
 name={'Quaternion','XYZ'};units={'1','m'};
 c=put(s,[name{i} ' SI'],'nesl_utility/PS-Simulink Converter',[520 45+i*75 40 30],'Unit',units{i});wire(sen,['r' num2str(i+1)],c,'l1')
 o=put(s,name{i},'built-in/Outport',[650 50+i*75 40 20]);wire(c,'o1',o,'i1')
end
wire([m '/World'],'r1',s,'l1');wire([m '/J3'],'r1',s,'l2');
snap(s,'15_TCP')
logSignal(s,'o1','toolQuat',[2020 120]);logSignal(s,'o2','toolXYZ',[2020 205]);
ls=put(m,'Limit switches','built-in/Subsystem',[1850 465 130 100]);
u=put(ls,'Axis vectors','built-in/Inport',[20 245 40 20]);
sel=put(ls,'Positions','simulink/Signal Routing/Selector',[115 212 70 90],'NumberOfDimensions','1','IndexOptionArray',{'Index vector (dialog)'},'IndexParamArray',{'[1 7 13 19]'},'InputPortWidth','24');wire(u,'o1',sel,'i1')
z=put(ls,'Sample','simulink/Discrete/Zero-Order Hold',[240 230 60 50],'SampleTime','SC_Ts');wire(sel,'o1',z,'i1')
bias=put(ls,'First contact','simulink/Math Operations/Bias',[365 231 95 48],'Bias','-SC_trip');wire(z,'o1',bias,'i1')
gain=put(ls,'Approach and gap','simulink/Math Operations/Gain',[520 224 150 65],'Gain','SC_toward./SC_hyst');wire(bias,'o1',gain,'i1')
rel=put(ls,'Mechanical hysteresis','simulink/Discontinuities/Relay',[765 225 65 60],'OnSwitchValue','0','OffSwitchValue','-1');wire(gain,'o1',rel,'i1')
raw=put(ls,'Raw','built-in/Outport',[1010 130 35 18]);wire(rel,'o1',raw,'i1');
sum5=put(ls,'Last five','simulink/Math Operations/Sum',[865 425 40 150],'Inputs','+++++');wire(rel,'o1',sum5,'i1')
prev=rel;
for i=1:4
 delay=put(ls,['Sample ' num2str(i)],'simulink/Discrete/Unit Delay',[100+150*i 400+i*28 50 36],'SampleTime','SC_Ts');
 wire(prev,'o1',delay,'i1');wire(delay,'o1',sum5,['i' num2str(i+1)]);prev=delay;
end
deb=put(ls,'Confirm both edges','simulink/Discontinuities/Relay',[982 468 60 60],'OnSwitchValue','4.5','OffSwitchValue','.5');wire(sum5,'o1',deb,'i1')
out=put(ls,'Stable','built-in/Outport',[1140 490 40 18]);wire(deb,'o1',out,'i1');
wire([m '/Measured axes'],'o1',ls,'i1');snap(ls,'16_switch')
logSignal(ls,'o1','switchRaw',[2040 451]);logSignal(ls,'o2','switchStable',[2040 545]);
bus=put(m,'State bus','simulink/Signal Routing/Bus Creator',[2300 210 6 360],'Inputs','8');
for i=1:4,h=wire([m '/' p.axes{i}],'o1',bus,['i' num2str(i)]);set_param(h,'Name',p.axes{i});end
names={'quat','xyz','limitRaw','limitStable'};
for i=1:4
 b=s;if i>2,b=ls;end
 h=wire(b,['o' num2str(1+mod(i-1,2))],bus,['i' num2str(4+i)]);set_param(h,'Name',names{i});
end
out=put(m,'State','built-in/Outport',[2410 380 40 20]);wire(bus,'o1',out,'i1');
end
