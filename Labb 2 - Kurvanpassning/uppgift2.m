%Plottar temperaturen i Uppsala mellan 2000-2016 och polynomanpassar en
%graf till den.

%Laddar datavärden
load tempAverage2000_2016;

%Plottar datavärdena för varje år
plot(years2000_2016, tempAverage2000_2016,'*');

%Plottar polynomanpassningen till datavärdena
gradtal=1;
p=polyfit(years2000_2016, tempAverage2000_2016, gradtal);
years= linspace(years2000_2016(1), years2000_2016(end),200);
temp= polyval(p, years);
hold on;
plot(years, temp);
hold off;

title("Plot av temperaturen i Uppsala mellan 2000-2016")
xlabel("Årtal")
ylabel("Temperatur (grader Celsius)")