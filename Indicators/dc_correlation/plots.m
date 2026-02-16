clc, clear all, close all
warning off all

figure%('Position',[250.3134328358209,109.179104477612,899.1044776119405,482.1492537313433])

load Bif_forward.mat
scatter(param_mat, ploti_x, 0.1, 'MarkerEdgeColor','none', ...
    'MarkerFaceColor',[0 0 0.4], 'MarkerFaceAlpha',0.1)
hold on

yyaxis right
load indicator
plot(param_mat, abs(max_Auto_correlation), ':', 'Color',[1 0.6 0], 'LineWidth',1)

set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)

yyaxis left
xlabel('\alpha','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)

yyaxis right
ylabel('|\rho|','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)

% make both y-axes and x-axis black
ax = gca;
ax.XColor = [0 0 0];
ax.YAxis(1).Color = [0 0 0];
ax.YAxis(2).Color = [0 0 0];

axis tight
grid off
box on
print('-djpeg','-r300','Bifx_dc_f.jpg')

%%
clc, clear all, close all
warning off all

figure%('Position',[250.3134328358209,109.179104477612,899.1044776119405,482.1492537313433])

load Bif_backward.mat
scatter(param_mat, ploti_x, 0.1, 'MarkerEdgeColor','none', ...
    'MarkerFaceColor',[0.4 0 0], 'MarkerFaceAlpha',0.1)
hold on

yyaxis right
load indicator2
plot(param_mat, abs(max_Auto_correlation), ':', 'Color',[0 1 0.8], 'LineWidth',1)

set(gca,'FontName','Arial','FontAngle','normal','FontWeight','normal','FontSize',20)

yyaxis left
xlabel('\alpha','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)
ylabel('x_{inf}','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)

yyaxis right
ylabel('|\rho|','FontName','Arial','FontAngle','italic','FontWeight','normal','FontSize',22)

% make both y-axes and x-axis black
ax = gca;
ax.XColor = [0 0 0];
ax.YAxis(1).Color = [0 0 0];
ax.YAxis(2).Color = [0 0 0];

axis tight
grid off
box on
print('-djpeg','-r300','Bifx_dc_b.jpg')