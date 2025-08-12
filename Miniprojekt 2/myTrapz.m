function Q = myTrapz(x,y)

%Tar fram steglängden
b = x(end);
a = x(1);
n = length(x)-1;
h= (b-a)/n;

%Tar fram integralvärdet med trapetsmetoden

Q = (h/2)*(2*sum(y)-y(1)-y(end));

