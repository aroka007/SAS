
*1 - Read in files (mock data standing in for the two .xlsx workbooks);
data income;
  input zip median pop;
  datalines;
15001 48686 6495
15038 93890 14494
15075 77044 10132
15112 71029 9280
15149 66100 14210
15186 63282 10757
15223 95331 19162
15260 83690 4823
15297 53932 21976
15334 53188 3363
15371 59246 17303
15408 97152 18935
15445 60839 15743
15482 75625 15644
15519 88023 5474
15556 57219 8898
15593 43890 6624
15630 76820 19114
15667 43939 11362
15704 63342 12968
15741 65863 19565
15778 58495 1558
15815 86104 13444
15852 86248 18075
15999 51000 4000
15998 47000 2500
;
run;

data grad;
  input zip_code __college_grad_;
  datalines;
15001 0.0993
15038 0.1192
15075 0.2782
15112 0.1944
15149 0.2195
15186 0.1488
15223 0.2566
15260 0.2046
15297 0.2908
15334 0.31
15371 0.0606
15408 0.3259
15445 0.1569
15482 0.2431
15519 0.1725
15556 0.133
15593 0.2987
15630 0.3495
15667 0.072
15704 0.1703
15741 0.282
15778 0.2954
15815 0.3495
15852 0.1916
16001 0.1500
;
run;

*2&3 - Merge files together;
data grad;
  set grad;
  rename __college_grad_ = CollGrad zip_code=zip;
run;

proc contents data=income;
proc contents data=grad;
run;

proc sort data=income; by zip;
proc sort data=grad; by zip;
data match noinc nograd;
  merge income (in=a) grad (in=b); by zip;
  if a and b then output match;
  else if a then output nograd;
  else output noinc;

proc contents data=match;
proc contents data=noinc;
proc contents data=nograd;
run;


proc print data=noinc (obs=20);
proc print data=nograd (obs=20);
run;


*4a - Quartiles of Coll Grad;
proc univariate data=match;
  var CollGrad;
run;

*4b - CollGradGroup;
proc format;
  value collgradf 1='low' 2='med-low' 3='med-high' 4='high';
data match;
  set match;
  if collgrad > 0.19150 then CollGradGrp = 4;
  else if collgrad > 0.12375 then CollGradGrp = 3;
  else if collgrad > 0.084 then CollGradGrp = 2;
  else if collgrad > . then CollGradGrp = 1;
  label CollGradGrp="College Graduation Group";
  format CollGradGrp collgradf.;

proc contents data=match;
run;

*4c - Median Income Graph;
proc univariate data=match noprint;
  histogram median;
run;

*4d - mean of median by CollGradGrp;
proc means data=match mean;
  var median pop;
  class collgradgrp;
  output out=myout;
proc print data=myout;
  where _type_=1 and _stat_='MEAN';
run;
