
cd "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project"

* demographic variables for regressions or summary stats
global demographics_reg = "age_* male race_* household_income_* education_* poli_view_* fami_patent_*"




use "data/data_clean.dta", clear

** regression full sample

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category, noabsorb vce(robust)
esttab using "results/reg_overall.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

eststo clear
eststo model1: reghdfe log_wtp ad_1 ad_2 ad_3 ad_4 ad_6, noabsorb vce(robust)
eststo model2: reghdfe log_wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg, noabsorb vce(robust)
eststo model3: reghdfe log_wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category, noabsorb vce(robust)
esttab using "results/reg_overall_log_wtp.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))


****************************************************************
******* subgroup analysis by respondents' political view *******
****************************************************************

** regression subsample of liberal respondents

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if poli_view_l == 1 | poli_view_v_l == 1, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if poli_view_l == 1 | poli_view_v_l == 1, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if poli_view_l == 1 | poli_view_v_l == 1, noabsorb vce(robust)
esttab using "results/reg_subsample_liberal.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

* subsample of conservative respondents

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if poli_view_c == 1 | poli_view_v_c == 1, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if poli_view_c == 1 | poli_view_v_c == 1, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.fami_product i.endowment i.ad_category if poli_view_c == 1 | poli_view_v_c == 1, noabsorb vce(robust)
esttab using "results/reg_subsample_conservative.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

*****************************************************************
******** subgroup analysis by familiarity with patents **********
*****************************************************************

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if fami_patent_e_f == 1 | fami_patent_v_f == 1, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if fami_patent_e_f == 1 | fami_patent_v_f == 1, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if fami_patent_e_f == 1 | fami_patent_v_f == 1, noabsorb vce(robust)
esttab using "results/reg_very_extre_familiar_with_patents.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if fami_patent_n_f == 1 | fami_patent_s_f == 1, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if fami_patent_n_f == 1 | fami_patent_s_f == 1, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if fami_patent_n_f == 1 | fami_patent_s_f == 1, noabsorb vce(robust)
esttab using "results/reg_not_slight_familiar_with_patents.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

******************************************************************
***** subgroup analysis by endowment level ***********************
******************************************************************

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if endowment == 500, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if endowment == 500, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if endowment == 500, noabsorb vce(robust)
esttab using "results/reg_endowment_500.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))


eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if endowment == 1000, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if endowment == 1000, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if endowment == 1000, noabsorb vce(robust)
esttab using "results/reg_endowment_1000.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if endowment == 2000, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if endowment == 2000, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if endowment == 2000, noabsorb vce(robust)
esttab using "results/reg_endowment_2000.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))


**********************************************************************
****** subgroup analysis by product category *************************
**********************************************************************

* high cost ad_category == 1
eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if ad_category == 1 , noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if ad_category == 1, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if ad_category == 1, noabsorb vce(robust)
esttab using "results/reg_high_cost_product.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

* low cost category: ad_category == 2
eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if ad_category == 2, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if ad_category == 2, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if ad_category == 2, noabsorb vce(robust)
esttab using "results/reg_low_cost_product.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

* medium cost category: ad_category == 3
eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 if ad_category == 3, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg if ad_category == 3, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category if ad_category == 3, noabsorb vce(robust)
esttab using "results/reg_medium_cost_product.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

******************************************************************************
********* frist-time choice **************************************************
******************************************************************************


use "data/data_clean.dta", clear

keep if experiment_set == 1

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category, noabsorb vce(robust)
esttab using "results/reg_first_time_choice.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))

use "data/data_clean.dta", clear

keep if experiment_set == 2

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg, noabsorb vce(robust)
eststo model3: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category, noabsorb vce(robust)
esttab using "results/reg_second_time_choice.csv", replace se ///
keep(ad_*) ///
varlabels(ad_1 "Ad: Patented" ad_2 "Ad: Patenting" ad_3 "Ad: Consumer Reports" ad_4 "Ad: Consumer Recommendation" ad_6 "Ad: More Information") ///
star(* 0.1 ** 0.05 *** 0.01) ///
stats(r2 N, fmt(3 0) label(R-Squared N))



























