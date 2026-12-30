function [f,imfs]=smvmd_f(signals,u,alpha)
    if ~exist('alpha','var')
        alpha=2000;
    end

    chs=size(signals,1);
    samples=size(signals,2);
    chs2=size(u,1);
    k=size(u,2);
    groups=size(unique(u),1);
    
    imfs=zeros(chs,k,samples);
    f=zeros(chs,k);
    
    if chs~=chs2
    	error('Channels from signals and u are different!')
    end
    
    %if groups>k
    %    error('Groups must not greater than k')
    %end
    
    %vmd for every channels and sort
    imf=zeros(chs,samples,k);
    res=zeros(chs,samples);
    
    imf_f=zeros(chs,k,samples+1);
    imf_fs=zeros(chs,k,samples+1);
    for cc=1:chs
        [imf(cc,:,:),res(cc,:),info(cc)]=vmd(signals(cc,:),'NumIMFs',k);
        
        for uu=1:k
            imf_f(cc,uu,:)=[info(cc).CentralFrequencies(uu) imf(cc,:,uu)];
        end
        
        imf_fs(cc,:,:)=sortrows(squeeze(imf_f(cc,:,:)));
    end
    
    imf_s=imf_fs;
    imf_s(:,:,1)=[];
    
    
    %splice the imfs
    cnt=zeros(groups,chs);
    cnti=zeros(groups,chs);
    signals_g=zeros(groups,chs,samples);
    for gg=1:groups
        signals_tmp=zeros(chs,samples);
        for cc=1:chs
            for uu=1:k
                if u(cc,uu)==gg
                    signals_tmp(cc,:)=reshape(signals_tmp(cc,:),1,[])+reshape(imf_s(cc,uu,:),1,[]);
                    cnt(gg,cc)=cnt(gg,cc)+1;
                end
            end
        end
        signals_g(gg,:,:)=signals_tmp;
    end
    
    %mvmd by groups
    for gg=1:groups
        [res, ~, omega] = MVMD(squeeze(signals_g(gg,:,:)), alpha, 0, k, 1, 1, 1e-7);
        
        stp=size(omega,1);
        
        imf_ef=zeros(chs,k,samples+2);
        imf_efs=zeros(chs,k,samples+2);
        
        imf_efsvs=zeros(chs,k,samples+2);
        imf_g=zeros(chs,k,samples);
        
        for uu=1:k
            for cc=1:chs
                imf_ef(cc,uu,:)=[-sum(res(uu,:,cc).^2) omega(stp,uu) res(uu,:,cc)];
            end
        end

        for cc=1:chs
            %sort by energy first
            imf_efs(cc,:,:)=sortrows(squeeze(imf_ef(cc,:,:)));
            
            %cut the less part
            %imf_efsv=zeros(cnt(gg,cc),samples+2);
            %A=imf_efs(cc,1:cnt(gg,cc),:);
            imf_efsv=reshape(imf_efs(cc,1:cnt(gg,cc),:),[cnt(gg,cc),samples+2]);
 
            %size(imf_efsv)
            
            %sort by freq
            %tmp=zeros(k,samples+2);
            tmp=sortrows(imf_efsv,2);
            tmp(k,samples+2)=0;
            imf_efsvs(cc,:,:)=tmp;
            
            %cut first 2 col
            imf_g=imf_efsvs;
            imf_g(:,:,1:2)=[];
        end

        %merge the imfs
        for cc=1:chs
            for uu=1:k
                if u(cc,uu)==gg
                    imfs(cc,uu,:)=imf_g(cc,cnti(gg,cc)+1,:);
                    f(cc,uu)=imf_efsvs(cc,cnti(gg,cc)+1,2);
                    cnti(gg,cc)=cnti(gg,cc)+1;
                end
            end
        end
        
        %debug plot
%         figure
%         tl=tiledlayout(k+1,chs,'TileSpacing','Compact');
% 
%         t=(1:samples)/samples;
%         ign=0.01;
%         win=[1,50];
%             
%         for i=1:chs
%             nexttile
%             plot(t,squeeze(signals_g(gg,i,:)))
%             ylim([-1 1])
%             title(sprintf('Channel%d',i))
%         end
% 
%         disp('Center freq:')
%         for i=1:k
%             fprintf('%.3f\n',omega(stp,i)*1000)
%         end
% 
%         cfreq=zeros(chs,k);
% 
%         for uu=1:k
%             for cc=1:chs
%                 nexttile
%                 if omega(stp,uu)*1000<win(1)||omega(stp,uu)*1000>win(2) % 带通滤波
%                     plot(t,res(uu,:,cc),'y')
%                 elseif sum(res(uu,:,cc).^2)<ign*sum(squeeze(signals_g(gg,cc,:)).^2) % 能量
%                     plot(t,res(uu,:,cc),'r')
%                 else
%                     cfreq(cc,uu)=omega(stp,uu)*1000;
%                     plot(t,res(uu,:,cc))
%                 end
% 
%                 ylim([-1 1])
%                 title(sprintf('u%d-%d',cc,uu))
%             end
%         end
% 
%         xlabel(tl,sprintf('%.3fHz ',omega(stp(1),:).*1000))
        %debug plot end
    end
end