/* From MultipleRegression.sas ("2 d" block): the author's dummy-variable
   encoding of season/weekday/month, then PROC REG with SELECTION=STEPWISE
   over the full covariate set -- this is the "stepwise elimination" the
   repo is named for. Unmodified from the original except for the shared
   daily.sas7bdat -> WORK.daily source swap. */
data newdaily_transf;
	set daily_transf;
	if season='winter' then Winter =1; else Winter =0;
	if season='spring' then Spring =1; else Spring =0;
	if season='summer' then Summer =1; else Summer =0;
	if season='fall' then Autumn =1; else Autumn =0;

	if weekday='Monday' then Monday =1; else Monday =0;
	if weekday='Tuesday' then Tuesday =1; else Tuesday =0;
	if weekday='Wednesday' then Wednesday =1; else Wednesday =0;
	if weekday='Thursday' then Thursday =1; else Thursday =0;
	if weekday='Friday' then Friday =1; else Friday =0;
	if weekday='Saturday' then Saturday =1; else Saturday =0;
	if weekday='Sunday' then Sunday =1; else Sunday =0;


	if month='January' then January =1; else January =0;
	if month='February' then February =1; else February =0;
	if month='March' then March =1; else March =0;
	if month='April' then April =1; else April =0;
	if month='May' then May =1; else May =0;
	if month='June' then June =1; else June =0;
	if month='July' then July =1; else July =0;
	if month='August' then August =1; else August =0;
	if month='September' then September =1; else September =0;
	if month='October' then October =1; else October =0;
	if month='November' then November =1; else November =0;
	if month='December' then December =1; else December =0;
	run;

proc reg data=newdaily_transf plots=none;
	model cube_casual = atemp hum windspeed workingday yr
						Winter Spring Autumn Summer

						Monday Tuesday Wednesday Thursday Friday Saturday Sunday

						January February March April May June
						July August September October November
						December

						/ selection=stepwise;
	run;
