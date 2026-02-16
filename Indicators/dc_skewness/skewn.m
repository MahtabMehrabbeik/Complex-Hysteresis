function [ y ] = skewn( x,lag1 )
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here
% lag1=100;
% lag2=10;
lag2=floor(length(x)/lag1);
% f1=reshape(x,lag1,lag2);
f1=reshape(x(1:lag1*lag2),lag1,lag2);
a=max(f1');
b=min(f1');
y=mean(a-b);

end

