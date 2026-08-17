/* From MultipleRegression.sas ("2 a" block): Pearson + Fisher + Spearman
   correlations between the cube-root-transformed casual count and the
   weather covariates, unmodified from the author's script. */
proc corr data=daily_transf fisher spearman plots=matrix(histogram) plots(maxpoints=none);
	var cube_casual atemp temp hum windspeed;
	run;
