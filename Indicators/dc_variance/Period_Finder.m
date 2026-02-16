function [ cr ] = Period_Finder( x,Lag )
Tr = 0.001;
for m=1:Lag
    cr(m) = acf1(x,m);
    if (abs(std(x))<Tr)||(cr(m)*10^7>.99999*10^7)||(cr(m)>1)
%     if (abs(std(x))<Tr)||(cr(m)*10^7>.99999999*10^7)||(cr(m)>1)
% % %     if (cr(m)*10^7>.99999999*10^7)||(cr(m)>1)
% if (abs(std(x))<Tr)
        cr(m) = 1;
    end
    
end
end

