/* Caller for dropDiagnosesBefore + dropDiagnosesAfter (DACS-DCM/SAS), macros unmodified below */
%dropDiagnosesBefore('01JAN2018'd);
%dropDiagnosesAfter('31DEC2021'd);

proc print data=tmp noobs;
  var pnr diagnosisDate;
run;
