% Load the S-parameter file
s = sparameters("File_OFF.s2p");

% Extract frequency and S21
freq = s.Frequencies(:);
s21 = squeeze(s.Parameters(2,1,:));

% Export S21 as linear magnitude
s21Mag = abs(s21);

T = table(freq, s21Mag, ...
    'VariableNames', {'Frequency_Hz', 'S21_Mag'});

writetable(T, "OFF_mag.csv");
