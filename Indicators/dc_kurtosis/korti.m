function [ y ] = korti( x,lag1 )
%UNTITLED2 Summary of this function goes here
%   Detailed explanation goes here
x=x-mean(x);
x=x/std(x);

lag2=floor(length(x)/lag1);
f1=reshape(x(1:lag1*lag2),lag1,lag2);
f2=kurtosis(f1');
% y=max(f2)
y=mean(f2);

end

