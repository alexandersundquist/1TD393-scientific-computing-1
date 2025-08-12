function Q = myIntegral(f,a,b,n)

%Skapar vektorer 
x = linspace(a,b,n+1);
y = f(x);

%Tar fram värdet för integralen
Q = myTrapz(x,y);
