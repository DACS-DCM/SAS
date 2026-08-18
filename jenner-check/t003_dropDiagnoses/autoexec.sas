/* jenner-check bundle autoexec for t003_dropDiagnoses
   Source macros: dropDiagnosesBefore, dropDiagnosesAfter (upstream, unmodified in script.sas)
   Builds a synthetic "tmp" dataset of diagnosis dates spanning the study window
   so both WHERE-clause filters have rows to drop on each side.
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro dropDiagnosesBefore(date);

data tmp;
  set tmp;
  where &date. <= diagnosisDate;
run;

%mend;

%macro dropDiagnosesAfter(date);

  data tmp;
    set tmp;
    where diagnosisDate <= &date.;
  run;

%mend;

/* synthetic sample (fabricated pnr + diagnosisDate, no real patient data) */
data tmp;
  informat pnr $10. diagnosisDate yymmdd10.;
  format diagnosisDate yymmdd10.;
  input pnr $ diagnosisDate;
  datalines;
P0001 2015-06-01
P0002 2017-11-20
P0003 2018-05-12
P0004 2019-08-03
P0005 2020-01-30
P0006 2021-12-15
P0007 2022-03-04
P0008 2023-07-19
;
run;
