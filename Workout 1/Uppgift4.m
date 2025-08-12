t = [0 0.5 1.0 1.5 2.0];
c = [0 0.19 0.26 0.29 0.31];

gradtal = 2;
p = polyfit(t,c,gradtal);
xPolynom = linspace(t(1), t(end), 100);
yPolynom = polyval(p,xPolynom);

plot(t,c,"*", xPolynom, yPolynom, 'LineWidth', 2);

title("Koncentrationen av kemiskt ämne");
xlabel("tid");
ylabel("koncentration");
