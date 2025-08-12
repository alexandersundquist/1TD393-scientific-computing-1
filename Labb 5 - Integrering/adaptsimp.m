function [Q,fcnt] = adaptsimp(funfcn,a,b,tol)
%  Q = adaptsimp(@func,a,b);
%  eller
%  Q = adaptsimp(@func,a,b,tol);
%  Beräknar integralen numeriskt med adaptiv Simpson. Observera att detta är ett
%  demoprogram - i "skarpt" läge används t ex den inbyggda funktionen integral.
%
%  adaptsimp beräknar integralen av f(x) från a till b där f(x) finns definierad
%  i en egen funktion func. Feltoleransen 1.e-6 används.
%  Q = adaptsimp(@func,a,b,tol) använder toleransen tol istället för 1.e-6.
%
%  Funktionen baseras på Matlabs inbyggda funktion QUAD.

close all;
f = fcnchk(funfcn);
if nargin < 4 || isempty(tol)
    tol = 1.e-6;
end;
if ~isscalar(a) || ~isscalar(b)
    error(message('MATLAB:quad:scalarLimits'));
end

% F�r att fplot ska fungera, l�gg till (x) om funktionshandtaget saknar
% parameter, t ex @func �ndras @(x) func(x). Detta tycks vara ett problem i
% v. 2016 och fram�t
fstr = func2str(f);
if ~strcmp(fstr(end),')')
    f = str2func(['@(x)',fstr,'(x)']);
end

% Initialize with three unequal subintervals.
h = 0.13579*(b-a);
x = [a a+h a+2*h (a+b)/2 b-2*h b-h b];
y = f(x);
fcnt = 7;
bb = a;
if numel(y) ~= fcnt
    error(message('MATLAB:quad:funNotVectorized'));
end

% Fudge endpoints to avoid infinities.
if ~isfinite(y(1))
    y(1) = f(a+eps(superiorfloat(a,b))*(b-a));
    fcnt = fcnt+1;
end
if ~isfinite(y(7))
    y(7) = f(b-eps(superiorfloat(a,b))*(b-a));
    fcnt = fcnt+1;
end

% Call the recursive core integrator.
hmin = eps(b-a)/1024;
[Q(1),fcnt,bb, warn(1)] = ...
    quadstep(f,x(1),x(3),y(1),y(2),y(3),tol,fcnt,hmin,bb);
[Q(2),fcnt, bb, warn(2)] = ...
    quadstep(f,x(3),x(5),y(3),y(4),y(5),tol,fcnt,hmin, bb);
[Q(3),fcnt,bb, warn(3)] = ...
    quadstep(f,x(5),x(7),y(5),y(6),y(7),tol,fcnt,hmin,bb);
Q = sum(Q);
warn = max(warn);

switch warn
    case 1
        warning(message('MATLAB:quad:MinStepSize'))
    case 2
        warning(message('MATLAB:quad:MaxFcnCount'))
    case 3
        warning(message('MATLAB:quad:ImproperFcnValue'))
    otherwise
        figure;

        blue = [0.000 0.447 0.741];
        red = [ 0.9250    0.6625    0.5490];

        fx = f(bb);
        title(['Beräkning med adaptiv Simpsons, tolerans= ' num2str(tol)]);
        line([bb(1) bb(length(bb))],[0 0], 'Color', blue, 'LineWidth', 1.5);
        hold on
        for i = 1:2:length(bb)
            line([bb(i) bb(i)],[0 fx(i)], 'Color', blue, 'LineWidth', 1.5);
            if i < length(bb)-1
                p = polyfit(bb(i:i+2),fx(i:i+2),2);
                xtemp = linspace(bb(i),bb(i+2));
                ytemp = polyval(p, xtemp);
                plot(xtemp,ytemp, 'Color', blue, 'LineWidth', 1.5);
                plot(bb(i+1),linspace(0,fx(i+1)), 'Color', blue, 'LineWidth', 1.5)
            end
        end
        ph = fplot(f, [a b], 'Color', red, 'LineWidth', 3);
        uistack(ph,'bottom')

        xlim([x(1) x(end)])
        xlabel('x')
        ylabel('f(x)')
        hold off

end
end
% ------------------------------------------------------------------------

function [Q,fcnt, bb, warn] = quadstep(f,a,b,fa,fc,fb,tol,fcnt,hmin,bb)
%QUADSTEP
% Rekursiv underfunktion. Anv�nds av adaptsimp.

maxfcnt = 10000;

% Ber�kna integranden 2 g�nger p� subintervallet [a b]
h = b - a;
c = (a + b)/2;
x = [(a + c)/2, (c + b)/2];
y = f(x);
fcnt = fcnt + 2;
fd = y(1);
fe = y(2);

% Tre-punkts Simpsons
Q1 = (h/6)*(fa + 4*fc + fb);

% Fempunkts Simpsons
Q2 = (h/12)*(fa + 4*fd + 2*fc + 4*fe + fb);

% Richardsonextrapolation (med 15-delsregeln)
Q = Q2 + (Q2 - Q1)/15;

% Kontrollera stoppvilkor
if ~isfinite(Q)
    % Funktion o�ndlig eller NaN
    warn = 3;
    return
end
if fcnt > maxfcnt
    % Maximalt antal funktionsber�kningar, sannolik singularitet
    warn = 2;
    return
end
if abs(Q2 - Q) <= tol
    % Nogrannheten accepteras p� detta subintervall
    warn = 0;
    bb = [ bb c b];
    return
end
if abs(h) < hmin || c == a || c == b
    % Minimum stegl�ngd, sannolik singularitet
    warn = 1;
    return
end

% Indela i subintervall och utf�r ny ber�kning
[Qac,fcnt,bb, warnac] = quadstep(f,a,c,fa,fd,fc,tol,fcnt,hmin, bb);
[Qcb,fcnt,bb, warncb] = quadstep(f,c,b,fc,fe,fb,tol,fcnt,hmin, bb);
Q = Qac + Qcb;
warn = max(warnac,warncb);
end

