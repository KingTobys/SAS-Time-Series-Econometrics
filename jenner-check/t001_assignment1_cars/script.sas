*Question 1;
proc print data=sashelp.cars;
where origin ="Europe";
by make;
var make model type mpg_city mpg_highway;
title "Car Brands and Models in Europe";
run;





*Question 2;
proc print data=sashelp.cars;
run;

data suv;
set sashelp.cars;
where type= 'SUV' & origin='USA' & drivetrain='All';
drop type;
label MSRP = 'MSRP of SUV';
run;

PROC PRINT DATA=SUV LABEL;
RUN;

*Question 3;
proc sort data=sashelp.cars out=sorted_cars (keep=origin type cylinders mpg_city);
by origin type cylinders;
run;

*Question 4;
data usacars;
set sashelp.cars;
where origin='USA' & invoice/msrp >=0.8 & cylinders>=6 and mpg_highway>=30;
run;


