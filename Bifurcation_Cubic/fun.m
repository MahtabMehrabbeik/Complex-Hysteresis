function [t,w]=fun(f,tBegin,run_time,init)
deltaT = 1;
samples = floor((run_time-tBegin)/deltaT);
w=nan(length(init),samples+1);
t=nan(1,samples+1);
t(1) = tBegin;
w(:,1) = init;    

for i = 1:samples
   w(:,i+1) = f(t(i),w(:,i));
   t(i+1) = tBegin + i*deltaT;
end
end




   