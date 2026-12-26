function [l0,Q,Tm] = find_resonance(s,range,o)
%FIND_RESONANCE  Narrowest transmission peak inside a stop band, by repeated zooming.
%   range [min max] wavelength (um) inside the stop band. l0 peak (um), Q = l0/FWHM, Tm height
if nargin < 3, o = struct; end
lam = linspace(range(1),range(2),801); T = wriggle_spectrum(s,lam,o); [~,i] = max(T(2:end-1)); i = i+1;
for z = 1:8
    h = T(i)/2; a = find(T(1:i) < h,1,'last'); b = i-1+find(T(i:end) < h,1); d = lam(2)-lam(1); if isempty(a) || isempty(b), Q = NaN; break, end
    fw = interp1(T(b-1:b),lam(b-1:b),h)-interp1(T(a:a+1),lam(a:a+1),h); Q = lam(i)/fw; if fw > 40*d, break, end
    r = max(5*fw,4*d); lam = linspace(lam(i)-r,lam(i)+r,201); T = wriggle_spectrum(s,lam,o); [~,i] = max(T);
end
l0 = lam(i); Tm = T(i);
end
