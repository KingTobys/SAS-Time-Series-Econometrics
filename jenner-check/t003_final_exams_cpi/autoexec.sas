/* cap input rows for the captured run */
options obs=100;

/* stand-in for the course library: MYCON.FE with a monthly CPI series (96 rows) */
libname mycon '.';
data mycon.fe;
  retain seed 4711 g 0.002 lcpi 5.4 e1 0;
  do i = 1 to 96;
    e = 0.0008*rannor(seed);
    g = g + e;                     /* drifting growth rate */
    lcpi = lcpi + g + 0.002*rannor(seed);
    CPIAUCSL = exp(lcpi);
    date = intnx('month', '01jan2015'd, i-1);
    format date date9.;
    output;
  end;
  drop i seed g lcpi e e1;
run;
