load('elbilTesla.mat');

%Plottar Passatens körsträcka
%Vektorer för mätvärden
vPassat = [20 40 60 80 100 120];
evPassat = [270 230 210 190 240 260];

%Tar fram polynomet för Passatens energiförbrukning
gradtalPassat = 2;
pPassat = polyfit(vPassat,evPassat,gradtalPassat);

%Tar fram energiförbrukningen
hastighet = linspace(10,130,200);
energiForbrukningPassat = polyval(pPassat,hastighet);
batteriStorlekPassat = 13000;

korstrackaPassat = batteriStorlekPassat./energiForbrukningPassat;

plot(hastighet, korstrackaPassat);
xlabel('Hastighet (km/h)');
ylabel('Uppskattad körsträcka (km)')

%Plottar Teslans körsträcka
%Vektorer för mätvärden
vTesla = speed_kmph;
evTesla = consumption_Whpkm;

%Tar fram polynomet för teslans energiförbrukning
gradtalTesla = 4;   
pTesla = polyfit(vTesla,evTesla,gradtalTesla);

energiForbrukningTesla = polyval(pTesla, hastighet);
batteriStorlekTesla = 55000;

korstrackaTesla = batteriStorlekTesla./energiForbrukningTesla;

hold on 
plot(hastighet, korstrackaTesla);
hold off

xlabel('Hastighet (km/h)');
ylabel('Körsträcka (km)');

legend('Volkswagen Passat', 'Tesla Roadster');


