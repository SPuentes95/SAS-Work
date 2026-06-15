******************************************************************************
Course: Introduction to Data Management and Statistical Computing
Title: Homework
Author: Santiago Puentes Navas
Email: sp6925@nyu.edu
Date: Nov. 21, 2023
*******************************************************************************;

*Q1) Import ALQ_I_1.csv and ALQ_I_2.csv into SAS.;

libname homework "/home/u63584049/Homework/";

proc import
  datafile = "/home/u63584049/Homework/ALQ_I_1.csv"
  out = homework.ALQI1
  dbms = csv;
run;

proc import
  datafile = "/home/u63584049/Homework/ALQ_I_2.csv"
  out = homework.ALQI2
  dbms = csv;
run;

data ALQI1;
  set homework.ALQI1;
run; 

data ALQI2;
  set homework.ALQI2;
run; 

*Q2) Print the first 10 observations of the two imported tables (ALQ_I_1 and ALQ_I_2) using the print procedure.;

proc print data = ALQI1 (obs = 10);
run;

proc print data = ALQI2 (obs = 10);
run;

*Q3) Import DEMO_I_1.csv and DEMO_I_2.csv into SAS.;

proc import
  datafile = "/home/u63584049/Homework/DEMO_I_1.csv"
  out = homework.DEMOI1
  dbms = csv;
run;

proc import
  datafile = "/home/u63584049/Homework/DEMO_I_2.csv"
  out = homework.DEMOI2
  dbms = csv;
run;

data DEMOI1;
  set homework.DEMOI1;
run; 

data DEMOI2;
  set homework.DEMOI2;
run; 

*Q4) Print the first 10 observations of the two imported tables (DEMO_I_1 and DEMO_I_2)
using the print procedure. Include only SEQN, SDDSRVYR, RIDSTATR, and RIAGENDR.;

proc print data = DEMOI1 (obs = 10);
var SEQN SDDSRVYR RIDSTATR RIAGENDR;
run;

proc print data = DEMOI2 (obs = 10);
var SEQN SDDSRVYR RIDSTATR RIAGENDR;
run;

*Q5) Append ALQ_I_1 and ALQ_I_2 into one table. Name the new table ALQ_I_All.;

data ALQ_I_All;
  set ALQI1 ALQI2;
run;

*Q6) Append DEMO_I_1 and DEMO_I_2 into one table. Name the new table DEMO_I_All.;

data DEMO_I_All;
  set DEMOI1 DEMOI2;
run;

*Q7) Merge the combined demographic table (DEMO_I_All) with the alcohol table (ALQ_I_All)
by the SEQN variable (SEQN contains the participants’ sequence number);

proc sort data = ALQ_I_All;
by SEQN;
run;

proc sort data = DEMO_I_All;
by SEQN;
run;

data MergedNew;
  merge ALQ_I_All (in = fALQ)
  		DEMO_I_All (in = fDEMO);
  fromALQ = fALQ;
  fromDEMO = fDEMO;
  by SEQN;
run;

*Q8) Keep the observations that have data from both tables and delete the rest.;

data MergedNew;
  set MergedNew;
  where fromALQ = 1 & fromDEMO = 1;
run;

*Q9) Keep the following variables: RIDAGEYR, RIAGENDR, DMDEDUC2, DMDMARTL, RIDEXPRG, and ALQ101.
All other variables should be removed.;

data MergedNew;
  set MergedNew;
  keep RIDAGEYR RIAGENDR DMDEDUC2 DMDMARTL RIDEXPRG ALQ101;
run;

*Q10) Label the variables according to the table below:;

data MergedNew;
  set MergedNew;
  keep RIDAGEYR RIAGENDR DMDEDUC2 DMDMARTL RIDEXPRG ALQ101;
  label RIAGENDR = "Gender" RIDAGEYR = "Age (years)" DMDEDUC2 = "Education level"
  DMDMARTL = "Marital status" RIDEXPRG = "Pregnancy status at exam" 
  ALQ101 = "Had at least 12 alcohol drinks/1 yr?";
run;

*Q11) Label the variable categories according to the tables below.
The labels should be assigned to the variables.;

