cfreq(~cfreq)=inf;

for i=1:c
    cfreq(i,:)=sort(cfreq(i,:));
end

[dis,pairs]=calc_dis(cfreq(2,:),cfreq(3,:));

function [dis,pairs] = calc_dis(x,y)
    sz1=sum(~isinf(x));
    sz2=sum(~isinf(y));

    if sz1~=sz2
        error('cannot match: different size')
    end
    
    pairs=[];
    dis=0;
    sz=sz1;
    
    while sz>0
        x=sort(x);
        y=sort(y);
        x=x(1:sz);
        y=y(1:sz);
        mah1=zeros(1,sz);
        mah2=zeros(1,sz);
        for i1=1:sz
            [~,mah1(i1)]=min(abs(y-x(i1)));
        end
        for i2=1:sz
            [~,mah2(i2)]=min(abs(x-y(i2)));
        end

        for ii=1:sz
            if mah2(mah1(ii))==ii
                fprintf('match %f <-> %f\n',x(ii),y(mah1(ii)))
                pairs=[pairs;[x(ii),y(mah1(ii))]];
                dis=dis+abs(x(ii)-y(mah1(ii)));
                x(ii)=inf;
                y(mah1(ii))=inf;
                
                sz=sz-1;
            end
        end
    end
end
