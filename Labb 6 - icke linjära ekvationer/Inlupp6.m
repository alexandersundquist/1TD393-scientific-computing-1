%Skapar en vektor av Reynoldstal och en tom vektor för friktionstalen
Re = 10^4:500:10^5;
friktion = zeros(size(Re));

%Loop för att bestämma friktionsfaktorn vid olika Reynoldstal

for i = 1:length(Re)
    friktion(i) = fzero(@(f) friktionsfaktor(Re(i),f), [10^-6 1]);
end

%Plottar Reynoldstalen mot friktionsfaktorerna
plot(Re, friktion);
xlabel("Reynoldstal")
ylabel("Friktionsfaktor")