close all;
clc;
clear;

freq=[36,15,2;36.3,14.7,1.8;24,10,4;23.8,10.3,4.3];
pp=[1,1,1;1,1,1;1,1,1;1,1,1];

c=size(freq,1);
k=6;

T = 1000; t = (1:T)/T;
f=zeros(c,T);

g=1;

for i=1:c
    sz=size(pp,2);
    for j=1:sz
        sub=pp(i,j)*cos(2*pi*freq(i,j)*t);
        f(i,:)=f(i,:)+sub;
    end
end

%calc the u
%u=[1,2;2,3;3,4;4,1];
u=calcu(f,k,g);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
imfres=smvmd(f,u);

%plot
figure
tl=tiledlayout(k+1,c,"TileSpacing","tight","Padding","compact");
for i=1:c
    nexttile
    plot(t,f(i,:),'black','LineWidth',1)
    ylim([-3 3])
    %xlim([0 0.5])
    
    title(sprintf('Channel%d',i),'Interpreter','latex')
    if i==1
        xticklabels({})
        ylabel(sprintf('$x(t)$'),'Interpreter','latex')
    else
        xticklabels({})
        yticklabels({})
    end
end
for uu=1:k
    for cc=1:c
        nexttile
        hd=plot(t,squeeze(imfres(cc,uu,:)),'LineWidth',1);
        hd.SeriesIndex=u(cc,uu);
        ylim([-2 2])
        %xlim([0 0.5])
        %title(sprintf('u%d-%d',cc,uu))
        if cc==1
            ylabel(sprintf('$u_%d$',uu),'Interpreter','latex')
        else
            yticklabels({})
        end
        if uu<k
            xticklabels({})
        else
            xlabel('t/s','Interpreter','latex')
        end
    end
end
