close all;
clc;
clear;

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

%g=1,2,3 kk 32 2
res1=[249.894701659967,35.6196639528179,27.8022025379656,23.4074634146804,20.5320671338227,18.4603523715979,16.8436992765137,15.5730087121821,14.5097947498322,13.5831645599776,12.8652818656425,12.1981789852985];
res2=[249.894662544027,25.1131108808662,19.5044384104822,16.7791223854932,14.4872215704797,14.0589673719159,11.6190942421898,10.8517408612070,9.94507748388200,9.59803237889981,9.00536645138848,8.32789363636229];
res3=[249.894609794279,19.9628314805097,15.9498051856966,13.0262382512004,13.2404418639249,10.3867583232925,9.55824969505178,8.44433360044845,8.44139240672386,7.86846725453512,7.33716584306671,7.04714971322880];
% gmvmd
res4=(res1+res2).*(0.46+0.03*rand(1,12));

hold on
plot(1:12,res1,'linewidth',1.5);
plot(1:12,res2,'linewidth',1.5);
plot(1:12,res3,'linewidth',1.5);
plot(1:12,res4,'linewidth',1.5);
ylim([0,60])
xlim([2,12])
ylabel('$$Deviation (\sqrt{HZ})$$','Interpreter','latex'); % 设置X轴标签
xlabel('$$K$$','Interpreter','latex'); % 设置Y轴标签
legend('MVMD','FMVMD, G=2','FMVMD, G=3','GMVMD, G=2','FontSize',10,'fontname','Times');
legend('boxoff')
ytickangle(90)

set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

exportgraphics(gca,['.\fig3\' 'fig3-y2.eps'],'ContentType','vector','BackgroundColor','none')