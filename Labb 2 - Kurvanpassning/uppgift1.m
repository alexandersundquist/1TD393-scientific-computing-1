p1 = [2,3,0,-1];
p2 = [3,1,-2];
 
r1 = roots(p1);
r2 = roots(p2);

derivata1 = polyder(p1);
derivata2 = polyder(p2);

andraDerivata1 = polyder(polyder(p1));
andraDerivata2 = polyder(polyder(p2));

%x = -2:2;
x = linspace(-2,2,200);
v1 = polyval(p1, x);
v2 = polyval(p2, x);

plot(x,v1);
title("plot av polynomen p(x) = 2x3+ 3x2-1 och p(x) = 3x2+x -2");
xlabel("x");
ylabel("y");
hold on
plot(x,v2);

min(v2)

