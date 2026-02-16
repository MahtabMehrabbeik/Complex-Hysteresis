clear all; close all; clc; warning off all

% settings
n = 2000;
p = 0.8*n;

% parameters
A = 1.5;
w = 0.01;
famp = 0;
dc = 1;

% initial state
init = 1;
init2 = -1;

% system
f = @(t,x) [-x^3+A*x+famp*sin(w*t)+dc];

% solving the system
[T,V] = fun(f,0,n,init);
[T2,V2] = fun(f,0,n,init2);

% remove transients
V = V(:,end-p+1:end);
T = T(end-p+1:end);
V2 = V2(:,end-p+1:end);
T2 = T2(end-p+1:end);

% assigning varibales
X = V(1,:);
X2 = V2(1,:);

figure
plot(T,X,'-','Color',[0 0 0.4],'LineWidth',1.2)
hold on
plot(T2,X2,'-','Color',[0.4 0 0],'LineWidth',1.2)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('n','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{n}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
% print('-djpeg','-r300','signal_dc=0.jpg')
