%Ett program som plottar värden för sin(x)*e^x inom intervallet - pi till 
%pi och anpassar tre olika polynom av grad 3, 4 och 5 till funktionen. 
%Dessutom beräknas det absoluta diskretiseringsfelet för vardera polynom.
%Alexander Sundquist

%Skapar vektorer 
x = linspace(-pi, pi, 100);
fx = sin(x).*exp(x);

%Minsta kvadratanpassar tre olika polynom av grad 3, 4 och 5 till funktionen
p3 = polyfit(x,fx,3);
p4 = polyfit(x,fx,4);
p5 = polyfit(x,fx,5);

y3Polynom = polyval(p3,x);
y4Polynom = polyval(p4,x);
y5Polynom = polyval(p5,x);

%Plottar funktionsvärdea och polynomen 
plot(x,fx, '*', x, y3Polynom,x, y4Polynom,x, y5Polynom, 'LineWidth', 2);
legend('f(x)', 'grad 3', 'grad 4', 'grad 5');

%Beräknar det absoluta diskretiseringsfelet i maxnorm för vardera polynom
e3 = max(abs(y3Polynom - fx));
e4 = max(abs(y4Polynom - fx));
e5 = max(abs(y5Polynom - fx));

disp("Det absoluta diskretiseringsfelet för det anpassade polynomet av grad 3: " + e3);
disp("Det absoluta diskretiseringsfelet för det anpassade polynomet av grad 4: " + e4);
disp("Det absoluta diskretiseringsfelet för det anpassade polynomet av grad 5: " + e5);




