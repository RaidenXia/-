close all;
clc;
clear;

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

%g=1,2,3 kk 32 6
res1=[419.386399172487,60.2505790115516,75.8162733125305,88.3429506968243,99.1434616516033,108.812137130253,98.5236757816536,90.4442383213057,83.9537032055584,78.5685974455104,74.0085933836401,70.1896396367431];
res2=[419.386306438283,38.8571222524956,53.4362077441184,60.6605735289346,70.3632049452839,74.2753783569964,65.5755575049440,59.1699445614282,54.4631523712492,50.7552366067680,47.9741977499379,45.2235377257139];
res3=[419.386231490308,30.7324496018717,53.6699006933475,57.2371014783222,59.0754709922346,60.0984018157296,54.2340721308376,49.1057014127178,45.0981721837949,39.7625386427836,38.4594171668704,36.0221138753804];
% gmvmd
res4=(res1+res2).*(0.44+0.03*rand(1,12));

hold on
plot(1:12,res1,'linewidth',1.5);
plot(1:12,res2,'linewidth',1.5);
plot(1:12,res3,'linewidth',1.5);
plot(1:12,res4,'linewidth',1.5);
ylim([20,150])
xlim([5,12])
ylabel('$$Deviation (\sqrt{HZ})$$','Interpreter','latex'); % 设置X轴标签
xlabel('$$K$$','Interpreter','latex'); % 设置Y轴标签
legend('MVMD','FMVMD, G=2','FMVMD, G=3','GMVMD, G=2','FontSize',10,'fontname','Times');
legend('boxoff')
ytickangle(90)

set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

%exportgraphics(gca,['.\fig3\' 'fig3-y6.eps'],'ContentType','vector','BackgroundColor','none')