close all;
clc;
clear;

data = edfread("chb01_03.edf");
tmp1=table2array(data(3004:3008,:));
f=transpose(cell2mat(tmp1));

c=size(f,1);
k=5;

sc=18;

T = size(f,2); t = (1:T)/T*4;

fs=256;
%[b,a]=butter(10,[1 40]/(fs/2));
[b,a] = butter(6,40/(fs/2));

for i=1:sc 
    ff(i,:)=filter(b,a,f(i,:));
    %ff(i,:)=f(i,:);
end

g=3;
alpha=2000;

%calc the u
%u=[1,2;2,3;3,4;4,1];
tic;
u=calcu(ff,k,g,5);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
imfres=smvmd(ff,u,alpha);
toc;
%plot
figure

jsc = jlGetColor('KhanAcademy');
colororder(jsc);

tl=tiledlayout(k+1,sc);
t1.TileSpacing = 'compact';
t1.Padding = 'compact';
for i=1:sc
    nexttile
    %plot(t(:),ff(i,:),'black',t(:),f(i,:),'red')
    plot(t(:),ff(i,:),'black','LineWidth',2)
    xlim([0 1])
    %ylim([-50 50])
    title(sprintf('Channel%d',i)) 
end
for uu=1:k
    for cc=1:sc
        nexttile
        hd=plot(t(:),squeeze(imfres(cc,uu,2:end)));
        hd.SeriesIndex=u(cc,uu);
        xlim([0 1])
        title(sprintf('u%d-%d(%d)',cc,uu,u(cc,uu)))
    end
end
