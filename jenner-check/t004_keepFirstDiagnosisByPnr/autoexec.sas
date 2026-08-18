/* jenner-check bundle autoexec for t004_keepFirstDiagnosisByPnr
   Source macro: keepFirstDiagnosisByPnr (upstream, unmodified in script.sas)
   Builds a synthetic "tmp" dataset with several diagnoses per pnr so the
   sort-then-first.pnr pattern has real duplicates to collapse.
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro keepFirstDiagnosisByPnr;

  proc sort data = tmp;
    by pnr diagnosisDate;
  run;
  
  data tmp;
    set tmp;
    by pnr diagnosisDate;
    
    if first.pnr then
      output tmp;
  run;

%mend;

/* synthetic sample (fabricated pnr + diagnosisDate + diagnosis code, no real patient data) */
data tmp;
  informat pnr $10. diagnosisDate yymmdd10. C_DIAG $8.;
  format diagnosisDate yymmdd10.;
  input pnr $ diagnosisDate C_DIAG $;
  datalines;
P0001 2019-03-01 E119
P0001 2018-11-15 I509
P0001 2020-06-20 J449
P0002 2021-02-10 E119
P0002 2020-01-05 I509
P0003 2019-08-08 J449
P0004 2022-01-01 E119
P0004 2019-05-05 I509
P0004 2021-10-10 J449
;
run;
