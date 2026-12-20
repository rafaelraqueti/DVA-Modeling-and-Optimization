function [J, rPeak] = ObjectiveFunction(x, r, mu, zeta1)
%OBJECTIVEFUNCTION Largest sampled displacement magnification.
%   x = [beta, xi_a], with xi_a = ca/(2*ma*omega_n).
%   r is a nonempty vector of frequency ratios.
%   mu and zeta1 are fixed during optimization.
%   J is the peak magnitude. rPeak is the first ratio attaining J.
%   Use a sufficiently fine grid and check convergence after optimization.
%   Example: J = ObjectiveFunction([1, 0.1], linspace(0,2,10001), 0.05, 0);

% Design variables
beta = x(1);
xi_a = x(2);

% Complex dimensionless frequency response
G11 = FRF_DVA(r, mu, beta, xi_a, zeta1);

% Maximum amplitude over the prescribed frequency grid
[J, idx] = max(abs(G11));
rPeak = r(idx);
end
