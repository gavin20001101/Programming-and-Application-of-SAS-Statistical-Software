/* sample rows standing in for sasuser.H_nhi_ipdte96 */
data H_nhi_ipdte96;
input ID_S birth_ym :$6. in_date :$8. DRUG_DOT PART_DOT MED_DOT;
datalines;
1 195501 20070312 1200 300 8200
2 196811 20070415 800 150 5100
1 197503 20070520 450 90 3300
2 198207 20070611 300 60 2500
1 199001 20070703 150 40 1800
2 194512 20070805 2200 500 12000
1 200105 20070901 100 20 900
2 197908 20071010 600 120 4000
1 195009 20071112 1800 420 9700
2 198803 20071215 250 55 2100
;
run;
data homework2; set work.H_nhi_ipdte96;
run;
proc corr data= homework2;
var DRUG_DOT;
with PART_DOT;
run;
data homework3; set work.H_nhi_ipdte96;
/*性別*/
length sex $6;
if ID_S = 1 then sex = 'Male';
if ID_S = 2 then sex = 'Female';
run;
proc means data = homework3 mean;
class sex;
var MED_DOT;
run;
data homework4; set homework3;
/*AGE*/
birth_ymd = input (birth_ym, yymmn6.);
in_datenum = input (in_date, yymmdd8.);
age = int(YRDIF(birth_ymd, in_datenum,'actual'));
/*分組*/
if 0<=age<20 then agedis = 1;
if 20<=age<40 then agedis = 2;
if 40<=age<60 then agedis = 3;
if 60<=age<80 then agedis = 4;
if 80<=age then agedis = 5;
proc means data = homework4 mean;
class agedis sex;
var MED_DOT;
run;
