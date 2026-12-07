T1 = readtable("File_1_S2P_LCOM_S21_mag.csv");
freq1 = T1.Frequency_Hz(:);
s21_1 = T1.S21_Mag(:);

T2 = readtable("Nathan_S2P_LCOM_mag.csv");
freq2 = T2.Frequency_Hz(:);
s21_2 = T2.S21_Mag(:);

R = 3.1496;
c = 3e8;

Gain1 = s21_1 .* (4*pi*R) ./ (c ./ freq1);
Gain2 = s21_2 .* (4*pi*R) ./ (c ./ freq2);

idx1 = isfinite(freq1) & isfinite(Gain1);
idx2 = isfinite(freq2) & isfinite(Gain2);

figure
plot(freq1(idx1), Gain1(idx1), '.-', 'LineWidth', 1.5, 'MarkerSize', 12)
hold on
plot(freq2(idx2), Gain2(idx2), '.-', 'LineWidth', 1.5, 'MarkerSize', 12)
hold off
grid on
axis tight
xlabel("Frequency (Hz)")
ylabel("Gain")
title("Gain vs Frequency")
legend("Data collected by group", "Data collected by Nathan", "Location", "best")
