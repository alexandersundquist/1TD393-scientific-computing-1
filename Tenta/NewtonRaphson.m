function x=NewtonRaphson(f,fp,x0,tol)
e=2*tol;
x=x0;
while e>tol
    x_new=x-f(x)/fp(x);
    e=abs(x_new-x);
    x=x_new;
    
end
end