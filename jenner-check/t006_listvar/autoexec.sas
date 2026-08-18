/* jenner-check bundle autoexec for t006_listvar
   Source macro: listvar (upstream, unmodified in script.sas)
   Builds a small synthetic "tmp" dataset with labeled columns so
   PROC CONTENTS' out= has real variable metadata to list.
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro listvar(dataset);

	proc contents data=&dataset. out=&dataset.names(keep=name varnum memname label) noprint;
	run;

	proc sort data=&dataset.names;
		by varnum;
	run;

%mend;

/* synthetic sample (fabricated pnr + labeled columns, no real patient data) */
data tmp;
  length pnr $10 sex $1;
  label pnr = "Person ID"
        indexyear = "Index year"
        sex = "Sex";
  input pnr $ indexyear sex $;
  datalines;
P0001 2018 M
P0002 2019 F
P0003 2020 F
;
run;
