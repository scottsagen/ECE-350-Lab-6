% ECE 350 Lab 6
%% Part 1
% 1-3 
t = -10:0.01:10;

%1-4 
a0 = 1/4;
ak_str = 'sin(k*pi/4)./(k*pi)';
w0 = pi/4;

% Series for each N
[y3, ~]  = fourier_series(ak_str, a0, w0, -3:3, t);
[y5, ~]  = fourier_series(ak_str, a0, w0, -5:5, t);
[y7, ~]  = fourier_series(ak_str, a0, w0, -7:7, t);
[y50, ~] = fourier_series(ak_str, a0, w0, -50:50, t);

% Plots
figure;
subplot(2,2,1);
plot(t, real(y3)), grid on;
title('SS N = 3'), xlabel('t'), ylabel('x_3(t)');

subplot(2,2,2);
plot(t, real(y5)), grid on;
title('SS N = 5'), xlabel('t'), ylabel('x_5(t)');

subplot(2,2,3);
plot(t, real(y7)), grid on;
title('SS N = 7'), xlabel('t'), ylabel('x_7(t)');

subplot(2,2,4);
plot(t, real(y50)), grid on;
title('SS N = 50'), xlabel('t'), ylabel('x_{50}(t)');

%% Part 2
% 2-1
% Parameters from part 1
t = -10:0.01:10;
w0 = pi/4;
ak_str = 'sin(k*pi/4)./(k*pi)';
k_arr = -50:50;

% Series for each a0
y0  = real(fourier_series(ak_str, 0,  w0, k_arr, t));
y1  = real(fourier_series(ak_str, 1,  w0, k_arr, t));
y_2 = real(fourier_series(ak_str,-2,  w0, k_arr, t));
y6  = real(fourier_series(ak_str, 6,  w0, k_arr, t));

% Plot 
figure;
subplot(2,2,1);
plot(t, y0, 'LineWidth', 1.2); grid on;
title('SS a_0 = 0'); xlabel('t'); ylabel('x(t)');

subplot(2,2,2);
plot(t, y1, 'LineWidth', 1.2); grid on;
title('SS a_0 = 1'); xlabel('t'); ylabel('x(t)');

subplot(2,2,3);
plot(t, y_2, 'LineWidth', 1.2); grid on;
title('SS a_0 = -2'); xlabel('t'); ylabel('x(t)');

subplot(2,2,4);
plot(t, y6, 'LineWidth', 1.2); grid on;
title('SS a_0 = 6'); xlabel('t'); ylabel('x(t)');

%% Part 3
% Parameters
t = -10:0.01:10;
a0 = 1/4;
ak_str = 'sin(k*pi/4)./(k*pi)';
k_arr = -50:50;

% Series with each w0
y1 = real(fourier_series(ak_str, a0, 1, k_arr, t));
y2 = real(fourier_series(ak_str, a0, 2, k_arr, t));
y4 = real(fourier_series(ak_str, a0, 4, k_arr, t));

% Plots
figure;
subplot(3,1,1);
plot(t, y1, 'LineWidth', 1.2); grid on;
title('SS w_0 = 1'); xlabel('t'); ylabel('x(t)');

subplot(3,1,2);
plot(t, y2, 'LineWidth', 1.2); grid on;
title('SS w_0 = 2'); xlabel('t'); ylabel('x(t)');

subplot(3,1,3);
plot(t, y4, 'LineWidth', 1.2); grid on;
title('SS w_0 = 4'); xlabel('t'); ylabel('x(t)');

%% Part 4
% 4-2 
% Parameters
t = -10:0.01:10;
w0 = pi/4;
k_arr = -50:50;

a0     = 1/4;
ak_str = 'sin(k*pi/4)./(k*pi)';

b0 = 4 * a0;
bk_str = '4*(sin(k*pi/4)./(k*pi))';

x = real(fourier_series(ak_str, a0, w0, k_arr, t));
y1 = real(fourier_series(bk_str, b0, w0, k_arr, t));

figure;
plot(t, x, 'LineWidth', 1.2); hold on;
plot(t, y1, 'LineWidth', 1.2); grid on;
xlabel('t'); ylabel('y1(t)');
title('SS y1(t) and x(t)');
legend('x(t)', 'y_1(t) = 4 x(t)', 'Location','best');

