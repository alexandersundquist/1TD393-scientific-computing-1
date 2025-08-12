function [] = BisektionDemo()
% BesektionDemo
% A demo program demonstrating the Bisection method.

home        % Move cursor to upper left corner of the command window
close all;  % Close all figure windows (if any)

disp('-----------------------------------------------------')
disp('Run the Bisection method on the nonlinear equation')
disp('     f(x) = 0, where f(x) = x^2 - 4*sin(x) - 1')
disp('-----------------------------------------------------')
disp(' ')

% Plot the function
figure('Name','Demo - Bisection method','NumberTitle','off');
fplot(@f,[-6 6]);
hold on
plot([-6 6],[0 0], '--');  % Draw the zero-line
xlabel('x');
ylabel('f(x)');
title('f(x) = x^2 - 4*sin(x) - 1');

% Display info about the method
disp('The figure shows the function. The dashed line cuts the function');
disp('where the roots are located.');
disp('You will now use the Bisection method, an so called iterative method.');
disp('Iterative methods are successively getting closer to one root.')
disp(' ');
disp('To start up the Bisection method, an initial interval that contains');
disp('the root is needed. The method will then successively narrow down the');
disp('interval by halving the interval each iteration.')
disp('Repeat the iteration until you find the interval small enough.');
disp(' ');
% Let the user input a initial interval
disp('To start up Bisection a interval containing the root you look for');
disp('is required.');

% Check if the interval is OK
fel = 1;
a = input('Give the start point of the interval: ');
b = input('Give the end point of the interval: ');
while fel
    fel = 0;
    if a < -10
        disp('Naah! Don''t give starting point < -10');
        disp('Try again.');
        fel = 1;
    end
    if (b > 10) && (fel==0)
        disp('Nahh! Don''t give end point > 10');
        disp('Try again.');
        fel = 1;
    end
    if (sign(f(a))==sign(f(b)) ) && (fel == 0)
        disp(' ');
        disp('Won''t work! f(x)-values must have different signs in the interval');
        disp('end points. If not, it won''t exist a root on the interval');
        disp(['Here is f(a)=',num2str(f(a)),' and f(b)=',num2str(f(b)),'=> same sign!']);
        disp('Try a new interval.');
        fel = 1;
    end
    if fel
        disp(' ');
        a = input('Give the starting point of the interval: ');
        b = input('Give the end point of the interval: ');
    end
end
intervall = [a b];

% If a or b outside plot limits, redraw the graph 
axlar = axis;
if b >= axlar(2)
    axlar(2) = b + 0.5;
    hold off
    fplot(@f,axlar(1:2));
    hold on
    plot(axlar(1:2),[0 0], '--');  % Draw zero-line
    axlar = axis;
    xlabel('x');
    ylabel('f(x)');
    title('f(x) = x^2 - 4*sin(x) - 1');
end

if a <= axlar(1)
    axlar(1) = a - 0.5;
    hold off
    fplot(@f,axlar(1:2));
    hold on
    plot(axlar(1:2),[0 0], '--');  % Draw zero-line
    xlabel('x');
    ylabel('f(x)');
    title('f(x) = x^2 - 4*sin(x) - 1');
end
axlar = gca;  % Find the axis handle
handtag = RitaLinje(axlar,[a b]);  % Draw the intrval in the plot

% Bisection iterations
disp(' ');
disp('The initial interval is drawn in the plot. Start iterations by');
input('choosing RETURN (on the keyboard) ');
disp(' ');
svar = 'ja';  % Initialize svar to 'ja' to enter the while-loop
iter = 0;
svarsalternativ={'ja','j','Ja','jA','JA','J','y','yes','YES','Yes'};
while ismember(svar,svarsalternativ) || isempty(svar)
    iter = iter + 1;
    [intervall, x, ~, fel] = bisektionsteg(@f, intervall);
    fel_vektor(iter) = fel; % Store the error in vector
    x_vektor(iter) = x;   % Store the x-value in a vector
    handtag = RitaLinje(axlar, intervall, handtag);  % Draw a new interval 
    if exist('punkthandtag','var')
        delete(punkthandtag);
    end
    punkthandtag = plot(axlar,x, 0, 'r*','MarkerSize',12); % Plot x-value
    % Display on screen each iteration
    disp(['Iteration ',num2str(iter),' with Bisection method gave approximation']);
    disp(['x = ',num2str(x,16),' error <= ',num2str(fel,16)]);
    disp('The new interval and calculated x-value can be seen in the figure');
    disp(' ');
    disp('Another iteration?');
    svar = input('RETURN or ''y'' to continue, ''n'' to stop. ','s');
    disp(' ');
