function b=put(sys,name,lib,xy,varargin)
b=[sys '/' name];add_block(lib,b,'Position',[xy(1:2) xy(1:2)+xy(3:4)],varargin{:});
end
