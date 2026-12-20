function [x,J,flag,gap] = optimizeDVA(mu,d,x0)
% Minimize the largest amplitude. x = [beta, xi_a], d = zeta1.
% Add a ceiling t and require the response at each sampled r to stay below t.
% This avoids differentiating max() where two peaks exchange roles.
lb = [0.8 0.01 0]; ub = [1.2 0.30 Inf];
opt = optimoptions('fmincon','Algorithm','sqp','Display','off', ...
    'FiniteDifferenceType','central','StepTolerance',1e-10, ...
    'OptimalityTolerance',1e-8,'ConstraintTolerance',1e-9, ...
    'MaxFunctionEvaluations',2000,'MaxIterations',500);
r = linspace(0,2,101);
fine = linspace(0,2,100001);
x = x0;
for pass = 1:15
    y0 = [x, ObjectiveFunction(x,r,mu,d)];
    constraints = @(y) ceiling(y,r,mu,d);
    [y,t,flag] = fmincon(@(y)y(3),y0,[],[],[],[],lb,ub,constraints,opt);
    x = y(1:2);
    % Check for missed peaks and add their frequencies to the next solve.
    a = abs(FRF_DVA(fine,mu,x(1),x(2),d));
    J = max(a);
    gap = J-t;
    if abs(gap) <= 1e-7, break, end
    mid = a(2:end-1);
    k = find(mid >= a(1:end-2) & mid > a(3:end)) + 1;
    r = unique([r fine(k)]);
end
if flag <= 0 || abs(gap)>1e-5 || J > ObjectiveFunction(denHartog(mu),fine,mu,d)+1e-6
    warning('Review mu=%g, zeta1=%g, exitflag=%d, gap=%g',mu,d,flag,gap)
end
end

function [c,ceq] = ceiling(y,r,mu,d)
% fmincon expects c <= 0. Each frequency gives one inequality.
G = FRF_DVA(r,mu,y(1),y(2),d);
c = abs(G(:)) - y(3);
ceq = [];
end
