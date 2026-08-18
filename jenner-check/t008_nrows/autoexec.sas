/* jenner-check bundle autoexec for t008_nrows
   Source macro: nrows (upstream, unmodified in script.sas)
   Builds a small synthetic "tmp" dataset so PROC SQL's select count(*)
   into a macro variable has real rows to count, and the %put echoes it
   to the log (this macro's only observable behavior).
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro nrows;

  proc sql noprint;
    select count(*) into :nrows
      from tmp;
  quit;

  %put &=nrows;

%mend;

/* synthetic sample (fabricated pnr, no real patient data) */
data tmp;
  input pnr $ indexyear;
  datalines;
P0001 2018
P0002 2019
P0003 2018
P0004 2020
P0005 2019
;
run;
