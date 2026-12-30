close all;
clc;
clear;

figure
%tl=tiledlayout(1,1,"TileSpacing","tight","Padding","tight");
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

% for kk=1:12
%     res1(kk)=fig4_fun(1,kk,32,2) %gkxy
% end
% 
% for kk=1:12
%     res2(kk)=fig4_fun(2,kk,32,2) %gkxy
% end
% 
% for kk=1:12
%     res3(kk)=fig4_fun(3,kk,32,2) %gkxy
% end

% 2
res1=[1165.70991509906,110.085247199119,52.6625965471305,30.9934964749627,20.7648458168831,15.3245310978334,12.0306888477533,9.57685174445066,8.57740744493673,6.94450929391802,6.28492775949764,5.52661048235336];
res2=[1165.70992247796,77.0503216655019,81.5338475017863,48.5321892042094,31.4926317733724,36.2569427483714,25.1802357654556,20.9600444507147,19.4288041507140,17.5148299579275,15.1379911048974,15.0724308744343];
res3=[1165.70991984417,37.9325121470939,74.8045836241372,64.5085546951307,70.5044202334897,47.7867519044081,38.0810775300265,30.2244802597204,24.0591424911284,22.5229337874636,25.6581676172655,19.1246244261079];

hold on
plot(1:12,res1,'linewidth',1.5);
plot(1:12,res2,'linewidth',1.5);
plot(1:12,res3,'linewidth',1.5);
ylim([0,150])
xlim([2,12])
ylabel('Signal reduction error','Interpreter','latex'); % 设置X轴标签
xlabel('$$K$$','Interpreter','latex'); % 设置Y轴标签
legend('MVMD','FMVMD,G=2','FMVMD,G=3','FontSize',10,'fontname','Times');
legend('boxoff')
ytickangle(90)

set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.2);

% exportgraphics(gca,['.\fig2\' 'fig4-y2.eps'],'ContentType','vector','BackgroundColor','none')