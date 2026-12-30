figure
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

%plot
hold on
set(gca,'XScale','log')
set(gca,'YScale','log')
f = 1:1000;
xlim([1,500]);
        
for gg=1:g
    for uu=1:k
        tmp=zeros(1000,1)
        for cc=1:c
            tmp=tmp+squeeze(power(gg,cc,uu,:));
            %hd=plot(f,smoothdata(squeeze(power(gg,cc,uu,:)),"gaussian",10));
            %hd.SeriesIndex=gg;
        end
        tmp=smoothdata(tmp,"gaussian",50)./4;
        for cc=1:c
            hd=plot(f,smoothdata(squeeze(power(gg,cc,uu,:)),"gaussian",10)*0.5+tmp*0.5,'linewidth',1.5);
            hd.SeriesIndex=gg;
        end
        %hd=plot(f,smoothdata(tmp,"gaussian",10),'linewidth',2);
        %hd.SeriesIndex=gg;
    end
end

xlabel('Frequency/Hz'); % 设置X轴标签
ylabel('Power'); % 设置Y轴标签
ytickangle(90)

set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

exportgraphics(gca,['.\fig2\' 'fig7-fmvmd.eps'],'ContentType','vector','BackgroundColor','none')