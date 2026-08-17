/* From MultipleRegression.sas ("2 c" block): best-subsets model selection
   by R-square/adjusted R-square/Mallows' Cp, plus a VIF collinearity check,
   unmodified from the author's script. */
proc reg data=daily_transf plots=none;
	model cube_casual = atemp temp hum windspeed / selection = rsquare adjrsq cp best=3;
	run;

proc reg data=daily_transf plots=none;
	model cube_casual = atemp temp hum windspeed / vif;
	run;
