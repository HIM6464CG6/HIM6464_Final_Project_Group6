/*************************************************************************/
/* HIM 6464C Final Project                                               */
/* Evidence-Based Quality Improvement Analytics Project                  */
/*************************************************************************/

/* Name(s): */"Stacey Varga, Andraya Helmus, and Cheyenne Nixon"
/* Group #: */"6"
/* GitHub URL: */https://"github.com/HIM6464CG6/HIM6464_Final_Project_Group6"
/* Research Question: */"Are rural patients less likely than urban patients to be up-to-date on breast
cancer screening after adjusting for age, insurance type, annual wellness
visits, and no-show history?"

/*************************************************************************/
/* LIBNAME STATEMENT                                                     */
/*************************************************************************/

libname mydata "/home/u64156339";

/*************************************************************************/
/* ODS HTML SETUP                                                       */
/*************************************************************************/

ods graphics on;
ods html path="..."
file="Final_Project.html"
style=htmlblue;

title;
footnote;

/*************************************************************************/
/* PART 1: RESEARCH QUESTION                                         */
/*************************************************************************/
ods escapechar='^';

ods text = "^{style [fontweight=bold fontsize=14pt color=darkblue]
Research Question}";

ods text = "^{style [fontsize=12pt color=black]
Are rural patients less likely than urban patients to be up-to-date on breast
cancer screening after adjusting for age, insurance type, annual wellness
visits, and no-show history?
}";

ods text = " ";

ods text = "^{style [fontweight=bold fontsize=14pt color=darkblue]
Hypothesis}";

ods text = "^{style [fontsize=12pt color=black]
Rural patients are less likely than urban patients to be up-to-date on breast
cancer screening after adjusting for age, insurance type, annual wellness
visits, and no-show history.
}";

/*************************************************************************/
/* PART 2: ANALYSIS	                                                     */
/*************************************************************************/
ods text = " ";  /* one blank line */
ods text = "^{style [fontweight=bold fontsize=14pt color=darkblue]
Method}";

ods text = "^{style [fontsize=12pt color=black]
Prior to statistical analysis, the dataset was reviewed to assess data quality,
completeness, and consistency. Variable distributions and missing values were
examined to identify potential data quality issues.
}";


/*************************************************************************/
/* TABLE 1: DESCRIPTIVE ANALYSIS                                        */
/*************************************************************************/
ods text = " ";  /* one blank line */

ods text = "^{style [fontweight=bold fontsize=14pt just=center color=darkblue]
Table 1. Study Population Characteristics}";

proc freq data=mydata.bc;
    tables
        Rural_Urban
        Insurance
        Age
        No_Show_History
        Annual_Wellness_Visit
        Up_To_Date_Screening;
run;

/*************************************************************************/
/* GRAPH 1                                                              */
/*************************************************************************/
ods text = " ";  /* one blank line */

ods text = "^{style [fontweight=bold fontsize=14pt just=center color=darkblue]
Figure 1:Breast Cancer Screening Status by Rural and Urban Residence";


proc sgplot data=mydata.bc;
    vbar Rural_Urban /
        group=Up_To_Date_Screening
        groupdisplay=cluster
        stat=percent
        datalabel;

    yaxis label="Percent of Patients";
    xaxis label="Residence";
run;


/*************************************************************************/
/* GRAPH 2                                                              */
/*************************************************************************/

ods text = " ";  /* one blank line */

ods text = "^{style [fontweight=bold fontsize=14pt just=center color=darkblue]
Figure 2: Breast Cancer Screening Status by Insurance Type";

proc sgplot data=mydata.bc;
    vbar Insurance /
        group=Up_To_Date_Screening
        groupdisplay=cluster
        stat=percent
        datalabel;

    yaxis label="Percent of Patients";
    xaxis label="Insurance Type";
run;

/*************************************************************************/
/* CRUDE LOGISTIC REGRESSION                                            */
/*************************************************************************/

ods text = " ";  /* one blank line */

ods text = "^{style [fontweight=bold fontsize=14pt just=center color=darkblue]
Crude Logistics Regression";

