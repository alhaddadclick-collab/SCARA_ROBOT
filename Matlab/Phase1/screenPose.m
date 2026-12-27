function [q,reason,branches]=screenPose(T,seed)
% Numerical preflight for a level TCP only. No status authorises motion.
p=scaraParameters;L=p.lengths;
q=[];branches=zeros(0,4);reason="invalid transform";
if ~isequal(size(T),[4 4])||any(~isfinite(T),'all')||norm(T(4,:)-[0 0 0 1])>1e-8,return,end
R=T(1:3,1:3);
if norm(R'*R-eye(3))>1e-7 || abs(det(R)-1)>1e-7,return,end
if norm(R(:,3)-[0;0;1])>1e-7,reason="unsupported tilt";return,end
x=T(1,4);y=T(2,4);z=T(3,4)-p.z0;psi=atan2(T(2,1),T(1,1));
v=(x*x+y*y-sum(L.^2))/(2*prod(L));
if abs(v)>1+1e-10,reason="outside annulus";return,end
if abs(v)>=1-1e-8,reason="singular";return,end
for b=[-1 1]*acos(v)
 a=atan2(y,x)-atan2(L(2)*sin(b),L(1)+L(2)*cos(b));
 c=psi-b-a;row=[atan2(sin(a),cos(a)) z b atan2(sin(c),cos(c))];
 if all(row>=p.bounds(:,1)'-1e-9 & row<=p.bounds(:,2)'+1e-9),branches(end+1,:)=row;end %#ok<AGROW>
end
if isempty(branches),reason="outside test bounds";return,end
[~,k]=min(vecnorm((branches-seed(:)')./diff(p.bounds,1,2)',2,2));q=branches(k,:)';reason="candidate";
end
