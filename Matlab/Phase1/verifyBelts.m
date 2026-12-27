function verifyBelts
p=scaraParameters;A=beltGeometry;origin=[55 0 89.7 37.07];rows=strings(0,1);
d=Simulink.data.dictionary.open('SCARA_Data.sldd');section=getSection(d,'Design Data');
assert(isequal(p.teeth,getValue(getEntry(section,'SC_teeth'))));close(d)
for model={'SCARA_Kinematic','SCARA_Dynamic'}
 m=model{1};load_system(m);blocks=find_system(m,'Type','block');lib=string(get_param(blocks,'ReferenceBlock'));lib=replace(lib,newline,' ');
 n=sum(endsWith(lib,'/Pulley'));c=sum(endsWith(lib,'/Belt-Cable Properties'));g=sum(contains(lib,'Common Gear Constraint'));
 disp([n c g]);assert(n==10 && c==5 && g==0,'Reload current belt model from disk.')
 for i=[1 3 4]
  row=find([1 3 4]==i);
  for k=1:1+(i~=4)
   stage=2*row-2+k;sys=[m '/' p.axes{i} '/' sprintf('GT2 %dT to %dT',p.teeth(row,[2*k-1 2*k]))];
   for j=1:2
    names={'Drive pitch plane','Driven pitch plane'};role={'Driver','Driven'};col=2*k+j-2;
    target=[A.ZDrive_mm(stage) A.ZDriven_mm(stage)];r=get_param([sys '/' names{j}],'TranslationCartesianOffset');
    z=sscanf(r,'[%f %f %f]');assert(abs(1000*z(3)+origin(i)-target(j))<1e-7)
    expr=get_param([sys '/' sprintf('%s %dT',role{j},p.teeth(row,col))],'PitchRadius');
    assert(strcmp(expr,sprintf('0.002*SC_teeth(%d,%d)/(2*pi)',row,col)))
   end
  end
 end
 rows(end+1)=string(m)+"  |  pulleys: "+n+"   loops: "+c+"   gear constraints: "+g;
end
summaryFig('Belt audit   /   saved models',[rows(:);"10 pitch radii and 10 CAD tooth-plane positions verified per model.";"All five loops have a separate Belt-Cable Properties block."],'38_beltAudit')
end
