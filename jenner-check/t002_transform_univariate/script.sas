/* From MultipleRegression.sas: the log/sqrt/cube-root transform of "casual"
   (the author's fix for its right-skewed distribution), the four PROC MEANS
   comparisons across the raw and transformed variables, and the PROC
   UNIVARIATE normality/moments checks. Unmodified except for the data
   source (mydata.daily -> WORK.daily, see autoexec.sas). ODS graphics
   (histogram/qqplot) are left in; PLOT/PLOTS statements report through log
   NOTEs even where inline images aren't rendered. */
data daily_transf; /* Creating transformed data */
	set daily;
	log_casual= log(casual);
	sqrt_casual= sqrt(casual);
	cube_casual= casual**(1/3);
run;

/*1 a*/
proc means data = daily_transf N mean stddev min max skewness kurtosis q1 median q3 maxdec=2;
	var casual ;
run;
proc means data = daily_transf N mean stddev min max skewness kurtosis q1 median q3 maxdec=2;
	var log_casual ;
run;
proc means data = daily_transf N mean stddev min max skewness kurtosis q1 median q3 maxdec=2;
	var sqrt_casual ;
run;
proc means data = daily_transf N mean stddev min max skewness kurtosis q1 median q3 maxdec=4;
	var cube_casual;
run;

proc univariate data=daily_transf normal;
 	var casual log_casual sqrt_casual cube_casual;
 	histogram / normal(mu=est sigma=est) ;
 	qqplot / normal (mu=est sigma=est);

 	ods select moments means goodnessoffit histogram qqplot ;
run;
