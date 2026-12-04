data freeways;
infile datalines;
input type $ @; if type = 'surface' then delete;
input Name $ 9-38 AMTraffic PMTraffic;
datalines;
freeway  Edens Expressway             1800 2200
surface  Lake Shore Drive             900  1100
freeway  Kennedy Expressway           2500 2900
surface  Michigan Avenue              1500 2300
freeway  Dan Ryan Expressway          2100 2600
;
run;
data surface;
infile datalines;
input type $ Name $ 9-38 AMTraffic PMTraffic;
if type = 'surface' or PMTraffic > 2000;
datalines;
freeway  Edens Expressway             1800 2200
surface  Lake Shore Drive             900  1100
freeway  Kennedy Expressway           2500 2900
surface  Michigan Avenue              1500 2300
freeway  Dan Ryan Expressway          2100 2600
freeway  Stevenson Expressway         1200 1500
;
run;
proc print data = surface;
run;
proc print data = freeways;
run;
