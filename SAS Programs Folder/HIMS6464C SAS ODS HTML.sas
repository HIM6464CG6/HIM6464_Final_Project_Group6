libname mydata "/home/u64156339";

/************************************************/
/* HIM 6464C FINAL PROJECT                      */
/* BREAST CANCER SCREENING PERFORMANCE REPORT   */
/************************************************/

/* ODS HTML */
ods html5 style=htmlblue;
/************************************************/
/* HIM 6464C FINAL PROJECT                      */
/* BREAST CANCER SCREENING PERFORMANCE REPORT   */
/************************************************/
Title1 j=left height=16pt
"Authors: Stacey Varga, Andraya Helmus, and Cheyenne Nixon";

title2 j=left height=14pt
"HIM6464C Final Project Breast Cancer Screening Performance Assessment: Evidence-Based Quality Improvement Project";

/************************************************/
/* INTRODUCTION                                 */
/************************************************/

ods text='<h1 style="text-align:left;">Introduction</h1>';

ods text='<p style="text-align:left;">
Breast cancer screening is an important preventive health service that promotes
early detection and improves patient outcomes. Healthcare organizations monitor
screening performance to identify gaps in care and improve population health
management. This project evaluates factors associated with breast cancer
screening compliance among eligible patients.
</p>';

/************************************************/
/* RESEARCH QUESTION                            */
/************************************************/

ods text='<h1 style="text-align:left;">Research Question</h1>';

ods text='<p style="text-align:left;">
Are rural patients less likely than urban patients to be up-to-date on breast
cancer screening after adjusting for age, insurance type, annual wellness
visits, and no-show history?
</p>';

/************************************************/
/* VARIABLE DEFINITIONS                         */
/************************************************/

ods text='<h1 style="text-align:left;">Variable Definitions</h1>';

ods text='<h2 style="text-align:left;">Dependent Variable</h2>';

ods text='<p style="text-align:left;">
<b>Up_To_Date_Screening:</b> Indicates whether the patient is current with
recommended breast cancer screening guidelines.
</p>';

ods text='<h2 style="text-align:left;">Independent Variables</h2>';

ods text='<ul style="text-align:left;">
<li><b>Rural_Urban:</b> Indicates whether a patient resides in a rural or urban geographic area.</li>
<li><b>Age:</b> Patient age in years.</li>
<li><b>Insurance:</b> Type of insurance coverage.</li>
<li><b>Annual_Wellness_Visit:</b> Indicates completion of an annual wellness visit.</li>
<li><b>No_Show_History:</b> Indicates missed healthcare appointments.</li>
</ul>';

/************************************************************************
* DATA DICTIONARY
************************************************************************/

ods escapechar='^';

ods text='^S={foreground=black fontweight=bold fontsize=12pt}
Data Dictionary';

ods text='^S={foreground=black}
The data dictionary below summarizes the metadata associated with the Breast Cancer dataset. It identifies each variable and its attributes, including data type, length, format, informat, and descriptive label. This information serves as a reference for understanding how the data are stored and displayed within SAS and supports accurate interpretation of the dataset during the data quality assessment.';

proc contents data=mydata.bc
    out=dict noprint;
run;

data dict2;
    set dict;

    length Data_Type $10;

    if type=1 then Data_Type='Numeric';
    else if type=2 then Data_Type='Character';
run;

proc print data=dict2 noobs;
    var name Data_Type length format informat label;
    label
        name='Variable Name'
        Data_Type='Data Type'
        length='Length'
        format='Format'
        informat='Informat'
        label='Description';
run;
/************************************************************************
* DATA PREP
************************************************************************/

ods text='<h1 style="text-align:left;">Data Preparation and Quality Assessment</h1>';

ods text='<p style="text-align:left;">
Prior to statistical analysis, the dataset was reviewed to assess data quality,
completeness, and consistency. Variable distributions and missing values were
examined to identify potential data quality issues.
</p>';

title1 "Breast Cancer Data Quality Assessment";
title2 "Evaluation of Data Completeness, Consistency, and Validity";

/* Section 2: Frequency Analysis */
title3 "Frequency Distributions and Missing Values";

proc freq data=mydata.bc;
    tables
        Rural_Urban
        Insurance
        Annual_Wellness_Visit
        Up_To_Date_Screening
        Prior_Imaging_Outside_System
        Prior_Imaging_Available
        HIE_Connected
        Imaging_Record_Complete
        EHR_Data_Validated
        Potential_Data_Quality_Issue
        Missed_Screening_Opportunity
        / missing;
run;

/* Section 3: Numeric Variable Quality Review */
title3 "Numeric Variable Summary";

proc means data=mydata.bc
    n nmiss mean median min max std;
    var Age No_Show_History;
