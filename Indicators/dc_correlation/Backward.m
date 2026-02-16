clc, clear all, close all
gozar = 0;
main = 2000;
lag_samples = 100;
if lag_samples >=main
    Errrrrrrror
end

A = 8.5;
B = 5.821;
w1 = 1.487;
w2 = 0.2223;

rasm = 50;
N1 = gozar+main;

% Amin = 3.827;
% Amax = 3.8285;
% resul = 0.000001;
% % Amin = 3.9;
% % Amax = 4;
% % resul = 0.001;
%
% Amin = 3.8;
% Amax = 3.84;
% resul = 0.00001;

rmin = -1.5;
rmax = 1.5;
% resul = 0.0001;
resul = (rmax-rmin)./5000;

% % % % rmin = 2.585;
% % % % rmax = 2.605;
% % % % resul = 0.000001;
% % % % % resul = 0.0001;

ploti = [];
% lyapunov = [];
max_Auto_correlation = [];
laggg = [];
AA = [];
init = 0.1;
ii=0;
bb=10;
for r = rmax:-resul:rmin
% for r = rmax:-resul:rmin
    ii=ii+1;
    z(1) = rand;
    z(1) = init;
    
    dc = r;     
    
    for n = 1:N1
        z(n+1) = B*tanh(w1*z(n))-A*tanh(w2*z(n))+5*dc;
        
    end
    
    init = z(end);
    
    
    ploti = [ploti z(end-rasm+1:end)'];
    AA = [AA dc];
%     Auto_correlation = acf(z(200:end)',lag_samples);
    Auto_correlation = Period_Finder( z(200:end)',lag_samples);
    [maxi lagi] =  max(Auto_correlation);
    laggg = [laggg lagi];
    nn = 0:length(z)/lagi;
    Auto_correlation = [];
    for ss = 1:lagi
        sel = nn*lagi+ss;
        mnm = z(sel(1:end-1));
        Auto_correlation(ss) = acf1(mnm',1);
    end
    %     [maxi lagi2] =  max(Auto_correlation);
    maxi = mean(Auto_correlation);
    max_Auto_correlation  = [max_Auto_correlation maxi];
    
end
%
save indicator2 max_Auto_correlation

figure(1)
plot(AA,.1*ploti(43:50,:),'og','MarkerEdgeColor','g','MarkerFaceColor','g','MarkerSize',2)
hold on
plot(AA,.1*ploti(43:50,:),'ob','MarkerEdgeColor','b','MarkerFaceColor','b','MarkerSize',1)

xlabel('r','FontName','Times New Roman','FontSize',32)
ylabel('pupulation biomass','FontName','Times New Roman','FontSize',32)
% xlim([rmin rmax])

% figure(2)
hold on
plot(AA,abs(max_Auto_correlation),'-or','MarkerEdgeColor','r','MarkerFaceColor','r','MarkerSize',2)
xlabel('r','FontName','Times New Roman','FontSize',32)
ylabel('Auto correlation','FontName','Times New Roman','FontSize',32)
% axis([Amin Amax 0 1])
% [megh,ja] = findpeaks (max_Auto_correlation);
% hold on
% plot(AA(ja),megh,'Om','MarkerSize',10)
% % %  plot(AA,.95*ones(size(AA)),'--k','markersize',30)
%%
figure(2)
plot(AA,.1*ploti(43:50,:),'og','MarkerEdgeColor','g','MarkerFaceColor','g','MarkerSize',2)
hold on
plot(AA,.1*ploti(43:50,:),'ob','MarkerEdgeColor','b','MarkerFaceColor','b','MarkerSize',1)

xlabel('r','FontName','Times New Roman','FontSize',20)
ylabel('X_i_n_f','FontName','Times New Roman','FontSize',24)
xlim([rmin rmax])

% figure(2)
hold on
plot(AA,(max_Auto_correlation),'-or','MarkerEdgeColor','r','MarkerFaceColor','r','MarkerSize',2)
xlabel('r','FontName','Times New Roman','FontSize',20)
ylabel('Auto correlation','FontName','Times New Roman','FontSize',24)
% axis([Amin Amax 0 1])
% [megh,ja] = findpeaks (max_Auto_correlation);
% hold on
% plot(AA(ja),megh,'Om','MarkerSize',10)

figure
plot(AA,laggg,'-ob','MarkerEdgeColor','b','MarkerFaceColor','b','MarkerSize',2)
xlim([rmin rmax])
xlabel('r','FontName','Times New Roman','FontSize',32)
ylabel('Estimated period with threshold','FontName','Times New Roman','FontSize',32)

set(gca,'FontName','Times New Roman','FontWeight','bold','FontSize',24);
alldatacursors = findall(gcf,'type','hggroup')
set(alldatacursors,'FontSize',18)
set(alldatacursors,'FontName','Times')