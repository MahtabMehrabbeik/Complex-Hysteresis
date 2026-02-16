clear all; close all; clc; warning off all

% settings
n = 2000;
p = 0.08*n;

% parameters
A = 8.5;
B = 5.821;
w1 = 1.487;
w2 = 0.2223;
dc = 0;

% initial state
init = 0.1;
init2 = -0.1;

% system
f = @(x)(B*tanh(w1*x(1))-A*tanh(w2*x(1))+5*dc);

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
