/* Caller for discretise (DACS-DCM/SAS), macro unmodified below */
data tmp;
  set tmp;
  %discretise(count);
run;

proc print data=tmp noobs;
run;
