function createScaraProject
root=fileparts(pwd);phase=pwd;
if isempty(dir(fullfile(root,'*.prj')))
 project=matlab.project.createProject('Folder',root,'Name','SCARA');
else
 x=dir(fullfile(root,'*.prj'));project=openProject(fullfile(root,x(1).name));
end
for folder={root,phase}
 if ~ismember(string(folder{1}),string({project.ProjectPath.File})),addPath(project,folder{1});end
 files=dir(folder{1});
 for i=1:numel(files)
  f=files(i);[~,~,ext]=fileparts(f.name);if f.isdir||~ismember(lower(string(ext)),[".m",".slx",".xml",".step",".sldd",".json",".csv"]),continue,end
  full=fullfile(f.folder,f.name);if isempty(findFile(project,full)),addFile(project,full);end
 end
end
disp(project)
summaryFig('Project   /   SCARA',["Name: "+project.Name;"Root: "+project.RootFolder;"Registered files: "+numel(project.Files);"Project path:";string({project.ProjectPath.File})';"Entry: runPhase1";"Models: SCARA_Kinematic, SCARA_Dynamic, SCARA_IK"],'32_project')
close(project)
end
