
% Task 1: Continuous-Time Signals
% Common time axis
t = -10:0.01:10;   % time axis from -10 to 10

%% 1. Unit Impulse δ(t)
x_impulse = zeros(size(t));    % all zeros
x_impulse(t == 0) = 1;         % spike at t=0

figure;
stem(t, x_impulse, 'filled'); grid on;
title('Unit Impulse δ(t)');
xlabel('time t (s)'); ylabel('amplitude');
exportgraphics(gcf, 'impulse_signal.png','Resolution',300);

%% 2. Unit Step u(t)
u = double(t >= 0);            % 0 for t<0, 1 for t>=0

figure;
plot(t, u, 'LineWidth', 1.5); grid on;
xlabel('time t (s)'); ylabel('amplitude');
title('Unit Step u(t)');
ylim([-0.2 1.2]);
exportgraphics(gcf, 'unit_step.png','Resolution',300);

%% 3. Unit Ramp r(t)
r = t .* (t >= 0);             % 0 for t<0, t for t>=0

figure;
plot(t, r, 'LineWidth', 1.5); grid on;
xlabel('time t (s)'); ylabel('amplitude');
title('Unit Ramp r(t)');
exportgraphics(gcf, 'unit_ramp.png','Resolution',300);

%% 4. Exponential Signal e^{a t}
a = -0.5;                      % decay rate (positive for growth)
x_exp = exp(a*t);              % exponential for all t

figure;
plot(t, x_exp, 'LineWidth', 1.5); grid on;
xlabel('time t (s)'); ylabel('amplitude');
title('Exponential Signal e^{a t}');
ylim([0 6]);                   % fix y-axis
exportgraphics(gcf, 'exponential_signal.png','Resolution',300);

%% 5. Signum Function sgn(t)
x_signum = zeros(size(t));     % initialize zeros
x_signum(t > 0) = 1;           % +1 for t>0
x_signum(t < 0) = -1;          % -1 for t<0

figure;
plot(t, x_signum, 'LineWidth', 1.5); grid on;
xlabel('time t (s)'); ylabel('amplitude');
title('Signum Signal sgn(t)');
ylim([-1.5 1.5]);
exportgraphics(gcf, 'signum_signal.png','Resolution',300);

%% 6. Sinc Function sinc(t)
x_sinc = sinc(t);              % MATLAB sinc = sin(pi*t)/(pi*t)

figure;
plot(t, x_sinc, 'LineWidth', 1.5); grid on;
xlabel('time t (s)'); ylabel('amplitude');
title('Sinc Function sinc(t)');
ylim([-0.4 1.0]);              % zoom on main lobe
exportgraphics(gcf, 'sinc_signal.png','Resolution',300);
