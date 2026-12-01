*===User-defined formats=====;
*==========================================================;
/*Keep and Drop (variables) used either as options or as statements*/

data a (keep=name id gender wavg);
input name $ id $ gender $ mid1 mid2 final dob mmddyy8. major $25.;
format dob mmddyy10.;
wavg=mid1*0.3+mid2*0.3+final*0.4;
*keep name id gender wavg;
cards;
Steve  2342 M 75 82 85 01/28/82 Economics
Jen 2783 F 67 65 70 04/08/84 Mathematics
Chris 3218 M 89 93 90 08/23/83 Electronic Engineering
Matt 3569 M 82 . 95 06/01/83 Music
Vivien 1498 F 77 85 83 11/05/82 History
Amy 4136 F . 82 87 10/27/84 Political Science
;
run;
proc print;run;


/*PROC FORMAT*/
proc format;
value grfmt 90-high='A'
           80-<90='B'
           70-<80='C'
           60-<70='D'
           low-<60='F';

value $gdfmt 'F'='Female'
             'M'='Male';
run;

proc print data=a;
format wavg grfmt. gender $gdfmt.;



/*proc means - descriptive statistics*/
data a;
input name $ id $ gender $ mid1 mid2 final dob mmddyy8. major $25.;
format dob mmddyy10.;
cards;
Steve  2342 M 75 82 85 01/28/82 Economics
Jen 2783 F 67 65 70 04/08/84 Mathematics
Chris 3218 M 89 93 90 08/23/83 Electronic Engineering
Matt 3569 M 82 . 95 06/01/83 Music
Vivien 1498 F 77 85 83 11/05/82 History
Amy 4136 F . 82 87 10/27/84 Political Science
;
run;

proc sort data=a;by gender;run;

proc means data=a;
by gender;
run;


proc means data=a noprint;
class gender;*by gender;
var final;/*can include more than one variable*/
title 'summary of final grade';
output out=a_stats n=num mean=avrg min=mn max=mx std=sigma;
run;

