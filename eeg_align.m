close all;
clc;
clear;

jsc = jlGetColor('KhanAcademy');
colororder(jsc);

data = edfread("chb01_03.edf");
tmp1=table2array(data(3004:3008,:));
f=transpose(cell2mat(tmp1));

c=size(f,1);
k=3;

sc=8;

T = size(f,2); t = (1:T)/T*4;

fs=256;
%[b,a]=butter(10,[1 40]/(fs/2));
[b,a] = butter(6,40/(fs/2));

% for i=1:sc 
%     ff(i,:)=filter(b,a,f(i,:));
%     %ff(i,:)=f(i,:);
% end

ff(1,:)=f(1,:);
ff(2,:)=0.4*ff(1,:);
ff(3,:)=0.8*ff(1,:);
ff(4,:)=1.6*ff(1,:);

ff(5,:)=f(12,:);
ff(6,:)=0.4*ff(5,:);
ff(7,:)=0.8*ff(5,:);
ff(8,:)=1.6*ff(5,:);

for i=1:8
    ff(i,:)=awgn(ff(i,:),15,'measured');
    ff(i,:)=filter(b,a,ff(i,:));
end

g=2;
alpha=10000;

%calc the u
%u=[1,2;2,3;3,4;4,1];
u=calcu(ff,k,g,alpha);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
imfres=smvmd(ff,u,alpha);

%plot
tl=tiledlayout(k+1,2,"TileSpacing","tight","Padding","tight");

nexttile
hold on
for i=1:4
    %plot(t(:),ff(i,:),'black',t(:),f(i,:),'red')
    plot(t(:),ff(i,:),'LineWidth',1)
    xlim([0 1])
    %ylim([-50 50])
    %title(sprintf('Channel%d',i)) 
end

nexttile
hold on
for i=5:8
    %plot(t(:),ff(i,:),'black',t(:),f(i,:),'red')
    plot(t(:),ff(i,:),'LineWidth',1)
    xlim([0 1])
    %ylim([-50 50])
    %title(sprintf('Channel%d',i)) 
end

for uu=1:k
    nexttile
    hold on
    for cc=1:4
        hd=plot(t(:),squeeze(imfres(cc,uu,:)));
        hd.SeriesIndex=u(cc,uu);
        xlim([0 1])
        %title(sprintf('u%d-%d(%d)',cc,uu,u(cc,uu)))
    end
    
    nexttile
    hold on
    for cc=5:8
        hd=plot(t(:),squeeze(imfres(cc,uu,:)));
        hd.SeriesIndex=u(cc,uu);
        xlim([0 1])
        %title(sprintf('u%d-%d(%d)',cc,uu,u(cc,uu)))
    end
end
