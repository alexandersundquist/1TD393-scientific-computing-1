%Vektorer för mätvärden
v = [20 40 60 80 100 120];
ev = [270 230 210 190 240 260];

%Tar fram polynomet m.h.a. polyfit
gradtal = 2;
p = polyfit(v,ev, gradtal);

disp(p);

%Plotta polynomet
vPolynom = linspace(0,180, 200);
yPolynom = polyval(p,vPolynom);
plot(v, ev, "*", vPolynom, yPolynom, 'Linewidth', 2);

%1d) uppskattade energiförbrukningen vid 180km/h
disp(polyval(p,180));