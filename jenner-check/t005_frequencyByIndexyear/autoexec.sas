/* jenner-check bundle autoexec for t005_frequencyByIndexyear
   Source macro: frequencyByIndexyear (upstream, unmodified in script.sas)
   Builds a synthetic "tmp" dataset with an indexyear column (including a
   missing value) so PROC FREQ's /missing option has something to show.
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro frequencyByIndexyear;

	proc freq data=tmp;
		tables indexyear /missing out=tmp;
	run;


%mend;

/* synthetic sample (fabricated pnr + indexyear, no real patient data) */
data tmp;
  input pnr $ indexyear;
  datalines;
P0001 2018
P0002 2019
P0003 2018
P0004 .
P0005 2020
P0006 2019
P0007 2018
P0008 2020
;
run;
