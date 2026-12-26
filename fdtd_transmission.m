function [f,T,x,epsr] = fdtd_transmission(slabs,p)
%FDTD_TRANSMISSION  1D FDTD transmission spectrum of dielectric slabs in vacuum.
%   slabs  [x_start, x_end, index] one row per slab (any length unit)
%   p.length domain (default 5), p.dx cell (0.005), p.steps time steps (10*N)
%   p.source, p.detector positions (0.75 and length-1)
%   f = 1/lambda in the same length unit, T = power transmission
%   Two runs are made (empty and with slabs); T is the ratio of their spectra.
d = struct('length',5,'dx',0.005,'steps',[],'source',0.75,'detector',[]);
if nargin < 2, p = struct(); end
for q = fieldnames(d)', if ~isfield(p,q{1}), p.(q{1}) = d.(q{1}); end, end
N = round(p.length/p.dx); if isempty(p.steps), p.steps = 10*N; end
if isempty(p.detector), p.detector = p.length-1; end
x = (0:N-1)*p.dx; epsr = ones(1,N);
for j = 1:size(slabs,1)
    epsr(round(slabs(j,1)/p.dx)+1:round(slabs(j,2)/p.dx)) = slabs(j,3)^2;
end
is = round(p.source/p.dx)+1; id = round(p.detector/p.dx)+1;
assert(epsr(is) == 1 && epsr(id) == 1 && epsr(1) == 1 && epsr(N) == 1,'source, detector and edges must lie in vacuum');
E1 = march(ones(1,N),is,id,p.steps); E2 = march(epsr,is,id,p.steps);
n = 4*p.steps; f = (0:n-1)/n/p.dx; keep = f > 0 & f < 0.01/p.dx;
F1 = fft(E1,n); F2 = fft(E2,n); T = abs(F2(keep)./F1(keep)).^2; f = f(keep);
end
function rec = march(epsr,is,id,steps)
% Magic time step (c*dt = dx): vacuum is dispersion-free and E(1)=E(2), H(N)=H(N-1) absorb exactly.
N = numel(epsr); E = zeros(1,N); H = E; rec = zeros(1,steps); z = 376.730313668;
for t = 1:steps
    H(N) = H(N-1); H(1:N-1) = H(1:N-1)+diff(E)/z;
    E(1) = E(2);   E(2:N) = E(2:N)+diff(H)*z./epsr(2:N);
    E(is) = E(is)+exp(-((t-100)/20)^2);
    rec(t) = E(id);
end
end
