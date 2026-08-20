*****Author: Luis Ortiz III****
*****Date: 12/11/23*****;

*****Task 1*****;

***** Jenner compatibility bundle note *****;
***** The original script pulled its CSV from a course URL         *****;
***** (https://www4.stat.ncsu.edu/~online/ST307/Data/lortiz_house.csv) *****;
***** that is no longer reachable (course site taken down after     *****;
***** the semester). Replaced with an inline DATALINES sample built  *****;
***** from the same columns (MoSold, SalePrice, YearRemodAdd,       *****;
***** GrLivArea, ExterQual, BsmtUnfSF, RoofMatl) the original script *****;
***** reads. All PROC steps and their options are unmodified.       *****;

DATA work.import;
  INPUT MoSold SalesPrice SalePrice YearRemodAdd GrLivArea BsmtUnfSF
        ExterQual $ RoofMatl $;
  DATALINES;
5 208500 208500 2003 1710 150 Gd CompShg
6 181500 181500 1976 1262 284 TA CompShg
9 223500 223500 2002 1786 434 Gd CompShg
2 140000 140000 1970 1717 540 TA CompShg
12 250000 250000 2000 2198 490 Gd CompShg
10 143000 143000 1970 1362 64 TA CompShg
8 307000 307000 2005 1694 317 Gd CompShg
11 200000 200000 1973 2090 216 TA CompShg
4 129900 129900 1950 1774 952 TA CompShg
1 118000 118000 1965 1077 140 TA CompShg
6 175500 175500 2005 1040 134 Gd CompShg
6 165500 165500 1962 2324 90 Ex CompShg
5 277500 277500 2006 1965 1017 Gd CompShg
3 309000 309000 1960 1704 851 Gd CompShg
9 145000 145000 1996 1600 953 TA CompShg
7 153000 153000 1968 1187 218 TA CompShg
5 109500 109500 1955 1064 0 TA CompShg
7 82000 82000 1970 894 356 TA CompShg
10 160000 160000 2003 1339 391 TA CompShg
5 170000 170000 1957 1502 260 TA CompShg
;
RUN;

***This is the start of the datastep that will copy the bean dataset from permanent to temporary library.;

DATA work.import;
SET work.import;

****This removes observations where the MoSold variable takes on a value less than or equal to 4.***;

IF (MoSold <= 4) THEN DELETE;

*****This is used to create a new variable with a name of my choosing and divided by 10000***;

PriceInMillions = SalesPrice/10000;

*****This is used to drop the variables.*****;

DROP BsmtUnfSF;
DROP RoofMatl;
RUN;

****This step is using a PROC step to create a scatter plot on the x and y axis and colors them****;

PROC SGPLOT DATA = work.import;
SCATTER X = YearRemodAdd Y = SalePrice/GROUP = ExterQual;
RUN;

****From this PROC step above, I can observe that the year 2000 for the variable YearRemodAdd has the most residual plots****;

****From this PROC step above, I will observe that the variable GrLivArea has the most plots between 1000 and 2000*****;

****This step is used to fit a multiple linear regression model using SalePrice as the response varibale with YearRemodAdd and GrLivArea as predictors****;
PROC GLM DATA = work.import plots = all;
model SalePrice = YearRemodAdd GrLivArea/CLPARM;
RUN;
quit;
