clear all; close all; clc; warning off all


figure
load Bif_forward.mat
% ploti_x(:,(param_mat < -0.1356) | (param_mat > 0.1356)) = nan;
% scatter(param_mat,ploti_x,0.1,'MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerFaceAlpha',0.1)
% hold on
% load Bif_backward.mat
ploti_x2 = ploti_x;
% % ploti_x(:,(param_mat < -0.1356) | (param_mat > 0.1356)) = nan;
% scatter(param_mat,ploti_x,0.1,'MarkerEdgeColor','none','MarkerFaceColor',[0.4 0 0],'MarkerFaceAlpha',0.1)
% % ploti_x(:,(param_mat > -0.1356) | (param_mat < 0.1356)) = nan;
scatter(param_mat,ploti_x2,0.2,'MarkerEdgeColor','none','MarkerFaceColor',[0 0.4 0],'MarkerFaceAlpha',0.1)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('\alpha','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
grid off
box on
% print('-djpeg','-r300','Bifx_dc.jpg')

