clear all; close all; clc; warning off all

% parameters
A = 8.5;
B = 5.821;
w1 = 1.487;
w2 = 0.2223;
dc = 0;

% initial state
D = 10;
resul = 0.01;
x = -D:resul:+D;

% system: mRulkov
y = B*tanh(w1*x)-A*tanh(w2*x)+5*dc;

figure
plot(zeros(length(x)),x,'--','Color',[0.9 0 0],'LineWidth',2)
hold on
plot(x,zeros(length(x)),'--','Color',[0.9 0 0],'LineWidth',2)
scatter(x,y,10,'MarkerEdgeColor','none','MarkerFaceColor',[0 0.6 0.8],'MarkerFaceAlpha',0.2)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',18)
xlabel('x_{n}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',24)
ylabel('x_{n+1}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
grid off
box on
% print('-djpeg','-r300','phase_dc=-1.jpg')