proc logistic data=mydata.bc descending;
    class Rural_Urban (ref='Urban') / param=ref;
    model Up_To_Date_Screening = Rural_Urban;
    oddsratio Rural_Urban;
run;
ods text ='<h1 style="text-align:left;color:darkblue">Crude Logistic Regression Results</h1>';

ods text ='<p style="text-align:left;">
A crude logistic regression analysis was conducted to examine the association between rural residence and up-to-date breast cancer screening status. Rural patients had significantly lower odds of being up-to-date on breast cancer screening compared with urban patients (OR = 0.623, 95% CI: 0.408-0.952, p = 0.0287). Because the odds ratio was less than 1, rural patients had approximately 37.7% lower odds of being current with recommended breast cancer screening guidelines. The association was statistically significant because the 95% confidence interval did not include 1.0 and the p-value was less than 0.05. These findings suggest that rural residence may be associated with lower screening compliance and support further evaluation using an adjusted logistic regression model.
<p>';

/*************************************************************************/
/* ADJUSTED LOGISTIC REGRESSION                                         */
/*************************************************************************/

ods text = " ";  /* one blank line */

ods text = "^{style [fontweight=bold fontsize=14pt just=center color=darkblue]
Adjusted Logistics Regression";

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
ods text = '<h1 style="text-align:left;color:darkblue">Adjusted Logistic Regression Results</h1>';

ods text = '<p style="text-align:left;">An adjusted logistic regression analysis was conducted to evaluate factors associated with being up-to-date on breast cancer screening while controlling for age, insurance type, annual wellness visit status, and no-show history. Rural residence remained a statistically significant predictor of screening status. Rural patients had 40.0% lower odds of being up-to-date on breast cancer screening compared with urban patients (AOR = 0.600, 95% CI: 0.389-0.924, p = 0.0205). Patients who completed an annual wellness visit had significantly greater odds of being up-to-date on screening than those who did not (AOR = 1.562, 95% CI: 1.004-2.431, p = 0.0478). No-show history was also significantly associated with screening status, with each increase in no-show history associated with lower odds of being up-to-date on screening (AOR = 0.739, 95% CI: 0.564-0.968, p = 0.0281). Age and insurance type were not statistically significant predictors in the adjusted model. These findings suggest that geographic location, annual wellness visits, and appointment adherence are important factors influencing breast cancer screening compliance.</p>';

/*************************************************************************/
/* PART 3: EHR DATA VALIDITY                                         */
/*************************************************************************/
ods text = " ";  /* one blank line */
ods text = "^{style [fontweight=bold fontsize=14pt color=darkblue]
EHR Validity Assessment}";

ods text = "^{style [fontsize=12pt color=black]
The breast cancer screening dataset contains several variables that are likely to be captured accurately within the electronic health record (EHR), including patient age, insurance type, clinic identifier, annual wellness visit completion, and appointment no-show history because these data are routinely collected during registration and scheduling processes. In contrast, variables related to screening outcomes and care coordination, such as follow-up completion, prior imaging availability, callback requirements, imaging record completeness, and up-to-date screening status, may be more vulnerable to incomplete documentation or missing information. Ehsani-Moghaddam et al. (2021) note that data quality depends on factors such as completeness, accuracy, consistency, and timeliness, and deficiencies in any of these areas can negatively affect research validity and organizational decision-making. Several important breast cancer screening factors are not included in the dataset, such as family history, breast density, genetic risk factors, socioeconomic status, transportation barriers, patient preferences, and detailed screening histories. Gianfrancesco and Goldstein (2021) further note that EHR-based studies are often limited by missing measurements, missing healthcare encounters, and incomplete capture of social determinants of health. These limitations introduce the potential for information bias, a systematic error that occurs when exposures or outcomes are measured inaccurately. For example, patients who completed mammography screening outside the health system may be incorrectly classified as not up-to-date if external records are unavailable in the EHR. Such misclassification could result in underestimation of screening rates and reduce the validity of organizational quality reports.

