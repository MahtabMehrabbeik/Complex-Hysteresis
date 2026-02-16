function [ploti_x,param_mat,initi] = Bif_backward
% clear all; close all; clc; warning off all

% settings
n = 2000;
p = 0.5*n;

% parameters
A = 8.5;
B = 5.821;
w1 = 1.487;
% w2 = 0.2223;
dc = 0;

% initial state
init = -0.1;

% parameter vector
param_min = 0.09;
param_max = 0.75;
resul = (param_max-param_min)/5000;
param_mat = param_max:-resul:param_min;

% initial nan vector
ploti_x = nan(p,length(param_mat));
initi = nan(length(param_mat),1);

kk = 0;
for param = param_mat
    kk = kk+1;
    w2 = param;
    initi(kk,:) = init;

    % system
    f = @(x)(B*tanh(w1*x(1))-A*tanh(w2*x(1))+5*dc);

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
plot(param_mat,ploti_x,'o','MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerSize',0.1)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',18)
xlabel('w_2','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',24)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
end
