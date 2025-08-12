function Integrand = integrand(p,g,D,y)

%Kallar på funktionen w 
wy = w(y);

Integrand = p*g.*(D-y).*wy;

