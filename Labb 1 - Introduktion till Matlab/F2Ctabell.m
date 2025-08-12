% F2Ctabell
% Program som skapar en tabell och figur över Fahrenheit 
% och Celsiusvärden.

% Inläsningav minsta, största F-värde och steg
Fmin = input("Ange minsta fahrenheitvärde: ");
Fmax = input("Ange största fahrenheitvärde: ");
steg = input("Ange steglängden för fahrenheitvärdena: ");
Fgrader = Fmin:steg:Fmax;
Cgrader = (5/9)*(Fgrader-32);

% Skriv ut en tabell
disp("Fahrenheitvärden och Celsiusvärden:")
disp([Fgrader' Cgrader'])

% Rita en graf
plot(Fgrader,Cgrader);
title("Förhållandet mellan Fahrenheit och Celsius");
xlabel("Fahrenheit");
ylabel("Celsius");
grid on;

