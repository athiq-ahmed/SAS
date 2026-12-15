data assignment;
input name $;
s1 = substr(name,1,1);
s2 = substr(name,2);
up= upcase(s1);
low=lowcase(s2);
con = cats(up,low);
cards;
 Dhoni
 SEHWAG
 sachin
 VIRAT
 raina
 ;
run;
proc print data = assignment;
run;
data one;
infile cards;
input name $ s1 s2 @@; 
cards;
a 12 24 b 24 25
c 14 45
;
run;
proc print data = one;
run;
data cat;
x0 = ' my ';
x1 = ' sas ';
x2 = ' program ';
up1 = upcase(x0);
up2 = upcase(x1);
up3 = upcase(x2);
r1 = cats(up1,'*',up2,'#',up3);
r2 = cat(up1,'*',up2,'#',up3);
run;
proc print data = cat;
run;

/*date function*/

*day() month() year() qtr() week()
today() date() time() datetime()
weekday()
datejul()
intck()
intnx()
yrdif()
;
data date_func;
tod = '22apr22'd;
dd = day(tod);
mm = month(tod);
yy = year(tod);
qq = qtr(tod);
ww = week(tod);
run;
proc print data = date_func;
format tod date7.;
run;
data date_func1;
tod = 18663;
dd = day(tod);
mm = month(tod);
yy = year(tod);
qq = qtr(tod);
ww = week(tod);
run;
proc print data = date_func1;
