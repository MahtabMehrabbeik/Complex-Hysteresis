clear all; close all; clc; warning off all


figure
load Bif_forward.mat
scatter(param_mat,ploti_x,0.1,'MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerFaceAlpha',0.1)
hold on
load Bif_backward.mat
scatter(param_mat,ploti_x,0.1,'MarkerEdgeColor','none','MarkerFaceColor',[0.4 0 0],'MarkerFaceAlpha',0.1)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('w_{1}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
grid off
box on
% print('-djpeg','-r300','Bifx_w1.jpg')

