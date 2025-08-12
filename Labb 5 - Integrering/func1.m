function f = func1(x, p1, p2)
% f = func1(x)
% Beräknar funktionen f(x)=cos(2x) + sin(x)
%
% f = func1(x,p1)     beräknar f(x)=cos(p1*x) + sin(x)
% f = func1(x,p1,p2)  beräknar f(x)=cos(p1*x) + sin(p2*x)

if nargin==1
    p1 = 2;
    p2 = 1;
elseif nargin == 2
    p2 = 1;
end
    
f = cos(p1*x) + sin(p2*x);