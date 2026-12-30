function E=fig5_fun(s,g)

freq=[2,24,288;2.5,25,300;8,55,420];
pp=[1,1/4,1/4;1,1/4,1/4;1,1/4,1/4];

c=size(freq,1);
k=3;

T = 1000; t = (1:T)/T;
f=zeros(c,T);

for i=1:c
    sz=size(pp,2);
    for j=1:sz
        sub=pp(i,j)*cos(2*pi*freq(i,j)*t);
        f(i,:)=f(i,:)+sub;
    end
    f(i,:)=awgn(f(i,:),s);
end

%calc the u
%u=[1,2;2,3;3,4;4,1];
u=calcu(f,k,g,10000);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
imfres=smvmd(f,u,10000);

% figure
% jsc = jlGetColor('KhanAcademy');
% colororder(jsc);
% set(gcf, 'position', [0 0 600 400]);
% tl=tiledlayout(k+1,c,"TileSpacing","tight","Padding","tight");
% for i=1:c
%     nexttile
%     plot(t,f(i,:),'black','LineWidth',1.5)
%     ylim([-2.5 2.5])
%     %xlim([0 0.5])
%     
%     title(sprintf('Channel%d',i),'Interpreter','latex')
%     if i==1
%         xticklabels({})
%         ylabel(sprintf('$x(t)$'),'Interpreter','latex')
%     else
%         xticklabels({})
%         yticklabels({})
%     end
%     set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);
% end
% for uu=1:k
%     for cc=1:c
%         nexttile
%         hd=plot(t,squeeze(imfres(cc,uu,:)),'LineWidth',1.5);
%         hd.SeriesIndex=u(cc,uu);
%         ylim([-1 1])
%         %xlim([0 0.5])
%         %title(sprintf('u%d-%d',cc,uu))
%         if cc==1
%             ylabel(sprintf('$u_%d$',uu),'Interpreter','latex')
%         else
%             yticklabels({})
%         end
%         if uu<k
%             xticklabels({})
%         else
%             xlabel('t/s','Interpreter','latex')
%         end
%         set(gca,'linewidth',1.5,'fontsize',10,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.4,'LabelFontSizeMultiplier',1.4);
%     end
% end

signalx=sum(imfres,2);

rrr=zeros(1,T);

for cc=1:c
    rrr=rrr+abs(reshape(signalx(cc,1,:),[1,T])-f(cc,:));
end

E=norm(rrr);

end