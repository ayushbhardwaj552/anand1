clc; clear; close;

// Time axes
t = -5:0.01:5;          // continuous time
n = -10:0.2:10;         // MORE discrete points (step=0.2)

// ----------------------
// Continuous Signals
// ----------------------
exp_cont = exp(-0.5*t);       // continuous exponential
gauss_cont = exp(-t.^2);      // continuous Gaussian

// ----------------------
// Discrete Signals
// ----------------------
exp_disc = exp(-0.2*n);       // discrete exponential
gauss_disc = exp(-n.^2);      // discrete Gaussian


// =====================
//       PLOTTING
// =====================

// -------- 1. Continuous Exponential --------
subplot(2,2,1);
plot(t, exp_cont);
title("Continuous Exponential Signal");
xlabel("t"); ylabel("Amplitude");

// -------- 2. Discrete Exponential --------
subplot(2,2,2);
plot2d3(n, exp_disc);     // stem-like plot
// Add circles on top of each sample
plot(n, exp_disc, 'o');
title("Discrete Exponential Signal");
xlabel("n"); ylabel("Amplitude");

// -------- 3. Continuous Gaussian --------
subplot(2,2,3);
plot(t, gauss_cont);
title("Continuous Gaussian Signal");
xlabel("t"); ylabel("Amplitude");

// -------- 4. Discrete Gaussian --------
subplot(2,2,4);
plot2d3(n, gauss_disc);     // stem-like
// Add circles on samples
plot(n, gauss_disc, 'o');
title("Discrete Gaussian Signal");
xlabel("n"); ylabel("Amplitude");
