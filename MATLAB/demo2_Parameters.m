%% 2. Parametric study of a dynamic vibration absorber
% Keep FRF_DVA.m in the same folder. Run this section before the three sweeps.
% The primary oscillator is undamped and driven by a harmonic force.
r = linspace(0,2,10001);
zeta1 = 0;
% Save the new vector figures separately from the physical-parameter study.
outDir = fullfile(fileparts(mfilename('fullpath')),'dimensionless');
if ~isfolder(outDir)
    mkdir(outDir)
end

%% 2.1 Mass ratio: keep tuning and damping fixed
% With m1 and omega_n fixed, ka and ca must scale with ma.
mu_vec = [0.01 0.05 0.10];
beta = 1.00;
xi_a = 0.10;
figure('Color','w'); hold on
for mu = mu_vec
    G = FRF_DVA(r,mu,beta,xi_a,zeta1);
    plotResponse(r,G,'\mu',mu)
end
finishPlot('Mass ratio  |  \beta = 1.00,  \xi_a = 0.10',outDir,'F21.pdf')

%% 2.2 Tuning ratio: change stiffness at fixed auxiliary mass and damping
mu = 0.05;
beta_vec = [0.90 0.95 1.00 1.05];
xi_a = 0.10;
figure('Color','w'); hold on
for beta = beta_vec
    G = FRF_DVA(r,mu,beta,xi_a,zeta1);
    plotResponse(r,G,'\beta',beta)
end
finishPlot('Tuning ratio  |  \mu = 0.05,  \xi_a = 0.10',outDir,'F22.pdf')

%% 2.3 Damping parameter: change ca at fixed mass and stiffness
% Use beta = 0.95 from the previous sweep. xi_a = ca/(2*ma*omega_n).
mu = 0.05;
beta = 0.95;
xi_vec = [0.05 0.10 0.15 0.20];
figure('Color','w'); hold on
for xi_a = xi_vec
    G = FRF_DVA(r,mu,beta,xi_a,zeta1);
    plotResponse(r,G,'\xi_a',xi_a)
end
finishPlot('Damping parameter  |  \mu = 0.05,  \beta = 0.95',outDir,'F23.pdf')

%% Local plotting functions
function plotResponse(r,G,symbol,value)
% Evaluate J over the full frequency range, including the part outside the zoom.
    J = max(abs(G));
    tag = sprintf('%s = %.2f   (J = %.2f)',symbol,value,J);
    plot(r,abs(G),'LineWidth',1.9,'DisplayName',tag)
end

function finishPlot(heading,outDir,filename)
    xlabel('Frequency ratio r'); ylabel('|G_{11}|')
    title(heading,'Interpreter','tex','FontWeight','normal')
    xlim([0.6 1.4]); grid on; box on
    set(gca,'FontSize',13)
    legend('Location','eastoutside','Interpreter','tex','Box','off')
    set(gcf,'Position',[50 60 920 430])
    exportgraphics(gcf,fullfile(outDir,filename),'ContentType','vector')
end
