close all;
clc;
clear;

K=2; %聚类数量
kn=2; %每类子带数

k=2;
freq=[2,4;4,8;8,2];
pp=[1,1;1,1;1,1];

c=size(freq,1);

% 隶属度
u=zeros(c,k);

alpha=2000;
T = 1000; t = (1:T)/T;
f=zeros(c,T);

ign=0.01;
win=[1,50];

for i=1:c
    sz=size(pp,2);
    for j=1:sz
        sub=pp(i,j)*cos(2*pi*freq(i,j)*t);
        f(i,:)=f(i,:)+sub;
    end
end

% VMD
imf=zeros(c,T,k);
res=zeros(c,T);
for cc=1:c
    [imf(cc,:,:),res(cc,:),info(cc)]=vmd(f(cc,:),'NumIMFs',k);
end
