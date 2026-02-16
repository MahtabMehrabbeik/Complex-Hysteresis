function [ y ] = varif( x ,lag1)
%UNTITLED3 Summary of this function goes here
%   Detailed explanation goes here
% lag1=8;
lag2=floor(length(x)/lag1);
f1=reshape(x(1:lag1*lag2),lag1,lag2);
f2=var(f1');
% y=max(f2)
y=mean(f2);
end

