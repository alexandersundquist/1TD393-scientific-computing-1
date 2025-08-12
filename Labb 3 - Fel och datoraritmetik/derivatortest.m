function [] = derivatortest()
% derivatortest
% Utför ett test av felet vid numerisk beräkning av derivata i punkten x.
% Användaren kan välja 
% - framåtdifferens: f'(x) approximeras med (f(x+h) - f(x))/h
% eller
% - Centraldifferens: f'(x) approximeras med (f(x+h) - f(x-h))/2h
%
% I programmet används f(x) = exp(x) i punkten x=1 som testfunktion.
% Steglängden h varieras som h=10^-k, k=1,2,3,...,t där användaren
% ger värdet t.

% Beräkna exakt lösning i punkten x=1
x = 1;                                
fprim_exakt = exp(x);

% Öppna en enkel meny för att välja metod
val = menu('Välj numerisk deriveringsmetod:','Framåtdifferens (f(x+h)-f(x))/h',...
    'Centraldifferens (f(x+h)-f(x-h))/2h','Båda metoderna')


% Beräkna steglängder h och placera i en vektor
disp('Vi skapar en vektor med h-värden från 0.1 till 10^(-t)');
lagomStort = false;
while ~lagomStort
    t = input('Ge värde på t (t>1 och t<17): ');
    if (t < 1)
        disp('Du har gett för litet t. Välj ett större.');
        lagomStort = false;
    elseif (t > 16)
        disp('Du har gett för stort t. Välj ett mindre.');
        lagomStort = false;
    else
        lagomStort = true;
        h = 10.^[-1:-0.1:-t]; 
    end
end

% Beräkna numerisk derivata m h a funktionen ForwardDiff (framåtdifferens)
fprimF = ForwardDiff(@exp, x, h);
fprimC = CentralDiff(@exp, x, h);

% Beräkna det relativa felet mellan exakt och numerisk lösning
felF = abs(fprim_exakt - fprimF)./abs(fprim_exakt);
felC = abs(fprim_exakt - fprimC)./abs(fprim_exakt);

% Plotta felet (logaritmisk skala)
if val == 1
    loglog(h,felF);
    title('Relativt fel vid numerisk derivering med Framåtdifferens')
elseif val == 2
    loglog(h,felF);
    title('Relativt fel vid numerisk derivering med Centraldifferens')
else
    loglog(h,felF,'r--',h,felC,'b-.');
    legend('Framåtdifferens','Centraldifferens');
    title('Relativt fel vid numerisk derivering med två olika metoder');
end
xlabel('Steglängd h');
ylabel('Relativt fel')

% -------------------------
% Interna funktioner
% -------------------------

function fxprim = ForwardDiff(fx, x, h);
% fxprim = ForwardDiff(@fx, x);
% fxprim = ForwardDiff(@fx, x, h);
% Beräknar derivatan till funktionen fx i punkterna x med
% framåt differensapproximation och steglängd h. Steglängden h kan 
% utelämnas (då används h = 0.001). Funktionen fx måste defineras
% i en MATLAB-funktion fx(x) med inparameter x och funktionsvärdet
% som utparameter

if nargin<3
    h = 0.001;
end
%indh = find(h < 10*eps);
%h(indh) = 10*eps;
fxprim = (feval(fx,x+h) - feval(fx,x))./h;

% ------------------------

function fxprim = CentralDiff(fx, x, h);
% fxprim = CentralDiff(@fx, x);
% fxprim = CentralDiff(@fx, x, h);
% Beräknar derivatan till funktionen fx på i punkten x med
% central differensapproximation och steglängd h. Steglängden h kan 
% utelämnas (då används h = 0.001). Funktionen fx måste defineras
% i en MATLAB-funktion fx(x) med inparameter x och funktionsvärdet
% som utparameter

if nargin<3
    h = 0.001;
end
fxprim = (feval(fx,x+h) - feval(fx,x-h))./(2*h);