proc format;
  value genderLabel 1 = "Male" 2 = "Female";
  value eduLabel 1 = "Less than 9th grade" 2 = "9-11th grade (includess 12th grade with no diploma"
  3 = "High-school graduate/GED or equivalent" 4 = "Some college or AA degree"
  5 = "College graduate or above" 7 = "Refused" 9 = "Don't know";
  value maritalLabel 1 = "Married" 2 = "Widowed" 3 = "Divorced" 4 = "Separated"
  5 = "Never married" 6 = "Living with partner" 77 = "Refused" 99 = "Don't know";
  value pregLabel 1 = "Pregnant" 2 = "Not pregnant" 3 = "Cannot ascertain";
  value alcLabel 1 = "Yes" 2 = "No" 7 = "Refused" 9 = "Don't know/Not sure";
run;

data MergedNew;
	set MergedNew;
	format RIAGENDR genderLabel. DMDEDUC2 eduLabel. DMDMARTL maritalLabel. RIDEXPRG pregLabel. ALQ101 aclLabel.;
run;

*Q12) What is the median age?;

proc means data = MergedNew median;
	var RIDAGEYR;
run;

*The median age is 48 years;

*Q13) Keep observation of persons that are at the median age or below and delete the rest.
Use this new subset for all questions below.;

data MergedSample;
	set MergedNew;
	where RIDAGEYR <= 48;
run;

*Q14) How many persons are married, and how many never married?;

proc freq data= MergedSample;
	table DMDMARTL;
run;

*There are 1246 people with a Married status and 797 who never got married;

*Q15) What percentage of persons are female (include missing values)?;
proc freq data= MergedSample;
	table RIAGENDR /missing;
run;

*Females make up 53.21% of the dataset;

*Q16) What percentage of women aged 30 are divorced (include missing values)?;

proc freq data= MergedSample;
	table RIAGENDR * DMDMARTL /missing;
	where RIDAGEYR = 30;
run;

*3.19 percent of women aged 30 are divorced;

*Q17) What is the mean and standard deviation of age?;

proc univariate data= MergedSample;
	var RIDAGEYR;
run;

*The mean is 32.68 years and the standard deviation is 9.02 years;

*Q18) Recode the education variable into a new variable as shown below.
Label the new variable and the categories.;

proc format;
	value edunewLabel 1 = "No College Education" 2 = "Some college or AA degree and above"
	. = "Missing";
run;

data MergedSample;
	set MergedSample;
	if DMDEDUC2 = 1 then EDUCNEW = 1;
	if DMDEDUC2 = 2 then EDUCNEW = 1;
	if DMDEDUC2 = 3 then EDUCNEW = 1;
	if DMDEDUC2 = 4 then EDUCNEW = 2;
	if DMDEDUC2 = 5 then EDUCNEW = 2;
	if DMDEDUC2 = 7 then EDUCNEW = .;
	if DMDEDUC2 = 9 then EDUCNEW = .;
	if DMDEDUC2 = . then EDUCNEW = .;
	format EDUCNEW edunewLabel.;
run;

*Q19) Cross-tabulate the new variable and alcohol question ALQ101.
The table should include count, percentage, by row, percentages by column, and total percentages.
How many persons with some college education had at least 12 alcoholic drinks?;

proc freq data= MergedSample;
	table ALQ101 * EDUCNEW /missing;
run;

*There are 1046 people with some college education and had at least 12 alcoholic drinks;

*Q20) What percentage of married women and married men had at least 12 alcoholic drinks?
Include missing values.;

proc freq data= MergedSample;
	table ALQ101 * RIAGENDR/missing;
	where DMDMARTL = 1;
run;

*33.95% of married men and 25.20% of married women had at least 12 alcoholic drinks;

*Q21) Create a new table (i.e., dataset) that includes only females.
Use this new subset for all questions below.;

data FemSample;
	set MergedSample;
	where RIAGENDR = 2;
run;

*Q22) What percentage of women are pregnant (exclude missing values)?;

proc freq data= FemSample;
	table RIDEXPRG;
run;

*5.65% of women are pregnant;

*Q23) What is the average age of "pregnant" and "not pregnant" women?;

proc sort data= FemSample;
	by RIDEXPRG;
run;

proc means data = FemSample;
	var RIDAGEYR;
	by RIDEXPRG;
run;

*For pregnant women, 29.63 is the average age and for non-pregnant women, 32.43 is the average.

*Q24) Create a histogram of the age of pregnant women.;

proc univariate data = FemSample;
  var RIDAGEYR;
  histogram RIDAGEYR;
  where RIDEXPRG = 1;
run;

*Q25) Save the table as "NHANES_Females.sas7bdat".
Make sure to save it in a library other than "Work".;

data Homework.NHANES_Females;
  set FemSample;
run;