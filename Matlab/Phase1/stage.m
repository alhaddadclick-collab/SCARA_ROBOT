function stage(action,folder)
global CAP
CAP=fullfile(folder,'shots');
addpath(fileparts(pwd));
try
    feval(action)
    disp('STAGE PASS')
catch e
    msg=getReport(e,'basic','hyperlinks','off');
    disp(getReport(e,'extended','hyperlinks','off'))
    try
        summaryFig(['FAILED   /   ' action],splitlines(string(msg)),['error_' action],true)
    catch err
        disp(err.message)
    end
    rethrow(e)
end
end
