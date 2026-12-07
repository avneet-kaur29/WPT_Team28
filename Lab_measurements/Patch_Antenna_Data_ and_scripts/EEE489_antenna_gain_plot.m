
T1 = readtable("File_1_S2P_LCOM_S21_mag.csv");
freq1 = T1.Frequency_Hz;
s21_1 = T1.S21_Mag;

T2 = readtable("Nathan_S2P_LCOM_mag.csv");
freq2 = T2.Frequency_Hz;
s21_2 = T2.S21_Mag;

wavelengths2 = 3e8 ./ freq2;
wavelengths1 = 3e8 ./ freq1;
R = 3.1496;

% Assumes G_r = G_t
Gain1 = (s21_1 .* (4*pi*R)) ./ wavelengths1;


% Assumes G_r = G_t
Gain2 = (s21_2 .* (4*pi*R)) ./ wavelengths2;


Gain1_dB = mag2db(Gain1);
Gain2_dB = mag2db(Gain2);

plot(freq1, Gain1_dB, 'LineWidth', 1.5)
hold on
%plot(freq2, Gain2_dB, 'LineWidth', 1.5)
hold off

xlabel("Frequency (Hz)")
ylabel("Gain (dB)")
title("Receiver Gain vs Frequency")
%legend("Data collected by group", "Data collected by Nathan", "Location", "best")
grid on


