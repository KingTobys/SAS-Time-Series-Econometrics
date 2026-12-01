/* cap input rows for the captured run */
options obs=100;

/* stand-in for the course library: MYCON.AMZNGARCH with daily closing prices (100 rows) */
libname mycon '.';
data mycon.amzngarch;
  retain seed 91 lp 4.6;
  do i = 1 to 100;
    lp = lp + 0.0005 + 0.02*rannor(seed);
    Close = exp(lp);
    date = '04jan2021'd + i - 1;
    format date date9.;
    output;
  end;
  drop i seed lp;
run;
