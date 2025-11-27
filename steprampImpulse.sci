clc; clear; close;

// Time axes
t = -5:0.01:5;       // continuous time (row vector)
n = -10:1:10;        // discrete time (row vector)

// ============================
// CONTINUOUS SIGNALS
// ============================

// Unit Step: u(t)  (convert boolean to double)
u_t = double(t >= 0);

// Unit Ramp: r(t)
r_t = t .* (t >= 0);

// Continuous Unit Impulse (approx): put 1 at t = 0 using tolerance
delta_t = zeros(t);
idx_t0 = find(abs(t) < 1e-8); // tolerance to catch t==0
if size(idx_t0, '*') > 0 then
    delta_t(idx_t0(1)) = 1;
end

// ============================
// DISCRETE SIGNALS
// ============================

// Unit Step: u[n]  (make numeric)
u_n = double(n >= 0);

// Unit Ramp: r[n]
r_n = n .* (n >= 0);
r_n = double(r_n); // ensure real

// Unit Impulse: δ[n]
delta_n = zeros(n);
idx_n0 = find(n == 0);
if size(idx_n0, '*') > 0 then
    delta_n(idx_n0(1)) = 1;
end
delta_n = double(delta_n);

// ============================
//       PLOTTING
// ============================

// ---------- Continuous Unit Step ----------
subplot(3,2,1);
plot(t, u_t);
title("Continuous Unit Step u(t)");
xlabel("t"); ylabel("Amplitude");
xgrid();

// ---------- Discrete Unit Step ----------
subplot(3,2,2);
plot2d3(n, u_n);      // both arguments are numeric
plot(n, u_n, 'o');    // add markers
title("Discrete Unit Step u[n]");
xlabel("n"); ylabel("Amplitude");
xgrid();

// ---------- Continuous Unit Ramp ----------
subplot(3,2,3);
plot(t, r_t);
title("Continuous Unit Ramp r(t)");
xlabel("t"); ylabel("Amplitude");
xgrid();

// ---------- Discrete Unit Ramp ----------
subplot(3,2,4);
plot2d3(n, r_n);
plot(n, r_n, 'o');
title("Discrete Unit Ramp r[n]");
xlabel("n"); ylabel("Amplitude");
xgrid();

// ---------- Continuous Impulse (approx) ----------
subplot(3,2,5);
plot(t, delta_t);
title("Continuous Impulse δ(t) (approx)");
xlabel("t"); ylabel("Amplitude");
xgrid();

// ---------- Discrete Impulse ----------
subplot(3,2,6);
plot2d3(n, delta_n);
plot(n, delta_n, 'o');
title("Discrete Impulse δ[n]");
xlabel("n"); ylabel("Amplitude");
xgrid();
