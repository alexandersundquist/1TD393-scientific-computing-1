%Fil #1 ellipsIntegral.m
%Program som beräknar integralen av en ellips utifrån olika parameterar

%Deklarerar integralgränser
x1 = -2;
x2 = 1;

%Deklarerar ellipsvärden
a = 4;
b = 3;

%Tar fram integralvärdet m.h.a. inbyggda funktionen integral
I_ellips = integral(@(x) ellips(x,a,b), x1, x2);

disp(['Arean är: ', num2str(I_ellips)]);

%----------------------------------------------------------------------

%Fil #2 ellips.m
function fx = ellips(x,a,b)

fx = 2*sqrt(b^2-b^2/a^2*x.^2);

end