function beltReport
A=beltGeometry;disp(A);writetable(A,'BeltGeometry.csv')
summaryFig('GT2   /   open loops   /   pitch = 2 mm',["Stage    teeth       D1       D2        Z1       Z2       dZ    fleet deg    path mm";compose("%-6s   %3d:%-3d  %7.3f  %7.3f  %7.2f  %7.2f  %+6.2f   %8.3f    %8.3f",A.Stage,A.DriveTeeth,A.DrivenTeeth,A.PitchDrive_mm,A.PitchDriven_mm,A.ZDrive_mm,A.ZDriven_mm,A.DeltaZ_mm,A.Fleet_deg,A.Path_mm);"Carrier-local dimensions in mm. Path is geometric, not a belt order size.";"J2a requires physical alignment review. All STEP solids remain at CAD locations."],'36_planes')
end
