figure
jsc = jlGetColor('KhanAcademy');
colororder(jsc);
set(gcf, 'position', [0 0 1250 350]);
tl=tiledlayout(k+1,18,"TileSpacing","tight","Padding","tight");

for i=1:18
    nexttile
    plot(t(:),ff(i,:),'black','LineWidth',1)
    xlim([0 1])
    ylim([-350 350])
%     switch i
%         case 1
%             title('Fp1-F7','Interpreter','latex','FontSize',12)
%         case 2
%             title('F7-T3','Interpreter','latex','FontSize',12)
%         case 3
%             title('T3-T5','Interpreter','latex','FontSize',12)
%         case 4
%             title('T5-O1','Interpreter','latex','FontSize',12)
%         case 5
%             title('Fp1-F3','Interpreter','latex','FontSize',12)
%         case 6
%             title('F3-C3','Interpreter','latex','FontSize',12)
%         case 7
%             title('C3-P3','Interpreter','latex','FontSize',12)
%         case 8
%             title('P3-O1','Interpreter','latex','FontSize',12)
%         case 9
%             title('Fz-Cz','Interpreter','latex','FontSize',12)
%         case 10
%             title('Cz-Pz','Interpreter','latex','FontSize',12)
%         case 11
%             title('Fp2-F4','Interpreter','latex','FontSize',12)
%         case 12
%             title('F4-C4','Interpreter','latex','FontSize',12)
%         case 13
%             title('C4-P4','Interpreter','latex','FontSize',12)
%         case 14
%             title('P4-O2','Interpreter','latex','FontSize',12)
%         case 15
%             title('Fp2-F8','Interpreter','latex','FontSize',12)
%         case 16
%             title('F8-T4','Interpreter','latex','FontSize',12)
%         case 17
%             title('T4-T6','Interpreter','latex','FontSize',12)
%         case 18
%             title('T6-O2','Interpreter','latex','FontSize',12)
%     end
    %chb-mit修改，注意F7命名
    switch i
        case 1
            title('Fp1-F7','Interpreter','latex','FontSize',12)
        case 2
            title('F7-T7','Interpreter','latex','FontSize',12)
        case 3
            title('T7-P7','Interpreter','latex','FontSize',12)
        case 4
            title('P7-O1','Interpreter','latex','FontSize',12)
        case 5
            title('Fp1-F3','Interpreter','latex','FontSize',12)
        case 6
            title('F3-C3','Interpreter','latex','FontSize',12)
        case 7
            title('C3-P3','Interpreter','latex','FontSize',12)
        case 8
            title('P3-O1','Interpreter','latex','FontSize',12)
        case 9
            title('Fp2-F4','Interpreter','latex','FontSize',12)
        case 10
            title('F4-C4','Interpreter','latex','FontSize',12)
        case 11
            title('C4-P4','Interpreter','latex','FontSize',12)
        case 12
            title('P4-O2','Interpreter','latex','FontSize',12)
        case 13
            title('Fp2-F8','Interpreter','latex','FontSize',12)
        case 14
            title('F8-T8','Interpreter','latex','FontSize',12)
        case 15
            title('T8-P8','Interpreter','latex','FontSize',12)
        case 16
            title('P8-O2','Interpreter','latex','FontSize',12)
        case 17
            title('Fz-Cz','Interpreter','latex','FontSize',12)
        case 18
            title('Cz-Pz','Interpreter','latex','FontSize',12)
    end
    %title(sprintf('$Channel_%d$',i),'Interpreter','latex','FontSize',16)
    set(gca,'linewidth',1,'fontsize',8,'fontname','Times','FontWeight','bold','TitleFontSizeMultiplier',1.5,'LabelFontSizeMultiplier',1.2);
    ytickangle(90)
    if i==1
        xticklabels({})
        ylabel('$\bf Signal/\mu V$','Interpreter','latex')
    else
        xticklabels({})
        yticklabels({})
    end
end
for uu=1:k
    for cc=1:18
        nexttile
        hd=plot(t(:),squeeze(imfres(cc,uu,:)),'LineWidth',1);
        hd.SeriesIndex=u(cc,uu);
        xlim([0 1])
        if uu==1
            ylim([-300 300])
        else
            if uu==2
                ylim([-100 100])
            else
                if uu==3
                    ylim([-50 50])
                else
                    if uu==4
                        ylim([-200 200])
                    else
                        if uu==5
                            ylim([-200 200])
                        end
                    end
                end
            end
        end
        if cc==1
            ylabel(sprintf('$\\bf u_%d/\\mu V$',uu),'Interpreter','latex')
        else
            yticklabels({})
        end
        if uu~=k
            xticklabels({})
        end
        set(gca,'linewidth',1,'fontsize',8,'fontname','Times','FontWeight','bold','LabelFontSizeMultiplier',1.2);
        ytickangle(90)
        %title(sprintf('u%d-%d(%d)',cc,uu,u(cc,uu)))
    end
end

exportgraphics(tl,['.\fig2\' 'realworld-eeg-mvmd.eps'],'ContentType','vector','BackgroundColor','none')