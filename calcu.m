function u=calcu(signals,k,groups,alpha)
    if ~exist('alpha','var')
        alpha=2000;
    end
    
    chs=size(signals,1);%行
    samples=size(signals,2);%列
    
    u=zeros(chs,k);
    
    %mvmd at KK=groups*k
    KK=(groups*k);
    [res, ~, omega] = MVMD(signals, alpha, 0, KK, 1, 1, 1e-7);
    stp=size(omega,1);
    
    imf_fe=zeros(chs,KK,samples+2);
    energy=zeros(chs,KK);
    freqs=zeros(chs,KK);
    
    for uu=1:KK
        for cc=1:chs
            imf_fe(cc,uu,:)=[omega(stp,uu) sum(res(uu,:,cc).^2) res(uu,:,cc)];
        end
    end
    
    %sort by freq
    imf_fes=zeros(chs,KK,samples+2);
    for cc=1:chs
        %imf_fes(cc,:,:)=sortrows(squeeze(imf_fe(cc,:,:)));
        imf_fes(cc,:,:)=sortrows(reshape(imf_fe(cc,:,:),[KK,samples+2]));
    end
    
    for uu=1:KK
        for cc=1:chs
            energy(cc,uu)=imf_fes(cc,uu,2);
        end
    end
    
    %select the biggest k imf in channel
    energy_kth=maxk(energy,k,2);
    for cc=1:chs
        for uu=1:KK
            if energy(cc,uu)>=energy_kth(cc,k)
                freqs(cc,uu)=imf_fes(cc,uu,1);
            end
        end
    end
    
    %set ABCABC at row
    cnt=zeros(1,chs);
    gcnt=0;
    
    for uu=1:KK
        for cc=1:chs
            if freqs(cc,uu)>0
                u(cc,cnt(cc)+1)=gcnt+1;
                cnt(cc)=cnt(cc)+1;
            end
        end
        
        % fprintf("kk: %d -> g: %d\n",uu,gcnt+1)
        
        if nnz(freqs(:,uu))>0
            gcnt=mod((gcnt+1),groups);
        end
    end
end