load('elbilTesla.mat');

%deklarerar mätvärdena
v = speed_kmph;
ev = consumption_Whpkm;

%polynom m.h.a. polyfit
p2 = polyfit(v,ev,2);
p4 = polyfit(v,ev,4);
p8 = polyfit(v,ev,8);
p12 = polyfit(v,ev,12);

%plotta polynomet
vPolynom = linspace(0,220, 400);
yPolynom2 = polyval(p2,vPolynom);
yPolynom4 = polyval(p4,vPolynom);
yPolynom8 = polyval(p8,vPolynom);
yPolynom12 = polyval(p12,vPolynom);

plot(v, ev, '*', vPolynom, yPolynom2, vPolynom, yPolynom4, vPolynom, yPolynom8, vPolynom, yPolynom12, 'Linewidth', 1);

legend('mätdata', 'grad 2', 'grad 4', 'grad 8', 'grad 12');
xlabel('Hastighet (km/h)');
ylabel('Energiförbrukning (Wh/km)');

ylim([0,600]);

