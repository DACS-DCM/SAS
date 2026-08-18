/* jenner-check bundle autoexec for t007_discretise
   Source macro: discretise (upstream, unmodified in script.sas)
   The macro is a data-step statement macro (recodes low counts to "<5" and
   otherwise keeps the numeric value as text) -- it's invoked inline inside
   a data step in script.sas, exactly as the macro is written to be used.
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro discretise(variable);
	discretised&variable.=put(&variable.,7.);

	if &variable. < 5 then
		discretised&variable.="<5";
	drop &variable.;
	rename discretised&variable.=&variable.;
%mend;

/* synthetic sample (fabricated pnr + small-cell count, no real patient data) */
data tmp;
  input pnr $ count;
  datalines;
P0001 12
P0002 2
P0003 7
P0004 1
P0005 25
P0006 4
;
run;
