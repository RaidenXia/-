close all;
clc;
clear;

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

% for kk=1:12
%     res1(kk)=fig4_fun(1,kk,32,6) %gkxy
% end
% 
% for kk=1:12
%     res2(kk)=fig4_fun(2,kk,32,6) %gkxy
% end
% 
% for kk=1:12
%     res3(kk)=fig4_fun(3,kk,32,6) %gkxy
% end

% 6
res1=[2000.99139346308,726.414200523489,477.079816110246,324.707218945363,231.127981909354,171.977294552061,132.789063905686,106.267324452658,86.9463548719137,72.8921221761913,62.5437776954098,54.9843730563255];
res2=[2000.99135654320,793.684254581955,532.097019681267,375.522591784375,279.664349079320,215.315045630835,176.873979659444,145.563386038901,122.298805200548,107.879141082542,99.7168095095122,91.4091734194762];
res3=[2000.99133583604,562.336829108824,427.761020443301,474.421118811416,335.538031152846,243.592721015854,196.953337732861,184.797652750509,169.606206642690,134.701159459922,143.094139375986,124.364994337485];

hold on
plot(1:12,res1,'linewidth',1.5);
plot(1:12,res2,'linewidth',1.5);
plot(1:12,res3,'linewidth',1.5);
ylim([0,600])
xlim([2,12])
ylabel('Signal reduction error','Interpreter','latex'); % 设置X轴标签
xlabel('$$K$$','Interpreter','latex'); % 设置Y轴标签
legend('MVMD','FMVMD,G=2','FMVMD,G=3','FontSize',10,'fontname','Times');
legend('boxoff')
ytickangle(90)

set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.2);

exportgraphics(gca,['.\fig2\' 'fig4-y6.eps'],'ContentType','vector','BackgroundColor','none')