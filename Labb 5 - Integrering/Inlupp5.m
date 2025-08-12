%Beräknar sträckan en fallskrämshoppar fallit efter en given tid T (s) mha
%integral uträkning.

%Inparametrar till integranden
T = 9;
g= 9.81;
m= 80;
c= 12;

I = integral(@(t) speedSkydive(g,m,c, t), 0, T);

disp(['Sträckan vid tiden ', num2str(T), ' blir ', num2str(I), ' m']);