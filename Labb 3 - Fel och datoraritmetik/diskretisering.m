% diskretisering
% Program som åskådliggör begreppet diskretisering

close;  % Stäng eventuella tidigare grafikfönster
disp(' ')
disp('Matlab plottar inte den exakta funktionen utan ritar upp funktionen')
disp('i ett visst antal punkter och drar en rät linje mellan punkterna. Detta ');
disp('är ett enkelt exempel på diskretisering av en kontinuerlig funktion'); 
disp('Testa hur det ser ut för olika val av punkter.');
disp(' ');

% Plottning av "exakt" graf
n_x2 = 100;
x2 = linspace(0,2*pi,n_x2);
y2 = sin(x2);
plot(x2,y2,'r:');
title('Diskretisering vid plottning');
xlabel('x');
ylabel('f(x)');
hold on;

n_x1 = input('Ge antalet punkter (heltal > 0): ');
forts = true;
while forts   
   x1 = linspace(0,2*pi,n_x1);
   y1 = sin(x1);
   t_plot = plot(x1,y1,'-');
   t_legend = legend('sin(x) ''''exakt'''' (100 punkter)',...
       ['sin(x) ritad med ' num2str(n_x1) ' punkter']);
   
   NyttVarde = input('Nytt test? Ge antal punkter igen eller ''s'' för sluta: ','s');
   if strcmpi(NyttVarde,'s')
       forts = false;
       hold off;
   else
       n_x1 = str2num(NyttVarde);
       delete(t_plot);
       delete(t_legend);
   end
end
clear NyttVarde forts n_x1 n_x2 t_legend t_plot x1 x2 y1 y2