function verifyProject
createScaraProject
root=fileparts(fileparts(mfilename('fullpath')));x=dir(fullfile(root,'*.prj'));
proj=openProject(fullfile(root,x(1).name));
assert(~isempty(which('SCARA_Kinematic.slx')) && ~isempty(which('scara_robot_DataFile.m')))
runPhase1;
y=scaraDemo;assert(max(abs(y.q(end,:)-[.42 .036 -.85 .65]))<1e-5)
global CAP
if ~isempty(CAP),drawnow;imwrite(getframe(gcf).cdata,fullfile(CAP,'39_demo.png'));end
close(proj)
end
