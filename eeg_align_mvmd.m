%close all;
clc;
clear;

set(gcf, 'position', [0 0 600 350]);

jsc = jlGetColor('KhanAcademy');
colororder(jsc);

data = edfread("chb01_03.edf");
tmp1=table2array(data(3004:3008,:));
f=transpose(cell2mat(tmp1));

c=size(f,1);
k=3;

sc=8;

T = size(f,2); t = (1:T)/T*4;

fs=256;
%[b,a]=butter(10,[1 40]/(fs/2));
[b,a] = butter(6,40/(fs/2));

% for i=1:sc 
%     ff(i,:)=filter(b,a,f(i,:));
%     %ff(i,:)=f(i,:);
% end

ff(1,:)=f(1,:);
ff(2,:)=0.4*ff(1,:);
ff(3,:)=0.8*ff(1,:);
ff(4,:)=1.6*ff(1,:);

ff(5,:)=f(12,:);
ff(6,:)=0.4*ff(5,:);
ff(7,:)=0.8*ff(5,:);
ff(8,:)=1.6*ff(5,:);

for i=1:8
    %ff(i,:)=awgn(ff(i,:),15,'measured');
    ff(i,:)=filter(b,a,ff(i,:));
end

g=2;
alpha=1;

% f(1,1:500)=0;
[u, u_hat, omega] = MVMD(ff, alpha, 0, k, 1, 1, 1e-7);

tl=tiledlayout(k+1,2,"TileSpacing","tight","Padding","tight");

nexttile
hold on
for i=1:4
    plot(t,ff(i,:),'LineWidth',1)
    %ylim([-1 1])
    %title(sprintf('Channel%d',i))
    xlim([0 1]);
end

nexttile
hold on
for i=5:8

    plot(t,ff(i,:),'LineWidth',1)
    %ylim([-1 1])
    %title(sprintf('Channel%d',i))
    xlim([0 1]);
end


stp=size(omega,1);

disp('Center freq:')
for i=1:k
    fprintf('%.3f\n',omega(stp,i)*1000)
end

cfreq=zeros(sc,k);

for uu=1:k
    nexttile
    hold on
    for cc=1:4
        plot(t,u(uu,:,cc),'LineWidth',1)
        %title(sprintf('u%d-%d',cc,uu))
        xlim([0 1]);
    end
    
    nexttile
    hold on
    for cc=5:8
        plot(t,u(uu,:,cc),'LineWidth',1)
        %title(sprintf('u%d-%d',cc,uu))
        xlim([0 1]);
    end
end
