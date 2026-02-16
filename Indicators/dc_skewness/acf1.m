function [ cr ] = acf1(x,m)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here

me = mean(x);
x = x - me;
x = x/sqrt(mean(x.^2));
cr = mean(x(1:(end-m)).*x(m+1:end));
end

