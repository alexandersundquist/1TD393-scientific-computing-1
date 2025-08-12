h = [pi/4 pi/8 pi/16 pi/32];
e = [0.147621799431116, 0.018302325216557, 0.002279263054263, 0.000284387625993];

pol = polyfit(h,e,1);
x = linspace(0,3,100);
pol_y = polyval(pol,x);

plot(x, pol_y);