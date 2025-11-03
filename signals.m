%% MATLAB code to reproduce the six continuous-time signals
%  Figure 1 (top row) : unit impulse, unit step
%  Figure 1 (middle row) : unit ramp, exponential decay
%  Figure 1 (bottom row) : sinc function (full figure)
%  Figure 2 : continuous-time sinc function (zoomed version)

clear; close all; clc;

% -------------------------------------------------------------------------
% Common time vector (dense enough for smooth plots)
% -------------------------------------------------------------------------
t = linspace(-10,10,2000);   % same t for all plots

% -------------------------------------------------------------------------
% 1) Continuous-time unit impulse  δ(t)  (approximated by a narrow Gaussian)
% -------------------------------------------------------------------------
sigma = 0.07;                     % width of the Gaussian
impulse = (1/(sigma*sqrt(2*pi))) * exp(-t.^2/(2*sigma^2));

% -------------------------------------------------------------------------
% 2) Unit step  u(t)
% -------------------------------------------------------------------------
step = double(t >= 0);

% -------------------------------------------------------------------------
% 3) Unit ramp  r(t) = t*u(t)
% -------------------------------------------------------------------------
ramp = t .* (t >= 0);

% -------------------------------------------------------------------------
% 4) Continuous-time exponential  exp(-|t|)
% -------------------------------------------------------------------------
expSig = exp(-abs(t));

% -------------------------------------------------------------------------
% 5) Sinc function  sinc(t) = sin(πt)/(πt)   (with sinc(0)=1)
% -------------------------------------------------------------------------
sincSig = sinc(t);                % MATLAB's built-in sinc uses sin(πt)/(πt)

% -------------------------------------------------------------------------
% Plotting
% -------------------------------------------------------------------------
figure('Name','Figure 1','NumberTitle','off','Position',[100 100 900 700]);

% ---- Top row ------------------------------------------------------------
subplot(3,2,1);                     % Unit impulse
plot(t,impulse,'LineWidth',1.5);
axis([-10 10 -0.1 1.1]);  grid on;
title('Continuous time unit impulse signal');
xlabel('continuous time t --->'); ylabel('amplitude');

subplot(3,2,2);                     % Unit step
plot(t,step,'LineWidth',1.5);
axis([-10 10 -0.1 1.1]);  grid on;
title('Unit step signal');
xlabel('continuous time t --->'); ylabel('amplitude');

% ---- Middle row ---------------------------------------------------------
subplot(3,2,3);                     % Unit ramp
plot(t,ramp,'LineWidth',1.5);
axis([-10 10 -0.5 10.5]); grid on;
title('Unit ramp signal');
xlabel('continuous time t --->'); ylabel('amplitude');

subplot(3,2,4);                     % Exponential decay
plot(t,expSig,'LineWidth',1.5);
axis([-10 10 -0.1 1.1]);  grid on;
title('continuous time exponential signal');
xlabel('continuous time t --->'); ylabel('amplitude');

% ---- Bottom row (full sinc) ---------------------------------------------
subplot(3,2,[5 6]);                 % spans both columns
plot(t,sincSig,'LineWidth',1.5);
axis([-10 10 -0.4 1.1]);  grid on;
title('continuous time sinc function');
xlabel('continuous time t --->'); ylabel('amplitude');

% -------------------------------------------------------------------------
% Figure 2 : zoomed-in sinc (same data, tighter axis)
% -------------------------------------------------------------------------
figure('Name','Figure 2','NumberTitle','off','Position',[100 100 560 420]);
plot(t,sincSig,'LineWidth',1.5);
axis([-10 10 -0.4 1.1]);  grid on;
title('continuous time sinc function');
xlabel('continuous time t --->'); ylabel('amplitude');

% (the two images you posted are exactly the two figures created above)