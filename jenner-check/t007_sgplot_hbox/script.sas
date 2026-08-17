/* From MultipleRegression.sas ("1 a"/"1 b" blocks): the author's horizontal
   box plots comparing the raw and transformed casual distributions, plus
   the formatted vertical box plots split by season and workingday/year,
   unmodified from the original. */
proc sgplot data=daily_transf;
	hbox casual;
	run;
proc sgplot data=daily_transf;
	hbox log_casual;
	run;
proc sgplot data=daily_transf;
	hbox sqrt_casual;
	run;
proc sgplot data=daily_transf;
	hbox cube_casual;
	run;

proc format;
	value workingdayf 0='weekend and public holiday' 1='Working day';
	value yrf 0='2011' 1='2012';
	run;
proc sgplot data=daily_transf;
format workingday workingdayf.;
vbox casual / category=season Group=workingday;
run;

proc sgplot data=daily_transf;
format yr yrf.;
vbox casual / category=season Group=yr;
run;
