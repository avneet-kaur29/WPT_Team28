T1 = readtable("LUCAS_BEST_mag.csv");
freq1 = T1.Frequency_Hz;
s21_1 = T1.S21_Mag;

%T2 = readtable("NATHAN_BEST_mag.csv");
%freq2 = T2.Frequency_Hz;
%s21_2 = T2.S21_Mag;

T3 = readtable("OFF_mag.csv");
freq3 = T3.Frequency_Hz;
s21_3 = T3.S21_Mag;

lucas_dB = mag2db(s21_1);
%nathan_dB = mag2db(s21_2);
ref_dB = mag2db(s21_3);

plot(freq1, lucas_dB-ref_dB, 'LineWidth', 1.5)
hold on
%plot(freq2, nathan_dB-ref_dB, 'LineWidth', 1.5)
hold off

xlabel("Frequency (Hz)")
ylabel("Gain (dB)")
title("Focusing Gain vs Frequency")
%legend("Data collected by group","Data collected by Nathan", "Location", "best")
grid on