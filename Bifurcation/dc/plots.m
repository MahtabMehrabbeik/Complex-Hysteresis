clear all; close all; clc; warning off all


figure('Position',[250.3134328358209,109.179104477612,899.1044776119405,482.1492537313433])
load Bif_forward.mat
scatter(param_mat,ploti_x,0.2,'MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerFaceAlpha',0.1)
hold on
load Bif_backward.mat
scatter(param_mat,ploti_x,0.2,'MarkerEdgeColor','none','MarkerFaceColor',[0.4 0 0],'MarkerFaceAlpha',0.1)
ploti_x(:,abs(param_mat)<0.5076) = nan;
scatter(param_mat,ploti_x,0.8,'MarkerEdgeColor','none','MarkerFaceColor',[0 0.4 0],'MarkerFaceAlpha',0.1)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('\alpha','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
grid off
box on
% print('-djpeg','-r300','Bifx_dc.jpg')

