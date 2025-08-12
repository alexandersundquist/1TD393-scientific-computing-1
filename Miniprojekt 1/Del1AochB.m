A=[1 20 20^2; 1 40 40^2; 1 60 60^2; 1 80 80^2; 1 100 100^2; 1 120 120^2];
e = [270;230;210;190;240;260];
At= A';
B=At*A;
disp(B)
b=At*e;
disp(b)
z=B\b;
disp(z)

%Vektorer för mätvärden
v = [20 40 60 80 100 120];
ev = [270 230 210 190 240 260];

%Vektorer för polynomet
a0=z(1);
a1=z(2);
a2=z(3);

vPolynom = linspace(0,130, 200);
P = a0+a1*vPolynom+a2*vPolynom.^2;

plot(v,ev, "*", vPolynom, P, 'Linewidth', 2);
xlabel('Hastighet (km/h)');
ylabel('Energiförbrukning (Wh/km)');

legend('Mätvärdena','Anpassade polynomet');
