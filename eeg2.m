close all;
clc;
clear;

data = edfread("chb01_03.edf");
tmp1=table2array(data(2002:2005,:));
f=transpose(cell2mat(tmp1));

c=size(f,1);
k=5;

T = size(f,2); t = (1:T)/T*4;

for i=1:18
    %ff(i,:)=bpf(f(i,:));
    ff(i,:)=f(i,:);
end

g=3;
alpha=8000;

%calc the u
%u=[1,2;2,3;3,4;4,1];
%u=calcu(ff,k,g,alpha);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
%imfres=smvmd(ff,u,alpha);

%plot
figure
tl=tiledlayout(1,4);
t1.TileSpacing = 'compact';
t1.Padding = 'compact';
for i=1:4
    nexttile
    plot(t(:),ff(i,:),'black',t(:),f(i,:),'red')
    xlim([0 1])
    title(sprintf('Channel%d',i)) 
end
%for uu=1:k
%    for cc=1:18
%        nexttile
%        hd=plot(t(:),squeeze(imfres(cc,uu,:)));
%        hd.SeriesIndex=u(cc,uu);
%        xlim([0 1])
%        title(sprintf('u%d-%d(%d)',cc,uu,u(cc,uu)))
%    end
%end
