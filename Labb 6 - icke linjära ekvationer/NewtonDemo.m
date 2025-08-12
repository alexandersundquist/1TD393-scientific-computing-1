function []= NewtonDemo()
% NewtonDemo
% A demo program demonstrating the Newton-Raphson method.

home       % Move cursor to upper left corner of the command window
close all; % Close all figure windows (if any)

disp('-----------------------------------------------------')
disp('Run the Newton Raphson method on the nonlinear equation')
disp('     f(x) = 0, where f(x) = x^2 - 4*sin(x) - 1')
disp('-----------------------------------------------------')
disp(' ')

% Plot the function
figure('Name','Demo - Newton Raphson method','NumberTitle','off');
fplot(@f,[-5 5]);          % Draw the function and keep the plot
hold on 
plot([-5 5],[0 0], '--');  % Draw the zero-line 
xlabel('x');
ylabel('f(x)');
title('f(x) = x^2 - 4*sin(x) - 1');

% Display info about the method
disp('The figure shows the the function. The dashed line cuts the function');
disp('where the roots are located.');
disp(' ');
disp('You will now use the Newton Raphson method, an iterative method.');
disp('Iterative methods are successively getting closer to one root.')
disp(' ');
disp('To start up Newton Raphson we need a initial guess. Choose different'); 
disp('guesses, both far away and closer to the root. Also, try different');
disp('initial guesses to find both roots (one root at a time, though)')
disp(' ')
disp('Repeat the iterations until you can''t see any improvement anymore.');
disp('The solution won''t  improve anymore, and the method have found the')
disp('approximative solution');
disp(' ');

% Let the user give a initial guess
disp('To start up the Newton Raphson method we''ll need a initial guess (x-value');
disp('where the method will start)');
x = input('Give initial guess: ');
% Check the initial guess not too big or too small
if (x < -30) || (x > 30)
    disp('Choose x in the interval -30 to 30. Give a new initial guess.');
    x = input('Give a new initial guess: ');
end
x_vektor(1) = x;  % Store the initial guess in x-vector
fel_vektor = NaN; % Initilize felvektor to NaN
% If x outside the plot, redraw the plot
axlar = axis;
if x >= axlar(2)
    axlar(2) = x + 1;
    hold off
    fplot(@f,axlar(1:2));
    hold on 
    plot(axlar(1:2),[0 0], '--');  % Draw zero-line 
    xlabel('x');
    ylabel('f(x)');
    title('f(x) = x^2 - 4*sin(x) - 1');
elseif x <= axlar(1)
    axlar(1) = x - 1;
    hold off
    fplot(@f,axlar(1:2));
    hold on 
    plot(axlar(1:2),[0 0], '--');  % Draw zero-line 
    xlabel('x');
    ylabel('f(x)');
    title('f(x) = x^2 - 4*sin(x) - 1');
end
plot(x,0,'r*');        % Draw the initial guess in the plot 
disp(' ');
disp('The initial guess can be seen in the plot. Start iterations by');
input('choosing RETURN (on the keyboard) ');

% Initialize svar to 'ja' to enter the while loop
svar = 'ja'; 
iter = 0;
svarsalternativ={'ja','j','Ja','jA','JA','J','y','Y','yes','YES','Yes'};
while ismember(svar,svarsalternativ) || isempty(svar)
    iter = iter + 1;
    x = x - f(x)/fderivata(x); % Find new x-value using Newton Raphson
    x_vektor(iter+1) = x;            % Store x-value in the x-vector
    fel = abs(x - x_vektor(iter));   % Error estimation
    fel_vektor(iter+1) = fel;        % Store error in error-vector
    plot(x,0,'r*');                  % Add x-value to the plot
    disp(' ');
    if x < axlar(1) || x > axlar(2)
        disp('Whoops! Ended up outside the figure. Countinue and I will find my way back.');
    end
    disp(['Iteration ',num2str(iter),' with Newton Raphson gave approximation']);
    disp(['x = ', num2str(x,16),' and error = ', num2str(fel,16)]);
    disp(' ')
    disp('One more iteration?')
    svar = input('Give RETURN or ''y'' to continue, ''n'' to stop. ','s');
    disp(' ');
end
% Display a table with iteration no., x-values, and estimated errors
k = 1:iter+1;  % Create a vector with iteration numbers
fprintf('%13s %13s %27s\n','Iteration no','x-values','Error (estimated)');
fprintf('%8d %23.14f %20.14f\n',[k(:) x_vektor(:) fel_vektor(:)]'); 

hold off;


% ----------------------
% Internal functions
% ----------------------

% ---
% Define the nonlinear equation f(x) = 0

function fx = f(x)
% fx = f(x)
% Calculate the function f(x) = x^2 - 4*sin(x) - 1.
    fx = x.^2 - 4*sin(x) - 1;
end

% ---
% Matlab function defining the derivative f'(x)

function fprimx = fderivata(x)
    fprimx = 2*x - 4*cos(x);
end

end