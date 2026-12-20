%% 3.1 Force excitation, undamped primary. Requires Optimization Toolbox.
mu = 0.05; d = 0;
r = linspace(0,2,10001);
fine = linspace(0,2,100001);
x0 = [1 0.1];    % Start independently of the classical design
dh = denHartog(mu);
% First try the direct sampled maximum. A step-size stop is possible.
cost = @(x) ObjectiveFunction(x,r,mu,d);
opt = optimoptions('fmincon','Algorithm','sqp','Display','off', ...
    'FiniteDifferenceType','central','StepTolerance',1e-10);
[xDirect,~,flagDirect] = fmincon(cost,x0,[],[],[],[],[.8 .01],[1.2 .30],[],opt);
% Cross-check with the ceiling formulation used in the design charts.
[x,J,flag,gap] = optimizeDVA(mu,d,x0);
fprintf('Direct flag %d, ceiling flag %d, grid gap %.2g\n',flagDirect,flag,gap)
X = [x0; dh; xDirect; x];
design = {'Initial';'Den Hartog';'Direct';'Epigraph'};
peak = zeros(4,1);
for i=1:4
    peak(i) = ObjectiveFunction(X(i,:),fine,mu,d);
end
T = table(design,X(:,1),X(:,2),peak,'VariableNames',{'Design','Beta','Xi_a','J'});
disp(T); writetable(T,'F31.csv')
% Direct and epigraph traces nearly coincide. Show only the latter here.
A = @(v) abs(FRF_DVA(r,mu,v(1),v(2),d));
figure('Color','w')
plot(r,A(x0),'k:',r,A(dh),'b-',r,A(x),'r--','LineWidth',2)
xlabel('Frequency ratio r'); ylabel('|G_{11}|'); grid on; xlim([.6 1.4])
legend('Initial','Den Hartog','Reoptimized'); set(gca,'FontSize',13)
exportgraphics(gcf,'F31.pdf','ContentType','vector')
