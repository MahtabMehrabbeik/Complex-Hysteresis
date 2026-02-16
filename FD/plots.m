clear all; close all; clc; warning off all

figure('Position',[250.3134328358209,109.179104477612,899.1044776119405,482.1492537313433])
load FD_forward
plot (param_mat,zeros(length(param_mat),1),'--','Color',[0.4 0.4 0.4],'LineWidth',2.5)
hold on
plot(param_mat,FD,'-','Color',[0 0 0.4], 'LineWidth',1.5)
load FD_backward
plot(param_mat,FD,'-','Color',[0.4 0 0], 'LineWidth',1.5)
FD(:,abs(param_mat)<0.5076) = nan;
plot(param_mat,FD,'-','Color',[0 0.4 0], 'LineWidth',1.5)
set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)
xlabel('\alpha','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('FD','FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',22)
axis tight
% print('-djpeg','-r300','FD_dc.jpg')
