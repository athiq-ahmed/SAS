proc means data = sashelp.class;
run;

proc means data = sashelp.class n nmiss mean median maxdec=2;
run;

proc means data = sashelp.class ;
var height weight;
run;
proc means data = sashelp.class;
class sex;
run;

proc means data = sashelp.class noprint;
class age sex;
output out = mclass;
run;
proc print data = mclass;
run;
