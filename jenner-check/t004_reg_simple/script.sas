/* From MultipleRegression.sas ("2 b" block): the author's simple regression
   of cube_casual on temperature, with regression diagnostics and a saved
   residual output dataset, unmodified from the original. */
proc sgscatter data=daily_transf;
plot cube_casual*atemp;
run;

proc reg data=daily_transf plots(only)=diagnostics;
model cube_casual = atemp;
output out=residual_cube_casual residual= cube_casual_residual;
run;

proc reg data=daily_transf plots=diagnostics(unpack);
	model cube_casual = atemp/ clb;

	run;
