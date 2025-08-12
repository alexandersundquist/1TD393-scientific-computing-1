%Konstanter
p = 997;
g = 9.81;
t = 0.0001;

%Gränser och steglängd för vattennivån
Dmax = 100;
Dmin = 10;
steg = 0.5;

%Skapar vektorer av nollor som kan lagra värdena för integralen, felet och
%antalet delintervall för olika vattennivåer
vektorQ = zeros(1,(Dmax-Dmin)/steg);
vektorE = zeros(1,(Dmax-Dmin)/steg);
vektorN = zeros(1,(Dmax-Dmin)/steg);

%Tar fram krafterna för vattennivåerna mellan Dmax och Dmin och lagrar
%värdena i vektorn vektorF
counter = 1;
for i = Dmin:steg:Dmax
    f = @(y) integrand(p,g,i,y);
    [Q,e,n] = myIntegralAuto(f, 0, i, t);
    vektorQ(counter) = Q;
    vektorE(counter) = e;
    vektorN(counter) = n;
    counter = counter + 1;
end

%Plottar krafterna för olika vattennivåer
D = Dmin:steg:Dmax;

subplot(3,1,1); 
plot(D,vektorQ);
xlabel("Vattennivå (m)");
ylabel("Kraft (N)");

subplot(3,1,2); 
plot(D,vektorE);
xlabel("Vattennivå (m)")
ylabel("Absoluta felet (m)");

subplot(3,1,3) 
plot(D,vektorN);
xlabel("Vattennivå (m)")
ylabel("Antal delintervall (st)");
