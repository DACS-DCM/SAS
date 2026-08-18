/* Caller for findEntryDate + findExitDate (DACS-DCM/SAS), macros unmodified below */
%findEntryDate;
%findExitDate;

proc print data=tmp noobs;
  var pnr entrydate exitdate;
run;
