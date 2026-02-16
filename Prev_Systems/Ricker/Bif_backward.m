function [ploti_x,param_mat,initi] = Bif_backward
% clear all; close all; clc; warning off all

% settings
n = 2000;
p = 0.5*n;

% parameters
% r = 2.7;
K = 10;
h = 0.75;
F = 1;

% initial state
init = 0.1;

% parameter vector
param_min = 0;
param_max = 2.8;
resul = (param_max-param_min)/5000;
param_mat = param_max:-resul:param_min;

% initial nan vector
ploti_x = nan(p,length(param_mat));
initi = nan(length(param_mat),1);

kk = 0;
for param = param_mat
    kk = kk+1;
    r = param;
    initi(kk) = init;

    % system
    f = @(x)(x(1)*exp(r-(r/K)*x(1))-F*(x(1)^2/(x(1)^2+h^2)));

    % solving the system
    [~,V] = fun(f,0,n,init);
    
    % remove transients
    V = V(:,end-p+1:end);
    
    % assigning varibales
    X = V(1,:);
    
    ploti_x(1:length(X),kk) = X;

    init = X(end);
end
save Bif_backward ploti_x param_mat initi

figure
plot(param_mat,ploti_x,'o','MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerSize',0.5)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',18)
xlabel('r','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',24)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
end
