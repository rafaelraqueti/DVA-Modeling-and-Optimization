%% 1. Four ways to connect the auxiliary mass
% Run this file first. The primary oscillator has zero damping.
r = linspace(0,2,10001);
mu = 0.05;
zeta1 = 0;
% Columns: mass ratio, tuning ratio, damping parameter.
cases = [0  0 0; mu 1 0; mu 0 0.5; mu 1 0.1];
names = {'Primary only','Spring only','Dashpot only','Spring and dashpot'};
base = abs(FRF_DVA(r,0,0,0,zeta1));

for i = 1:4
    a = cases(i,:);
    G = FRF_DVA(r,a(1),a(2),a(3),zeta1);
    figure('Color','w')
    if i > 1
        plot(r,base,'k--','LineWidth',1.2,'DisplayName',names{1})
        hold on
    end
    plot(r,abs(G),'LineWidth',2,'DisplayName',names{i})
    % The undamped poles are unbounded. The display is intentionally clipped.
    ylim([0 50]); xlim([0.6 1.4]); grid on
    xlabel('Frequency ratio r'); ylabel('|G_{11}|')
    legend('Location','northwest'); set(gca,'FontSize',13)
    exportgraphics(gcf,sprintf('F1%d.pdf',i),'ContentType','vector')
end
