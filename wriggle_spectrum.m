function [T,R] = wriggle_spectrum(s,lam,o)
%WRIGGLE_SPECTRUM  Quick one-dimensional estimate of transmission T and reflection R.
%   s from wriggle_shape, lam wavelengths (um), o.h height (0.22), o.nc (3.45), o.ncl (1.45)
%   The guide is cut into thin slices, each with the effective index of its local width.
%   Side-wall scattering, bending of the axis and out-of-plane loss are not included.
if nargin < 3, o = struct; end
if ~isfield(o,'h'), o.h = 0.22; end, if ~isfield(o,'nc'), o.nc = 3.45; end, if ~isfield(o,'ncl'), o.ncl = 1.45; end
w = (s.width(1:end-1)+s.width(2:end))/2; dx = diff(s.x); g = linspace(min(w)-1e-6,max(w)+1e-6,60); T = 0*lam; R = T;
for i = 1:numel(lam)
    n = interp1(g,strip_index(g,o.h,lam(i),o.nc,o.ncl),w,'pchip'); n0 = strip_index(s.p.w,o.h,lam(i),o.nc,o.ncl); a = 1; b = n0; k = 2*pi/lam(i);
    for j = numel(n):-1:1, c = cos(k*n(j)*dx(j)); q = 1i*sin(k*n(j)*dx(j)); [a,b] = deal(a*c-b*q/n(j),b*c-a*q*n(j)); end      % field and derivative, right to left
    R(i) = abs((n0*a-b)/(n0*a+b))^2; T(i) = abs(2*n0/(n0*a+b))^2;
end
end
