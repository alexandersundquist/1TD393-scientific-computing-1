%Parametrar 
k = 40;
sigma = 0.5;

%Integralgränser
a = 0;
b = 2;

%Beräknar integralen
I = integral(@(x) integrand(x,k,sigma), a, b);

disp(['Integralen är: ', num2str(I)]);