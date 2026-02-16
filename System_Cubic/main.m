clear all; close all; clc; warning off all

% parameters
A = 1.5;
w = 0.01;
famp = 0;
dc = 0;

% initial state
D = 1.5;
resul = 0.001;
x1 = -D:resul:+D;

% system: forced cubic map
f = @(x) [-x(1)^3+A*x(1)+famp*sin(w*x(2))+dc;
    1;];

% compute x_{n+1} over x_n for the chosen theta0
y = zeros(size(x1));
for k = 1:numel(x1)
    tmp = f([x1(k) 0]);
    y(k) = tmp(1);
end

figure
plot(zeros(length(x1)),x1,'--','Color',[0.9 0 0],'LineWidth',2)
hold on
plot(x1,zeros(length(x1)),'--','Color',[0.9 0 0],'LineWidth',2)
scatter(x1,y,10,'MarkerEdgeColor','none','MarkerFaceColor',[0 0.6 0.8],'MarkerFaceAlpha',0.2)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',18)
xlabel('x_{n}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',24)
ylabel('x_{n+1}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
grid off
box on
print('-djpeg','-r300','phase_dc=0.jpg')
