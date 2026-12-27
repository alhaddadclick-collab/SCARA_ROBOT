function r=testDynamics
p=scaraParameters;m='SCARA_Dynamic';t=(0:.001:.1)';holdU=repmat([0 p.hold/p.motor(2) 0 0],numel(t),1);
a=runPlant(m,t,holdU);r.hold=max(abs(a.q),[],'all');disp(r);assert(r.hold<1e-7)
fall=runPlant(m,t,0*holdU);r.drop=fall.q(end,2);assert(r.drop<0)
torque=holdU+sin(pi*t/.1).^2*[-.003 .001 -.0004 .0001];
b=runPlant(m,t,torque);c=runPlant(m,t,torque,.0005);
r.pulse=b.q(end,:);r.solver=max(abs(b.q(end,:)-c.q(end,:)));disp(r)
assert(all(max(abs(b.q),[],1)>1e-7)&&r.solver<2e-5);
assert(max(abs(b.shaft-b.q.*p.motor),[],'all')<1e-4)
summaryFig('Dynamic model   /   gravity and torque',["Motor holding torque [Nm]: "+holdU(1,2);"Equivalent lift force [N]: "+p.hold;"Peak drift under hold [SI]: "+r.hold;"Zero drive, dz at 100 ms [m]: "+r.drop;"Pulse terminal q: "+mat2str(r.pulse,6);"Max change at quarter step: "+r.solver],'22_dynamic_test')
end
