%Skript som går över en talföljd på formen ai=1.5a(i-1)-a(i-2) och utför
%en utskrift när ett tal i följden är större än 1

%Begynnelsevärden (ai2 ses som a(i-2) och ai1 ses som a(i-1))
ai2 = 0.1;
ai1 = 0.8;

%Antal tal som ska kollas
n = 50;

%Loop som går över talföljden och skriver ut när ett tal är större än 1
for i = 3:n
    ai = 1.5*ai1-ai2;
    if ai >= 1
        disp(['Tal nummer ', num2str(i), ' är större än 1']);
    end
    ai2 = ai1;
    ai1 = ai;
    
end