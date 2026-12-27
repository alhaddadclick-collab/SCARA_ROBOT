function addBelt(sys,i,k,driver,follower)
% Closed timing loop. Both pulley frames point toward +Z. Open wrap A-B.
p=scaraParameters;row=find([1 3 4]==i);stage=2*(row-1)+k;
teeth=p.teeth(row,[2*k-1 2*k]);name=sprintf('GT2 %dT to %dT',teeth);
s=put(sys,name,'built-in/Subsystem',[162+470*(k-1) 705 205 82],'BackgroundColor','lightBlue');
a=put(s,'Driver','built-in/PMIOPort',[25 170 33 30],'Side','Left');
b=put(s,'Follower','built-in/PMIOPort',[950 170 33 30],'Side','Right','Orientation','left');
% Preserve the two distinct tooth planes even if the pulleys are misaligned.
A=beltGeometry;origin=[55 0 89.7 37.07];dz=([A.ZDrive_mm(stage),A.ZDriven_mm(stage)]-origin(i))*.001;
fa=rframe(s,'Drive pitch plane',[145 162],[0 0 dz(1)]);fb=rframe(s,'Driven pitch plane',[795 162],[0 0 dz(2)]);set_param(fb,'Orientation','left')
wire(a,'r1',fa,'l1');wire(b,'l1',fb,'l1')
rad=@(col)sprintf('0.002*SC_teeth(%d,%d)/(2*pi)',row,col);
u=put(s,sprintf('Driver %dT',teeth(1)),'sm_lib/Belts and Cables/Pulley',[275 125 100 120],'PitchRadius',rad(2*k-1));
v=put(s,sprintf('Driven %dT',teeth(2)),'sm_lib/Belts and Cables/Pulley',[610 125 100 120],'PitchRadius',rad(2*k),'Orientation','left');
wire(fa,'r1',u,'l1');wire(fb,'r1',v,'l1');
pr=put(s,'Belt-Cable Properties','sm_lib/Belts and Cables/Belt-Cable Properties',[450 320 90 70],'GraphicDiffuseColor','[0.96 0.46 0.12]');
wire(u,'r1',v,'r2');wire(u,'r2',v,'r1');wire(u,'r2',pr,'l1')
wire(driver,'r1',s,'l1');wire(s,'r1',follower,'r1');
if contains(sys,'Kinematic'),snap(s,['34_belt_' num2str(stage)]);end
end
