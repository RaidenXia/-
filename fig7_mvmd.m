close all;
clc;
clear;

k=6;

% 带宽，alpha越小带宽越大，论文也没提到这玩意啊
alpha=2000;
T = 1000; t = (1:T)/T;
c=4;

f=wgn(c,T,0);

[u, u_hat, omega] = MVMD(f, alpha, 0, k, 1, 1, 1e-7);

stp=size(omega,1);

cfreq=zeros(c,k);

for uu=1:k
    for cc=1:c
        cfreq(cc,uu)=omega(stp,uu)*1000;
    end
end

%plot
hold on

for uu=1:k
    for cc=1:c
        y = fft(squeeze(u(uu,:,cc)));
        f = 1:T;
        power = abs(y).^2/T;
        set(gca,'XScale','log') 
        set(gca,'YScale','log') 
        xlim([0,T/2]);
        hd=plot(f,power);
        hd.SeriesIndex=uu;
    end
end
