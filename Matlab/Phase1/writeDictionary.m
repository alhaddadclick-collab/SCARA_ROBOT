function writeDictionary
p=scaraParameters;
file='SCARA_Data.sldd';
if isfile(file),d=Simulink.data.dictionary.open(file);else,d=Simulink.data.dictionary.create(file);end
s=getSection(d,'Design Data');
for k={'lead','motor','teeth','trip','toward','sense','hyst','Ts','hold','shaftSign','lengths','bounds','dh','mass','inertia','com','g'}
 name=['SC_' k{1}];value=p.(k{1});if exist(s,name),setValue(getEntry(s,name),value);else,addEntry(s,name,value);end
end
saveChanges(d);close(d);
summaryFig('SCARA_Data.sldd   /   SI parameters',["q = [J1 rad, PZ m, J2 rad, J3 rad]";"Imported frame signs: "+mat2str(p.sense);"Motor gain (rad / SI): "+mat2str(p.motor,8);"Lead: "+p.lead+" m/rev   |   right-hand assumed";"First touch: "+mat2str(p.trip,7);"Test envelope only: "+mat2str(p.bounds);"Static hold: "+p.hold+" N"],'08_dictionary')
end
