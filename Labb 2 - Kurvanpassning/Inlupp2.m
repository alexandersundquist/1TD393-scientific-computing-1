%Program som plottar 10 jämnt fördelade punkter för sin(x) i intervallet -pi till pi
%samt minstakvadratanpassar ett fjärdegradspolynom till datapunkterna
%Alexander Sundquist

x = linspace(-pi,pi,10);
y = sin(x);
plot(x,y,'*');

gradtal=4;
p = polyfit(x, y, gradtal);
xPolynom = linspace(x(1), x(end), 100);
yPolynom = polyval(p,xPolynom);
hold on;
plot(xPolynom,yPolynom);
hold off;

title("Polynomanpassning av sin(x)");
xlabel("x");
ylabel("y");