function b=logSignal(src,port,name,xy)
b=put(get_param(src,'Parent'),name,'simulink/Sinks/To Workspace',[xy 100 28],'VariableName',name,'SaveFormat','Timeseries','ShowName','off');wire(src,port,b,'i1');
end
