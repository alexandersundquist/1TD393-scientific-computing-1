%Plotta kanonkula
m = 1;
g = 9.81;
k = 2;
v0 = 10;
theta = 0.4;
f_guess = [0 0.8];
fplot(@(t) kanonkula(t,theta,m,g,k,v0), f_guess);