run;

/* Section 4: Check for Duplicate Patient IDs */
title3 "Duplicate Patient ID Review";

proc freq data=mydata.bc nlevels;
    tables Patient_ID;
run;

/************************************************/
/* DESCRIPTIVE STATISTICS FOR RESEARCH QUESTION */
/************************************************/


ods text='<h1 style="text-align:left;">Descriptive Statistics for Research Question</h1>';

ods text='<p style="text-align:left;">
Descriptive statistics were generated to summarize the characteristics of the study population and provide context for the research question examining whether rural patients were less likely than urban patients to be up-to-date on breast cancer screening. Variables included age, rural or urban residence, insurance type, annual wellness visit status, no-show history, and breast cancer screening status. Frequency distributions were used to describe categorical variables, while measures of central tendency and variability were used to summarize continuous variables. These descriptive results provide an overview of the patient population and help identify characteristics that may influence breast cancer screening compliance before conducting logistic regression analyses.
</p>';


title1 "Table 1. Descriptive Characteristics of the Breast Cancer Screening Population";

/* Continuous Variables */
proc means data=mydata.bc n mean std median min max;
    var Age No_Show_History;
run;

/* Categorical Variables */
proc freq data=mydata.bc;
    tables
        Rural_Urban
        Insurance
        Annual_Wellness_Visit
        Up_To_Date_Screening / missing;
run;

/************************************************/
/* GRAPHS                                 */
/************************************************/
ods text='<h1 style="text-align:left;">Graphs</h1>';

ods text='<p style="text-align:left;">
Graphs were created to visually examine patterns in breast cancer screening compliance and to support interpretation of the study findings. The first graph compares up-to-date breast cancer screening status among rural and urban patients, directly addressing the research question. The second graph examines the relationship between insurance type and screening status to provide additional insight into factors that may influence screening compliance. Visual displays complement the descriptive statistics and logistic regression analyses by illustrating differences in screening outcomes across key patient groups.
</p>';
/* Graph 1: Screening Status by Residence */
title2 "Breast Cancer Screening Status by Rural and Urban Residence";

proc sgplot data=mydata.bc;
    vbar Rural_Urban /
        group=Up_To_Date_Screening
        groupdisplay=cluster
        stat=percent
        datalabel;

    yaxis label="Percent of Patients";
    xaxis label="Residence";
run;

/* Graph 2: Insurance Type by Screening Status */
title2 "Breast Cancer Screening Status by Insurance Type";

proc sgplot data=mydata.bc;
    vbar Insurance /
        group=Up_To_Date_Screening
        groupdisplay=cluster
        stat=percent
        datalabel;

    yaxis label="Percent of Patients";
    xaxis label="Insurance Type";
run;

/************************************************/
/* CRUDE LOGISTIC REGRESSION                    */
/************************************************/
ods text='<h1 style="text-align:left;color:black">Crude Logisctics Regression</h1>';

ods text='<p style="text-align:left;color:black">
A crude logistic regression analysis was performed to evaluate the unadjusted association between rural residence and up-to-date breast cancer screening status. This model assessed whether patients living in rural areas differed from patients living in urban areas in their likelihood of being current with recommended breast cancer screening guidelines. Rural residence was the only predictor included in the model, allowing for examination of the direct relationship between geographic location and screening compliance before accounting for other patient characteristics.
</p>';

title1 "Crude Logistic Regression Analysis";
title2 "Association Between Rural Residence and Up-to-Date Breast Cancer Screening";

proc logistic data=mydata.bc descending;
    class Rural_Urban (ref='Urban') / param=ref;
    model Up_To_Date_Screening = Rural_Urban;
    oddsratio Rural_Urban;
run;

/* Interpretation Paragraph */

title1 "Crude Logistic Regression Results";
title2 "Association Between Rural Residence and Up-to-Date Breast Cancer Screening";

ods text ='<h1 style="text-align:left;color:black">Crude Logistic Regression Results</h1>';

ods text ='<p style="text-align:left;">
A crude logistic regression analysis was conducted to examine the association between rural residence and up-to-date breast cancer screening status. Rural patients had significantly lower odds of being up-to-date on breast cancer screening compared with urban patients (OR = 0.623, 95% CI: 0.408-0.952, p = 0.0287). Because the odds ratio was less than 1, rural patients had approximately 37.7% lower odds of being current with recommended breast cancer screening guidelines. The association was statistically significant because the 95% confidence interval did not include 1.0 and the p-value was less than 0.05. These findings suggest that rural residence may be associated with lower screening compliance and support further evaluation using an adjusted logistic regression model.
<p>';