end

% Display a table with iteration number, x-values, estimated error
k = 1:iter;  % Iteration numbers
fprintf('%13s %13s %12s\n','Iteration no.','x-value','Error');
fprintf('%8d %20.10f %15.10f\n',[k(:) x_vektor(:) fel_vektor(:)]'); 
hold off;
end


% ------------------
% Internal functions
% ------------------

% ---
% Matlabfunktion som definierar f(x) i icke-linjära ekvationen f(x)=0

function fx = f(x)
% fx = f(x)
% Funktion som beräknar funktionsvärdet till f(x) = x^2 - 4*sin(x) - 1.
fx = x.^2 - 4*sin(x) - 1;

end

% ---
% Function that will draw an interval in an existing plot

function [handtagut] = RitaLinje(axlar, intervall, handtagin)
% [handtagut] = RitaLinje(axlar, intervall, handtagin)
% RitaLinje plots an interval as a red thick line on the x-axis in an
% existing figure. A text with the size of the error is displayed in the
% plot.
% Input parameter 'axlar' is the plot handle to the existing plot.
% Parameter 'intervall' is a vector [a b] containing the interval.
% The parameter 'handtagin' is optional. If a interval-line already exist in 
% the plot, it will be erased if 'handtagin' id defined. 
% 'handtagin' must be a vector [line_handle text_handle].
% Out-parameter 'handtagut' is a vector containg the handles for the
% interval line and the text: [line_handle text_handle].

fel = 0;
if intervall(1) >= intervall(2)
    disp('Incorrect interval! Start point < end point');
    fel = 1;
end
xlimit = get(axlar, 'XLim');
ylimit = get(axlar, 'YLim');
if intervall(2)>xlimit(2)
    disp(['You''ve chosen end point > ',num2str(xlimit(2))]);
    disp('Don''t choose interval outside the x-axis in the figure');
    fel = 1;
end
if intervall(1)<xlimit(1)
    disp(['You''ve chosen starting point < ',num2str(xlimit(1))]);
    disp('Don''t choose interval outside the x-axis in the figure');
    fel = 1;
end
if fel
    if nargin == 3
        handtagut = handtagin;
    else
        handtagut = [-1 -1];
    end
    return;
end

if nargin==3
    linjehandtagin = handtagin(1);
    texthandtagin = handtagin(2);
    delete(linjehandtagin);
    delete(texthandtagin);
end

hold on;
%YPos = axlar.YLim(1);
YPos = 0;
linjehandtagut = line(intervall,[YPos YPos],'LineWidth',4,'Color','red');
if nargin<3
    str = ('The root is located somewhere in the red interval');
else
    str = ['The root is located somewhere in the red iterval, Error <= ',num2str(diff(intervall))];
end
xpos = xlimit(1) + 0.01*diff(xlimit);
ypos = ylimit(1) + 0.05*diff(ylimit);
texthandtagut = text(xpos, ypos, str,'Color','red','FontWeight','bold','FontSize',12);
handtagut = [linjehandtagut texthandtagut];
end

% ---
% Funktion som utför ett bisektionssteg

function [intervall, x, fx, fel] = bisektionsteg(f, intervall)
% [intervall, x, fx, fel] = bisektionsteg(@f, [a b]);
% [x, fx, fel] = bisektionsteg(@f, [a b]);
% Utför en iteration med Bisektionsmetoden på funktionen f(x).
% Funktionen f(x) definieras i f, [a b] är intervallet.
% Utparameten intervall är det nya intervallet som beräknas i iterationen, 
% x är det beräknade nollstället, fx funktionsvärdet i
% nollstället, fel är det uppskattade felet i iterationen.
%

xl = intervall(1);
xu = intervall(2);

xr = xl + (xu - xl)/2;  % Hitta mittpunkten

% Undersök teckenbyte och välj nytt intervall där teckenbytet finns
if sign(f(xl)) == sign(f(xr))
    xl = xr;
else
    xu = xr;
end
intervall = [xl xu];  % Lagra nytt intervall
fel = abs(xu - xl);   % Feluppskattning
x = xr;     % Spara approximationen i x
fx = f(x);  % beräkna funktionsvärde i x
end