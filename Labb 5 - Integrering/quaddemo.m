function [intt, ints, h, intkorr] = quaddemo(f, a, b, intervall)
    % quaddemo
    % Anrop:
    % [T, S, h, Q] = quaddemo(@func, a, b, AntalIntervall); eller
    % [T, S, h, Q] = quaddemo(@(x) func(x), a, b, AntalIntervall);
    % Beräknar integralen till den integrand som definieras i func på
    % intervallet a till b med Trapetsmetoden respektive Simpsons metod.
    % Integralen delas in i ett antal delintervall som ges av AntalIntervall.
    % Om antalet delintervall inte är för stort ritas en figur upp.
    %
    % Om integranden innehåller extraparametrar p1, p2, etc blir anropet
    % [T, S, h, Q] = quaddemo(@(x) func(x,p1,p2,...), a, b, AntalIntervall)
    %
    % Inparametrar:
    %   func - integranden f(x) definieras i en funktion f = func(x) alternativt
    %   f = func(x,p1,p2,...) där p1, p2 etc är eventuella parametrar. Den måste
    %   klara av vektorvärda indata x. Använd alltså '.*',' ./', '.^' etc.
    %   a, b - undre resp övre integralgränser
    %   AntalIntervall - Antalet beräkningsintervall för Trapets resp Simpson.
    %   Måste vara ett jämnt tal eftersom Simpson kräver dubbelintervall.
    %   p1, p2 - Eventuella extraparametrar till integranden. Kan utel�mnas.
    % Utparametrar (alla utparametrar valfria):
    %   T - integralens värde med trapetsmetoden
    %   S - integralens värde med simpsons metod
    %   h - steglängd som använts i beräkningarna
    %   Q - "korrekt" integralvärde, dvs inte korrekt på riktigt, men
    %   beräknat med MATLABs integral och med en noggranhet på 1.e-10

    % Stefan Pålsson, 2004. Uppdaterad 2015 och 2016.

    % För att fplot ska fungera, lägg till (x) om funktionshandtaget saknar
    % parameter, t ex @func ändras till @(x) func(x). Detta tycks vara ett problem i
    % v. 2016 och framåt
    fstr = func2str(f);
    if ~strcmp(fstr(end),')')
        f = str2func(['@(x)',fstr,'(x)']);
    end

    % St�ng alla eventuella figurf�nster
    close all;

    disp(' ------ ');
    maxintervall = 50;

    % Justera antalet intervall s� att det passar Simpson
    if (rem(intervall,2) ~= 0)
        intervall = intervall + 1;
        disp(['Simpson kr�ver j�mnt antal intervall. Antalet intervall �ndras till ',...
            num2str(intervall)]);
    end

    % "Exakt" l�sning
    tolerans = 1.e-10;
    intkorr = integral(f, a, b, 'RelTol',tolerans);

    % Ber�kningspunkter, funktionsevalueringar, stegl�ngd
    x = linspace(a, b, intervall+1);
    fx = f(x);
    h = (b-a)/intervall;

    % Ber�kna integraler med de tv� olika metoderna
    intt = trapets(fx, h);
    ints = simpson(fx, h);

    % Ber�kna fel (anv�nder Matlabs integral som "exakt" v�rde
    if abs(intkorr) > eps
        felt = abs(intkorr - intt)/abs(intkorr);
        fels = abs(intkorr - ints)/abs(intkorr);
    else
        felt = abs(intkorr - intt);
        fels = abs(intkorr - ints);
    end


    % Utskrifter
    printResults(intkorr, intt, ints, felt, fels)

    % Rita figurer om antalet intervall <= maxintervall
    if intervall <= maxintervall
        plotResults(f, x, a, b);
    else
        disp('');
        disp('Figurer  ritas inte ut. F�r m�nga intervall.')
    end
end

function printResults(intkorr, intt, ints, felt, fels)
    disp(' ')
    disp([' Integralens värde, Trapetsmetoden: ', num2str(intt),', Relativt fel: ',num2str(felt)]);
    disp([' Integralens värde, Simpsons metod: ', num2str(ints),', Relativt fel: ',num2str(fels)]);
    disp([' Exakt värrde:                       ', num2str(intkorr)]);

    disp(' ')
    disp('OBS! Exakt värde är beräknat med MATLABs inbyggda funktion');
    disp('integral och är inte det analytiskt exakta värdet.');
end

function plotResults(f, x, a, b)
    blue = [0.000 0.447 0.741];
    red = [ 0.9250    0.6625    0.5490];

    fx = f(x);
    h = x(2)-x(1);

    fh = figure();
    fh.Position(3) = fh.Position(3)*2;

    % Ritar upp approximationen enligt Trapetsmetoden
    subplot(1,2,1);
    title(['Beräkning med Trapetsmetoden, steglängd: ' num2str(h)]);
    line([x(1) x(length(x))],[0 0], 'Color', blue, 'LineWidth', 1.5);
    for i = 1:length(x)
        line([x(i) x(i)],[0 fx(i)], 'Color', blue, 'LineWidth', 1.5);
        if i < length(x)
            line([x(i) x(i+1)],[fx(i) fx(i+1)], 'Color', blue, 'LineWidth', 1.5);
        end
    end

    % Ritar den verkliga funktionen
    hold on
    ph = fplot(f, [a b], 'Color', red, 'LineWidth', 3);
    hold off
    uistack(ph,'bottom')

    xlim([x(1) x(end)])
    xlabel('x')
    ylabel('f(x)')

    % Ritar upp approximationen enligt Simpsons metod
    subplot(1,2,2)
    title(['Beräkning med Simpsons metod, steglängd: ' num2str(h)])
    line([x(1) x(length(x))],[0 0], 'Color', blue, 'LineWidth', 1.5);
    for i = 1:2:length(x)
        line([x(i) x(i)],[0 fx(i)], 'Color', blue, 'LineWidth', 1.5);
        if i < length(x)-1
            line([x(i+1) x(i+1)],[0 fx(i+1)],'LineStyle',':', 'Color', blue, 'LineWidth', 1.5);
            p = polyfit(x(i:i+2),fx(i:i+2),2);
            xtemp = linspace(x(i),x(i+2));
            ytemp = polyval(p, xtemp);
            line(xtemp,ytemp, 'Color', blue, 'LineWidth', 1.5);
        end
    end

   % Ritar den verkliga funktionen
    hold on
    ph = fplot(f, [a b], 'Color', red, 'LineWidth', 3);
    hold off
    uistack(ph,'bottom')

    xlim([x(1) x(end)])
    xlabel('x')
    ylabel('f(x)')
end

function intt = trapets(fx,h)
    % Ber�knar integral med Trapetsmetoden
    vikter = 2*ones(1,length(fx));
    vikter(1) = 1;
    vikter(length(fx)) = 1;
    intt = (h/2)*vikter*fx';
end

function ints = simpson(fx,h)
    % Ber�knar integral med Simpsons metod
    vikter = 2*ones(1,length(fx));
    vikter(1) = 1;
    vikter(length(fx)) = 1;
    vikter(2:2:length(fx)-1) = 4;
    ints = (h/3)*vikter*fx';
end