/************************************************/
/* ADJUSTED LOGISTIC REGRESSION                 */
/************************************************/
Title1 "Adjusted Logistic Regression Results";
title2 "Factors Associated with Up-to-Date Breast Cancer Screening";

ods text='<h1 style="text-align:left;">Adjusted Logistic Regression</h1>';

ods text='<p style="text-align:left;">
An adjusted logistic regression analysis was conducted to further examine the relationship between rural residence and up-to-date breast cancer screening status while controlling for potential confounding factors. The model included age, insurance type, annual wellness visit status, and no-show history in addition to rural or urban residence. This analysis was performed to determine whether rural residence remained an independent predictor of breast cancer screening compliance after accounting for demographic characteristics and healthcare utilization factors.
</p>';

proc logistic data=mydata.bc descending;
    class Rural_Urban (ref='Urban')
          Insurance (ref='Commercial')
          Annual_Wellness_Visit (ref='No')
          / param=ref;

    model Up_To_Date_Screening =
          Rural_Urban
          Age
          Insurance
          Annual_Wellness_Visit
          No_Show_History;

    oddsratio Rural_Urban;
    oddsratio Age;
    oddsratio No_Show_History;
run;
ods text = '<h1 style="text-align:left;">Adjusted Logistic Regression Results</h1>';

ods text = '<p style="text-align:left;">An adjusted logistic regression analysis was conducted to evaluate factors associated with being up-to-date on breast cancer screening while controlling for age, insurance type, annual wellness visit status, and no-show history. Rural residence remained a statistically significant predictor of screening status. Rural patients had 40.0% lower odds of being up-to-date on breast cancer screening compared with urban patients (AOR = 0.600, 95% CI: 0.389-0.924, p = 0.0205). Patients who completed an annual wellness visit had significantly greater odds of being up-to-date on screening than those who did not (AOR = 1.562, 95% CI: 1.004-2.431, p = 0.0478). No-show history was also significantly associated with screening status, with each increase in no-show history associated with lower odds of being up-to-date on screening (AOR = 0.739, 95% CI: 0.564-0.968, p = 0.0281). Age and insurance type were not statistically significant predictors in the adjusted model. These findings suggest that geographic location, annual wellness visits, and appointment adherence are important factors influencing breast cancer screening compliance.</p>';

/************************************************/
/* Limitations                                  */
/************************************************/
ods text = '<h1 style="text-align:left;">Limitations to the Study</h1>';

ods text='<p style="text-align:left;">Several limitations should be considered when interpreting the findings of this study. First, the analysis was based on a cross-sectional dataset, which limits the ability to establish causal relationships between rural residence and breast cancer screening compliance. Second, the dataset consisted of electronic health record (EHR) data, which may be subject to documentation errors, coding inconsistencies, and incomplete capture of healthcare services received outside the reporting health system. Although the data quality assessment demonstrated generally high levels of completeness and validation, some records were identified as having potential data quality concerns.

Additionally, the study included a limited set of variables. Factors such as socioeconomic status, education level, transportation access, health literacy, provider availability, and patient preferences were not available for analysis and may have influenced screening compliance. Therefore, residual confounding may be present. Finally, the findings may not be generalizable to all healthcare settings or patient populations because the dataset represents a specific study population.

Despite these limitations, the dataset demonstrated strong overall data quality and provided valuable insight into factors associated with breast cancer screening adherence. The findings highlight the importance of targeted interventions to improve screening rates among rural populations and support the use of EHR data for population health and quality improvement initiatives.</p>';

/************************************************/
/* Conclusion                                */
/************************************************/
ods text = '<h1 style="text-align:left;">Conclusion</h1>';

ods text = '<p style="text-align:left;">The results of this study suggest that geographic location plays an important role in breast cancer screening compliance. Descriptive statistics demonstrated differences in screening participation across the study population, while graphical analyses provided visual evidence of variation in screening outcomes between rural and urban patients. The crude logistic regression model found that rural patients were significantly less likely to be up-to-date on breast cancer screening than urban patients.

After adjusting for age, insurance type, annual wellness visit status, and no-show history, rural residence remained a significant predictor of screening compliance. This finding suggests that factors beyond demographic characteristics and healthcare utilization may contribute to screening disparities among rural populations. Additionally, annual wellness visits were associated with improved screening compliance, while increased no-show history was associated with reduced compliance. These findings highlight the importance of preventive care engagement and appointment adherence in promoting breast cancer screening.</p>';

From a health informatics perspective, the study demonstrates how electronic health record data can be used to identify disparities, monitor preventive care performance, and support population health management initiatives. The results may help healthcare organizations develop targeted interventions aimed at increasing screening rates among populations at greater risk for missed preventive care services.";
ods html5 close;

title;
footnote;