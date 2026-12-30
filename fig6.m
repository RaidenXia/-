close all;
clc;
clear;

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

freq=[36,2;48,2;64,2;72,2];
pp=[1,1;1,1;1,1;1,1];

c=size(freq,1);
k=2;

T = 1000; t = (1:T)/T;
f=zeros(c,T);

g=3;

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
[fout,imfres]=smvmd_f(f,u);

fout=fout*T;

%plot

tl=tiledlayout(k+1,c,"TileSpacing","tight","Padding","tight");
for i=1:c
    nexttile
    plot(t,f(i,:),'black','LineWidth',0.75)
    ylim([-3 3])
    xlim([0 0.54])
    
    title(sprintf('Channel%d',i),'Interpreter','latex')
    if i==1
        xticklabels({})
        ylabel(sprintf('$x(t)$'),'Interpreter','latex')
    else
        xticklabels({})
        yticklabels({})
    end
    ytickangle(90)
    set(gca,'linewidth',1.5,'fontsize',8,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.2,'LabelFontSizeMultiplier',1.2);
end
for uu=1:k
    for cc=1:c
        nexttile
        hd=plot(t,squeeze(imfres(cc,uu,:)),'LineWidth',0.75);
        hd.SeriesIndex=u(cc,uu);
        ylim([-2.1 2.1])
        xlim([0 0.54])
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
        ytickangle(90)
        set(gca,'linewidth',1.5,'fontsize',8,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.2,'LabelFontSizeMultiplier',1.2);
    end
end

exportgraphics(tl,['.\fig2\' 'fig6-g3.eps'],'ContentType','vector','BackgroundColor','none')