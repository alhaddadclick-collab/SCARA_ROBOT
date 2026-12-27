function y=scaraDemo
% Run from a project session. No commands are transmitted to hardware.
phase=fileparts(mfilename('fullpath'));addpath(phase,fileparts(phase))
verifyBelts;
t=(0:.002:2)';s=min(t/1.7,1);s=10*s.^3-15*s.^4+6*s.^5;
u=s*[.42 .036 -.85 .65];
y=runPlant('SCARA_Kinematic',t,u);
figure('Name','SCARA motion','Color','w');
tiledlayout(2,2)
nexttile;plot(y.t,y.q(:,[1 3 4]));grid on;ylabel('rad');legend('J1','J2','J3')
nexttile;plot(y.t,1000*y.q(:,2));grid on;ylabel('PZ / mm')
nexttile;plot3(y.xyz(:,1),y.xyz(:,2),y.xyz(:,3));grid on;axis equal;title('TCP / m')
nexttile;plot(y.t,y.shaft/(2*pi));grid on;ylabel('Local turns');xlabel('time / s');legend('J1','PZ','J2','J3')
end
