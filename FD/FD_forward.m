% function [FD,param_mat,initi] = FD_forward
clear all; close all; clc; warning off all

% settings
n = 2000;
p = 0.5*n;

% parameters
A = 8.5;
B = 5.821;
w1 = 1.487;
w2 = 0.2223;
% dc = 0;

% initial settings
Data = load("Bif_forward.mat");
initi = Data.initi;
param_mat = Data.param_mat;

% initial nan vector
FD = nan(1,length(param_mat));

kk = 0;
parfor i = 1:length(param_mat)
    dc = param_mat(i);
    init = initi(i);
    i

    % system
    f = @(x)(B*tanh(w1*x(1))-A*tanh(w2*x(1))+5*dc);

    % solving the system
    [~,V] = fun(f,0,n,init);
    
    % remove transients
    V = V(:,end-p+1:end);
    
    % assigning varibales
    X = V(1,:);
    
    FD(i) = Fractal_Leibovich_Toth(X);
end
save FD_forward FD param_mat

figure
plot(param_mat,FD,'-','MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerSize',0.1)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',18)
xlabel('dc','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',24)
ylabel('FD','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
% end
