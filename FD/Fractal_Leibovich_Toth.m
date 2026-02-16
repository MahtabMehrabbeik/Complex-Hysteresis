function [Fractal_Dim]=Fractal_Leibovich_Toth(y)

cnt=0;
for k=3:1:20
cnt=cnt+1;
X=lagmatrix(y,1:k);
X=X(k+1:end,:);
A=X'*X;

[rA,cA]=size(A);
HH=ones(cA);

for i=1:cA
    
    S=A(:,i);
    if i>1
        S(1:i-1,1)=0;
    end
    if norm(S(i+1:end,1),2)>0
    alpha=norm(S,2);
    E=zeros(rA,1);
    E(i,1)=1;
    roh=norm(S-alpha*E,2);
    omega=(1/roh)*(S-alpha*E);
    H=eye(rA)-2*(omega*omega');
    A=H*A;
    HH=HH*H;
    end
    
end

lambda1=real(eig(A));
lambda=sort(lambda1,'descend');
sigma=lambda.^2;
SIGMA=log10(sigma/sum(sigma));
for ii=2:length(SIGMA)-1
    Hyp(ii,1)= vartest2(SIGMA(ii:end),SIGMA(1:end),0.05);
end

ind=find(Hyp==1);
if ~isempty(ind)
Embddim(cnt,1)=ind(1,1);
end

end
emdim=find(Embddim>0);
embddim=emdim(1,1);

M=embddim;


yreg=y(:);
maxlag=M;
[nyr,nyc]=size(yreg);
yLreg=lagmatrix(y,1:maxlag);
yLreg=yLreg(maxlag+1:end,:);
[ryLreg,cyLreg]=size(yLreg);

Q=2;

y=y(:);
M=M+1;
y=((y-min(y))/(max(y)-min(y)))*(2^32-1);

for m=1:M
yl=lagmatrix(y,0:m-1);
yl=yl(m+1:end,:);
[ry,cy]=size(yl);
for i=21:30
    eps=ones(1,m)*2^i;
    boxmin=floor(yl(1,:)/(2^i))*2^i;
    boxmax=floor(yl(1,:)/(2^i))*2^i+eps;
    nbox=0;
    for j=1:ry
        [rbox,cbox]=size(boxmax);
        pivot=0;
        for s=1:rbox
            I=0;
            for k=1:cy
                if (yl(j,k)>=boxmin(s,k) && yl(j,k)<boxmax(s,k))
                     I=I+1;
                end 
            end
            if  cy==I
                nbox(s,1)=nbox(s,1)+1;
                pivot=pivot+1; break
            end
        end
          if pivot==0
                boxmin=[boxmin;floor(yl(j,:)/(2^i))*2^i];
                boxmax=[boxmax;floor(yl(j,:)/(2^i))*2^i+eps];
                nbox=[nbox;1];
          end
    end
    
    for q=-1:-1:-Q
    fdgen(i-21+1,m)=(1/(q-1))*log2(sum((nbox/(ry)).^q));
    fdgenneg{:,-q}=fdgen;
    end 
    
    rnbox(i-21+1,m)=length(nbox);
    fdbox(i-21+1,m)=-log2(rnbox(i-21+1,m));
    fdentrop(i-21+1,m)=(nbox/ry)'*log2((nbox/ry));
    
    for q=2:Q
    fdgen(i-21+1,m)=(1/(q-1))*log2(sum((nbox/ry).^q));
    fdgenpos{:,q-1}=fdgen;
    end
    
    clear pivot I  
     
end
Ind{:,m}=find(rnbox(1:end,m)<=floor(ry/5));
end
FFFd=[fdgenneg fdbox fdentrop fdgenpos];
for ll=1:2*Q+1
FFdgen=FFFd{ll};
for s=1:M
Fdgen(ll,s)=mean(diff(FFdgen(Ind{s},s)));
end
end

Fdgen=Fdgen(:,1:end-1);
Fractal_Dim=Fdgen(3,end);