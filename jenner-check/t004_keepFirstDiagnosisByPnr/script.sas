/* Caller for keepFirstDiagnosisByPnr (DACS-DCM/SAS), macro unmodified below */
%keepFirstDiagnosisByPnr;

proc print data=tmp noobs;
  var pnr diagnosisDate C_DIAG;
run;
