/* jenner-check bundle autoexec for t001_setTimeToEventVars
   Source: setTimeToEventVars.sas (upstream, unmodified below)
   This autoexec loads the macro library files the script depends on
   (%load, %setEventOfInterestDateTo, %setCompetingEventDateTo, %setEventDate,
   %setEvent, %saveAs) and builds a small synthetic "population" dataset with
   the columns setEvent/setEventDate expect (exitdate, in addition to the
   event-date columns the chain itself derives).
   options obs=100; caps input rows for the captured run. */
options obs=100;

%macro load(dataset);
  data tmp;
    set &dataset.;
  run;
%mend;

%macro setEventOfInterestDateTo(eventOfInterestDate);
  data tmp;
    set tmp;
    eventOfInterestDate = &eventOfInterestDate.;
    format eventOfInterestDate yymmdd10.;
  run;
%mend;

%macro setCompetingEventDateTo(competingeventdate);
  data tmp;
    set tmp;
    competingeventdate = &competingeventdate.;
    format competingeventdate yymmdd10.;
  run;
%mend;

%macro setEventDate;
  data tmp;
    set tmp;
    eventdate = min(eventOfInterestDate, competingeventdate, exitdate);
    format eventdate yymmdd10.;
  run;
%mend;

%macro setEvent;
  data tmp;
    set tmp;

    if eventdate = exitdate then
      event = 0;

    if eventdate = competingeventdate then
      event = 2;

    if eventdate = eventOfInterestDate then
      event = 1;
  run;
%mend;

%macro saveAs(dataset);
  data &dataset.;
    set tmp;
  run;
%mend;

/* synthetic population sample (fabricated, not real patient data) --
   pnr is a made-up id, exitdate mimics the study-exit column setEvent reads */
data population;
  informat pnr $10. exitdate yymmdd10.;
  format exitdate yymmdd10.;
  input pnr $ exitdate;
  datalines;
P0001 2021-03-15
P0002 2020-08-22
P0003 2022-11-30
P0004 2019-12-01
P0005 2023-05-17
P0006 2021-07-09
P0007 2020-01-25
P0008 2022-02-14
P0009 2021-09-03
P0010 2023-01-19
;
run;

%let myEventOfInterestDate = '01JAN2021'd;
%let myCompetingEventDate = '01JUL2022'd;
