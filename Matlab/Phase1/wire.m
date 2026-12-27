function h=wire(a,u,b,v)
% Simulink (i/o) and physical (l/r) terminals, numbered from one.
pa=get_param(a,'PortHandles');pb=get_param(b,'PortHandles');
f=struct('o','Outport','i','Inport','l','LConn','r','RConn');
if ismember(u(1),'lr') && numel([pa.LConn pa.RConn])==1,pa.(f.(u(1)))=[pa.LConn pa.RConn];end
if ismember(v(1),'lr') && numel([pb.LConn pb.RConn])==1,pb.(f.(v(1)))=[pb.LConn pb.RConn];end
h=add_line(get_param(a,'Parent'),pa.(f.(u(1)))(str2double(u(2:end))),pb.(f.(v(1)))(str2double(v(2:end))),'autorouting','on');
end
