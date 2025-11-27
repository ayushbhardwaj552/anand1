clc; clear; close;

// ----------------------------
// Continuous random signal
// ----------------------------
t = 0:0.001:1;                 // fine time axis
x_cont = grand(1, length(t), "nor", 0, 1); 
// gaussian random, mean=0, std=1

// ----------------------------
// Discrete random signal
// ----------------------------
n = 0:1:30;                    // discrete index
x_disc = grand(1, length(n), "nor", 0, 1); 
// gaussian random samples


// =============================
//          PLOTTING
// =============================

// ----- Continuous Random Signal -----
subplot(2,1,1);
plot(t, x_cont);
title("Continuous Random Signal");
xlabel("t");
ylabel("Amplitude");
xgrid();


// ----- Discrete Random Signal -----
subplot(2,1,2);
plot2d3(n, x_disc);    // stem-style plot
plot(n, x_disc, 'o');  // markers on samples
title("Discrete Random Signal");
xlabel("n");
ylabel("Amplitude");
xgrid();
