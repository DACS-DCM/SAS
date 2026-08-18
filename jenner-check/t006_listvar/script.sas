/* Caller for listvar (DACS-DCM/SAS), macro unmodified below */
%listvar(tmp);

proc print data=tmpnames noobs;
  var varnum name label;
run;