Several additional threats to validity may affect the findings. Nearly one-quarter of patients had prior imaging performed outside the health system, and a portion of records lacked complete imaging documentation. Missing external encounters may contribute to selection bias because EHR-derived analyses are limited to information contained within the health system and connected data sources. Patients who receive screening or follow-up care outside the organization may be represented differently than patients whose care occurs entirely within the system. Rural patients may be particularly affected because barriers such as travel distance, provider shortages, and fragmented care increase the likelihood that services occur outside the organization's EHR (Sprague et al., 2021). Missing prior imaging can also increase callback rates because radiologists may be unable to compare current findings with previous studies, resulting in unnecessary repeat imaging, increased healthcare costs, and additional patient anxiety. The Harvard Risk Management Foundation case study described how an automated EHR reporting error resulted in an 18-month delay in breast cancer diagnosis after abnormal mammography findings were incorrectly communicated as normal, demonstrating how EHR inaccuracies can directly contribute to patient harm. Missing follow-up information or incomplete imaging records could similarly delay diagnosis and obscure abnormal findings. In addition, residual confounding may still exist because important factors influencing screening behavior, such as socioeconomic status, transportation access, health literacy, family history, and other breast cancer risk factors, were not included in the dataset. Although the adjusted logistic regression model controlled for age, insurance type, annual wellness visits, and no-show history, unmeasured confounders may continue to influence the observed relationship between rural residence and screening completion. Therefore, while the analyses provide useful information regarding breast cancer screening performance and potential disparities, the findings should be interpreted cautiously because information bias, selection bias, and residual confounding may affect the validity of EHR-derived quality measures and organizational decision-making.}";


/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION                                  */
/*************************************************************************/

ods text = " ";  /* one blank line */

ods text = '^S={fontweight=bold fontsize=14pt color=darkblue just=l}
Executive Recommendation';

ods text = '^S={fontweight=bold fontsize=12pt color=darkblue just=l}
1. Summary of Findings';

ods text = '^S={fontsize=12pt just=l color=black}
Our consulting team was hired by organizational leadership of a healthcare facility to evaluate breast cancer screening rates among rural and urban patients and identify quality improvement opportunities. Our primary research question is: "Are rural patients less likely than urban patients to be up-to-date on breast cancer screening after adjusting for age, insurance type, annual wellness visits, and missed appointments?" Along with the Executive Recommendation, a Literature Review was conducted using the following articles as a basis:';

ods text = " ";  /* one blank line */

ods text = '^S={fontsize=12pt just=l color=black}
• Sprague, B. L., Ahern, T. P., Herschorn, S. D., Sowden, M., Weaver, D. L., & Wood, M. E. (2021). Identifying key barriers to effective breast cancer control in rural settings. Preventive Medicine, 152(Pt 2), Article 106741.';

ods text = '^S={fontsize=12pt just=l color=black}
• MacCready, J. C. (2025). Delayed breast cancer diagnosis due to automated EHR report error. CRICO Harvard Risk Management Foundation.';

ods text = " ";

ods text = '^S={fontsize=12pt just=l color=black}
Major findings from our analysis revealed that while 52.4% of urban patients are up to date with their breast cancer screening, only 24.0% of rural patients are up to date. Patients with commercial insurance had much higher rates of being up to date with breast cancer screening at 39.2%. Commercial insurance represented the majority of insurance coverage, accounting for 49.2% of the selected patient population.

A crude logistic regression was performed to determine whether geographic location is associated with patient adherence to screening guidelines. Results showed that rural patients had 37.7% lower odds of being up to date with recommended screening guidelines compared with urban patients. Similarly, the adjusted odds ratio demonstrated that rural patients had 40.0% lower odds of being up to date on screening after controlling for covariates.

Patients who completed annual wellness visits had greater odds of being up to date on breast cancer screening. A history of missed appointments was associated with lower odds of being up to date with screening. After accounting for all variables, the team concluded that geographic location, completion of annual wellness visits, and appointment adherence are significant contributors to lower breast cancer screening adherence among rural patients.

