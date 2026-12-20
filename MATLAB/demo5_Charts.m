%% 3.3 Precompute the design charts before class
m = .01:.005:.10; z = 0:.01:.10;
% Rows = primary damping, columns = mass ratio.
B = zeros(numel(z),numel(m)); X=B; J=B; gain=B; flag=B; gap=B;
fine = linspace(0,2,100001);
for i = 1:numel(z)
    d = z(i);
    fprintf('Primary damping %.1f %%\n',100*d)
    for j = 1:numel(m)
        mu = m(j);
        dh = denHartog(mu);
        [x,peak,status,delta] = optimizeDVA(mu,d,dh);
        B(i,j) = x(1); X(i,j) = x(2); J(i,j) = peak;
        gain(i,j) = 100*(1-peak/ObjectiveFunction(dh,fine,mu,d));
        flag(i,j) = status; gap(i,j) = delta;
    end
end
[M,D] = meshgrid(m,z);
T = table(M(:),D(:),B(:),X(:),J(:),gain(:),flag(:),gap(:), ...
   'VariableNames',{'Mu','Zeta1','Beta','Xi_a','J','GainPct','Exitflag','Gap'});
writetable(T,'F33.csv')
% Mark the case used in demo 4. Use surf instead of contourf for a 3D view.
fields = {B,X,J,gain};
names = {'Tuning ratio \beta','Damping parameter \xi_a','Peak J','Reduction vs. Den Hartog (%)'};
for pair=1:2
    figure('Color','w','Position',[40 40 1080 410])
    tiledlayout(1,2)
    for k=2*pair-1:2*pair
        nexttile
        contourf(100*m,100*z,fields{k},16,'LineStyle','none')
        colorbar; hold on
        plot(5,5,'ko','MarkerFaceColor','w','MarkerSize',8)
        xlabel('Mass ratio (%)'); ylabel('Primary damping (%)')
        title(names{k}); set(gca,'FontSize',13)
    end
    files = {'F33a.pdf','F33b.pdf'};
    exportgraphics(gcf,files{pair},'ContentType','vector')
end
