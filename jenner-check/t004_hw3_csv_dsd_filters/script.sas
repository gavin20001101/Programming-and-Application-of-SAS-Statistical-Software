data Music;
infile datalines  dlm = ',' dsd missover;
input BandName :$30. GigDate :MMDDYY10. EightPM NightPM TenPM ElevenPM;
list;
datalines;
Lazy Stevens,03/17/2022,45,38,52,40
"Bell, Book and Candle",03/18/2022,30,35,,20
Screaming Meemies,03/19/2022,50,60,55,48
Ice Plant,03/20/2022,20,25,30
;
run;

data Music2;
infile datalines  dlm = ',' dsd missover;
input BandName :$30. GigDate :MMDDYY10. EightPM NightPM TenPM ElevenPM;
if EightPM>40 and TenPM>50;
list;
datalines;
Lazy Stevens,03/17/2022,45,38,52,40
"Bell, Book and Candle",03/18/2022,30,35,,20
Screaming Meemies,03/19/2022,50,60,55,48
Ice Plant,03/20/2022,20,25,30
;
run;
proc print data = music2;
format GigDate MMDDYY10.;
run;

data Music3;
infile datalines  dlm = ',' dsd missover;
input BandName :$30. GigDate :MMDDYY10. EightPM NightPM TenPM ElevenPM;
if EightPM>40 or TenPM>50;
list;
datalines;
Lazy Stevens,03/17/2022,45,38,52,40
"Bell, Book and Candle",03/18/2022,30,35,,20
Screaming Meemies,03/19/2022,50,60,55,48
Ice Plant,03/20/2022,20,25,30
;
run;
proc print data = music3;
format GigDate MMDDYY10.;
run;
