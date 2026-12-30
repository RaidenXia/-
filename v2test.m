close all;
clc;
clear;

K=2; %聚类数量
kn=2; %每类子带数

freq=[2,4;4,8;8,16;16,2];
pp=[1,1;1,1;1,1;1,1];

c=size(freq,1);

k=c*kn;

% 带宽，alpha越小带宽越大，论文也没提到这玩意啊
alpha=2000;
T = 1000; t = (1:T)/T;
f=zeros(c,T);

ign=0.01;
win=[1,50];

for i=1:c
    sz=size(pp,2);
    for j=1:sz
        sub=pp(i,j)*cos(2*pi*freq(i,j)*t);
        f(i,:)=f(i,:)+sub;
    end
end

% f(1,1:500)=0;
[u, u_hat, omega] = MVMD(f, alpha, 0, k, 1, 1, 1e-7);

tl=tiledlayout(k+1,c,'TileSpacing','Compact');

for i=1:c
    nexttile
    plot(t,f(i,:))
    ylim([-1 1])
    title(sprintf('Channel%d',i))
end

stp=size(omega,1);

disp('Center freq:')
for i=1:k
    fprintf('%.3f\n',omega(stp,i)*1000)
end

cfreq=zeros(c,k);

for uu=1:k
    for cc=1:c
        nexttile
        if omega(stp,uu)*1000<win(1)||omega(stp,uu)*1000>win(2) % 带通滤波
            plot(t,u(uu,:,cc),'y')
        elseif sum(u(uu,:,cc).^2)<ign*sum(f(cc,:).^2) % 能量
            plot(t,u(uu,:,cc),'r')
        else
            cfreq(cc,uu)=omega(stp,uu)*1000;
            
            
            
            plot(t,u(uu,:,cc))
        end
        
        ylim([-1 1])
        title(sprintf('u%d-%d',cc,uu))
    end
end

xlabel(tl,sprintf('%.3fHz ',omega(stp(1),:).*1000))

fprintf('\n')
for i=1:c
    fprintf('Channel%d:\n',i)
    for j=find(cfreq(i,:))
        fprintf('%d %.3f\n',j,cfreq(i,j))
    end
    fprintf('\n')
end

vfreq=cfreq;
vfreq(:,any(vfreq,1)==0)=[];

vflist=zeros(1,size(vfreq, 2));
for col = 1:size(vfreq, 2)
    idx = find(vfreq(:, col), 1);
    
    if ~isempty(idx)
        vflist(col) = vfreq(idx, col);
    end
end


