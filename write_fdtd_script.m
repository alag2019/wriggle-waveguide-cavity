function write_fdtd_script(file,s,lam0,dlam,o)
%WRITE_FDTD_SCRIPT  Lumerical FDTD script for the full three-dimensional quality factor.
%   file name (.lsf), s from wriggle_shape, lam0 centre and dlam span of the dipole (um)
%   o.h height (0.22), o.nc (3.45), o.ncl (1.45), o.time simulation time (fs, 16000)
%   The script draws the guide, places a dipole and a Qanalysis group and saves the project.
if nargin < 5, o = struct; end
d = struct('h',0.22,'nc',3.45,'ncl',1.45,'time',16000); k = fieldnames(d); for i = 1:4, if ~isfield(o,k{i}), o.(k{i}) = d.(k{i}); end, end
f = fopen(file,'w'); assert(f > 0,'cannot write %s',file); c = onCleanup(@() fclose(f)); w = s.p.w; L = s.L; P = @(varargin) fprintf(f,varargin{:}); [~,nm] = fileparts(file);
P('# Wriggle waveguide written by write_fdtd_script.m, lengths in m\nnewproject;\num = 1e-6;\n');
for x = [-1 1], P('addrect; set("name","lead"); set("x",%.6f*um); set("x span",2*um); set("y",0); set("y span",%.6f*um); set("z",0); set("z span",%.4f*um); set("index",%.5f);\n',x*(L/2+1),w,o.h,o.nc); end
P('v = matrix(%d,2);\n',size(s.xy,1)); for i = 1:size(s.xy,1), P('v(%d,1:2) = [%.6f,%.6f];\n',i,s.xy(i,:)); end
P('addpoly; set("name","wriggle"); set("x",0); set("y",0); set("z",0); set("vertices",v*um); set("z span",%.4f*um); set("index",%.5f);\n',o.h,o.nc);
P('addfdtd; set("dimension","3D"); set("x",0); set("x span",%.6f*um); set("y",0); set("y span",%.6f*um); set("z",0); set("z span",%.6f*um); set("background index",%.5f); set("simulation time",%g*1e-15); set("mesh accuracy",2);\n',L+2,6*w,6*o.h,o.ncl,o.time);
P('addmesh; set("name","fine_mesh"); set("x",0); set("x span",%.6f*um); set("y",0); set("y span",%.6f*um); set("z",0); set("z span",%.4f*um); set("dx",0.01*um); set("dy",0.01*um); set("dz",0.02*um);\n',L+2,2*w,o.h);
P('adddipole; set("name","dipole_source"); set("x",0); set("y",0); set("z",0); set("theta",90); set("phi",90); set("center wavelength",%.6f*um); set("wavelength span",%.6f*um);\n',lam0,dlam);
P('addobject("Qanalysis"); set("name","Qanalysis"); set("nx",1); set("ny",1); set("nz",1); set("x",0.02*um); set("y",0.02*um); set("z",0.025*um); set("x span",0); set("y span",0); set("z span",0); set("number resonances",2); set("make plots",0);\n');
P('save("%s");\nrun;\nrunanalysis;\nr = getresult("Qanalysis","Q");\n?r;\n',nm);
end
