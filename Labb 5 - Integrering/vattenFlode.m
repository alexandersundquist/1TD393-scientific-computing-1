%Integrerar funktionen integrand som beskriver hastigheten med vilken
%vatten åker ur ett rör med radien 3cm. 
r0 = 3;
I = integral(@(r) integrand(r, r0), 0, r0);

disp(I);