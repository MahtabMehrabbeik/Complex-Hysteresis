function [LEs,param_mat] = LEs_backward
% clear all; close all; clc; warning off all

% settings
dim = 1;
n = 2000;

% parameters
A = 8.5;
B = 5.821;
w1 = 1.487;
% w2 = 0.2223;
dc = 0;

% initial states
data = load("Bif_backward.mat");
init = data.initi;

% parameter vector
param_mat = data.param_mat;

LEs = nan(dim,length(param_mat));

kk = 0;
for param = param_mat
    kk = kk+1
    w2 = param;

   [~,Res] = lyapunov(dim,0,n,init(kk),A,B,w1,w2,dc);
   LEs(:,kk) = Res(end,:);
end
save LEs_backward LEs param_mat

figure
plot (param_mat,zeros(length(param_mat),1),'--','Color',[0.4 0.4 0.4],'LineWidth',2.5)
hold on
plot(param_mat,LEs,'-','Color',[0 0.4 0], 'LineWidth',1.5)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',18)
xlabel('w_2','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',24)
ylabel('LEs','FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',22)
axis tight
end