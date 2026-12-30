close all;
clc;
clear;

c=4;
k=8;

T = 1000; t = (1:T)/T;

alpha=2000;
g=1;

power=zeros(g,c,k,T);

cnt=100;

% for iii=1:cnt
% 
%     f=wgn(c,T,0);
% 
%     [imf, u_hat, omega] = MVMD(f, alpha, 0, k, 1, 1, 1e-7);
% 
%     for uu=1:k
%         for cc=1:c
%             tmp=fft(squeeze(imf(uu,:,cc)));
%             power(1,cc,uu,:)=reshape(power(1,cc,uu,:),[1 1000])+squeeze(abs(tmp).^2/T);
%         end
%     end
%     
%     iii
% 
% end

power=power./cnt;

load('./fig2/fig7_mvmd_power_100.mat');

%plot
figure
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 300 200]);

hold on
set(gca,'XScale','log')
set(gca,'YScale','log')
f = 1:1000;
xlim([0,500]);

for gg=1:1
    for uu=1:k
        for cc=1:c
            hd=plot(f,smoothdata(squeeze(power(gg,cc,uu,:)),"gaussian",5),'linewidth',1.5);
            %hd=plot(f,squeeze(power(gg,cc,uu,:)));
            hd.SeriesIndex=uu;
        end
    end
end


xlabel('Frequency/Hz'); % 设置X轴标签
ylabel('Power'); % 设置Y轴标签
ytickangle(90)

set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);

exportgraphics(gca,['.\fig2\' 'fig7-mvmd.eps'],'ContentType','vector','BackgroundColor','none')

