data icecreamsales;
infile datalines firstobs = 3; 
input Flavor $ Location BoxedSales;
datalines;
Flavor Location Sales
header line to skip
Vanilla 1 200
Chocolate 2 150
Mint 3 90
Strawberry 1 120
;
run;
data icecreamsales2;
infile datalines firstobs = 3 obs = 5; 
input Flavor $ Location BoxedSales;
datalines;
Flavor Location Sales
header line to skip
Vanilla 1 200
Chocolate 2 150
Mint 3 90
Strawberry 1 120
;
run;

data class102;
infile datalines Missover;
input Name $ Test1 Test2 Test3 Test4 Test5;
datalines;
Amy 90 85 77 92 88
Ben 70 65 80
Cara 95 91
;
run;

data HomeAddress;
infile datalines  truncover;
input Name $1-15 Number Street $22-37;
list;
datalines;
Alice Wang     123  Main Street
Bob Lin        45   Oak Ave
Carol Chen     9    Pine
;
run;
proc print data = icecreamsales; run;
proc print data = icecreamsales2; run;
proc print data = class102; run;
proc print data = HomeAddress; run;
