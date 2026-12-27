function snap(sys,key)
global CAP
if isempty(CAP),return,end
set_param(sys,'ZoomFactor','FitSystem');
print(['-s' sys],'-dpng','-r140',fullfile(CAP,[key '.png']))
end