A major limitation of the EHR-derived data was that 75% of records for prior imaging availability were categorized as "Not Applicable," representing a substantial amount of unknown information. Additionally, family medical history was not captured. Breast cancer has a strong genetic component, and evaluating family history would allow for more accurate identification of high-risk patients in addition to those identified through age-based screening guidelines (Tomlinson-Hansen SE, Budh DP, Vadakekut ES, 2024).

Although the analysis focused on patients aged 40-74 years, individuals with a family history of breast cancer may be recommended to begin screening as early as age 25 in some circumstances (Tomlinson-Hansen SE, Budh DP, Vadakekut ES, 2024). Therefore, the team strongly recommends implementation of a structured medical history questionnaire to identify patients with a family history of breast cancer and support earlier screening interventions.';ods text = " ";

/* Create Recommendation Intervention table data */
data interventions;
length Intervention $100 Evidence $800 Benefit $400;

Intervention='Health Information Exchange (HIE) and Interoperability Improvements';
Evidence='Utilizing an EHR with standard interoperability allows patient data to be exchanged faster and more seamlessly between providers in separate facilities, reducing wait times for results and follow-up care.';
Benefit='Improved communication between providers and timely exchange of patient records to aid in care coordination.';
output;

Intervention='Patient Navigators in a Rural Setting';
Evidence='Patient navigators are able to assist with connecting patients with specialists, care coordination, and can arrange transportation if needed.';
Benefit='Increased follow-up rates among rural patients and improved communication between the patient and the clinic.';
output;

Intervention='Mobile Imaging Units';
Evidence='Rural patients often have to travel further for care and may have a lower number of clinics and imaging facilities in their area. These factors can limit adherence to screening guidelines and hinder a patient''s access to care.';
Benefit='Improved rates of up-to-date breast cancer screening among rural populations and timely follow-up appointments.';
output;
run;

/* Table Title */
ods text="^S={fontweight=bold fontsize=12pt just=l}
2. Recommended Interventions";

ods text="^S={fontstyle=italic fontsize=10pt just=l}
Table 2.1 - See Appendix";

/* Table */
proc report data=interventions nowd
    style(report)=[frame=box rules=all cellspacing=0]
    style(header)=[background=lightgray fontweight=bold just=center]
    style(column)=[fontsize=10pt just=center vjust=m];

column Intervention Evidence Benefit;

define Intervention / display
    "Intervention"
    style(column)=[cellwidth=2.0in];

define Evidence / display
    "Evidence Supporting Recommendation"
    style(column)=[cellwidth=2.3in];

define Benefit / display
    "Expected Benefit"
    style(column)=[cellwidth=2.3in];

run;
/*-------------------------------------------------------*/
/* 3. Data Infrastructure Recommendations                */
/*-------------------------------------------------------*/

ods text=" ";

ods text="^S={fontweight=bold fontsize=12pt just=l}
3. Data Infrastructure Recommendations";

ods text="^S={fontsize=12pt just=l color=black}
Population health dashboards and equity analytics are recommended due to the link between screening rates and Social Determinants of Health (SDOH). These tools help identify geographic areas with low screening adherence or incomplete follow-ups. Due to the data demonstrating low screening adherence among rural populations, these tools would be valuable assets to boost rates of breast cancer screening.

The team also recommends that the facility work on interoperability capabilities to link primary care, imaging centers, and specialists to decrease the time it takes for records to be exchanged.";


/*-------------------------------------------------------*/
/* 4. Measuring Success                                  */
/*-------------------------------------------------------*/

ods text=" ";

ods text="^S={fontweight=bold fontsize=12pt just=l}
4. Measuring Success";

ods text="^S={fontstyle=italic fontsize=11pt just=l}
Table 4.1";

/* Create table dataset */

data success_metrics;
length Metric $100 WhyMatters $500 DesiredDirection $500;

Metric='Rural Screening Rates';
WhyMatters='The analysis showed that rural populations had significantly lower rates of up-to-date breast cancer screening when compared to urban populations.';
DesiredDirection='Increased rates of up-to-date breast cancer screening for rural populations.';
output;

Metric='Timely Follow-Up Post Imaging';
WhyMatters='Timely follow-up keeps the patient informed of their test results and allows them to seek additional treatment if necessary.';
DesiredDirection='Increased rates of timely treatment and helps prevent poor patient outcomes.';
output;

