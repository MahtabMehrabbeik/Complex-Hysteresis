clear all; close all; clc; warning off all

figure
load LEs_forward
plot (param_mat,zeros(length(param_mat),1),'--','Color',[0.4 0.4 0.4],'LineWidth',2.5)
hold on
plot(param_mat,LEs,'-','Color',[0 0 0.4], 'LineWidth',1.5)
load LEs_backward
plot(param_mat,LEs,'-','Color',[0.4 0 0], 'LineWidth',1.5)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('w_[1}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('LE','FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',22)
axis tight
% print('-djpeg','-r300','LE_w1.jpg')
