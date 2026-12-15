
data blood;
input Subject Gender$ blood_Type$ age_Group$ WBC RBC Chol;
cards;
1 Female AB Young 7710 7.40 258
2 Male AB Old 6560 4.70 .
3 Male A Young 5690 7.53 184
4 Male B Old 6680 6.85 .
5 Male A Young . 7.72 187
6 Male A Old 6140 3.69 142
7 Female A Young 6550 4.78 290
8 Male O Old 5200 4.96 151
9 Male O Young . 5.66 311
10 Female O Young 7710 5.55 .
run;
proc print;
run;
*Any variable listed in a TABLE statement must be listed in a CLASS statement 
or a VAR statement;
proc tabulate data = blood;
class gender;
tables gender;
run;
/*Describing the Three PROC TABULATE Operators*/

*A space between variables in a TABLE statement is used to concatenate table values;
proc tabulate data = blood format = 6.;
class gender blood_type;
tables gender blood_type;
run;

proc tabulate data = blood format = 6.;
class gender blood_type;
tables gender ,blood_type;
run;

proc tabulate data = blood format = 6.;
class gender blood_type;
tables gender*blood_type;
run;
/*using the keyword ALL*/
*When you place ALL after a variable name in a table request, PROC TABULATE includes a column
representing all levels of the preceding variable;
proc tabulate data = blood format = 6.;
class gender blood_type;
tables gender all ,blood_type all;
run;
/*descriptive statistics*/
proc tabulate data = blood;
var wbc rbc;
tables wbc rbc;
run;
proc tabulate data = blood;
var rbc wbc;
tables rbc*mean wbc*mean;
run;
proc tabulate data = blood;
var rbc wbc;
tables (rbc wbc)* (sum mean std); 
run;
proc tabulate data = blood;
class gender age_group;
var rbc wbc;
tables gender all ,(rbc wbc)* (sum mean std); 
run;
proc tabulate data = blood;
class gender age_group;
var rbc wbc;
tables (gender all)*(age_group all) ,(rbc wbc)* (sum mean std); 
run;
/*format*/
proc tabulate data = blood;
var rbc wbc;
tables rbc*mean*f=7.2 wbc*mean*f=comma8.2;
run;
/*renaming - keylabel*/
proc tabulate data = blood;
class gender age_group;
var rbc wbc;
tables (gender all)*(age_group all) ,(rbc wbc)* (sum mean std); 
keylabel all='Total' sum='Summation' mean='Average' std='Standard Deviation';
run;
/*Eliminating the N column in a PROC TABULATE table*/
proc tabulate data = blood f=6.;
class gender;
tables gender*n=' ';
/*keylabel n = ' ';*/
run;
*The NOSEPS (no separators) procedure option removes the internal horizontal separator lines 
from the table, shortening the table considerably;
proc tabulate data = blood noseps;
class gender age_group;
var rbc wbc;
tables (gender all)*(age_group all) ,(rbc wbc)* (sum mean std); 
run;
proc tabulate data = blood ;
class gender age_group;
var rbc wbc;
