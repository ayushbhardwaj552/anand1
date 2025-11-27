clc; clear; close;

t  = 0:0.001:1;        // continuous time
n  = 0:0.1:10;         // MORE discrete points (was 0.9 earlier)

// Continuous signals
x1 = sin(2*%pi*5*t);   // continuous sine
x2 = cos(2*%pi*5*t);   // continuous cosine

// Discrete signals
xd1 = sin(2*%pi*0.1*n);   // discrete sine
xd2 = cos(2*%pi*0.1*n);   // discrete cosine

// ----------------------------
// SUBPLOT 1 : Continuous Sine
// ----------------------------
subplot(2,2,1);
plot(t, x1);
title("Continuous Sine Wave");
xlabel("Time");
ylabel("Amplitude");

// ----------------------------
// SUBPLOT 2 : Continuous Cosine
// ----------------------------
subplot(2,2,2);
plot(t, x2);
title("Continuous Cosine Wave");
xlabel("Time");
ylabel("Amplitude");

// ----------------------------
// SUBPLOT 3 : Discrete Sine (Stem + markers)
// ----------------------------
subplot(2,2,3);
plot2d3(n, xd1);       // stem-style plot
plot(n, xd1, 'o');     // add circles on samples
title("Discrete Sine Wave");
xlabel("n");
ylabel("Amplitude");

// ----------------------------
// SUBPLOT 4 : Discrete Cosine (Stem + markers)
// ----------------------------
subplot(2,2,4);
plot2d3(n, xd2);       // stem-style plot
plot(n, xd2, 'o');     // add circles on samples
title("Discrete Cosine Wave");
xlabel("n");
ylabel("Amplitude");
