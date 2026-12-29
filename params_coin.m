% Coin (aluminium, approximated as one shorted ring)
m = 0.002;  g = 9.81;  b = 0.001;   % mass, gravity, assumed damping
rc = 0.009;                         % effective ring radius (m)
R = 5.0e-4; L = 1.6e-8;             % ring resistance, inductance

% Coil (approximated as N turns in one loop)
N = 100; a = 0.015; f = 20e3; Imax = 5;   % I is PEAK amplitude
z_min = 0.002; z_eq = 0.006;

% Mutual inductance vs height
mu0 = 4*pi*1e-7;  w = 2*pi*f;
z_tab = linspace(z_min, 0.020, 200);
k2 = 4*a*rc ./ ((a+rc)^2 + z_tab.^2);
[K, E] = ellipke(k2);
k = sqrt(k2);
M = mu0*N*sqrt(a*rc) .* ((2./k - k).*K - (2./k).*E);

% Average lift = c(z)*I^2
c_tab = -0.5 * (w^2*L/(R^2 + (w*L)^2)) .* M .* gradient(M, z_tab);
I0 = sqrt(m*g / interp1(z_tab, c_tab, z_eq))   % hover current