%Konstanta parameterar
m = 1;
g = 9.81;
k = 2;
v0 = 10;

%Skapar vektor för theta-värden
theta_vec = linspace(0.4,1,100);

%Skapar tom vektor
impact_vec = zeros(size(theta_vec));

%Startintervall
f_guess = [0.1 2];

for i = 1:length(theta_vec)
    theta = theta_vec(i);
    impact_vec(i) = fzero(@(t) kanonkula(t,theta,m,g,k,v0), f_guess);
end

plot(theta_vec, impact_vec);
xlabel('Utgångsvinkel (rad)')
ylabel('Flygtid (s)')