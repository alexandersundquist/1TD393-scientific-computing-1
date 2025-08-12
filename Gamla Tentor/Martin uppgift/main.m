%Parametrar
m = 50:5:150;
c = 12;
g = 9.81;

%Startvärden
a = 0;
startgissning = 2;

%Fallen sträcka
s = 100;

%Tidsvektor
t_vec = zeros(size(m));

%Tar fram tiden det tar att falla s (m)
%T är tiden det tar att falla en viss sträcka i fallHastighetIntegral
for i = 1:length(m)
    t_vec(i) = fzero(@(T)fallHastighetIntegral(a,T,g,m(i),c)-s,startgissning);
end

plot(m, t_vec);
xlabel('massa(kg)');
ylabel('falltid(s)');