Metric='Screening Equity';
WhyMatters='Rural populations were found to have significantly lower rates of up-to-date breast cancer screening and wellness visits.';
DesiredDirection='Increased adherence to recommended breast cancer screening guidelines and wellness visit rates with a decrease in missed appointments among rural populations.';
output;

run;

/* Create Data InfractureTable */

proc report data=success_metrics nowd
    style(report)=[frame=box rules=all cellspacing=0]
    style(header)=[background=lightgray fontweight=bold just=center]
    style(column)=[fontsize=10pt just=center vjust=m];

column Metric WhyMatters DesiredDirection;

define Metric / display
    "Metric"
    style(column)=[cellwidth=2.0in];

define WhyMatters / display
    "Why It Matters"
    style(column)=[cellwidth=2.0in];

define DesiredDirection / display
    "Desired Direction"
    style(column)=[cellwidth=2.0in];

run;


/*-------------------------------------------------------*/
/* 5. Final Recommendation                               */
/*-------------------------------------------------------*/

ods text=" ";

ods text="^S={fontweight=bold fontsize=12pt just=l}
5. Final Recommendation";

ods text="^S={fontsize=12pt just=l color=black}
The team recommends that organizational resources be invested in automatic patient reminders, mobile imaging units, and interoperability improvements. A study conducted in 2024 evaluated whether bulk test ordering and text message reminders could boost response rates from patients who were overdue for mammograms (Mehta et al., 2024).

The patient population who received these interventions showed an increase in screening completion. Leadership can implement a similar strategy to decrease rates of missed screening opportunities and improve patient follow-up among rural patients.";

/*-------------------------------------------------------*/
/* AI Evaluation                                         */
/*-------------------------------------------------------*/

ods text = " ";  /* one blank line */

ods text="^S={fontweight=bold fontsize=14pt just=center}
AI Evaluation";

ods text=" ";

ods text="^S={fontsize=12pt just=l}
Microsoft Copilot Prompt and Response";

ods text=" ";

ods text='^S={fontsize=12pt just=l colo=black}
AI Prompt: "Recommend three evidence-based interventions to improve breast cancer screening in rural areas. At least one intervention must focus on improving data quality, interoperability, follow-up processes, or another health informatics function. For each intervention describe:"';

ods text="^S={fontsize=12pt just=l color=black}
• Intervention Evidence";

ods text="^S={fontsize=12pt just=l color=black}
• Supporting Recommendation";

ods text="^S={fontsize=12pt just=l color=black}
• Expected Benefit";

ods text=" ";

ods text="^S={fontstyle=italic fontsize=12pt just=center}
Original AI Generated Output";

ods text=" ";

ods text="^S={fontweight=bold fontsize=12pt just=l}
1. Mobile Mammography Programs";

//* Create AI Evaluation Table *//

data ai_eval;
length Component $40 Description $1000;

Component='Intervention';
Description='Deploy mobile mammography units to rural communities through partnerships with hospitals, public health agencies, and community organizations. Mobile units travel to underserved locations and provide onsite screening services.';
output;

Component='Evidence Supporting Recommendation';
Description='Research has consistently shown that mobile mammography programs increase screening participation among women in rural and medically underserved areas by reducing transportation barriers, travel time, and geographic isolation. The American Cancer Society and multiple rural health studies have reported improved screening rates when mammography services are brought directly to communities.';
output;

Component='Expected Benefit';
Description='Increased access to breast cancer screening, higher screening adherence, earlier detection of breast cancer, and reduced disparities between rural and urban populations. Mobile units are particularly beneficial for women who lack reliable transportation or live far from imaging centers.';
output;

run;

/* Generate Table */

proc report data=ai_eval nowd
    style(report)=[frame=box rules=all cellspacing=0]
    style(header)=[background=lightgray fontweight=bold just=center]
    style(column)=[fontsize=10pt just=left];

column Component Description;

define Component / display
    "Component"
    style(column)=[cellwidth=1.5in fontweight=bold];