% 4-4
a0     = 1/4;
ak_str = 'sin(k*pi/4)./(k*pi)';

b0 = -3 * a0;
bk_str = '-3*(sin(k*pi/4)./(k*pi))';

x = real(fourier_series(ak_str, a0, w0, k_arr, t));
y2 = real(fourier_series(bk_str, b0, w0, k_arr, t));

figure;
plot(t, x, 'LineWidth', 1.2); hold on;
plot(t, y2, 'LineWidth', 1.2); grid on;
xlabel('t'); ylabel('y1(t)');
title('SS y2(t) and x(t)');
legend('x(t)', 'y_2(t) = 4 x(t)', 'Location','best');

%% Part 5
% 5-2
% Parameters
t = -10:0.01:10;
w0     = pi/4;
k_arr  = -50:50;

a0     = 1/4;
ak_str = 'sin(k*pi/4)./(k*pi)';

ck_str = '(sin(k*pi/4)./(k*pi)).*exp(-j*k*pi/4)';
c0 = a0; 

z1 = real(fourier_series(ck_str, c0, w0, k_arr, t));
x = real(fourier_series(ak_str, a0, w0, k_arr, t));

% Plot 
figure;
plot(t, x,  'LineWidth', 1.2); hold on;
plot(t, z1, 'LineWidth', 1.2); grid on;
xlabel('t'); ylabel('signal');
title('SS z1(t) and x(t)');
legend('x(t)', 'z_1(t) = x(t - 1)', 'Location','best');

% 5-4
ck_str = '(sin(k*pi/4)./(k*pi)).*exp(j*k*pi/2)';
c0 = a0; 

z2 = real(fourier_series(ck_str, c0, w0, k_arr, t));
x = real(fourier_series(ak_str, a0, w0, k_arr, t));

% Plot 
figure;
plot(t, x,  'LineWidth', 1.2); hold on;
plot(t, z2, 'LineWidth', 1.2); grid on;
xlabel('t'); ylabel('signal');
title('SS z2(t) and x(t)');
legend('x(t)', 'z_1(t) = x(t + 2)', 'Location','best');

%% Part 6 
% 6-2
t    = -18:0.01:18;               
w0   = pi/3;                       
karr = -60:60;

d0 = 3;
dk_str = '(3*j)./(pi*k)';         
s = real(fourier_series(dk_str, d0, w0, karr, t));

figure; 
plot(t, s, 'LineWidth', 1.2); grid on;
xlabel('t'); ylabel('s(t)');
title('SS Sawtooth s(t)');

% 6-4
e0     = d0;
ek_str = '(-3*j)./(pi*k)';
s2 = real(fourier_series(ek_str, e0, w0, karr, t));

% Plots
figure;
subplot(2,1,1);
plot(t, s, 'LineWidth', 1.2); grid on;
title('SS s(t)'); xlabel('t'); ylabel('amplitude');

subplot(2,1,2);
plot(t, s2, 'LineWidth', 1.2); grid on;
title('SS s_2(t) = s(-t)'); xlabel('t'); ylabel('amplitude');

%% Part 7
% 7-2
% Parameters
t    = -18:0.01:18;     
w0   = pi/3;
karr = -120:120;

f0     = 3/2;
fk_str = '(-6)./(pi^2*k.^2).*(mod(k,2)~=0)';  % zero for even k
q = real(fourier_series(fk_str, f0, w0, karr, t));

figure; plot(t, q, 'LineWidth', 1.2); grid on;
xlabel('t'); ylabel('q(t)'); title('SS Triangular q(t)');

% 7-4

% f
f0 = 3/2;
fk_str = '(-6)./(pi^2*k.^2).*(mod(k,2)~=0)';
q = real(fourier_series(fk_str, f0, w0, karr, t));

% g
g0 = 0;
gk_str = '(2)./(j*pi*k).*(mod(k,2)~=0)';
q2 = real(fourier_series(gk_str, g0, w0, karr, t));

% Plot
figure;
subplot(2,1,1);
plot(t, q,  'LineWidth', 1.2); grid on; 
title('SS q(t)'); 
xlabel('t'); ylabel('q');

subplot(2,1,2);
plot(t, q2, 'LineWidth', 1.2); grid on; 
title('SS q_2(t)=dq/dt'); 
xlabel('t'); ylabel('q_2');