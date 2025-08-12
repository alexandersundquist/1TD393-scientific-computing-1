%labb_uppgift_1
%Program som skapar en tabell och figur över tid och antalet radioaktiva
%nuklider.
%Programmerares namn: Alexander Sundquist 

%Deklarering av konstanter
startNumber = 10000;
T = 3.8;
lambda = log(2)/T;

%Funktionen för sönderfall över en bestämd tid
t = 0:1:10;
N = startNumber*exp(-lambda*t);

%Skriv ut tabell
disp("Tiden i dygn och antalet radioaktiva nuklider:")
disp([t' N'])

%Plottar en graf
plot(t,N);
title("Antalet radioaktiva nuklider i Radon-222 över 10 dygn");
xlabel("Tiden, t (dygn)");
ylabel("Antalet radioaktiva nuklider (st)");
grid on;
