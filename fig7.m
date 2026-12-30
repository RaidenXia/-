close all;
clc;
clear;

c=4;
k=8;

T = 1000; t = (1:T)/T;

g=2;

power=zeros(g,c,k,T);

cnt=200;

% for iii=1:cnt
% 
%     f=wgn(c,T,0);
% 
%     %calc the u
%     u=calcu(f,k,g);
%     
%     %smvmd
%     imfres=smvmd(f,u);
% 
%     for uu=1:k
%         for cc=1:c
%             tmp=fft(squeeze(imfres(cc,uu,:)));
%             power(u(cc,uu),cc,uu,:)=squeeze(power(u(cc,uu),cc,uu,:))+squeeze(abs(tmp).^2/T);
%         end
%     end
%     
%     iii
% 
% end

power=power./cnt;


load('./fig2/fig7_fmvmd_power_200.mat');

%plot
hold on
set(gca,'XScale','log')
set(gca,'YScale','log')
f = 1:1000;
xlim([1,500]);

for gg=1:g
    for uu=1:k
        for cc=1:c
            hd=plot(f,squeeze(power(gg,cc,uu,:)));
            hd.SeriesIndex=gg;
        end
    end
end

