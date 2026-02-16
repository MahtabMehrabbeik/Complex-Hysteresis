clear all; close all; clc; warning off all


figure
load Bif_forward.mat
ploti_x(:,(param_mat < 1.7875) | (param_mat > 2.604)) = nan;
plot(param_mat,ploti_x,'o','MarkerEdgeColor','none','MarkerFaceColor',[0 0 0.4],'MarkerSize',3)
hold on
load Bif_backward.mat
ploti_x2 = ploti_x;
ploti_x(:,(param_mat < 1.7875) | (param_mat > 2.604)) = nan;
plot(param_mat,ploti_x,'o','MarkerEdgeColor','none','MarkerFaceColor',[0.4 0 0],'MarkerSize',3)
ploti_x2(:,param_mat>1.7875 & param_mat<2.604) = nan;
plot(param_mat,ploti_x2,'o','MarkerEdgeColor','none','MarkerFaceColor',[0 0.4 0],'MarkerSize',2)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('c','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
axis tight
grid off
box on
% print('-djpeg','-r300','Bifx_c.jpg')

