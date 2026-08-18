/* jenner-check bundle autoexec for t002_findEntryDate_findExitDate
   Source macros: findEntryDate, findExitDate (upstream, unmodified in script.sas)
   Builds a synthetic "tmp" dataset with the columns each macro's max()/min()
   expression reads. options obs=100; caps input rows for the captured run. */
options obs=100;

%macro findEntryDate;

  data tmp;
    set tmp;
    entrydate = max(studyStartDate, date5yearsAfterIndate, lowerAgeLimitDate);
    format entrydate yymmdd10.;
  run;

%mend;

%macro findExitDate;

  data tmp;
    set tmp;
    exitdate = min(studyEndDate, emigrationDate, upperAgeLimitDate, deathdate);
    format exitdate yymmdd10.;
  run;

%mend;

/* synthetic sample (fabricated pnr + dates, no real patient data) */
data tmp;
  informat pnr $10. studyStartDate date5yearsAfterIndate lowerAgeLimitDate
            studyEndDate emigrationDate upperAgeLimitDate deathdate yymmdd10.;
  format studyStartDate date5yearsAfterIndate lowerAgeLimitDate
         studyEndDate emigrationDate upperAgeLimitDate deathdate yymmdd10.;
  input pnr $ studyStartDate studyEndDate date5yearsAfterIndate
        lowerAgeLimitDate emigrationDate upperAgeLimitDate deathdate;
  datalines;
P0001 2015-01-01 2022-12-31 2016-06-01 2015-03-10 2022-12-31 2030-01-01 2022-12-31
P0002 2015-01-01 2022-12-31 2017-02-15 2015-01-01 2019-11-20 2028-06-01 2022-12-31
P0003 2015-01-01 2022-12-31 2018-09-01 2015-01-01 2022-12-31 2025-04-15 2020-07-04
P0004 2015-01-01 2022-12-31 2016-01-01 2018-08-22 2022-12-31 2022-12-31 2022-12-31
P0005 2015-01-01 2022-12-31 2019-05-05 2015-01-01 2021-03-01 2027-09-09 2022-12-31
;
run;
