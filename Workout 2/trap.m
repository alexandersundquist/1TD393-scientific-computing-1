function I = trap(func, a, b, n)
% trap: composite trapezoidal rule quadrature
%    I = trap(@func, a, b, n);
% Input:
%    func       = function to be integrated
%    a, b       = integration limits
%    n          = number of grid points
% Output:
%    I = integral estimate
h = (b-a)/(n-1);
x = linspace(a,b,n);
f = func(x);s = f(1);
for i = 2:n-1
    s = s + 2*f(i);
end
s = s + f(n);
I = h/2*s;
end