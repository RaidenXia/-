function D=fig3_fun(g,k,x,y)

%freq=[36,2;36,24;48,2;48,24];
%pp=[1,1;1,1;1,1;1,1];


% gen freq
freq=zeros(x,y);

for ii=1:x
    for jj=1:y
        freq(ii,jj)=y*(ii-1)+jj;
    end
end

c=size(freq,1);

T = 1000; t = (1:T)/T;
f=zeros(c,T);

for i=1:c
    sz=size(freq,2);
    for j=1:sz
        %sub=pp(i,j)*cos(2*pi*freq(i,j)*t);
        sub=1*cos(2*pi*freq(i,j)*t);
        f(i,:)=f(i,:)+sub;
    end
end

%calc the u
%u=[1,2;2,3;3,4;4,1];
u=calcu(f,k,g);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
[fout,imfres]=smvmd_f(f,u);

%plot
% figure
% tl=tiledlayout(k+1,c,'TileSpacing','Compact');
% for i=1:c
%     nexttile
%     plot(t,f(i,:),'black')
%     ylim([-1 1])
%     title(sprintf('Channel%d',i))
% end
% for uu=1:k
%     for cc=1:c
%         nexttile
%         hd=plot(t,squeeze(imfres(cc,uu,:)));
%         hd.SeriesIndex=u(cc,uu);
%         ylim([-2 2])
%         title(sprintf('u%d-%d',cc,uu))
%     end
% end

%calc joint center frequencies of deviation

dd=0;

for cc=1:c
    for uu=1:k
        % L-2
        %dd=dd+min((freq(cc,:)-fout(cc,uu).*T).^2);
        ttt(cc,uu)=sqrt(min((freq(cc,:)-fout(cc,uu).*T).^2));
    end
    dd=dd+sum(mink(ttt(cc,:),min(k,y)));
end

dd=sqrt(dd);

D=dd;

end