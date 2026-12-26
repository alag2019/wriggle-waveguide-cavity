function s = wriggle_shape(p)
%WRIGGLE_SHAPE  Outline of a strip waveguide whose two side walls carry different periods.
%   Lengths in um. p.w mean width, p.A period of the upper wall, p.R integer: the lower wall has
%   the period A*R/(R-1), so the pattern repeats after R*A; p.e1 wall modulation (amplitude 2*e1)
%   p.cells number of repeats (length = cells*R*A), p.phase phase of the lower wall (rad, 0):
%   0 puts the strongest corrugation in the centre, pi puts the node there (cavity)
%   p.type 'wriggle' (default) or 'chirp': symmetric walls, width = w + es*x*sin(2*pi*x/A)
%   with p.es slope (dimensionless). s.x, s.up, s.low wall lines, s.width, s.xy closed polygon
d = struct('type','wriggle','phase',0,'cells',1,'points',40,'es',0); k = fieldnames(d); for i = 1:numel(k), if ~isfield(p,k{i}), p.(k{i}) = d.(k{i}); end, end
L = p.cells*p.R*p.A; s.x = linspace(-L/2,L/2,round(L/p.A*p.points)+1); G = 2*pi/p.A;
if strcmp(p.type,'chirp'), b = p.w+p.es*s.x.*sin(G*s.x); s.up = b/2; s.low = -b/2;
else, s.up = p.w/2+2*p.e1*cos(G*s.x); s.low = -p.w/2-2*p.e1*cos(G*(p.R-1)/p.R*s.x+p.phase); end
s.width = s.up-s.low; assert(all(s.width > 0),'the walls cross: reduce the modulation'); s.L = L; s.p = p; s.xy = [s.x.' s.up.'; flip(s.x).' flip(s.low).'];
end
