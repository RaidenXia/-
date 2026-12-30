close all;
clc;
clear;

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

data1=[2.37482064058218,61.1200068012110];

b=bar(1,data1);
xtips1 = b(1).XEndPoints;
ytips1 = b(1).YEndPoints;
labels1 = string(round(b(1).YData,2));
text(xtips1,ytips1,labels1,'HorizontalAlignment','center',...
    'VerticalAlignment','bottom')
xtips2 = b(2).XEndPoints;
ytips2 = b(2).YEndPoints;
labels2 = string(round(b(2).YData,2));
text(xtips2,ytips2,labels2,'HorizontalAlignment','center',...
    'VerticalAlignment','bottom')
ylim([0 80])
ylabel('$$\omega/Hz$$','Interpreter','latex'); % 设置X轴标签
set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

exportgraphics(gca,['.\fig2\' 'fig6-bar1.eps'],'ContentType','vector','BackgroundColor','none')

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

data2=[
    2.00027450816624,47.9987659497120;36.0165965704535,68.0366042519293
    ];

b=bar(data2);
xtips1 = b(1).XEndPoints;
ytips1 = b(1).YEndPoints;
labels1 = string(round(b(1).YData,2));
text(xtips1,ytips1,labels1,'HorizontalAlignment','center',...
    'VerticalAlignment','bottom')
xtips2 = b(2).XEndPoints;
ytips2 = b(2).YEndPoints;
labels2 = string(round(b(2).YData,2));
text(xtips2,ytips2,labels2,'HorizontalAlignment','center',...
    'VerticalAlignment','bottom')
ylim([0 80])
ylabel('$$\omega/Hz$$','Interpreter','latex'); % 设置X轴标签
set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

exportgraphics(gca,['.\fig2\' 'fig6-bar2.eps'],'ContentType','vector','BackgroundColor','none')

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

data3=[
    2.00031725672854,63.9983621363673;
    35.9998493796180,71.9990983680476;
    48.0024030004302,0
    ]

b=bar(data3);
xtips1 = b(1).XEndPoints;
ytips1 = b(1).YEndPoints;
labels1 = string(round(b(1).YData,2));
text(xtips1,ytips1,labels1,'HorizontalAlignment','center',...
    'VerticalAlignment','bottom')
xtips2 = b(2).XEndPoints;
ytips2 = b(2).YEndPoints;
labels2 = string(round(b(2).YData,2));
text(xtips2,ytips2,labels2,'HorizontalAlignment','center',...
    'VerticalAlignment','bottom')
ylim([0 80])
ylabel('$$\omega/Hz$$','Interpreter','latex'); % 设置X轴标签
set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

exportgraphics(gca,['.\fig2\' 'fig6-bar3.eps'],'ContentType','vector','BackgroundColor','none')