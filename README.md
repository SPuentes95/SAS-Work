# NHANES Data Analysis with SAS

In this demo I showcase data cleaning, labeling and analysis using SAS, based on the National Health and Nutrition Examination Survey (NHANES), a widely-used and recognized series of cross-sectional surveys on dietary and lifestyle habits with the aim of better understanding public health challenges in the american population.

## Data

The files DEMO_I_1.csv and DEMO_I_2.csv contain demographic data from the NHANES 2015-2016 survey. The files ALQ_I_1.csv and ALQ_I_2.csv contain data regarding alcohol drinking habits.

## Variable Labels

The following variables contain standardized responses broken down as follows:

| Variable | Label |
| --- | --- |
| RIAGENDR | Gender |
| RIDAGEYR | Age (years) | 
| DMDEDUC2 | Education Level |
| DMDMARTL | Marital Status |
| RIDEXPRG | Pregnancy status at exam |
| ALQ101 | Had at least 12 alcohol drinks/1 yr? |

In addition, each variable contains response levels coded as below:

### RIAGENDR

| Value | Label |
| --- | --- |
| 1 | Male |
| 2 | Female | 

### DMDEDUC2

| Value | Label |
| --- | --- |
| 1 | Less than 9th grade |
| 2 | 9-11th grade (Includes 12th grade with no diploma) | 
| 3 | High school graduate/GED or equivalent |
| 4 | Some college or AA degree | 
| 5 | College graduate or above |
| 7 | Refused | 
| 9 | Don't know |

### DMDMARTL

| Value | Label |
| --- | --- |
| 1 | Married |
| 2 | Widowed | 
| 3 | Divorced |
| 4 | Separated | 
| 5 | Never married |
| 6 | Living with partner |
| 77 | Refused | 
| 99 | Don't know |

### RIDEXPRG

| Value | Label |
| --- | --- |
| 1 | Pregnant |
| 2 | Not pregnant | 
| 3 | Cannot ascertain | 

### ALQ101

| Value | Label |
| --- | --- |
| 1 | Yes |
| 2 | No | 
| 7 | Refused |
| 9 | Don't know/Not sure |
