n = 3.5; [f,T] = fdtd_transmission([2 3 n],struct('dx',0.005,'steps',40000)); k = f > 0.005 & f < 0.4;
Ta = 1./(1+((n^2-1)/(2*n))^2*sin(2*pi*n*f).^2);
assert(max(abs(T(k)-Ta(k))) < 0.03,'Airy: %g',max(abs(T(k)-Ta(k))));
[f,T] = fdtd_transmission(zeros(0,3)); assert(max(abs(T(f < 1)-1)) < 1e-9,'empty domain');
[f,T] = fdtd_transmission([2 2.5 2; 3 3.5 2],struct('steps',20000)); assert(max(T(f<0.5)) < 1.01,'T <= 1');
disp('PASS fdtd-1d-slab-transmission');
