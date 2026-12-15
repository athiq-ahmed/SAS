data modelling;
input invoice horsepower mpg_city mpg_highway weight;
cards;
25000 200 20 25 4000
21000 215 15 27 4500
28000 258 19 58 5500
30000 325 56 29 4902
31858 420 38 38 3982
42000 401 28 39 2145
32454 268 38 48 3125
41025 478 45 48 3456
;
run;
proc reg data=modelling outest=est;
model invoice = horsepower mpg_city mpg_highway weight / selection=adjrsq sse aic bic sbc adjrsq cp rmse;
run; quit;
proc reg data=modelling outest=est0;
model invoice = horsepower mpg_city mpg_highway weight / noint selection=adjrsq sse aic bic sbc adjrsq cp rmse;
run; quit;
