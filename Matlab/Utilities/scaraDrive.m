function scaraDrive(kind)
% Optional automation for regression tests. The diagram has the same buttons.
m='SCARA_Robot';load_system(m);
switch lower(kind)
 case 'motion', button='Motion mode';
 case 'stepper', button='Stepper test';
 case 'torque', button='Torque mode';
 otherwise, error('Use motion, stepper or torque.');
end
open_system([m '/' button]);
end
