%Konstruera vektorer för mätvärden
y = 0:5:20;
wy = [20, 20.05, 20.25, 20.51, 21.18];

%Deklarera konstanter
p = 997;
g = 9.81;

%Skapar integrand
integrand = p*g*(20-y).*wy;

%Tar fram kraften med hjälp av trapetsmetoden
F = trapz(y,integrand);
    
%Feluppskattning med tredjegradsregeln
%Tar fram vektorer för dubbla steglängden, 2h
y2h = 0:10:20;
wy2h = [20, 20.25, 21.28];

%Skapar integrand
integrand2h = p*g*(20-y2h).*wy2h;

%Trapetsmetoden för steglängd h = 5 och h = 10
trapzh = F;
trapz2h = trapz(y2h, integrand2h);

%Uppskattar felet med hjälp av tredjegradsregeln
eTh = abs((trapz2h - trapzh)/3);

disp("Den uppskattade kraften på dammväggen: " + num2str(F) + " N");
disp("Det uppskattade absolutafelet: " + num2str(eTh) + " N");

