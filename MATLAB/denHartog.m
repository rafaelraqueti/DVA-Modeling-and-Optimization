function x = denHartog(mu)
% Classical displacement benchmark for harmonic force and zeta1 = 0.
% xi_a = beta*zeta_a, where zeta_a uses the absorber frequency.
x = [1/(1+mu), sqrt(3*mu/(8*(1+mu)^3))];
end
