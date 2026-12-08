

clc;
clear;
close all;

%% Time
T = 10;
dt = 0.01;
t = (0:dt:T)';
tau = t/T;

%% Quintic Polynomial Time Scaling
s = 10tau^3 - 15tau^4 + 6*tau.^5;

%% SCARA RPRR Trajectory Parameters
Xc = 0.30;
Zc = 0.20;

a = 0.05;
b = 0.04;

% P joint maximum stroke = 370 mm
Ymax = 0.370;

%% XYZ Polynomial Trajectory
X = Xc + acos(2pi*s);

Z = Zc + bsin(2pi*s);

Y = (Ymax/2)(1-cos(2pi*s));

%% Plot XYZ
figure;
plot3(X,Y,Z,'LineWidth',2);
grid on;
axis equal;

xlabel('X (m)');
ylabel('Y (m)');
zlabel('Z (m)');

title('SCARA RPRR - Quintic Polynomial Trajectory');

%% Plot individual signals
figure;

subplot(3,1,1);
plot(t,X,'LineWidth',1.5);
grid on;
ylabel('X (m)');

subplot(3,1,2);
plot(t,Y,'LineWidth',1.5);
grid on;
ylabel('Y (m)');

subplot(3,1,3);
plot(t,Z,'LineWidth',1.5);
grid on;
ylabel('Z (m)');
xlabel('Time (s)');

%% Create timeseries for Simulink
X_ref = timeseries(X,t);
Y_ref = timeseries(Y,t);
Z_ref = timeseries(Z,t);

%% Save signals
save('SCARA_Polynomial_XYZ.mat',...
'X_ref','Y_ref','Z_ref');

disp('Polynomial trajectory generated successfully');