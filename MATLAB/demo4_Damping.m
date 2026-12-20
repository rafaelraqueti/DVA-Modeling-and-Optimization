%% 3.2 Use the same primary damping for both designs at each comparison
mu = .05; dh = denHartog(mu);
z = (0:.005:.10)';
fine = linspace(0,2,100001);
data = zeros(numel(z),7);
for i=1:numel(z)
    d = z(i);
    JDH = ObjectiveFunction(dh,fine,mu,d);
    [x,J,flag,gap] = optimizeDVA(mu,d,dh);
    data(i,:) = [x JDH J 100*(1-J/JDH) flag gap];
end
T = array2table([z data],'VariableNames', ...
    {'Zeta1','Beta','Xi_a','JDH','J','GainPct','Exitflag','Gap'});
writetable(T,'F32.csv'); disp(T)
% First isolate one case at 5 percent primary damping.
[~,k] = min(abs(z-.05)); d = z(k);
r = linspace(.6,1.4,4001);
A = @(b,c) abs(FRF_DVA(r,mu,b,c,d));
figure('Color','w')
plot(r,A(0,0),'k:',r,A(dh(1),dh(2)),'b--',r,A(T.Beta(k),T.Xi_a(k)),'r-', ...
    'LineWidth',2)
xlabel('Frequency ratio r'); ylabel('|G_{11}|'); grid on
legend('Primary only','Den Hartog','Reoptimized'); set(gca,'FontSize',13)
exportgraphics(gcf,'F32a.pdf','ContentType','vector')
% Then generalize to the whole damping range.
figure('Color','w','Position',[40 40 1040 400])
tiledlayout(1,2)
nexttile
plot(100*z,T.JDH,'--',100*z,T.J,'-','LineWidth',2)
xlabel('Primary damping (%)'); ylabel('Peak J'); grid on
legend('Den Hartog','Reoptimized'); set(gca,'FontSize',13)
nexttile
plot(100*z,T.GainPct,'o-','LineWidth',1.8)
xlabel('Primary damping (%)'); ylabel('Reduction vs. Den Hartog (%)')
grid on; set(gca,'FontSize',13)
exportgraphics(gcf,'F32b.pdf','ContentType','vector')