define Description / display flow
    "Description"
    style(column)=[cellwidth=4.5in];

run;
ods text=" ";

ods text="^S={fontweight=bold fontsize=11pt just=l}
2. Patient Navigation and Follow-Up Management Programs";

/* Create table data */

data ai_eval2;
length Component $40 Description $1000;

Component='Intervention';
Description='Implement patient navigator programs in which trained nurses, community health workers, or care coordinators assist patients with scheduling mammograms, overcoming barriers to care, understanding results, and completing recommended follow-up testing.';
output;

Component='Evidence Supporting Recommendation';
Description='Numerous studies have demonstrated that patient navigation significantly improves breast cancer screening rates and follow-up completion after abnormal findings. Navigation programs are especially effective in rural populations where patients often encounter healthcare access challenges and fragmented care systems.';
output;

Component='Expected Benefit';
Description='Higher screening completion rates, reduced missed appointments, improved patient engagement, faster diagnostic follow-up after abnormal mammograms, and decreased likelihood that patients are lost to follow-up. This can contribute to earlier diagnosis and improved treatment outcomes.';
output;

run;

/* Generate Table */

proc report data=ai_eval2 nowd
    style(report)=[frame=box rules=all cellspacing=0]
    style(header)=[background=lightgray fontweight=bold just=center]
    style(column)=[fontsize=10pt just=left];

column Component Description;

define Component / display
    "Component"
    style(column)=[cellwidth=1.5in fontweight=bold];

define Description / display flow
    "Description"
    style(column)=[cellwidth=4.5in];

run;

ods text=" ";

ods text="^S={fontweight=bold fontsize=11pt just=l}
3. Health Information Exchange (HIE) and Electronic Reminder Systems";

/* Create table data */

data ai_eval3;
length Component $40 Description $1000;

Component='Intervention';
Description='Strengthen health informatics infrastructure by integrating electronic health records (EHRs), health information exchanges (HIEs), and clinical decision support tools that identify women due for screening, generate reminders, track abnormal results, and monitor completion of follow-up care.';
output;

Component='Evidence Supporting Recommendation';
Description='Studies have found that EHR-based reminder systems and interoperable health information exchanges improve preventive screening rates and care coordination. Clinical decision support alerts help providers identify eligible patients, while interoperable systems improve data accuracy, reduce duplicate records, and support timely communication of results across healthcare organizations.';
output;

Component='Expected Benefit';
Description='Improved data quality and interoperability, more accurate identification of women needing screening, enhanced tracking of abnormal mammogram results, fewer patients lost during follow-up, better population health management, and improved continuity of care across rural healthcare settings.';
output;

run;

/* Generate Table */

proc report data=ai_eval3 nowd
    style(report)=[frame=box rules=all cellspacing=0]
    style(header)=[background=lightgray fontweight=bold just=center]
    style(column)=[fontsize=10pt just=left];

column Component Description;

define Component / display
    "Component"
    style(column)=[cellwidth=1.5in fontweight=bold];

define Description / display flow
    "Description"
    style(column)=[cellwidth=4.5in];

run;


/*-------------------------------------------------------*/
/* Summary                                               */
/*-------------------------------------------------------*/

ods text=" ";

ods text="^S={fontweight=bold fontsize=12pt just=l}
Summary";

ods text="^S={fontsize=12pt just=l color=black}
These three evidence-based interventions address key barriers to breast cancer screening in rural areas:";

ods text="^S={fontsize=12pt just=l color=black}
1. Mobile mammography units improve physical access to screening.";

ods text="^S={fontsize=12pt just=l color=black}
2. Patient navigation programs improve screening participation and follow-up completion.";

ods text="^S={fontsize=12pt just=l color=black}
3. Health information exchange and EHR reminder systems strengthen data quality, interoperability, and care coordination while ensuring timely follow-up of abnormal findings.";

ods text=" ";

ods text="^S={fontsize=12pt just=l color=black}
Together, these interventions can increase screening rates, promote earlier breast cancer detection, and reduce rural health disparities.";
/*************************************************************************/
/* CLOSE ODS                                                            */
/*************************************************************************/

ods html close;
