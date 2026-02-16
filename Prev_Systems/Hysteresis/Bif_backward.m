function [ploti_x,param_mat,initi] = Bif_backward
% clear all; close all; clc; warning off all
run_time = 2000;
p = 0.8;

init = 1;
deltaT = 0.1;
% Er = 1e-3;
% options = odeset('RelTol',Er,'AbsTol',[Er]);

% system parameters
r = 1;
K = 10;
h = 1;
% c = 2;

param_min = 1;
param_max =  3;
resul = (param_max-param_min)/5000;
param_mat = param_max:-resul:param_min;

ploti_x = nan(4000,length(param_mat));
initi = nan(length(param_mat),1);

kk = 0;
for param = param_mat
    kk = kk+1
    c = param;
    initi(kk,:) = init;

    % system
    f = @(t,x) [r*x(1).*(1 - x(1)./K) - (c*x(1).^2)./(x(1).^2 + h.^2)]; 
    
%     [~,V] = ode45(f,[0 run_time],init,options);
    [~,V] = rk4(f,0,run_time,deltaT,init);
    
    sizi = size(V,1);
    X = V(floor(sizi*p)+1:end,1);    

    x_peak = X(end);%findpeaks(X);
    ploti_x(1:length(x_peak),kk) = x_peak;

    init = [X(end)];
end
save Bif_backward ploti_x param_mat initi

figure
plot(param_mat,ploti_x','o','color',[0 0 0.4],'MarkerSize',2)
set(gca,'FontName','Arial','FontSize',20)
xlabel('a','FontName','Arial','FontSize',22)
ylabel('x_{m}','FontName','Arial','FontSize',22)
axis tight
end
