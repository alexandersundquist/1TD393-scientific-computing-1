function [Q,e,n] = myIntegralAuto(f,a,b,t)

%Q = integralvärdet
%e = uppskattade felet
%n = antalet delintervall som användes
%t = feltolerans

%Uppskatta felet 
n = 2;
Q = myIntegral(f,a,b,n);
Q2h = myIntegral(f,a,b,n/2);
e = abs((Q2h-Q)/3);

%Ta fram integralen som uppfyller den angivna feltoleransen
while e > t
    n = n*2;
    Q = myIntegral(f,a,b,n);
    Q2h = myIntegral(f,a,b,(n/2));
    e = abs((Q2h-Q)/3);
end



