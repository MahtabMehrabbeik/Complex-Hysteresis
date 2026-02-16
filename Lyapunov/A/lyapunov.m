function [Texp,Lexp]=lyapunov(n,tstart,tend,ystart,A,B,w1,w2,dc)

n1=n; n2=n1*(n1+1);

%  Number of steps
stept = 1;
nit = round((tend-tstart)/stept);

% Memory allocation
y=zeros(1,n2); cum=zeros(n1,1); y0=y;
gsc=cum; znorm=cum;

% Initial values
y(1:n)=ystart(:);

for i=1:n1 
    y((n1+1)*i)=1.0; 
end

t=tstart;

% variational equations
f = @(x) [B*tanh(w1*x(1))-A*tanh(w2*x(1))+5*dc;... % f(1)
     reshape([A*w2*(tanh(w2*x(1))^2-1)-B*w1*(tanh(w1*x(1))^2-1)]*[x(2)],1,1)]; % f(4:12) = Jacobian*variations


% Main loop
Lexp=nan(round((tend-tstart)/stept),n);
Texp=nan(round((tend-tstart)/stept),1);
for ITERLYAP=1:nit

    [~,Y]=fun(f,t,t+stept,y); Y=Y';
    t=t+stept;
    y=Y(size(Y,1),:);
    
    for i=1:n1
        for j=1:n1 
            y0(n1*i+j)=y(n1*j+i);
        end
    end
    
    % construct new orthonormal basis by gram-schmidt
    znorm(1)=0.0;
    for j=1:n1 
        znorm(1)=znorm(1)+y0(n1*j+1)^2; 
    end
    
    znorm(1)=sqrt(znorm(1));
    
    for j=1:n1 
        y0(n1*j+1)=y0(n1*j+1)/znorm(1); 
    end
    
    for j=2:n1
        for k=1:(j-1)
            gsc(k)=0.0;
            for l=1:n1 
                gsc(k)=gsc(k)+y0(n1*l+j)*y0(n1*l+k); 
            end
        end
        
        for k=1:n1
            for l=1:(j-1)
                y0(n1*k+j)=y0(n1*k+j)-gsc(l)*y0(n1*k+l);
            end
        end
        
        znorm(j)=0.0;
        for k=1:n1 
            znorm(j)=znorm(j)+y0(n1*k+j)^2; 
        end
        znorm(j)=sqrt(znorm(j));
        
        for k=1:n1 
            y0(n1*k+j)=y0(n1*k+j)/znorm(j); 
        end
    end
    
    % update running vector magnitudes
    lp=nan(1,n1);
    for k=1:n1 
        cum(k)=cum(k)+log(znorm(k)); 
    end
    
    % normalize exponent
    for k=1:n1
        lp(k)=cum(k)/(t-tstart);
    end
    
    % Output modification
    Lexp(ITERLYAP,:)=lp;
    Texp(ITERLYAP,1)=t; 
    
    for i=1:n1
        for j=1:n1
            y(n1*j+i)=y0(n1*i+j);
        end
    end
    
end
