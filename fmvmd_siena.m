close all;
clc;
clear;

%col=["EEGFp1","EEGF3","EEGC3","EEGP3","EEGO1","EEGF7","EEGT3","EEGT5","EEGFc1","EEGFc5","EEGCp1","EEGCp5","EEGF9","EEGFz","EEGCz","EEGPz","EEGF4","EEGC4","EEGP4","EEGO2","EEGF8","EEGT4","EEGT6","EEGFc2","EEGFc6","EEGCp2","EEGCp6","EEGF10","EKGEKG","SPO2","HR","x1","x2","EEGFP2","MK"]

data = edfread("PN00-2.edf");

%20:20-20:24
tmp1=table2array(data(1222:1226,:));
f=transpose(cell2mat(tmp1));

f=f(1:29,:);

c=size(f,1);
k=3;

sc=29;

T = size(f,2); t = (1:T)/T*4;

fs=512;
%[b,a]=butter(10,[1 40]/(fs/2));
[b,a] = butter(6,[3 70]/(fs/2),'bandpass');

%freqz(b,a,[],fs)

for i=1:sc 
    ff(i,:)=filter(b,a,f(i,:));
    %ff(i,:)=f(i,:);
end

g=2;
alpha=100;

%calc the u
%u=[1,2;2,3;3,4;4,1];
u=calcu(ff,k,g,2000);
%u=[1,2;1,2;1,2;1,2;1,2;1,2];

%smvmd
imfres=smvmd(ff,u,alpha);

%plot
figure

jsc = jlGetColor('KhanAcademy');
colororder(jsc);

tl=tiledlayout(sc,1,"TileSpacing","tight","Padding","tight");

for i=1:sc
    nexttile
    %plot(t(:),ff(i,:),'black',t(:),f(i,:),'red')
    plot(t(:),ff(i,:),'black',t(:),f(i,:),'blue','LineWidth',1)
    xlim([2 4])
    yticklabels({})
    xticklabels({})
    ylim([-300 300])
    %title(sprintf('Channel%d',i)) 
end

