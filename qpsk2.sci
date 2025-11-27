clc; clear; close;

N  = 10;           // number of bits (must be even)
Tb = 1; 
n  = 100; 
Fs = 5/Tb;

// Time vectors
t_bit   = Tb*(0:n-1)/n;
t_data  = Tb*(0:N*n-1)/n;

// Generate random data
data = round(rand(1, N));
data_expanded = kron(data, ones(1, n));

//////////////////////////////////////////////////////////
// Gray Mapping
//////////////////////////////////////////////////////////
function [I,Q] = gray_map(b1,b2)
    if b1==0 & b2==0 then I=+1; Q=+1;
    elseif b1==0 & b2==1 then I=-1; Q=+1;
    elseif b1==1 & b2==1 then I=-1; Q=-1;
    elseif b1==1 & b2==0 then I=+1; Q=-1;
    end
endfunction

// Gray De-Mapping
function [b1,b2] = gray_demod(I,Q)
    if  I>0 & Q>0  then b1=0; b2=0;
    elseif I<0 & Q>0 then b1=0; b2=1;
    elseif I<0 & Q<0 then b1=1; b2=1;
    elseif I>0 & Q<0 then b1=1; b2=0;
    end
endfunction

//////////////////////////////////////////////////////////
// QPSK Modulation
//////////////////////////////////////////////////////////
Tx = [];  Rx_bits = [];
I_even = [];   Q_odd = [];

for k = 1:2:N
    b1 = data(k);
    b2 = data(k+1);

    [I,Q] = gray_map(b1,b2);

    symbol = I*cos(2*%pi*Fs*t_bit) + Q*sin(2*%pi*Fs*t_bit);

    Tx = [Tx symbol];

    // EVEN INDEX → only I*cos carrier component  
    I_even = [I_even  I*cos(2*%pi*Fs*t_bit)];

    // ODD INDEX → only Q*sin carrier component
    Q_odd  = [Q_odd   Q*sin(2*%pi*Fs*t_bit)];
end

t_total = Tb*(0:length(Tx)-1)/n;

//////////////////////////////////////////////////////////
// Demodulation
//////////////////////////////////////////////////////////
for k = 1:N/2
    seg = Tx((k-1)*n+1 : k*n);

    I_dem = inttrap(t_bit, seg .* cos(2*%pi*Fs*t_bit)) * (2/Tb);
    Q_dem = inttrap(t_bit, seg .* sin(2*%pi*Fs*t_bit)) * (2/Tb);

    [b1,b2] = gray_demod(I_dem, Q_dem);
    Rx_bits = [Rx_bits b1 b2];
end

Rx_expanded = kron(Rx_bits, ones(1, n));

//////////////////////////////////////////////////////////
// PLOTTING SECTION  (7 Subplots)
//////////////////////////////////////////////////////////

scf(0); clf();

//-------------------------
// 1. Carrier Cosine Wave
//-------------------------
subplot(3,3,1);
plot(t_bit, cos(2*%pi*Fs*t_bit), 'LineWidth', 2);
title("Carrier Cosine Wave (I-Channel)");
xlabel("Time"); ylabel("Cos(t)"); xgrid;

//-------------------------
// 2. Carrier Sine Wave
//-------------------------
subplot(3,3,2);
plot(t_bit, sin(2*%pi*Fs*t_bit), 'LineWidth', 2);
title("Carrier Sine Wave (Q-Channel)");
xlabel("Time"); ylabel("Sin(t)"); xgrid;

//-------------------------
// 3. Even Index I*cos Contribution
//-------------------------
subplot(3,3,3);
plot(t_total, I_even, 'LineWidth', 2);
title("Even Index Contribution  (I × cos Carrier)");
xlabel("Time"); ylabel("Amplitude"); xgrid;

//-------------------------
// 4. Odd Index Q*sin Contribution
//-------------------------
subplot(3,3,4);
plot(t_total, Q_odd, 'LineWidth', 2);
title("Odd Index Contribution (Q × sin Carrier)");
xlabel("Time"); ylabel("Amplitude"); xgrid;

//-------------------------
// 5. Input Binary Data
//-------------------------
subplot(3,3,5);
plot(t_data, data_expanded, 'LineWidth', 3);
title("Input Binary Data");
xlabel("Time"); ylabel("Bit"); xgrid;

//-------------------------
// 6. QPSK Modulated Wave
//-------------------------
subplot(3,3,6);
plot(t_total, Tx, 'LineWidth', 3);
title("QPSK Modulated Wave (Gray Coding)");
xlabel("Time"); ylabel("Amplitude"); xgrid;

//-------------------------
// 7. Demodulated Data
//-------------------------
subplot(3,3,7);
plot(t_data, Rx_expanded, 'LineWidth', 3);
title("Demodulated Binary Data");
xlabel("Time"); ylabel("Bit"); xgrid;

