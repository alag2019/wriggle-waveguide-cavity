function l0 = bragg_wavelength(p,o)
%BRAGG_WAVELENGTH  Centre (um) of the stop band: 2*period*index = wavelength, mean wall period.
%   p as in wriggle_shape, o as in wriggle_spectrum
if nargin < 2, o = struct; end
d = struct('h',0.22,'nc',3.45,'ncl',1.45); k = fieldnames(d); for i = 1:3, if ~isfield(o,k{i}), o.(k{i}) = d.(k{i}); end, end
A = p.A*2*p.R/(2*p.R-1); l0 = fzero(@(l) 2*A*strip_index(p.w,o.h,l,o.nc,o.ncl)-l,2*A*[o.ncl o.nc]);
end
