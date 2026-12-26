function n = strip_index(width,h,lam,nc,ncl)
%STRIP_INDEX  Effective index of the fundamental TE-like mode of a strip (effective index method).
%   width (um, vector), h height, lam wavelength (um, scalar), nc core and ncl cladding index
v = even_mode(nc,ncl,h,lam,1); n = even_mode(v,ncl,width,lam,(v/ncl)^2);
end
function n = even_mode(n1,n2,d,lam,q)
% Lowest symmetric slab mode: tan(u) = q*g/u with u = kappa*d/2; bisection on u.
V = pi*d/lam*sqrt(n1^2-n2^2); lo = 0*d; hi = min(V,pi/2);
for i = 1:60, u = (lo+hi)/2; f = u.*sin(u)-q*sqrt(max(V.^2-u.^2,0)).*cos(u); lo(f < 0) = u(f < 0); hi(f >= 0) = u(f >= 0); end
n = sqrt(n1^2-((lo+hi)/2*lam./(pi*d)).^2);
end
