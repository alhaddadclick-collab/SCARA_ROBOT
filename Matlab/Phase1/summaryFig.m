function summaryFig(titleText,lines,key,failed)
global CAP
if isempty(CAP),return,end
if nargin<4,failed=false;end
lines=string(lines(:));rows=strings(0,1);
for x=lines'
 while strlength(x)>105,rows(end+1)=extractBefore(x,106);x=extractAfter(x,105);end
 rows(end+1)=x;
end
rows=rows(1:min(end,19));
if failed && isfile(fullfile(CAP,[key '.png'])),key=[key '_' char(datetime('now','Format','HHmmss'))];end
f=figure('Name',titleText,'Color','w','Position',[35 60 1120 105+29*numel(rows)],'Visible','on','NumberTitle','off','MenuBar','none','ToolBar','none');
co=[.05 .31 .48];if failed,co=[.72 .12 .08];end
annotation(f,'textbox',[.02 .02 .96 .96],'String',[string(titleText);"";rows(:)],'FontSize',13,'FontName','Consolas','Color',co,'EdgeColor','none','Interpreter','none','FitBoxToText','off');
drawnow; shot=getframe(f);imwrite(shot.cdata,fullfile(CAP,[key '.png']));close(f)
end
