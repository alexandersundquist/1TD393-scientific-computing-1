%Diskreta vektorer som är mätvärden från f(x)
x = [0:0.5:4];
fx = [0, 1.2, 2, 1.4, 1, 1.5, 4, 4.1, 0];

%Integrerar med trapz funktionen
I = trapz(x, fx);

disp(I);