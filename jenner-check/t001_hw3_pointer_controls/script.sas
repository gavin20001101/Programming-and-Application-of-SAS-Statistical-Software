data temperature;
infile datalines;
input city $ state $ / NormalHigh NormalLow / RecordHigh RecordLow;
datalines;
Nome AK
55 44
88 29
Miami FL
90 75
97 65
Raleigh NC
88 68
105 50
;
run;
data temperature2;
infile datalines;
input city $ state $ #2 NormalHigh NormalLow #3 RecordHigh RecordLow;
datalines;
Nome AK
55 44
88 29
Miami FL
90 75
97 65
Raleigh NC
88 68
105 50
;
run;

data rain;
infile datalines;
input City $ State $ NormalRain MeanDaysRain @@;
datalines;
Nome AK 2.5 15 Miami FL 6.1 18 Raleigh NC 3.7 12
Boston MA 3.4 12 Seattle WA 3.0 19
;
run;
proc print data = temperature;
run;
proc print data = temperature2;
run;
proc print data = rain;
run;
