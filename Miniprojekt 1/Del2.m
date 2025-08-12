load('elbilTesla.mat');

%deklarerar mätvärdena
v = speed_kmph;
ev = consumption_Whpkm;

%konstruera A
AKolumn2 = v';
AKolumn3 = v.^2';
A = ones(100,3);
A(:,2) = AKolumn2;
A(:,3) = AKolumn3;

%Räknar ut normalvektorerna
e = ev';
At= A';
B=At*A;
b=At*e;
z=B\b;

%Vektorer för polynomet
a0=z(1);
a1=z(2);
a2=z(3);

vPolynom = linspace(0,220, 400);
p1 = a0+a1*vPolynom+a2*vPolynom.^2;

plot(v,ev, "*", vPolynom, p1, 'Linewidth', 2);


%polynom m.h.a. polyfit
gradtal = 2;
p2 = polyfit(v,ev,gradtal);

disp(p2);

%plotta polynomet
vPolynom = linspace(0,220, 400);
yPolynom = polyval(p2,vPolynom);
plot(v, ev, "*", vPolynom, yPolynom, 'Linewidth', 2);

xlabel('Hastighet (km/h)');
ylabel('Energiförbrukning (Wh/km)');





