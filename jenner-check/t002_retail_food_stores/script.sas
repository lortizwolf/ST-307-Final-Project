*****Author: Luis Ortiz III****
*****Date: 12/11/23*****;

*********Task 2*********;


*******https://catalog.data.gov/dataset/retail-food-stores;

*******This dataset is of interest to me because of the fact that as
*******a marketer, I will use this data from New York to understand where consumers make purchases across the state in terms of retail food stores;

****Observing the variables, county, operation type, establishment type, street name, city, and state is categorical.;
****Establishment type of whether if the establishment is a JAC, JACK, A, or JABC.;
****Operation type is if it is a store or another type of place to sell products.;
****License number, zip code, street number, and georeference are quantitative variables.;
*******https://catalog.data.gov/dataset/retail-food-stores;

***** Jenner compatibility bundle note *****;
***** The original script imported a local CSV                       *****;
***** (/home/u63548610/Fall 2023/Retail_Food_Stores.csv) that only    *****;
***** existed on the author's course sandbox. Replaced with an inline *****;
***** DATALINES sample carrying the same columns the PROC IMPORT +    *****;
***** RENAME step produced (county, zip_code, street_number,          *****;
***** license_number, operation_type, street_name, square_footage,    *****;
***** establishment_type, state). All PROC steps and options below    *****;
***** are unmodified from the original.                               *****;

DATA work.import;
  LENGTH county $20 operation_type $10 street_name $20
         establishment_type $6 state $2;
  INPUT county $ zip_code street_number license_number
        operation_type $ street_name $ square_footage
        establishment_type $ state $;
  DATALINES;
Kings 11201 100 500001 STORE Court_St 1200 JAC NY
Kings 11215 205 500002 STORE 5th_Ave 950 JACK NY
Kings 11217 310 500003 STORE Flatbush_Ave 1500 JAC NY
Kings 11201 415 500004 STORE Atlantic_Ave 800 A NY
Kings 11220 520 500005 STORE 4th_Ave 500000 JAC NY
Queens 11354 101 500006 STORE Main_St 1100 JABC NY
Queens 11375 202 500007 STORE Austin_St 350000 JABC NY
Queens 11101 303 500008 STORE Vernon_Blvd 900 A NY
Queens 11432 404 500009 STORE Hillside_Ave 1050 JACK NY
NewYork 10001 505 500010 STORE 7th_Ave 1300 JAC NY
NewYork 10002 606 500011 STORE Delancey_St 700 A NY
NewYork 10003 707 500012 STORE 3rd_Ave 1600 JACK NY
NewYork 10024 808 500013 STORE Broadway 1000 JAC NY
Suffolk 11720 909 500014 STORE Main_St 850 A NY
Suffolk 11901 111 500015 STORE Nichols_Rd 950 JABC NY
Erie 14201 222 500016 STORE Elmwood_Ave 780 A NY
Erie 14202 333 500017 STORE Main_St 1400 JAC NY
Monroe 14604 444 500018 STORE East_Ave 1250 JACK NY
Monroe 14607 555 500019 STORE Park_Ave 690 A NY
Kings 11238 666 500020 STORE Vanderbilt_Ave 1150 JAC NY
;
RUN;

PROC CONTENTS DATA = work.import;
RUN;

***This is the start of the datastep that will copy the bean dataset from permanent to temporary library.;
data work.import;
set work.import;
run;

****This code is used to display which counties have the most stores to carry the product and the percentage of each.;
****Looking at this code, I was surprised I had to rename variables of this length.;

PROC FREQ DATA = work.import;
TABLES county;
RUN;

***This PROC step explains how many stores have a certain amount of frequency across the state of NY without cumulative percentages.;

PROC FREQ DATA = work.import;
TABLES square_footage/nopercent nocum;
RUN;

****This PROC step is used to calculate the number, mean, median, std, min, and max of the square footage.;

PROC MEANS DATA = work.import N MEAN STD MIN MAX;
VAR square_footage;
RUN;


***This barplot describes which county has the most stores for the product;

PROC SGPLOT DATA = work.import;
VBAR county;
run;

****Which county has the stores for the product to be marketed? The answer is Kings.;
****Observing this code, I was surprised that Kings county had a significantly larger amount of stores to sell a product.;

***This code discusses which establishment type in the state of New York has the most square footage.;


PROC SGPANEL DATA = work.import;
PANELBY state;
SCATTER X = establishment_type y = square_footage/group = county;
RUN;

****Using the previous code to fit into a linear regression model*****;

PROC GLM DATA = work.import PLOTS(MAXPOINTS=500000)= all;
CLASS establishment_type;
model square_footage = establishment_type/CLPARM;
RUN;
QUIT;

Data work.import;
Set work.import;
log_square_footage_plus5 = log(square_footage + 5);
run;

****This GLM procedure also is from previous line saboved modified to re-analyze the data*****;

PROC GLM DATA = work.import PLOTS(MAXPOINTS=500000) = all;
CLASS establishment_type;
model log_square_footage_plus5 = establishment_type/CLPARM;
RUN;
QUIT;
