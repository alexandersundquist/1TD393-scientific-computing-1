% absrelfel
% Program som åskådliggör absolut och relativt fel

disp(' ');
korr = input('Ge det första talet, ''korrekt'' tal: ');
fel = input('Ge det andra talet, ''felaktigt'' tal: ');
absfel = norm(korr - fel);
relfel = absfel/norm(korr);
disp(' ');
disp(['Absolut fel är ',num2str(absfel)]);
disp(['Relativt fel är ',num2str(relfel), ', eller i procent: ', num2str(relfel*100)]);