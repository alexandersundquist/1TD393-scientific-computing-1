function px = oldModelEnergyConsumption (x,v,C,gradtal)

%Använder polyfit för att anpassa ett polynom till angivna inparametrar
pol_old = polyfit(v,C,gradtal);

%Skapar ett polynom som beror av x utifrån koefficienterna i pol_old
px = pol_old(1)*x^2+ pol_old(2)*x+pol_old(3);

end