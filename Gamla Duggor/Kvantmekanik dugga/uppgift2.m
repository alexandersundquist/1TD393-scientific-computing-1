%Stopvilkor
limit = 100;

%Startvärde
x = 1;

iteration = 1;
while x < 100
    iteration = iteration + 1;
    x = x*1.1+0.1;
end

disp(['Tal ', num2str(iteration), ' var det första talet i följden som blev större än 100. Värdet av talet var: ', num2str(x)]);