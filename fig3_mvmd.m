close all;
clc;
clear;

x=50;
y=2;
freq=zeros(x,y);

for ii=1:x
    for jj=1:y
        freq(ii,jj)=y*(ii-1)+jj;
    end
end

c=size(freq,1);
k=10;

% 带宽，alpha越小带宽越大，论文也没提到这玩意啊
alpha=2000;
T = 1000; t = (1:T)/T;
f=zeros(c,T);

for i=1:c
    sz=size(freq,2);
    for j=1:sz
        sub=1*cos(2*pi*freq(i,j)*t);
        f(i,:)=f(i,:)+sub;
    end
end

% f(1,1:500)=0;
[u, u_hat, omega] = MVMD(f, alpha, 0, k, 1, 1, 1e-7);
stp=size(omega,1);
cfreq=zeros(c,k);

for uu=1:k
    for cc=1:c
        %nexttile
        %if omega(stp,uu)*1000<win(1)||omega(stp,uu)*1000>win(2) % 带通滤波
        %    plot(t,u(uu,:,cc),'y')
        %elseif sum(u(uu,:,cc).^2)<ign*sum(f(cc,:).^2) % 能量
        %    plot(t,u(uu,:,cc),'r')
        %else
            cfreq(cc,uu)=omega(stp,uu)*T;
            %plot(t,u(uu,:,cc))
        %end
        
        %ylim([-1 1])
        %title(sprintf('u%d-%d',cc,uu))
    end
end

%xlabel(tl,sprintf('%.3fHz ',omega(stp(1),:).*1000))

dd=0;

aaa=zeros(c,2);

for cc=1:c
    for uu=1:k
        % L-2
        ttt(cc,uu)=min((freq(cc,:)-cfreq(cc,uu)).^2);
    end
    aaa(cc,:)=mink(ttt(cc,:),y);
    dd=dd+sum(mink(ttt(cc,:),y));
end

dd=sqrt(dd);

% fprintf("%.3f",dd);