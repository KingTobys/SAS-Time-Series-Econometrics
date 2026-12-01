/* cap input rows for the captured run */
options obs=100;

/* stand-in for the course library: MYCON.MIDS with a monthly series y and its log (96 rows) */
libname mycon '.';
data mycon.mids;
  retain seed 20230 lag_e 0 log_y 4.6;
  do i = 1 to 96;
    e = 0.02*rannor(seed);
    log_y = log_y + 0.01 + e + 0.5*lag_e;
    lag_e = e;
    y = exp(log_y);
    date = intnx('month', '01jan2012'd, i-1);
    format date date9.;
    output;
  end;
  drop i seed e lag_e;
run;
