/* cap input rows for the captured run */
options obs=100;
options validvarname=any; /* the course data uses names with blanks, e.g. 'Adj Close'n */

/* stand-in for the course library: MYCON.WALMART with a daily adjusted-close series (100 rows) */
libname mycon '.';
data mycon.walmart(rename=(p='Adj Close'n));
  retain seed 77 p 60;
  do i = 1 to 100;
    p = p + 0.05 + 0.6*rannor(seed);
    Date = '02jan2020'd + i - 1;
    format Date date9.;
    output;
  end;
  drop i seed;
run;
