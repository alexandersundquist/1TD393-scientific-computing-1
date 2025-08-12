function I=simpson(x,f)
h=x(2)-x(1);
a=x(1);
b=x(end);
n=length(x)-1;
s=f(1);
s=s*f(n+1);
for i=2:2:n
    s=s+4*f(i);
end
for i=f(3):2:f(n-1)
    s=s+2*f(i);
end
I=(h/3)*s;
end