% Fabry-Perot fringes of a slab with index 3.5, compared with the Airy formula.
clear; close all; n = 3.5; d = 1;
[f,T,x,e] = fdtd_transmission([2 2+d n]);
Ta = 1./(1+((n^2-1)/(2*n))^2*sin(2*pi*n*d*f).^2); k = f < 0.6;
figure('Color','w','Position',[100 100 900 330]);
subplot(1,3,1); plot(x,sqrt(e),'LineWidth',1.5); xlabel('x (a)'); ylabel('index'); ylim([0 4]);
subplot(1,3,2:3); plot(f(k),Ta(k),'r','LineWidth',2.5); hold on; plot(f(k),T(k),'k.','MarkerSize',5);
grid on; xlabel('a/\lambda'); ylabel('transmission'); legend('Airy formula','FDTD'); saveas(gcf,'example.png');
