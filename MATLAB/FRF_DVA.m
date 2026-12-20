function G11 = FRF_DVA(r, mu, beta, xi_a, zeta1)
%FRF_DVA Complex dimensionless displacement FRF under harmonic force on m1.
%   G11 = X1/(F0/k1) using the exp(1i*omega*t) convention.
%   r     = omega/omega_n (scalar or vector), omega_n = sqrt(k1/m1)
%   mu    = ma/m1
%   beta  = sqrt(ka/ma)/omega_n
%   xi_a  = ca/(2*ma*omega_n), normalized by the PRIMARY frequency
%   zeta1 = c1/(2*m1*omega_n)
%   All design parameters are nonnegative scalars. Use mu = 0 for no DVA.
%   Reference: Argenziano et al. (2022), doi:10.1016/j.jsv.2022.117213
%   Section 2.1, Eqs. (1)-(4) and (7). For beta > 0, xi_a = beta*xi_2.

% Dynamic stiffness of the uncoupled primary system, divided by k1
Z1 = 1 - r.^2 + 2i*zeta1.*r;

% No absorber or no mechanical coupling
if mu == 0 || (beta == 0 && xi_a == 0)
    G11 = 1 ./ Z1;
    return
end

% Spring and dashpot coupling, divided by ma*omega_n^2
z = beta^2 + 2i*xi_a.*r;

% Primary displacement normalized by the static displacement
num = z - r.^2;
den = Z1.*num - mu*r.^2.*z;
G11 = num ./ den;

% Static limit for a purely viscous coupling
if beta == 0
    G11(r == 0) = 1;
end
end
